param([switch]$Write)

$ErrorActionPreference = 'Stop'
$rounding = [MidpointRounding]::AwayFromZero
$culture = [Globalization.CultureInfo]::InvariantCulture
$expected = @(
    @{ ID = 'A'; Name = 'Marketplace Lead'; Probability = .50D; Value = 3302.88D }
    @{ ID = 'B'; Name = 'Primary Banking'; Probability = .25D; Value = 5301.45D }
    @{ ID = 'C'; Name = 'Marketplace Parity'; Probability = .15D; Value = 613.86D }
    @{ ID = 'D'; Name = 'Credit Retrenchment'; Probability = .08D; Value = 2207.37D }
    @{ ID = 'E'; Name = 'Parent Restructuring'; Probability = .02D; Value = 0D }
)
$expectedChanged = 'A,B,C,D'
$expectedTotal = 3245.47D
$oldPrintedTotal = 3245.49D
$shareCount = .050696914D
$discountRate = .0946D
$excess = 2.626D

$data = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-summary.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-final.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$probability = 0D
$before = 0D
$after = 0D
$changed = @()
$jsonRows = @()
$table = foreach ($outcome in $expected) {
    $p = $outcome.Probability
    $printed = $outcome.Value
    if ($p -le 0D -or $p -gt 1D -or $p % .01D -ne 0D -or ($p -ge .10D -and $p % .05D -ne 0D)) {
        throw "Disallowed probability for $($outcome.ID)"
    }
    $probability += $p
    if ($outcome.ID -eq 'E') {
        if ($printed -ne 0D) { throw 'Recovery floor differs from the independent result' }
        $old = 0D
    } else {
        $item = $data | Where-Object ID -eq $outcome.ID
        $years = $annual | Where-Object ID -eq $outcome.ID
        $tail = $terminal | Where-Object ID -eq $outcome.ID
        $factor = 1D
        $explicitValue = 0D
        foreach ($year in $years) {
            $factor *= 1D + $discountRate
            $cash = [decimal]$year.NetIncome + [decimal]$year.DA - [decimal]$year.Capex - [decimal]$year.WC - [decimal]$year.Other + [decimal]$year.Borrowing
            $explicitValue += $cash / $factor
            $imbalance = [decimal]$year.Assets - [decimal]$year.OpLiab - [decimal]$year.Debt - [decimal]$year.Equity
            if ([math]::Abs($imbalance) -gt .000000001D) { throw "Balance sheet fails for $($outcome.ID) P$($year.Year)" }
        }
        $perShare = ($explicitValue + [decimal]$tail.Value / $factor + $excess) / $shareCount
        if ([math]::Round($perShare, 2, $rounding) -ne $printed -or [math]::Round([decimal]$item.Corrected, 2, $rounding) -ne $printed -or [decimal]$item.P -ne $p) {
            throw "Audit mismatch for $($outcome.ID)"
        }
        $old = [decimal]$item.Published
    }
    if ($old -ne $printed) { $changed += $outcome.ID }
    $before += $p * $old
    $after += $p * $printed
    $jsonRows += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $outcome.Name,$p.ToString('0.00',$culture),$printed.ToString('0.00',$culture))
    [pscustomobject]@{ID=$outcome.ID; Name=$outcome.Name; Probability=$p; Published=$old; Corrected=$printed; WeightedDelta=$p*($printed-$old)}
}
if ([math]::Abs($probability-1D) -gt .000000001D -or ($changed -join ',') -ne $expectedChanged) {
    throw 'Probability sum or change log population differs from the report'
}
if ([math]::Round($after, 2, $rounding) -ne $expectedTotal) { throw 'Printed weighted fair value differs from the report' }
$json = "[`r`n" + ($jsonRows -join ",`r`n") + "`r`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $expected.Count) { throw 'JSON outcome count fails' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $row = $decoded[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $table[$i].Name -or [decimal]$row.probability -ne $table[$i].Probability -or [decimal]$row.fair_value -ne $table[$i].Corrected) {
        throw "JSON does not reproduce row $i"
    }
}
if ($Write) {
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-checked.json') -Encoding utf8
    $table | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
}
$table | Format-Table -AutoSize
"Sum $probability. Published outcomes reweighted $before. Corrected printed outcomes $after. Arithmetic presentation correction $([math]::Round($before,2,$rounding)-$oldPrintedTotal). Stub correction $([math]::Round($after-$before,2,$rounding))."
$json
