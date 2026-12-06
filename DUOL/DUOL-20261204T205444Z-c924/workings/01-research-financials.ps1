$ErrorActionPreference = 'Stop'

# Source units are USD thousands. Order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$inputs = [ordered]@{
    Revenue = @(1037589, 748024, 531109, 899428, 754721)
    EBIT = @(135570, 62595, -13259, 102668, 92116)
    NetIncome = @(414065, 88574, 16067, 103783, 372111)
    GrossProfit = @(749457, 544379, 389004, 654968, 543588)
    ResearchAndDevelopment = @(306323, 235298, 194352, 282917, 226767)
    DA = @(14391, 10854, 7095, 12718, 10583)
    SBC = @(137437, 110477, 95221, 120334, 101175)
    CapexPPE = @(18096, 12116, 3191, 18001, 7369)
    SoftwareAndIntangiblePurchases = @(9303, 9024, 10493, 8718, 6484)
    Acquisitions = @(33100, 6595, 0, 5006, 33100)
    AcquisitionEarnOut = @(500, 0, 0, 0, 500)
    OperatingCashFlow = @(387823, 285513, 153614, 328475, 280545)
    DeferredRevenueChange = @(123321, 123692, 91642, 17362, 68844)
    ReceivablesChange = @(-33904, -39917, -42247, 20771, 4434)
    DeferredCostChange = @(-22501, -26231, -18890, -3525, -14408)
    PrepaidChange = @(-15791, -7570, -48, 449, -11734)
    PayablesChange = @(1617, 3934, 1261, 5653, -2813)
    AccrualChange = @(255, 16850, 3444, 21330, -5190)
    OtherNoncurrentChange = @(-4031, 5163, -264, 4722, -1513)
    Subscription = @(873442, 607531, 404684, 778928, 631156)
    Advertising = @(79725, 54907, 49858, 62486, 59504)
    Test = @(42006, 45640, 41212, 31280, 31723)
    IAP = @(40479, 38653, 34673, 23328, 30928)
    OtherRevenue = @(1937, 1293, 682, 3406, 1410)
}
$workingCapitalComponents = @('DeferredRevenueChange','ReceivablesChange','DeferredCostChange','PrepaidChange','PayablesChange','AccrualChange')
$liquidity = @([decimal]1239607, [decimal]134294, [decimal]110120)
$classA = [decimal]40.779003
$classB = [decimal]6.399257
$ordinaryRSUs = [decimal]2.638
$optionIncrement = [decimal]0.413
$contingentFounderAwards = [decimal]0.6
$basic2025 = [decimal]46.628
$repurchaseConsideration = [decimal]76.704
$repurchaseCash = [decimal]76.455
$octoberRepurchases = [decimal]781439
$octoberRepurchaseConsideration = [decimal]82000000
$fyPaid = @([decimal]12.2,[decimal]9.5,[decimal]6.6)
$qPaid = @([decimal]13.1,[decimal]12.7)
$qMAU = [decimal]153.1
$qDAU = [decimal]64.9
$qRevenue = [decimal]309.007
$qSubRevenue = [decimal]269.985
$qCost = [decimal]83.875
$testListPrice = [decimal]70

# Check decimal arithmetic and the TTM bridge on small known inputs.
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or
    (([decimal]100 + [decimal]75 - [decimal]50) / [decimal]1000) -ne [decimal]0.125) {
    throw 'Decimal arithmetic check failed.'
}

$series = [ordered]@{}
foreach ($key in $inputs.Keys) {
    $series[$key] = @($inputs[$key] | ForEach-Object { [decimal]$_ })
}
$series['WorkingCapitalInvestment'] = @(0..4 | ForEach-Object {
    $column = $_
    $investment = [decimal]0
    foreach ($component in $workingCapitalComponents) {
        $investment -= $series[$component][$column]
    }
    $investment
})
$series['TotalCapex'] = @(0..4 | ForEach-Object {
    $series.CapexPPE[$_] + $series.SoftwareAndIntangiblePurchases[$_]
})
$series['CashFlowAfterCapexAndSBC'] = @(0..4 | ForEach-Object {
    $series.OperatingCashFlow[$_] - $series.TotalCapex[$_] - $series.SBC[$_]
})
$rows = foreach ($key in $series.Keys) {
    $values = $series[$key]
    [pscustomobject]@{
        Line = $key
        TTM = ($values[0] + $values[3] - $values[4]) / [decimal]1000
        FY2025 = $values[0] / [decimal]1000
        FY2024 = $values[1] / [decimal]1000
        FY2023 = $values[2] / [decimal]1000
        NineMonths2026 = $values[3] / [decimal]1000
        NineMonths2025 = $values[4] / [decimal]1000
    }
}
$rows | Format-Table -AutoSize
$basic = $classA + $classB
[pscustomobject]@{
    LiquidAssetsUSDm = ($liquidity[0] + $liquidity[1] + $liquidity[2]) / [decimal]1000
    BasicSharesM = $basic
    EstimatedDilutedSharesM = $basic + $ordinaryRSUs + $optionIncrement + $contingentFounderAwards
    EstimatedDilutedExcludingContingentSharesM = $basic + $ordinaryRSUs + $optionIncrement
    NetBasicShareGrowthPct = ($basic / $basic2025 - [decimal]1) * [decimal]100
    NineMonthBuybacksUSDm = $repurchaseCash
    NineMonthBuybackConsiderationUSDm = $repurchaseConsideration
    ThroughOct30AverageRepurchaseUSD = $octoberRepurchaseConsideration / $octoberRepurchases
    IncrementalEBITMarginPct = ($series.EBIT[0] - $series.EBIT[2]) /
        ($series.Revenue[0] - $series.Revenue[2]) * [decimal]100
    FY2025AnnualSubscriptionRevenuePerAveragePayer = $series.Subscription[0] /
        [decimal]1000 / (($fyPaid[0] + $fyPaid[1]) / [decimal]2)
    FY2024AnnualSubscriptionRevenuePerAveragePayer = $series.Subscription[1] /
        [decimal]1000 / (($fyPaid[1] + $fyPaid[2]) / [decimal]2)
    Q3AnnualizedSubscriptionRevenuePerAveragePayer = $qSubRevenue * [decimal]4 /
        (($qPaid[0] + $qPaid[1]) / [decimal]2)
    Q3RevenuePerMAU = $qRevenue / $qMAU
    Q3CostOfRevenuePerMAU = $qCost / $qMAU
    Q3GrossProfitPerMAU = ($qRevenue - $qCost) / $qMAU
    Q3DailyShareOfMonthlyPct = $qDAU / $qMAU * [decimal]100
    Q3EndingPaidShareOfMonthlyPct = $qPaid[0] / $qMAU * [decimal]100
    FY2025TestListPriceEquivalentCount = $series.Test[0] * [decimal]1000 / $testListPrice
} | Format-List
