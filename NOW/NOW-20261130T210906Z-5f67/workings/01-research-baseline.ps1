$ErrorActionPreference = 'Stop'

# USD millions, except shares in millions and ratios. Input order is FY25, FY24,
# FY23, nine months to September 2026, nine months to September 2025.
# ServiceNow FY25 Form 10-K and September 2026 Form 10-Q, income and cash flow
# statements and MD&A. Positive investment values denote outflows.
$filed = [ordered]@{
    Revenue                    = [decimal[]](13278, 10984, 8971, 11863, 9710)
    SubscriptionRevenue        = [decimal[]](12883, 10646, 8680, 11536, 9417)
    ServicesRevenue            = [decimal[]](395, 338, 291, 327, 293)
    SubscriptionCost           = [decimal[]](2569, 1942, 1606, 2904, 1852)
    ServicesCost               = [decimal[]](414, 345, 315, 416, 297)
    GrossProfit                = [decimal[]](10295, 8697, 7050, 8543, 7561)
    OperatingIncome            = [decimal[]](1824, 1364, 762, 1050, 1381)
    PretaxIncome               = [decimal[]](2261, 1738, 1008, 1481, 1720)
    TaxProvision               = [decimal[]](513, 313, -723, 437, 373)
    NetIncome                  = [decimal[]](1748, 1425, 1731, 1044, 1347)
    ResearchAndDevelopment     = [decimal[]](2960, 2543, 2124, 2694, 2187)
    SalesAndMarketing          = [decimal[]](4388, 3854, 3301, 3859, 3238)
    GeneralAndAdministrative   = [decimal[]](1123, 936, 863, 940, 755)
    DA                         = [decimal[]](738, 564, 562, 1055, 526)
    PPEdepreciation            = [decimal[]](508, 371, 372, 465, 365)
    CashCapex                  = [decimal[]](868, 852, 694, 346, 630)
    GAAPSBC                    = [decimal[]](1955, 1746, 1604, 1846, 1461)
    CashFlowSBC                = [decimal[]](1955, 1746, 1604, 1829, 1461)
    ChangeAR                   = [decimal[]](-312, -254, -300, 442, 740)
    ChangeDeferredCommissions  = [decimal[]](-758, -713, -717, -589, -462)
    ChangePrepaidsOtherAssets  = [decimal[]](-384, -332, -203, -221, -199)
    ChangeAP                   = [decimal[]](55, -52, -142, 81, 48)
    ChangeDeferredRevenue      = [decimal[]](1179, 1179, 1085, -845, -713)
    ChangeAccrualsOtherLiabs   = [decimal[]](249, 107, 176, -122, -211)
    CommissionAmortization     = [decimal[]](621, 550, 459, 519, 454)
    OperatingCashFlow          = [decimal[]](5444, 4267, 3398, 3096, 3206)
    AcquisitionsInvesting      = [decimal[]](1084, 113, 279, 9167, 215)
    AcquisitionsFinancing      = [decimal[]](0, 184, 0, 0, 0)
    AcquisitionStockIssued     = [decimal[]](1901, 0, 0, 0, 434)
    PurchasedIntangibles       = [decimal[]](43, 40, 3, 0, 43)
    StrategicInvestmentsBought = [decimal[]](1056, 181, 75, 191, 1020)
    Repurchases                = [decimal[]](1840, 696, 538, 2225, 1243)
    NetShareSettlementTax      = [decimal[]](770, 700, 459, 456, 628)
    CashTaxesPaid              = [decimal[]](283, 230, 127, 198, 181)
    PurchasedIntangiblesAmort  = [decimal[]](120, 94, 85, 494, 79)
    DealCosts                  = [decimal[]](109, 33, 38, 153, 44)
    Impairment                 = [decimal[]](30, 0, 0, 0, 30)
    Severance                  = [decimal[]](74, 0, 0, 167, 53)
    LegalSettlement            = [decimal[]](0, 17, 0, 0, 0)
    ContractTermination        = [decimal[]](37, 0, 0, 0, 0)
    CompanyNonGaapOperating    = [decimal[]](4149, 3254, 2489, 3710, 3048)
    CompanyNonGaapFCF          = [decimal[]](4636, 3455, 2728, 3121, 2604)
    DilutedWeightedShares      = [decimal[]](1046.691, 1042.113, 1027.953, 1038.593, 1046.853)
}

