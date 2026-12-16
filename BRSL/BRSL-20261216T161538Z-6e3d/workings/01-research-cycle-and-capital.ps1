$ErrorActionPreference = 'Stop'

# Inputs are USD millions except industry sales in USD billions.
$usPeakSales = [decimal]'102.3398'
$usTroughSales = [decimal]'96.1654'
$usLatestSales = [decimal]'98.7808'
$wlaPeakWagers = [decimal]'303.2'
$wlaTroughWagers = [decimal]'284.3'
$wlaPeakGgr = [decimal]'105.1'
$wlaTroughGgr = [decimal]'93.9'
$pastLotteryRevenue = @(2293, 2164, 2812)
$pastLotteryEbit = @(697, 642, 1088)
$recentRevenue = @(2529, 2512, 2511, 2446)
$recentEbit = @(752, 691, 634, 534)
$yearEndDebt = [decimal]4178
$yearEndEquity = [decimal]1590
$yearEndCash = [decimal]1446
$yearEndLottoPayable = [decimal]1680
$interimDebt = [decimal]4385
$interimEquity = [decimal]1942
$interimCash = [decimal]538
$italy2022 = [decimal]'-.085'
$italy2023 = [decimal]'.066'
$italy2024 = [decimal]'.041'
$lottery2021 = [decimal]2812
$lottery2022 = [decimal]2593
$lotteryEbit2021 = [decimal]1088
$lotteryEbit2022 = [decimal]909

'US peak to trough and peak to FY26: {0:P1} / {1:P1}' -f ($usTroughSales / $usPeakSales - 1), ($usLatestSales / $usPeakSales - 1)
'WLA same-respondent wagers and GGR fall: {0:P1} / {1:P1}' -f ($wlaTroughWagers / $wlaPeakWagers - 1), ($wlaTroughGgr / $wlaPeakGgr - 1)
$pastSum = [decimal]0
for ($i = 0; $i -lt $pastLotteryRevenue.Count; $i++) {
    $margin = [decimal]$pastLotteryEbit[$i] / $pastLotteryRevenue[$i]
    $pastSum += $margin
    'Legacy annual margin index {0}: {1:P1}' -f $i, $margin
}
'Legacy 2019-21 average margin: {0:P1}' -f ($pastSum / 3)
$recentSum = [decimal]0
for ($i = 0; $i -lt $recentRevenue.Count; $i++) {
    $margin = [decimal]$recentEbit[$i] / $recentRevenue[$i]
    if ($i -lt 3) { $recentSum += $margin }
    'Current-perimeter annual margin index {0}: {1:P1}' -f $i, $margin
}
'Current 2023-25 average margin: {0:P1}' -f ($recentSum / 3)
'Italy 2022 trough, 2023 and 2024 as share of 2021: {0:P1} / {1:P1} / {2:P1}' -f (1 + $italy2022), ((1 + $italy2022) * (1 + $italy2023)), ((1 + $italy2022) * (1 + $italy2023) * (1 + $italy2024))
'Legacy 2021-22 average margin: {0:P1}' -f (($lotteryEbit2021 / $lottery2021 + $lotteryEbit2022 / $lottery2022) / 2)
$yearEndCapital = $yearEndDebt + $yearEndEquity - $yearEndCash + $yearEndLottoPayable
$interimCapital = $interimDebt + $interimEquity - $interimCash
'Year-end/quarter-end invested capital, including goodwill: {0:N0} / {1:N0}' -f $yearEndCapital, $interimCapital
'Pretax LTM EBIT / average capital proxy: {0:P1}' -f ([decimal]$recentEbit[3] / (($yearEndCapital + $interimCapital) / 2))
