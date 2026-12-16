$ErrorActionPreference='Stop'
$rows=Import-Csv "$PSScriptRoot/02-model-periods.csv"
$values=Import-Csv "$PSScriptRoot/02-model-valuation.csv"
$sens=Import-Csv "$PSScriptRoot/02-model-sensitivities.csv"
$screen=Import-Csv "$PSScriptRoot/02-model-evidence-screen.csv"
$display=foreach ($group in ($rows | Group-Object ID)) {
    "### $($group.Name)"
    ''
    '| P | Power / Grid / Wind | Sales | EBIT / margin | Common NI | D&A / capex | WC / other | New debt | Owner CF | Closing advances / debt / op. equity |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in $group.Group) {
        '| {0} | {1:N1} / {2:N1} / {3:N1} | {4:N2} | {5:N2} / {6:P1} | {7:N2} | {8:N2} / {9:N2} | {10:N2} / {11:N2} | {12:N2} | {13:N2} | {14:N1} / {15:N1} / {16:N1} |' -f $row.Period,[decimal]$row.Power,[decimal]$row.Grid,[decimal]$row.Wind,[decimal]$row.Revenue,[decimal]$row.EBIT,[decimal]$row.Margin,[decimal]$row.CommonNI,[decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WCI,[decimal]$row.OtherInvestment,[decimal]$row.DebtChange,[decimal]$row.OCF,[decimal]$row.Advance,[decimal]$row.Debt,[decimal]$row.OpEquity
    }
    ''
}
$display | Set-Content "$PSScriptRoot/02-model-schedules.md" -Encoding UTF8
foreach ($item in $values) {
    if ($item.ID -eq 'G') { continue }
    '{0}: Value {1:N2} / raw {2:N2}; explicit PV {3:N2}; terminal PV {4:N2}; TV {5:N2}; t11 sales {6:N2}; NOPAT {7:N2}; NI {8:N2}; net invest {9:N2}; OCF {10:N2}; reinvest {11:P2}' -f $item.ID,[decimal]$item.Value,[decimal]$item.Raw,[decimal]$item.PV,[decimal]$item.TerminalPV,[decimal]$item.TerminalValue,[decimal]$item.TerminalRev,[decimal]$item.NOPAT,[decimal]$item.TerminalNI,[decimal]$item.TerminalNetInvestment,[decimal]$item.TerminalOCF,[decimal]$item.ReinvestRate
}
$sens | ForEach-Object { '{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $_.ID,[decimal]$_.Minus100,[decimal]$_.Plus100,[decimal]$_.NoNewBorrowing,[decimal]$_.HoldRatios }
$screen | ForEach-Object { '{0} | {1:N2} | {2:N2} | {3:N2}' -f $_.Key,[decimal]$_.LowValue,[decimal]$_.HighValue,[decimal]$_.Span }
$maxBalance=[decimal]0
$peakLeverage=[decimal]0
foreach ($row in $rows) {
    $delta=[math]::Abs([decimal]$row.Balance)
    if ($delta -gt $maxBalance) { $maxBalance=$delta }
    $ratio=([decimal]$row.Debt-[decimal]$row.OpCash)/([decimal]$row.EBIT+[decimal]$row.DA)
    if ($ratio -gt $peakLeverage) { $peakLeverage=$ratio }
}
'Max balance residual {0}; largest modeled net debt / EBITDA {1:N2}' -f $maxBalance,$peakLeverage
