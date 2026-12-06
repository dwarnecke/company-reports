# USD thousands unless labeled otherwise.
# Columns are FY26, FY25, FY24, H1 FY27 and H1 FY26.
# Veeva FY26 Form 10-K pp. 57, 59, 79-80 and Item 7.
# Veeva Q2 FY27 Form 10-Q pp. 4-7, Notes 2, 9-11, 14 and Item 2.
$inputs = [ordered]@{
    'Revenue'                         = 3195311, 2746619, 2363673, 1810911, 1548124
    'Subscription revenue'            = 2684194, 2284659, 1901593, 1496939, 1293951
    'Services and other revenue'      = 511117, 461960, 462080, 313972, 254173
    'Subscription cost of revenue'    = 362888, 323070, 290577, 204780, 172176
    'Services and other cost'          = 419131, 376566, 386714, 248156, 196901
    'Operating income'                = 916369, 691435, 429334, 548130, 429640
    'Other income, net'               = 278139, 227946, 158689, 148930, 134545
    'Income tax provision'            = 285602, 205243, 62318, 162695, 135686
    'Cash income taxes'                = 229965, 322048, 134473, 151543, 126683
    'Cash excess equity tax benefit'  = 25273, 8932, 71049, -824, 15610
    'Net income'                      = 908906, 714138, 525705, 534365, 428499
    'Depreciation and amortization'   = 37972, 39383, 32628, 22458, 19948
    'Purchased intangibles amortized' = 14146, 18558, 19459, 7067, 8016
    'Cash capex proxy'                 = 29131, 20519, 26196, 9773, 12213
    'Stock-based compensation'        = 472703, 437350, 393733, 256062, 234176
    'Expensed R&D'                    = 767386, 693078, 629031, 431241, 376710
    'Deferred commissions added'      = 20001, 17995, 10268, 7679, 7721
    'Deferred commissions amortized'  = 16423, 15528, 18177, 9805, 8205
    'Acquisitions net of cash'        = 0, 0, 0, 81833, 0
    'Operating cash flow'             = 1415225, 1090051, 911339, 1365825, 1115591
    'Settlement-related charges'      = 30627, 5000, 0, 0, 30627
    'Billed receivables change'       = -244704, -164572, -149810, 768314, 593032
    'Unbilled receivables change'     = -9848, -4396, 45809, -18361, -9587
    'Prepaids and other assets'       = -33825, -17453, 414, -21394, -21232
    'Accounts payable change'         = 6080, -1961, -10230, -652, 3361
    'Other current liabilities'       = 2982, -1414, -4249, -1578, 23763
    'Deferred revenue change'         = 213056, 227838, 188164, -200001, -180888
}
$productSubscription = [ordered]@{
    Commercial = 1257568, 1104888, 995803, 685255, 612934
    'R&D and Quality' = 1426626, 1179771, 905790, 811684, 681017
}
$productServices = [ordered]@{
    Commercial = 189307, 185302, 185981
    'R&D and Quality' = 321810, 276658, 276099
}
$customerCounts = [ordered]@{
    Total = 1552, 1477, 1432
    Commercial = 767, 730, 693
    'R&D and Quality' = 1196, 1125, 1078
}
$segmentAdjustedOperatingIncome = [decimal]1433845
$segmentOtherItems = [decimal]517476
$latestBasic = [decimal]161908850
$latestQuarterDiluted = [decimal]165057000
$latestQuarterIncrement = [decimal]2713000
$fy24ContractTimingImpact = [decimal]90000
$cashQuarterEnd = [decimal]1812012
$investmentsQuarterEnd = [decimal]5430935
$cashYearEnd = [decimal]1421233
$investmentsYearEnd = [decimal]5139581
$leasePayments = 7581, 13795, 22275, 21652, 19546, 112694
$leaseInterest = [decimal]45848
$workingCapitalLines = @(
    'Billed receivables change'
    'Unbilled receivables change'
    'Prepaids and other assets'
    'Accounts payable change'
    'Other current liabilities'
    'Deferred revenue change'
)

$ErrorActionPreference = 'Stop'
if (([decimal]100 + [decimal]35 - [decimal]20) -ne [decimal]115 -or
    ([decimal]1 / [decimal]8) -ne [decimal]0.125) {
    throw 'Known-input arithmetic check failed.'
}
Write-Output 'Known-input checks passed. Amounts below are USD thousands except as labeled.'

$inputs['Working-capital investment'] = @(for ($period = 0; $period -lt 5; $period++) {
    $cashEffect = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $cashEffect += [decimal]$inputs[$line][$period]
    }
    -$cashEffect
})
$inputs['Net commission investment'] = @(for ($period = 0; $period -lt 5; $period++) {
    [decimal]$inputs['Deferred commissions added'][$period] - [decimal]$inputs['Deferred commissions amortized'][$period]
})
$inputs['EBIT before settlement charges'] = @(for ($period = 0; $period -lt 5; $period++) {
    [decimal]$inputs['Operating income'][$period] + [decimal]$inputs['Settlement-related charges'][$period]
})

$ttm = @{}
$rows = foreach ($line in $inputs.Keys) {
    $values = $inputs[$line]
    $ttm[$line] = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    [pscustomobject]@{
        Line = $line
        TTM = $ttm[$line]
        FY26 = $values[0]
        FY25 = $values[1]
        FY24 = $values[2]
        H1FY27 = $values[3]
        H1FY26 = $values[4]
    }
}
$rows | Format-Table -AutoSize

