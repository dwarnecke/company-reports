# Format the exported model without modifying its calculations or inputs.
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$annual = Import-Csv -LiteralPath '02-model-annual.csv'
$values = Import-Csv -LiteralPath '02-model-values.csv'
$terminal = Import-Csv -LiteralPath '02-model-terminal.csv'
$sizes = Import-Csv -LiteralPath '02-model-size-check.csv'
$header = '| P | Segment sales | EBIT / NI | Capex / D&A / WC change / content | Net borrowing / OCF | Net op assets / debt / NCI / common |'
$separator = '|---:|---:|---:|---:|---:|---:|'
$schedule = @('# Tencent annual forecast tables', '', 'Segment sales are VAS / advertising / FinTech and Business Services / other. USD billions. December 19 year ends.', '')
foreach ($case in $values | Where-Object ID -ne 'H') {
    $schedule += @(('### {0}. {1}' -f $case.ID,$case.Name), '', $header, $separator)
    foreach ($row in $annual | Where-Object ID -eq $case.ID) {
        $schedule += '|{0}|{1:F1}/{2:F1}/{3:F1}/{4:F1}|{5:F1}/{6:F1}|{7:F1}/{8:F1}/{9:F1}/{10:F1}|{11:F1}/{12:F1}|{13:F1}/{14:F1}/{15:F1}/{16:F1}|' -f
            [int]$row.Period,[double]$row.VAS,[double]$row.Marketing,[double]$row.FintechBusiness,[double]$row.Others,
            [double]$row.EBIT,[double]$row.NetCommon,[double]$row.Capex,[double]$row.Da,[double]$row.WorkingInvestment,[double]$row.OtherInvestment,
            [double]$row.NetBorrowing,[double]$row.OwnerCashFlow,[double]$row.InvestedCapital,[double]$row.Debt,[double]$row.MinorityCapital,[double]$row.CommonCapital
    }
    $schedule += ''
}
$schedule | Set-Content -LiteralPath '02-model-compact-schedules.md' -Encoding UTF8
$summary = @('# Tencent valuation tables', '', '| ID | Terminal P | Revenue | EBIT | NOPAT | Common NI | Investment | Borrowing | Owner CF | PV explicit | PV terminal | Net excess | Common value |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $terminal) {
    $result = $values | Where-Object ID -eq $row.ID
    $summary += '|{0}|{1}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|{9:F2}|{10:F2}|{11:F2}|{12:F2}|' -f $row.ID,$row.Year,[double]$row.Revenue,[double]$row.EBIT,[double]$row.Nopat,[double]$row.CommonProfit,[double]$row.Investment,[double]$row.NetBorrowing,[double]$row.CashFlow,[double]$result.DollarsPvAnnual,[double]$row.PV,[double]$result.ExcessAssets,[double]$result.UnflooredEquity
}
$summary += @('', '| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Peak ratios |', '|---|---:|---:|---:|---:|')
foreach ($row in $values) {
    $summary += '|{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|' -f $row.ID,[double]$row.MinusBp,[double]$row.PlusBp,[double]$row.NoBorrow,[double]$row.PeakRatios
}
$summary += @('', '| ID | Name | Probability | Value per ADS |', '|---|---|---:|---:|')
foreach ($row in $values) {
    $summary += '|{0}|{1}|{2:P0}|{3:F2}|' -f $row.ID,$row.Name,[double]$row.Probability,[double]$row.Base
}
$summary += @('', '| ID | P5 | Research P5 | P10 | Research P10 | P2 EBIT % | Last EBIT % | Last growth | Last capex/rev | Last cash R&D/rev |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $sizes) {
    $summary += '|{0}|{1:F1}|{2}|{3:F1}|{4}|{5:P1}|{6:P1}|{7:P1}|{8:P1}|{9:P1}|' -f $row.ID,[double]$row.Period5,$row.Research5,[double]$row.Period10,$row.Research10,[double]$row.TroughMargin,[double]$row.LastMargin,[double]$row.LastGrowth,[double]$row.LastCapexRatio,[double]$row.LastRdRatio
}
$summary += @('', '| ID | Last explicit P | EBIT margin | Moat supporting a return premium | Return on new capital | Terminal NOPAT reinvestment |', '|---|---:|---:|---|---:|---:|')
foreach ($row in $terminal) {
    $size = $sizes | Where-Object ID -eq $row.ID
    $moat = if ($row.ID -in @('A','B','D','F','I')) { 'M1 and M2' } else { 'None large enough to carry a premium' }
    $summary += '|{0}|{1}|{2:P2}|{3}|{4:P2}|{5:P2}|' -f $row.ID,([int]$row.Year-1),[double]$size.LastMargin,$moat,[double]$row.Return,[double]$row.Reinvestment
}
$summary | Set-Content -LiteralPath '02-model-valuation.md' -Encoding UTF8
Write-Output $summary

$opening = Import-Csv -LiteralPath '02-model-opening.csv'
$recoveries = Import-Csv -LiteralPath '02-model-default.csv'
$aiGrowth = ($annual | Where-Object { $_.ID -eq 'B' -and $_.Period -eq '11' }).Growth
$reportedTaxes = @(
    @{Period='FY2024'; Pretax=241.485; Expense=45.018; Cash=46.184},
    @{Period='FY2025'; Pretax=277.249; Expense=47.448; Cash=44.699},
    @{Period='9M2026'; Pretax=217.850; Expense=35.342; Cash=$null}
)
'B period 11 growth {0:P2}; H unfloored PV per ADS {1:F2}' -f [double]$aiGrowth,([double]$recoveries.PvUnfloored/[double]$opening.ADS)
foreach ($tax in $reportedTaxes) {
    $cashRate = if ($null -ne $tax.Cash) { '{0:P1}' -f ($tax.Cash/$tax.Pretax) } else { 'unavailable' }
    '{0} effective tax {1:P1}, cash tax {2}' -f $tax.Period,($tax.Expense/$tax.Pretax),$cashRate
}
