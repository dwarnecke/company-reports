$ErrorActionPreference = 'Stop'

# Inputs are USD thousands. Annual columns are from Duolingo FY2025 Form 10-K,
# pp. 84, 86-87, 100 and Note 9. Interim columns are from Q3 2026 Form 10-Q,
# pp. 7, 10-11, 17, 24, 27 and Q3 2025 Form 10-Q, Note 11 (tax release).
$periodNames = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
# Software below is as capitalized in the notes and overlaps the cash line.
# Interim note amounts are disclosed to USD 0.1 million.
$inputs = [ordered]@{
    Revenue                 = @(1037589, 748024, 531109, 899428, 754721)
    GrossProfit             = @(749457, 544379, 389004, 654968, 543588)
    EBIT                    = @(135570, 62595, -13259, 102668, 92116)
    NetIncome               = @(414065, 88574, 16067, 103783, 372111)
    InterestIncome          = @(45231, 42697, 31091, 36068, 33635)
    TaxExpense              = @(-231655, 13732, 1710, 32702, -244202)
    CashTaxes               = @(14405, 7620, 2320, 3552, 11722)
    TaxAllowanceRelease     = @(256728, 0, 0, 0, 222688)
    DepreciationAmortization = @(14391, 10854, 7095, 12718, 10583)
    StockCompensation       = @(137437, 110477, 95221, 120334, 101175)
    ExpensedRD              = @(306323, 235298, 194352, 282917, 226767)
    SalesAndMarketing       = @(125677, 90494, 75788, 121412, 91306)
    PropertyEquipmentSpend  = @(18096, 12116, 3191, 18001, 7369)
    SoftwareIntangibleSpend = @(9303, 9024, 10493, 8718, 6484)
    SoftwareCapitalizedNote = @(9168, 9024, 10394, 8700, 6300)
    BusinessAcquisitionSpend = @(33100, 6595, 0, 5006, 33100)
    PriorDealEarnoutSpend    = @(500, 0, 0, 0, 500)
    SoftwareSaleProceeds    = @(0, 0, 100, 0, 0)
    DeferredRevenueCash     = @(123321, 123692, 91642, 17362, 68844)
    ReceivableCash          = @(-33904, -39917, -42247, 20771, 4434)
    DeferredCostCash        = @(-22501, -26231, -18890, -3525, -14408)
    PrepaidAndOtherCash     = @(-15791, -7570, -48, 449, -11734)
    PayableCash             = @(1617, 3934, 1261, 5653, -2813)
    AccruedAndOtherCash     = @(255, 16850, 3444, 21330, -5190)
    NoncurrentChangesCash   = @(-4031, 5163, -264, 4722, -1513)
    OperatingCashFlow       = @(387823, 285513, 153614, 328475, 280545)
    SubscriptionRevenue     = @(873442, 607531, 404684, 778928, 631156)
    AdvertisingRevenue      = @(79725, 54907, 49858, 62486, 59504)
    EnglishTestRevenue      = @(42006, 45640, 41212, 31280, 31723)
    InAppPurchaseRevenue    = @(40479, 38653, 34673, 23328, 30928)
    ResidualOtherRevenue    = @(1937, 1293, 682, 3406, 1410)
    SubscriptionBookings    = @(996268, 730737, 495500, 796749, 699713)
    TotalBookings           = @(1158425, 870601, 622200, 913646, 821587)
}
# FY23 bookings are rounded to USD 0.1 million in the FY2024 shareholder letter.
$workingCapitalInputs = @('DeferredRevenueCash', 'ReceivableCash', 'DeferredCostCash',
    'PrepaidAndOtherCash', 'PayableCash', 'AccruedAndOtherCash')

# Q3 2026 10-Q p. 7 and Q3 2026 shareholder letter Financial Performance.
[decimal]$q3Revenue = 309007
[decimal]$q3EBIT = 24196
[decimal]$q3PriorRevenue = 271713
[decimal]$q3PriorEBIT = 35159
[decimal]$q3PerformanceBonus = 11400

