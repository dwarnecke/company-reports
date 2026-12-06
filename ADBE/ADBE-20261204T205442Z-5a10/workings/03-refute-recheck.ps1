[CmdletBinding()]
param([switch]$Save)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$before = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Original
$after = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1')
$published = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$oldSchedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$logged = @('B', 'D')  # F1, the FY2028 first-day creative yield.
$roundingTolerance = [decimal]0.000000001
$pTotal = [decimal]0
$displayedWeighted = [decimal]0
$weightedEffect = [decimal]0

if (([decimal]0.4 * [decimal]10 + [decimal]0.6 * [decimal]20) -ne 16) { throw 'Weighted arithmetic control' }

$finalTable = for ($i=0; $i -lt $after.Cases.Count; $i++) {
    $old = $before.Cases[$i]
    $item = $after.Cases[$i]
    if ([math]::Abs([decimal]$published[$i].Value - $old.Value) -gt $roundingTolerance) { throw 'Prior value reproduction' }
    if ([string]::IsNullOrWhiteSpace($item.ID) -or [string]::IsNullOrWhiteSpace($item.Name) -or $null -eq $item.Value) { throw 'Missing final row field' }
    if ($item.Probability -le 0 -or $item.Probability % [decimal]0.01 -ne 0) { throw 'Probability precision' }
    if ($item.Probability -ge [decimal]0.10 -and $item.Probability % [decimal]0.05 -ne 0) { throw 'Probability step' }
    $change = $item.Value - $old.Value
    if (($change -ne 0 -or $item.Probability -ne $old.Probability) -ne ($item.ID -in $logged)) { throw 'Change log mismatch' }
    $pTotal += $item.Probability
    $weightedEffect += $item.Probability * $change
    $displayPrice = [decimal]::Round($item.Value, 2)
    $displayedWeighted += $item.Probability * $displayPrice
    if ($item.ID -ne 'F') {
        if ([math]::Abs($item.TerminalInvestment - ([decimal]0.035 / $item.R * $item.TerminalNOPAT)) -gt $roundingTolerance) { throw 'Terminal net investment' }
        if ([math]::Abs($item.P5Gap) -gt [decimal]0.25 -or [math]::Abs($item.P10Gap) -gt [decimal]0.25) { throw 'Research size >25%' }
        foreach ($prior in $old.Rows) {
            $sourceRow = $oldSchedules | Where-Object { $_.ID -eq $prior.ID -and [int]$_.P -eq $prior.P }
            foreach ($property in 'Revenue','EBIT','NI','DA','Capex','WCInvestment','OtherInvestment','Borrow','Owner','PV','Assets','Debt','Equity') {
                if ([math]::Abs($prior.$property - [decimal]$sourceRow.$property) -gt $roundingTolerance) {
                    throw "Original $($prior.ID)/$($prior.P) $property differs"
                }
            }
        }
        foreach ($line in $item.Rows) {
            if ([math]::Abs($line.Assets-$line.Liabs-$line.Debt-$line.Equity) -gt $roundingTolerance) { throw 'Closing balance' }
            if ([math]::Abs($line.Delivery+$line.RD+$line.Sales+$line.GA+$line.StandaloneAmort+$line.EBIT-$line.Revenue) -gt $roundingTolerance) { throw 'Operating cost identity' }
        }
    }
    [pscustomobject]@{ID=$item.ID; Name=$item.Name; Probability=$item.Probability; Value=$displayPrice}
}

if ([math]::Abs($pTotal-1) -gt $roundingTolerance) { throw 'Final probability total' }
if ([decimal]::Round($displayedWeighted,2) -ne [decimal]342.74) { throw 'Weighted value from displayed prices' }
if ([math]::Abs(($after.Weighted-$before.Weighted)-$weightedEffect) -gt $roundingTolerance) { throw 'Weighted change ledger' }

$jsonLines = foreach ($item in $finalTable) {
    $escapedName = ConvertTo-Json -InputObject $item.Name -Compress
    $p = $item.Probability.ToString('F2',[cultureinfo]::InvariantCulture)
    $v = $item.Value.ToString('F2',[cultureinfo]::InvariantCulture)
    '  {{{0}: {1}, "probability": {2}, "fair_value": {3}}}' -f '"name"',$escapedName,$p,$v
}
$finalJson = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $finalJson
if ($parsed.Count -ne $finalTable.Count) { throw 'JSON array length' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $finalTable[$i].Name -or
        [decimal]$parsed[$i].probability -ne $finalTable[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $finalTable[$i].Value) { throw 'JSON values or schema' }
}

if ($Save) {
    $finalTable | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-outcome-table.csv')
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Value $finalJson -Encoding ASCII
}
$finalTable | Format-Table -AutoSize
"Probability total $pTotal; weighted from display $displayedWeighted; unrounded effect $weightedEffect"
$finalJson

