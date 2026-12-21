$ErrorActionPreference = 'Stop'
$v = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$cashflows = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$term = Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$json = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$r = .0946d
$g = .02d
$tax = .257d
$cash = 77d
$shares = 572.584966d
$ratios = @()
$changes = @()
$checks = @()
$sum = 0d
$baseline = 0d
$wageStage = 0d
$capitalStage = 0d
$corrected = 0d
if ($json.Count -ne 8 -or $v.Count -ne 8) { throw 'Outcome count' }
for ($i=0;$i -lt $v.Count;$i++) {
    $line = $v[$i]
    $prob = [decimal]$line.Probability
    $value = [decimal]$line.Final
    $sum += $prob
    if ($prob % .01d -ne 0d -or ($prob -ge .1d -and $prob % .05d -ne 0d)) { throw 'Probability grid' }
    if (($json[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $json[$i].name -ne $line.Name -or [decimal]$json[$i].probability -ne $prob -or
        [decimal]$json[$i].fair_value -ne $value) { throw 'JSON mismatch' }
    $baseline += $prob * [decimal]$line.Original
    $wageStage += $prob * [decimal]$line.Wages
    $capitalStage += $prob * [decimal]$line.Capital
    $corrected += $prob * $value
    if ($line.ID -eq 'F') { continue }
    $cf = @($cashflows | Where-Object ID -eq $line.ID)
    $t = $term | Where-Object ID -eq $line.ID
    $discount = 1d
    $equityPv = 0d
    $wholeOpPv = 0d
    foreach ($row in $cf) {
        $discount *= 1d+$r
        $use = [decimal]$row.Capex-[decimal]$row.Dda+[decimal]$row.DeltaWC+[decimal]$row.Other
        $owner = [decimal]$row.NI-$use+[decimal]$row.Borrow
        $bookLeft = $cash+[decimal]$row.Working+[decimal]$row.PPEIntangible+[decimal]$row.OtherNet
        $bookRight = [decimal]$row.Debt+[decimal]$row.Equity
        if ([math]::Abs($owner-[decimal]$row.Owner) -gt .0000001d -or
            [math]::Abs($bookLeft-$bookRight) -gt .0000001d) { throw "Cash or balance discrepancy $($line.ID)" }
        $equityPv += $owner/$discount
        $wholeOpPv += ([decimal]$row.Ebit-[math]::Max(0d,[decimal]$row.Ebit*$tax)-$use)/$discount
    }
    $investment = $g/$r*[decimal]$t.Nopat
    $terminalFcfe = [decimal]$t.TerminalNI-$investment+[decimal]$t.TerminalBorrow
    $raw = ($equityPv+$terminalFcfe/($r-$g)/$discount)/$shares
    $wholeOpPv += ([decimal]$t.Nopat-$investment)/($r-$g)/$discount
    if ([math]::Abs($investment-[decimal]$t.TerminalReinvest) -gt .0000001d -or
        [math]::Round($raw,2) -ne [decimal]$line.Raw -or
        [math]::Round([math]::Max(0d,$raw),2) -ne $value) { throw "Terminal discrepancy $($line.ID)" }
    # Include cases with revised schedules and a value already at the equity floor.
    $changes += [pscustomobject]@{Finding='F4';ID=$line.ID;ProbabilityBefore=$prob;ProbabilityAfter=$prob
        Before=[decimal]$line.Original;After=[decimal]$line.Wages}
    if ([decimal]$line.AddedCapital -gt 0d) {
        $changes += [pscustomobject]@{Finding='F5';ID=$line.ID;ProbabilityBefore=$prob;ProbabilityAfter=$prob
            Before=[decimal]$line.Wages;After=[decimal]$line.Capital}
    }
    $changes += [pscustomobject]@{Finding='F6';ID=$line.ID;ProbabilityBefore=$prob;ProbabilityAfter=$prob
        Before=[decimal]$line.Capital;After=$value}
    $checks += [pscustomobject]@{ID=$line.ID; TerminalReinvest=[math]::Round($investment,2)
        TerminalRoi=$r; Raw=[math]::Round($raw,2); WholeOpPV=[math]::Round($wholeOpPv,2)}
    $ratios += [pscustomobject]@{ID=$line.ID; P7Margin=[decimal]$cf[6].Margin; P10Margin=[decimal]$cf[9].Margin
        P10Revenue=[decimal]$cf[9].Sales; P5Revenue=[decimal]$cf[4].Sales
        P10Growth=[decimal]$cf[9].Sales/[decimal]$cf[8].Sales-1d}
}
if ([math]::Abs($sum-1d) -gt .000000001d) { throw 'Probability total' }
if ($changes.Count -eq 0) { throw 'Change log is empty.' }
foreach ($changeCase in ($v | Where-Object ID -ne 'F')) {
    $lastEdit = $changes | Where-Object ID -eq $changeCase.ID | Select-Object -Last 1
    if (-not $lastEdit -or $lastEdit.After -ne [decimal]$changeCase.Final) { throw 'Change log mismatch.' }
}
$changes | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-change-log.csv')
$ratios | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-size-and-fade.csv')
$checks | Format-Table -AutoSize
"Printed weighted totals exact before rounding: baseline $baseline, wages $wageStage, capital $capitalStage, final $corrected"
"Final rounded weighted fair value " + [math]::Round($corrected,2)
$changes | Sort-Object Finding,ID | Format-Table -AutoSize