# Balance-sheet dates in output order: September 2026, December 2025/24/23.
# 2023 balance-sheet comparatives are from the FY24 Form 10-K.
$cash = [decimal[]](2393, 3726, 2304, 1897)
$shortMarketable = [decimal[]](2214, 2558, 3458, 2980)
$longMarketable = [decimal[]](2354, 3771, 4111, 3203)
$debtBook = [decimal[]](7524, 1491, 1489, 1488)
$debtFace = [decimal[]](7600, 1500, 1500, 1500)
$fixedNotePrincipal = [decimal[]](750, 1500, 600, 650, 1250, 750)
$fixedNoteCoupon = [decimal[]](0.0425, 0.0140, 0.0470, 0.0505, 0.0540, 0.0630)
$cloudPayments = [decimal[]](262, 432, 606, 737, 2800)
$sepBasicShares = [decimal]1037.917
$quarterBasicShares = [decimal]1034.942
$quarterDilutedShares = [decimal]1043.011
$expectedVestingRSUs = [decimal]36.402
$fy25CustomerCount = [decimal]8700
$fy25SelfHostedUpfront = [decimal]492
$nineMonthSelfHostedUpfront = [decimal]383
$priorNineMonthSelfHostedUpfront = [decimal]370
$daysInNineMonths = [decimal]273
$daysInYear = [decimal]365

$check = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($check, 2) -ne [decimal]82.64) {
    throw 'Known discount factor calculation failed.'
}

$reported = [ordered]@{}
foreach ($name in $filed.Keys) {
    $values = $filed[$name]
    $ttm = $values[0] + $values[3] - $values[4]
    if ($name -eq 'DilutedWeightedShares') {
        $ttm = $values[0] + ($values[3] - $values[4]) * $daysInNineMonths / $daysInYear
    }
    $reported[$name] = [decimal[]]($ttm, $values[0], $values[1], $values[2])
}

$derived = [ordered]@{}
$outputPeriods = @('TTM', 'FY25', 'FY24', 'FY23')
for ($index = 0; $index -lt $outputPeriods.Count; $index++) {
    $r = @{}
    foreach ($name in $reported.Keys) { $r[$name] = $reported[$name][$index] }

    $operatingChanges = $r.ChangeAR + $r.ChangeDeferredCommissions +
        $r.ChangePrepaidsOtherAssets + $r.ChangeAP + $r.ChangeDeferredRevenue + $r.ChangeAccrualsOtherLiabs
    $subscriptionGross = $r.SubscriptionRevenue - $r.SubscriptionCost
    $servicesGross = $r.ServicesRevenue - $r.ServicesCost
    if ($subscriptionGross + $servicesGross -ne $r.GrossProfit -or
        $r.PretaxIncome - $r.TaxProvision -ne $r.NetIncome) {
        throw "Income statement did not reconcile for $($outputPeriods[$index])."
    }

    $specifiedCharges = $r.Impairment + $r.Severance + $r.LegalSettlement + $r.ContractTermination
    $ebitBeforeSpecifiedCharges = $r.OperatingIncome + $specifiedCharges
    $ebitBeforeChargesAndDeals = $ebitBeforeSpecifiedCharges + $r.DealCosts
    if ($ebitBeforeChargesAndDeals + $r.GAAPSBC + $r.PurchasedIntangiblesAmort -ne $r.CompanyNonGaapOperating) {
        throw "Operating profit adjustments did not reconcile for $($outputPeriods[$index])."
    }

    $liquidAssets = $cash[$index] + $shortMarketable[$index] + $longMarketable[$index]
    $cashLessCapex = $r.OperatingCashFlow - $r.CashCapex
    $derived[$outputPeriods[$index]] = [ordered]@{
        OtherDA                 = $r.DA - $r.PPEdepreciation - $r.PurchasedIntangiblesAmort
        OperatingMarginPct       = 100 * $r.OperatingIncome / $r.Revenue
        SubscriptionMarginPct    = 100 * $subscriptionGross / $r.SubscriptionRevenue
        ServicesGrossProfit      = $servicesGross
        ServicesMarginPct        = 100 * $servicesGross / $r.ServicesRevenue
        StockCompPct             = 100 * $r.GAAPSBC / $r.Revenue
        SixLineWCInvestment      = -$operatingChanges
        NetWCInvestment          = -($operatingChanges + $r.CommissionAmortization)
        NetCommissionInvestment  = -($r.ChangeDeferredCommissions + $r.CommissionAmortization)
        TotalAcquisitionCash     = $r.AcquisitionsInvesting + $r.AcquisitionsFinancing
        CashLessCapex            = $cashLessCapex
        CashLessCapexLessGAAPSBC = $cashLessCapex - $r.GAAPSBC
        EbitBeforeListedCharges  = $ebitBeforeSpecifiedCharges
        EbitBeforeChargesDeals   = $ebitBeforeChargesAndDeals
        LiquidAssets             = $liquidAssets
        DebtBook                 = $debtBook[$index]
        DebtFace                 = $debtFace[$index]
        NetDebtAtFace            = $debtFace[$index] - $liquidAssets
    }
}

