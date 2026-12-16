$ErrorActionPreference = 'Stop'

# Published fiscal year estimates in USD millions. These do not enter the DCF.
$annual = @{
    SP=@(@{Sales=1700d; NI=190.7d},@{Sales=1400d; NI=102.5d},@{Sales=1600d; NI=197.9d})
    Tenet=@(@{Sales=1800d; NI=137.3d},@{Sales=1700d; NI=204.0d},@{Sales=1800d; NI=305.0d})
}
$fiscalDays = @(365d,365d,366d)
$shares = 106.285321d
$values = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv'))
$rows = @{}
foreach ($item in $values) {
    if ($item.ID -eq 'E') { continue }
    $rows[$item.ID] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$($item.ID).csv"))
}
$report = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$gapReport = @('| Period | Net income gap | Basis | Scale | Margin |','|---|---:|---|---:|---|')
for ($i=0; $i -le 1; $i++) {
    $weightedSales=0d; $weightedNI=0d
    foreach ($v in $values) {
        $key = $v.ID
        if ($key -eq 'E') { $key = 'C' }
        $weightedSales += [decimal]$v.P*[decimal]$rows[$key][$i].Revenue
        $weightedNI += [decimal]$v.P*[decimal]$rows[$key][$i].BookNI
    }
    $aSales = [decimal]$rows.A[$i].Revenue
    $aNI = [decimal]$rows.A[$i].BookNI
    foreach ($name in 'SP','Tenet') {
        $one,$two = $annual[$name][$i],$annual[$name][$i+1]
        $allDays = $fiscalDays[$i+1]
        $sales = 16d/$fiscalDays[$i]*$one.Sales + ($allDays-16d)/$allDays*$two.Sales
        $earnings = 16d/$fiscalDays[$i]*$one.NI + ($allDays-16d)/$allDays*$two.NI
        $report += '| P{0} | {1} estimates, rebased | {2:F1} | {3:F1} | {4:F2} |' -f ($i+1),$name,$sales,$earnings,($earnings/$shares)
        $gap = $earnings-$aNI
        $scale = ($sales-$aSales)*$aNI/$aSales
        $displayResidual = [decimal]::Round($gap,1)-[decimal]::Round($scale,1)
        $gapReport += '| P{0} {1} less A | {2:F1} | Not computable | {3:F1} | Not computable separately. Joint basis and margin {4:F1} |' -f ($i+1),$name,$gap,$scale,$displayResidual
    }
    $report += '| P{0} | Weighted model | {1:F1} | {2:F1} | {3:F2} |' -f ($i+1),$weightedSales,$weightedNI,($weightedNI/$shares)
    $report += '| P{0} | A, most likely | {1:F1} | {2:F1} | {3:F2} |' -f ($i+1),$aSales,$aNI,($aNI/$shares)
}
$report += ''
$report += $gapReport
$report += @('','| ID | P5 physical | P10 physical | P10 revenue | P10 EBIT margin | PV forecast | PV terminal | Terminal NOPAT | Terminal reinv. | Terminal common NI | Terminal FCFE | Raw value |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($v in $values | Where-Object { $_.ID -ne 'E' }) {
    $p5,$p10 = $rows[$v.ID][4],$rows[$v.ID][9]
    $report += '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:P2} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F2} |' -f $v.ID,([decimal]$p5.Physical),([decimal]$p10.Physical),([decimal]$p10.Revenue),([decimal]$p10.Margin),([decimal]$v.PV),([decimal]$v.TerminalPV),([decimal]$v.TerminalNOPAT),([decimal]$v.TerminalReinvestment),([decimal]$v.TerminalNI),([decimal]$v.TerminalFCFE),([decimal]$v.Raw)
}
foreach ($v in $values | Where-Object { $_.ID -ne 'E' }) {
    $report += @('',"### $($v.ID)",'', '| P | Up/Mid | Power | CCUS | EBIT % | Book NI | Cash NI | DD&A | Capex | WC change | Other net | Borrow | FCFE | A / L / E |', '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($line in $rows[$v.ID]) {
        $report += '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:P1} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0}/{14:F0}/{15:F0} |' -f $line.P,([decimal]$line.Up),([decimal]$line.Power),([decimal]$line.Carbon),([decimal]$line.Margin),([decimal]$line.BookNI),([decimal]$line.CashNI),([decimal]$line.DDA),([decimal]$line.Capex),([decimal]$line.ChangeWC),([decimal]$line.OtherNet),([decimal]$line.Borrow),([decimal]$line.FCFE),([decimal]$line.Assets),([decimal]$line.Liabilities),([decimal]$line.Equity)
    }
}
$report += @('','| ID | -100bp | +100bp | No new borrow | Pre-fade ratios |','|---|---:|---:|---:|---:|')
foreach ($v in $values) {
    $report += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $v.ID,([decimal]$v.Minus),([decimal]$v.Plus),([decimal]$v.NoBorrow),([decimal]$v.HoldFade)
}
$report += @('','| Finding | ID | Probability before to after | Value before to after |','|---|---|---|---|')
foreach ($item in Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv')) {
    $report += '| {0} | {1} | {2:F2} -> {3:F2} | ${4:F2} -> ${5:F2} |' -f $item.Finding,$item.ID,([decimal]$item.PBefore),([decimal]$item.PAfter),([decimal]$item.Before),([decimal]$item.After)
}
$report += @('','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$records = foreach ($v in $values) {
    $report += '| {0} | {1} | {2:F2} | ${3:F2} |' -f $v.ID,$v.Name,([decimal]$v.P),([decimal]$v.Value)
    $fields = '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $v.Name,([decimal]$v.P),([decimal]$v.Value)
    '  {' + $fields + '}'
}
$newLine = [Environment]::NewLine
$json = '[' + $newLine + ($records -join (','+$newLine)) + $newLine + ']'
$restored = ConvertFrom-Json -InputObject $json
if ($restored.Count -ne $values.Count) { throw 'Wrong number of JSON outcomes.' }
$p=0d; $w=0d
for ($i=0; $i -lt $restored.Count; $i++) {
    $entry=$restored[$i]; $line=$values[$i]
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON shape incorrect.' }
    if ($entry.name -cne $line.Name -or [decimal]$entry.probability -ne [decimal]$line.P -or [decimal]$entry.fair_value -ne [decimal]::Round([decimal]$line.Value,2)) { throw "Table JSON mismatch, $($line.ID)." }
    $p += [decimal]$entry.probability
    $w += [decimal]$entry.probability*[decimal]$entry.fair_value
}
if ([math]::Abs($p-1d) -gt 0.000000001d) { throw 'JSON probabilities do not sum to one.' }
$report += ('Weighted value from printed rows {0:F4}, reported {0:F2}' -f $w)
$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding utf8
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding ascii
$report
$json
