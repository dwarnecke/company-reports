$ErrorActionPreference = 'Stop'

# USD millions unless specified. FY 2025 Form 10-K pp. 70-74 and Q3 2026 Form 10-Q pp. 1-6.
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
$inputs = [ordered]@{
    Revenue                  = @(13278, 10984, 8971, 11863, 9710)
    Subscription             = @(12883, 10646, 8680, 11536, 9417)
    Services                 = @(395, 338, 291, 327, 293)
    SubscriptionCost         = @(2569, 1942, 1606, 2904, 1852)
    ServicesCost             = @(414, 345, 315, 416, 297)
    SalesAndMarketing        = @(4388, 3854, 3301, 3859, 3238)
    OperatingIncome          = @(1824, 1364, 762, 1050, 1381)
    NetIncome                = @(1748, 1425, 1731, 1044, 1347)
    DepreciationAmortization = @(738, 564, 562, 1055, 526)
    PurchasedIntangibleAmort = @(120, 94, 85, 494, 79)
    SBC                      = @(1955, 1746, 1604, 1846, 1461)
    SBCCashFlowAddBack       = @(1955, 1746, 1604, 1829, 1461)
    Capex                    = @(868, 852, 694, 346, 630)
    ReceivablesCashFlow      = @(-312, -254, -300, 442, 740)
    OtherAssetsCashFlow      = @(-384, -332, -203, -221, -199)
    PayablesCashFlow         = @(55, -52, -142, 81, 48)
    DeferredRevenueCashFlow  = @(1179, 1179, 1085, -845, -713)
    AccrualsCashFlow         = @(249, 107, 176, -122, -211)
    DeferredCommissionsPaid  = @(758, 713, 717, 589, 462)
    CommissionAmortization   = @(621, 550, 459, 519, 454)
    AcquisitionsNetCash      = @(1084, 113, 279, 9167, 215)
    AcqStockIssued           = @(1901, 0, 0, 0, 434)
    AcquisitionFinancingCash = @(0, 184, 0, 0, 0)
    OtherIntangiblesBought   = @(43, 40, 3, 0, 43)
    StrategicInvestmentsBuy  = @(1056, 181, 75, 191, 1020)
    ResearchDevelopment      = @(2960, 2543, 2124, 2694, 2187)
    CFO                      = @(5444, 4267, 3398, 3096, 3206)
    Repurchases              = @(1840, 696, 538, 2225, 1243)
    AcquisitionCharges       = @(109, 33, 38, 153, 44)
    Severance                = @(74, 0, 0, 167, 53)
    AssetImpairment          = @(30, 0, 0, 0, 30)
    ContractTermination      = @(37, 0, 0, 0, 0)
    LegalSettlements         = @(0, 17, 0, 0, 0)
}
$annualCustomers = @{ FY25 = [decimal]8700; FY24 = [decimal]8400 }
$comparableRevenue = @(
    @{ Name = 'Salesforce FY19 to FY24'; Start = [decimal]13282; End = [decimal]34857 },
    @{ Name = 'Workday FY21 to FY26'; Start = [decimal]4317.996; End = [decimal]9552 },
    @{ Name = 'Siebel FY01 to FY04'; Start = [decimal]2085; End = [decimal]1340 },
    @{ Name = 'BMC FY11 to FY13'; Start = [decimal]2065.3; End = [decimal]2201.4 }
)
if (([decimal]1.25 + [decimal]2.5) -ne [decimal]3.75) { throw 'Decimal check failed' }
$columns = @{}
for ($i = 0; $i -lt $periods.Count; $i++) {
    $column = [ordered]@{}
    foreach ($key in $inputs.Keys) {
        $column[$key] = [decimal]$inputs[$key][$i]
    }
    $column.WorkingCapitalInvestment = -($column.ReceivablesCashFlow + $column.OtherAssetsCashFlow +
        $column.PayablesCashFlow + $column.DeferredRevenueCashFlow + $column.AccrualsCashFlow)
    $column.NetCommissionInvestment = $column.DeferredCommissionsPaid - $column.CommissionAmortization
    $column.CFOlessCapex = $column.CFO - $column.Capex
    $column.SubscriptionGrossProfit = $column.Subscription - $column.SubscriptionCost
    $column.ServicesGrossProfit = $column.Services - $column.ServicesCost
    $column.SharedOperatingExpense = $column.SubscriptionGrossProfit + $column.ServicesGrossProfit - $column.OperatingIncome
    $columns[$periods[$i]] = $column
}
foreach ($period in @('FY25', 'FY24')) {
    $column = $columns[$period]
    '{0} subscription revenue, direct cost and sales expense per year-end customer, USDm: {1:N3}, {2:N3}, {3:N3}' -f `
        $period,($column.Subscription / $annualCustomers[$period]),($column.SubscriptionCost / $annualCustomers[$period]),($column.SalesAndMarketing / $annualCustomers[$period])
}
foreach ($peer in $comparableRevenue) {
    '{0} revenue multiple: {1:N2}x' -f $peer.Name,($peer.End / $peer.Start)
}

foreach ($key in $columns.FY25.Keys) {
    $ttm = $columns.FY25[$key] + $columns.'9M26'[$key] - $columns.'9M25'[$key]
    '{0} | {1} | {2} | {3} | {4} | {5} | {6}' -f $key,$ttm,$columns.FY25[$key],$columns.FY24[$key],$columns.FY23[$key],$columns.'9M26'[$key],$columns.'9M25'[$key]
}