"Verified decimal calculation (100 discounted twice at 10%): {0:N2}" -f $check
"{0,-31} {1,12} {2,12} {3,12} {4,12}" -f 'Metric', 'TTM', 'FY25', 'FY24', 'FY23'
foreach ($name in $reported.Keys) {
    $r = $reported[$name]
    "{0,-31} {1,12:N3} {2,12:N3} {3,12:N3} {4,12:N3}" -f $name, $r[0], $r[1], $r[2], $r[3]
}
foreach ($name in $derived.TTM.Keys) {
    "{0,-31} {1,12:N3} {2,12:N3} {3,12:N3} {4,12:N3}" -f $name, $derived.TTM[$name],
        $derived.FY25[$name], $derived.FY24[$name], $derived.FY23[$name]
}

$annualCoupons = [decimal]0
for ($index = 0; $index -lt $fixedNotePrincipal.Count; $index++) {
    $annualCoupons += $fixedNotePrincipal[$index] * $fixedNoteCoupon[$index]
}
$cloudCommitment = [decimal]0
foreach ($payment in $cloudPayments) { $cloudCommitment += $payment }

$fy25RevenuePerCustomer = $filed.Revenue[0] / $fy25CustomerCount
$fy25SubscriptionPerCustomer = $filed.SubscriptionRevenue[0] / $fy25CustomerCount
$fy25SubscriptionCostPerCustomer = $filed.SubscriptionCost[0] / $fy25CustomerCount
$fy25SubscriptionGrossPerCustomer = $fy25SubscriptionPerCustomer - $fy25SubscriptionCostPerCustomer

"TTM upfront self-hosted subscription revenue: {0:N0}" -f ($fy25SelfHostedUpfront + $nineMonthSelfHostedUpfront - $priorNineMonthSelfHostedUpfront)
"Point-in-time diluted share proxy: {0:N3}" -f ($sepBasicShares + $quarterDilutedShares - $quarterBasicShares)
"Basic shares plus expected-to-vest RSUs, before other instruments: {0:N3}" -f ($sepBasicShares + $expectedVestingRSUs)
"Annual fixed note coupon cash at September principal: {0:N3}" -f $annualCoupons
"Cloud commitments by summed payment schedule: {0:N0}" -f $cloudCommitment
"FY25 revenue, subscription revenue, subscription cost and subscription gross profit per year-end customer (USD millions): {0:N3}, {1:N3}, {2:N3}, {3:N3}" -f $fy25RevenuePerCustomer,
    $fy25SubscriptionPerCustomer, $fy25SubscriptionCostPerCustomer, $fy25SubscriptionGrossPerCustomer