$economics = foreach ($period in 0..2) {
    $commercial = [decimal]$productSubscription.Commercial[$period] + [decimal]$productServices.Commercial[$period]
    $developmentQuality = [decimal]$productSubscription['R&D and Quality'][$period] + [decimal]$productServices['R&D and Quality'][$period]
    $revenue = [decimal]$inputs.Revenue[$period]
    if (($commercial + $developmentQuality) -ne $revenue) {
        throw 'Product revenue does not reconcile to consolidated revenue.'
    }
    $subscription = [decimal]$inputs['Subscription revenue'][$period]
    $services = [decimal]$inputs['Services and other revenue'][$period]
    $subscriptionCost = [decimal]$inputs['Subscription cost of revenue'][$period]
    $servicesCost = [decimal]$inputs['Services and other cost'][$period]
    $pretax = [decimal]$inputs['Operating income'][$period] + [decimal]$inputs['Other income, net'][$period]
    [pscustomobject]@{
        FiscalYear = 2026 - $period
        Commercial = $commercial
        DevelopmentQuality = $developmentQuality
        CommercialRevenuePerCustomer = $commercial / [decimal]$customerCounts.Commercial[$period]
        RAndDQualityRevenuePerCustomer = $developmentQuality / [decimal]$customerCounts['R&D and Quality'][$period]
        TotalRevenuePerCustomer = $revenue / [decimal]$customerCounts.Total[$period]
        GrossCostPerCustomer = ($subscriptionCost + $servicesCost) / [decimal]$customerCounts.Total[$period]
        SubscriptionGrossMarginPct = 100 * ($subscription - $subscriptionCost) / $subscription
        ServicesGrossMarginPct = 100 * ($services - $servicesCost) / $services
        EffectiveTaxRatePct = 100 * [decimal]$inputs['Income tax provision'][$period] / $pretax
    }
}
$economics | Format-List

$leaseTotal = [decimal]0
foreach ($payment in $leasePayments) {
    $leaseTotal += [decimal]$payment
}
if (($segmentAdjustedOperatingIncome - $segmentOtherItems) -ne $inputs['Operating income'][0]) {
    throw 'Segment adjusted income does not reconcile to GAAP operating income.'
}
[pscustomobject]@{
    FY26CommercialGrowthPct = 100 * ($economics[0].Commercial / $economics[1].Commercial - 1)
    FY26DevelopmentQualityGrowthPct = 100 * ($economics[0].DevelopmentQuality / $economics[1].DevelopmentQuality - 1)
    FY26RevenueGrowthPct = 100 * ([decimal]$inputs.Revenue[0] / [decimal]$inputs.Revenue[1] - 1)
    H1FY27RevenueGrowthPct = 100 * ([decimal]$inputs.Revenue[3] / [decimal]$inputs.Revenue[4] - 1)
    H1FY27CommercialSubscriptionGrowthPct = 100 * ([decimal]$productSubscription.Commercial[3] / [decimal]$productSubscription.Commercial[4] - 1)
    H1FY27RAndDQualitySubscriptionGrowthPct = 100 * ([decimal]$productSubscription['R&D and Quality'][3] / [decimal]$productSubscription['R&D and Quality'][4] - 1)
    H1FY27ReportedEBITGrowthPct = 100 * ([decimal]$inputs['Operating income'][3] / [decimal]$inputs['Operating income'][4] - 1)
    H1FY27EBITGrowthBeforeSettlementPct = 100 * ([decimal]$inputs['EBIT before settlement charges'][3] / [decimal]$inputs['EBIT before settlement charges'][4] - 1)
    TTMOperatingMarginPct = 100 * $ttm['Operating income'] / $ttm.Revenue
    FY26OperatingMarginPct = 100 * [decimal]$inputs['Operating income'][0] / [decimal]$inputs.Revenue[0]
    TTMSBCPctRevenue = 100 * $ttm['Stock-based compensation'] / $ttm.Revenue
    TTMEffectiveTaxRatePct = 100 * $ttm['Income tax provision'] / ($ttm['Operating income'] + $ttm['Other income, net'])
    FY24RevenueBeforeContractTimingImpact = [decimal]$inputs.Revenue[2] + $fy24ContractTimingImpact
    FY25RevenueGrowthComparableBasePct = 100 * ([decimal]$inputs.Revenue[1] / ([decimal]$inputs.Revenue[2] + $fy24ContractTimingImpact) - 1)
    TTMCashFlowLessCapexAndSBC = $ttm['Operating cash flow'] - $ttm['Cash capex proxy'] - $ttm['Stock-based compensation']
    PriorSecondHalfWorkingCapitalInvestment = $ttm['Working-capital investment'] - [decimal]$inputs['Working-capital investment'][3]
    QuarterReportedDilutedShares = $latestQuarterDiluted
    PointInTimeDilutedProxy = $latestBasic + $latestQuarterIncrement
    JulyCashAndInvestments = $cashQuarterEnd + $investmentsQuarterEnd
    JanuaryCashAndInvestments = $cashYearEnd + $investmentsYearEnd
    OperatingLeaseUndiscounted = $leaseTotal
    OperatingLeaseLiability = $leaseTotal - $leaseInterest
} | Format-List
