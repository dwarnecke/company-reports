$ErrorActionPreference = 'Stop'

# USD millions. Period order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
# CoreWeave FY2025 Form 10-K, statements of operations and cash flows, Note 1.
# CoreWeave Q3 2026 Form 10-Q, statements of operations and cash flows, Note 1.
$reported = [ordered]@{
    Revenue = 5131, 1915, 229, 8314, 3559
    OperatingIncome = -46, 324, -14, 14, 44
    NetIncome = -1167, -863, -594, -2075, -715
    DepreciationAndAmortization = 2454, 863, 103, 4429, 1633
    CashCapex = 10309, 8702, 2943, 23558, 6249
    CashFlowStockCompensation = 630, 31, 15, 478, 473
    AccountsReceivableCashFlow = -2749, -280, -162, -1134, -1253
    PrepaidsAndOtherAssetsCashFlow = -784, -514, -139, -1053, -516
    PayablesAndAccrualsCashFlow = 253, 511, 27, 613, 333
    DeferredRevenueCashFlow = 4174, 2049, 1986, 3492, 1402
    CashAcquisitionsNet = 108, 0, 0, 0, 56
    ExpensedResearchAndDevelopment = 352, 56, 21, 375, 243
    OperatingCashFlow = 3058, 2749, 1833, 5638, 1499
    CashInterestNetOfCapitalizedAmounts = 869, 184, 0, 1339, 557
    NetInterestExpense = 1229, 361, 28, 2022, 841
    CapexAdditionsLiabilitiesSupplemental = 11151, 893, 482, 11833, 4837
}
$quarterRevenue = [decimal]3661
$quarterOperatingIncome = [decimal]207
$quarterNetInterest = [decimal]846
$quarterEndingActiveMegawattsFloor = [decimal]1700
$priorYearPPE = [decimal]11915
$latestYearPPE = [decimal]30557
$september2026PPE = [decimal]56778
$costOfRevenueQuarter = [decimal]1183
$nodeH100OnDemand = [decimal]64.56
$nodeH100Spot = [decimal]22.24
$nodeGPUCount = [decimal]8
$fy2023RepurchaseCash = [decimal]32
$fy2023RepurchasedSharesRounded = [decimal]4

function Get-TrailingTwelveMonths([decimal[]]$PeriodValues) {
    return ($PeriodValues[0] + $PeriodValues[3] - $PeriodValues[4])
}

if ((Get-TrailingTwelveMonths @(100, 80, 50, 90, 70)) -ne [decimal]120) {
    throw 'Trailing-twelve-month calculation check failed.'
}

$reported['WorkingCapitalInvestmentBeforeDeferredRevenue'] = foreach ($index in 0..4) {
    -([decimal]$reported.AccountsReceivableCashFlow[$index] +
      [decimal]$reported.PrepaidsAndOtherAssetsCashFlow[$index] +
      [decimal]$reported.PayablesAndAccrualsCashFlow[$index])
}
$reported['WorkingCapitalInvestmentIncludingDeferredRevenue'] = foreach ($index in 0..4) {
    [decimal]$reported.WorkingCapitalInvestmentBeforeDeferredRevenue[$index] -
    [decimal]$reported.DeferredRevenueCashFlow[$index]
}
$reported['CashFlowAfterCashCapex'] = foreach ($index in 0..4) {
    [decimal]$reported.OperatingCashFlow[$index] - [decimal]$reported.CashCapex[$index]
}

$results = foreach ($line in $reported.GetEnumerator()) {
    [pscustomobject]@{
        Line = $line.Key
        TTM = Get-TrailingTwelveMonths $line.Value
        FY2025 = $line.Value[0]
        FY2024 = $line.Value[1]
        FY2023 = $line.Value[2]
        NineMonths2026 = $line.Value[3]
        NineMonths2025 = $line.Value[4]
    }
}
$results | Format-Table -AutoSize

$trailingRevenue = Get-TrailingTwelveMonths $reported.Revenue
$trailingEBIT = Get-TrailingTwelveMonths $reported.OperatingIncome
$trailingDA = Get-TrailingTwelveMonths $reported.DepreciationAndAmortization
$trailingInterest = Get-TrailingTwelveMonths $reported.NetInterestExpense
"Revenue growth FY2024, FY2025 and 9M2026 YoY: {0:P1}, {1:P1}, {2:P1}" -f (
    [decimal]1915 / 229 - 1), ([decimal]5131 / 1915 - 1), ([decimal]8314 / 3559 - 1)
"TTM EBIT margin: {0:P2}" -f ($trailingEBIT / $trailingRevenue)
"EBIT/net interest coverage, TTM and Q3: {0:F3}x, {1:F3}x" -f (
    $trailingEBIT / $trailingInterest), ($quarterOperatingIncome / $quarterNetInterest)
"EBIT plus cash-flow D&A / net interest, TTM: {0:F3}x" -f (($trailingEBIT + $trailingDA) / $trailingInterest)
"Q3 annualized revenue per ending active MW disclosed floor, upper bound in USD millions: {0:F2}" -f (
    $quarterRevenue * 4 / $quarterEndingActiveMegawattsFloor)
"FY2025 EBIT / average net PP&E, before lease assets and working capital: {0:P2}" -f (
    [decimal]$reported.OperatingIncome[0] / (($priorYearPPE + $latestYearPPE) / 2))
"TTM revenue / ending net PP&E: {0:F3}x" -f ($trailingRevenue / $september2026PPE)
"Q3 cost of revenue / revenue: {0:P1}" -f ($costOfRevenueQuarter / $quarterRevenue)
"CoreWeave H100 per GPU-hour on demand and spot: {0:F2}, {1:F2}" -f (
    $nodeH100OnDemand / $nodeGPUCount), ($nodeH100Spot / $nodeGPUCount)
"FY2023 approximate repurchase price per share: {0:F2}" -f ($fy2023RepurchaseCash / $fy2023RepurchasedSharesRounded)
