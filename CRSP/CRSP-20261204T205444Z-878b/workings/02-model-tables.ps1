$ErrorActionPreference = 'Stop'
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$drivers = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-drivers.csv')

function Format-Numbers($Values, [string]$Form='F1') {
    return (($Values | ForEach-Object { ([decimal]$_).ToString($Form, [Globalization.CultureInfo]::InvariantCulture) }) -join '/')
}
function Write-Row($row) {
    $blood = (Format-Numbers $row.BloodCourses 'F0') + '@' + (Format-Numbers $row.BloodPrice '0.####')
    $new = '—'
    if ([decimal]$row.NewUnits -gt 0d) { $new = (Format-Numbers $row.NewUnits 'F0') + '@' + (Format-Numbers $row.NewPrice '0.####') }
    $program = Format-Numbers @(([decimal]$row.BloodVariable+[decimal]$row.BloodFixed+[decimal]$row.BloodRD),([decimal]$row.NewVariable+[decimal]$row.NewFixed+[decimal]$row.NewTrial))
    $corporate = Format-Numbers @($row.CoreRD,$row.CashGandA,$row.SBC)
    $ebit = (Format-Numbers $row.EBIT) + ' (' + (Format-Numbers $row.Margin 'P1') + ')'
    $it = Format-Numbers @($row.Interest,$row.Tax)
    $ni = Format-Numbers @($row.NormalNI,$row.NI)
    $invest = Format-Numbers @($row.DA,$row.Capex,$row.DWC,$row.Other)
    $flow = Format-Numbers @($row.NetBorrow,$row.OwnerCash)
    $bs = Format-Numbers @($row.OpAssets,$row.OpLiabs,$row.Debt,$row.OpEquity)
    '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} |' -f $row.Period,$blood,$new,(Format-Numbers $row.Rev),$program,$corporate,$ebit,$it,$ni,$invest,$flow,$bs
}
function Write-Header {
    '| P | Blood @ net | New @ net | Sales | Program B/N | R&D/G&A/SBC | EBIT (margin) | Int/Tax | Norm/all NI | D&A/Cx/WC/Other | Net borrowing/OCF | Assets/Liab/Debt/Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
}
$weighted=0d
foreach ($v in $values) { $weighted += [decimal]$v.P * [decimal]$v.Value }
'Weighted {0:F4}' -f $weighted
'## Outcome bridge'
'| ID | Value | Raw | Explicit PV | Ongoing TV PV | Tail deductions PV | NOPAT11 | Invest11 | NI11 | OCF11 | Margin | Growth10 |'
foreach ($v in $values) {
    $fields = Format-Numbers @($v.Value,$v.Raw,$v.Explicit,$v.TerminalPV,$v.DeferredTailPV,$v.TerminalNopat,$v.TerminalInvestment,$v.TerminalNI,$v.TerminalCash) 'F2'
    '| {0} | {1} | {2} | {3} |' -f $v.Id,($fields -replace '/',' | '),(Format-Numbers $v.LastMargin 'P2'),(Format-Numbers $v.FinalGrowth 'P2')
}
'## All going concerns, P1'
Write-Header
Write-Row ($schedule | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' })
foreach ($v in $values) {
    if ($v.Id -eq 'F') { continue }
    '## {0} {1}' -f $v.Id,$v.Name
    Write-Header
    foreach ($row in $schedule | Where-Object { $_.ID -eq $v.Id -and $_.Period -ne '1' }) { Write-Row $row }
}
'## Sensitivities'
foreach ($s in $sensitivities) {
    '| {0} | {1} |' -f $s.ID,((Format-Numbers @($s.RateMinus,$s.RatePlus,$s.NoNew,$s.Held) 'F2') -replace '/', ' | ')
}
'## Screen'
foreach ($row in $drivers) {
    '| {0} | {1} |' -f $row.Key,((Format-Numbers @($row.LowValue,$row.HighValue,$row.Span) 'F2') -replace '/', ' | ')
}
