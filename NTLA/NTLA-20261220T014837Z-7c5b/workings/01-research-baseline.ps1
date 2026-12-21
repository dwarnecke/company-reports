$ErrorActionPreference = 'Stop'

# Form 10-K 2025, F-4 to F-6, and Form 10-Q September 2026, pp. 3-6 and Notes 9-11.
# Positive capex is cash spent. Cash-flow working capital inputs retain the filed signs.
# All financial inputs are USD millions, except share counts and ratios.
$periods = [ordered]@{
    'FY2025' = @{ Revenue=67.671; EBIT=-440.990; Net=-412.694; DandA=9.767; Capex=1.129; SBC=80.219; RnD=388.861; Gna=119.800; CFO=-394.736; AR=-0.951; Prepaid=-26.352; AP=5.987; Accrued=-5.271; Deferred=-28.111; InvestmentLoss=0.899; LeaseImpairment=6.156 }
    'FY2024' = @{ Revenue=57.877; EBIT=-534.263; Net=-519.021; DandA=10.285; Capex=5.778; SBC=154.273; RnD=466.311; Gna=125.829; CFO=-348.880; AR=27.939; Prepaid=5.184; AP=6.800; Accrued=-10.383; Deferred=-22.076; InvestmentLoss=32.565; LeaseImpairment=0 }
    'FY2023' = @{ Revenue=36.275; EBIT=-515.291; Net=-481.192; DandA=8.976; Capex=13.985; SBC=134.050; RnD=435.069; Gna=116.497; CFO=-394.086; AR=-32.688; Prepaid=-27.168; AP=2.522; Accrued=6.024; Deferred=-2.778; InvestmentLoss=0; LeaseImpairment=0 }
    '9M2026' = @{ Revenue=29.870; EBIT=-335.617; Net=-330.350; DandA=6.207; Capex=2.776; SBC=45.950; RnD=246.678; Gna=118.809; CFO=-285.889; AR=1.969; Prepaid=-11.188; AP=-9.167; Accrued=-3.093; Deferred=-7.290; InvestmentLoss=10.961; LeaseImpairment=0 }
    '9M2025' = @{ Revenue=44.654; EBIT=-342.280; Net=-316.908; DandA=7.387; Capex=1.003; SBC=63.480; RnD=300.209; Gna=86.725; CFO=-325.451; AR=-2.533; Prepaid=-17.662; AP=-0.972; Accrued=-14.298; Deferred=-14.131; InvestmentLoss=-2.653; LeaseImpairment=2.521 }
}
$bookEquity = @(1235.584,1050.169,871.956,671.394)
$priorCommon = @(92997158,102029594,116317060)
$septemberCommon = 140253812
$octoberCommon = 140358512
$septemberRsus = 6298156
$septemberOptions = 5700490
$recentRsus = @(44450,199822,12900,29250)
$recentOptions = 275061
$cash = 156.098
$marketableCurrent = 318.012
$marketableLonger = 140.697
$principal = 75.000
$exitFee = 3.563
$minimumCash = 50.000
$interestFloor = 0.0300
$interestSpread = 0.0615
$reportedInterest = 0.611
$yenPerDollar = (161.13 + 161.15) / 2
$takhzyroYenMillions = @(113298,115552)

$ttm = @{}
foreach ($line in $periods['FY2025'].Keys) {
    $ttm[$line] = $periods['FY2025'][$line] + $periods['9M2026'][$line] - $periods['9M2025'][$line]
}
$periods['TTM'] = $ttm
$workingCapitalKeys = @('AR','Prepaid','AP','Accrued','Deferred')
foreach ($period in @('TTM','FY2025','FY2024','FY2023','9M2026','9M2025')) {
    $data = $periods[$period]
    $workingCapital = -($workingCapitalKeys | ForEach-Object { $data[$_] } | Measure-Object -Sum).Sum
    $data['WorkingCapital'] = $workingCapital
    $data['CashBurn'] = -$data.CFO + $data.Capex
    $data['OpMarginPct'] = $data.EBIT / $data.Revenue * 100
}
$displayLines = @('Revenue','EBIT','Net','DandA','Capex','WorkingCapital','SBC','RnD','Gna','CFO','CashBurn','InvestmentLoss','LeaseImpairment','OpMarginPct')
'Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025'
foreach ($line in $displayLines) {
    $values = foreach ($period in @('TTM','FY2025','FY2024','FY2023','9M2026','9M2025')) { '{0:F3}' -f $periods[$period][$line] }
    '{0} | {1}' -f $line, ($values -join ' | ')
}

$availableCash = $cash + $marketableCurrent + $marketableLonger
$recentRsuTotal = ($recentRsus | Measure-Object -Sum).Sum
$noOverlapCount = $septemberCommon + $septemberRsus + $recentRsuTotal
$noVestingCount = $octoberCommon + $septemberRsus + $recentRsuTotal
$totalOptions = $septemberOptions + $recentOptions
$minimumContractualInterest = $principal * ($interestFloor + $interestSpread)
'September liquidity (USDm): {0:F3}. Net of principal and contractual exit fee: {1:F3}.' -f $availableCash, ($availableCash - $principal - $exitFee)
'Months at TTM cash burn before $50m floor (from September 30): {0:F2}.' -f (($availableCash - $minimumCash) / $ttm.CashBurn * 12)
'Interest floor (USDm/year): {0:F4}. TTM EBIT / partial-period booked debt interest: {1:F1}x.' -f $minimumContractualInterest, ($ttm.EBIT / $reportedInterest)
'Common and RSUs, reported-award bridge: {0:N0} to {1:N0}. Options: {2:N0}. Gross all-award range: {3:N0} to {4:N0}.' -f $noOverlapCount, $noVestingCount, $totalOptions, ($noOverlapCount + $totalOptions), ($noVestingCount + $totalOptions)
'Increase Oct 2026 versus FY2025 common: {0:P2}. Increase versus FY2023 common: {1:P2}.' -f ($octoberCommon / $priorCommon[2] - 1), ($octoberCommon / $priorCommon[0] - 1)
for ($i=0; $i -lt 3; $i++) {
    $year = 2023 + $i
    $averageEquity = ($bookEquity[$i] + $bookEquity[$i + 1]) / 2
    'FY{0} book ROE: {1:P2}.' -f $year, ($periods["FY$year"].Net / $averageEquity)
}
'FY2023-FY2025 collaboration revenue CAGR: {0:P2}. TTM versus FY2025: {1:P2}. 9M YoY: {2:P2}.' -f ([math]::Pow($periods['FY2025'].Revenue / $periods['FY2023'].Revenue, 0.5) - 1), ($ttm.Revenue / $periods['FY2025'].Revenue - 1), ($periods['9M2026'].Revenue / $periods['9M2025'].Revenue - 1)
'BOJ USD/JPY FX: {0:F2}. Takeda H1 Takhzyro USDm (prior, current): {1:F1}, {2:F1}.' -f $yenPerDollar, ($takhzyroYenMillions[0] / $yenPerDollar), ($takhzyroYenMillions[1] / $yenPerDollar)