[decimal]$factor = 1 + [decimal]0.10
if ([decimal]121 / ($factor * $factor) -ne [decimal]100) {
    throw 'Decimal calculation check failed.'
}

$results = [ordered]@{}
foreach ($name in $periodNames) {
    $periodIndex = [array]::IndexOf($periodNames, $name)
    $period = [ordered]@{}
    foreach ($line in $inputs.Keys) {
        $period[$line] = [decimal]$inputs[$line][$periodIndex]
    }
    [decimal]$workingCapitalCash = 0
    foreach ($line in $workingCapitalInputs) {
        $workingCapitalCash += $period[$line]
    }
    $period['WorkingCapitalInvestment'] = -$workingCapitalCash
    $period['WorkingCapitalCashExDeferredRevenue'] = $workingCapitalCash - $period.DeferredRevenueCash
    $period['OrganicCashCapex'] = $period.PropertyEquipmentSpend + $period.SoftwareIntangibleSpend
    $period['CompanyDefinitionFCF'] = $period.OperatingCashFlow - $period.OrganicCashCapex
    $period['CompanyDefinitionFCFLessSBC'] = $period.CompanyDefinitionFCF - $period.StockCompensation
    $period['NetIncomeExAllowanceRelease'] = $period.NetIncome - $period.TaxAllowanceRelease
    $revenueSum = $period.SubscriptionRevenue + $period.AdvertisingRevenue +
        $period.EnglishTestRevenue + $period.InAppPurchaseRevenue + $period.ResidualOtherRevenue
    if ($revenueSum -ne $period.Revenue) { throw "Product revenue does not tie for $name." }
    $results[$name] = $period
}

$ttm = [ordered]@{}
foreach ($line in $results['FY25'].Keys) {
    $ttm[$line] = $results['FY25'][$line] + $results['9M26'][$line] - $results['9M25'][$line]
}
$results['TTM'] = $ttm

$rows = foreach ($line in $ttm.Keys) {
    [pscustomobject]@{
        Line = $line
        TTM = $ttm[$line] / 1000
        FY25 = $results['FY25'][$line] / 1000
        FY24 = $results['FY24'][$line] / 1000
        FY23 = $results['FY23'][$line] / 1000
        '9M26' = $results['9M26'][$line] / 1000
        '9M25' = $results['9M25'][$line] / 1000
    }
}
'USD millions. TTM is FY25 + 9M26 - 9M25. Negative working-capital investment is a cash source.'
$rows | Format-Table -AutoSize

'Margins and operating leverage, percent'
foreach ($name in @('TTM', 'FY25', 'FY24', 'FY23', '9M26', '9M25')) {
    $period = $results[$name]
    '{0}: gross={1:F2}, EBIT={2:F2}, SBC/revenue={3:F2}' -f $name,
        (100 * $period.GrossProfit / $period.Revenue), (100 * $period.EBIT / $period.Revenue),
        (100 * $period.StockCompensation / $period.Revenue)
}
foreach ($pair in @(@('FY24', 'FY23'), @('FY25', 'FY24'), @('9M26', '9M25'))) {
    $current = $results[$pair[0]]
    $comparison = $results[$pair[1]]
    '{0} vs {1} incremental EBIT / incremental revenue = {2:F2}%' -f $pair[0], $pair[1],
        (100 * ($current.EBIT - $comparison.EBIT) / ($current.Revenue - $comparison.Revenue))
}
'Q3 FY26 and FY25 reported EBIT margins: {0:F2}% and {1:F2}%.' -f
    (100 * $q3EBIT / $q3Revenue), (100 * $q3PriorEBIT / $q3PriorRevenue)
'Q3 FY26 EBIT margin before the performance bonus alone: {0:F2}%.' -f
    (100 * ($q3EBIT + $q3PerformanceBonus) / $q3Revenue)
