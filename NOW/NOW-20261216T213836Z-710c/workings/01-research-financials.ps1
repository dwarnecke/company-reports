$ErrorActionPreference = 'Stop'
# USD millions, except shares in millions. Order: FY25, FY24, FY23, 9M26, 9M25.
# FY25 10-K, consolidated statements and Item 7. Q3 2026 10-Q, Items 1 and 2.
$data = [ordered]@{
    Revenue = 13278, 10984, 8971, 11863, 9710
    Subscription = 12883, 10646, 8680, 11536, 9417
    Services = 395, 338, 291, 327, 293
    SubscriptionCost = 2569, 1942, 1606, 2904, 1852
    ServicesCost = 414, 345, 315, 416, 297
    SalesMarketing = 4388, 3854, 3301, 3859, 3238
    ResearchDevelopment = 2960, 2543, 2124, 2694, 2187
    GeneralAdministrative = 1123, 936, 863, 940, 755
    OperatingIncome = 1824, 1364, 762, 1050, 1381
    NetIncome = 1748, 1425, 1731, 1044, 1347
    DA = 738, 564, 562, 1055, 526
    Capex = 868, 852, 694, 346, 630
    ReceivablesCash = -312, -254, -300, 442, 740
    PrepaymentsCash = -384, -332, -203, -221, -199
    PayablesCash = 55, -52, -142, 81, 48
    DeferredRevenueCash = 1179, 1179, 1085, -845, -713
    AccruedLiabilitiesCash = 249, 107, 176, -122, -211
    CommissionCash = 758, 713, 717, 589, 462
    CommissionAmortization = 621, 550, 459, 519, 454
    SBCExpense = 1955, 1746, 1604, 1846, 1461
    SBCCashFlow = 1955, 1746, 1604, 1829, 1461
    CashAcquisitions = 1084, 113, 279, 9167, 215
    AcquisitionFinancingCash = 0, 184, 0, 0, 0
    AcquisitionStock = 1901, 0, 0, 0, 434
    PurchasedIntangibles = 43, 40, 3, 0, 43
    StrategicInvestmentPurchases = 1056, 181, 75, 191, 1020
    OperatingCashFlow = 5444, 4267, 3398, 3096, 3206
    AcquisitionAmortization = 120, 94, 85, 494, 79
    AcquisitionOtherCosts = 109, 33, 38, 153, 44
    Impairment = 30, 0, 0, 0, 30
    Severance = 74, 0, 0, 167, 53
    LegalSettlements = 0, 17, 0, 0, 0
    ContractTermination = 37, 0, 0, 0, 0
    BuybackCash = 1840, 696, 538, 2225, 1243
}
$basicAtQuarterEnd = [decimal]1037.917
$quarterBasicWeighted = [decimal]1034.942
$quarterDilutedWeighted = [decimal]1043.011
$yearEndBasic = [decimal]1047.278
$buybackShares = [decimal[]]@(10.297, 3.955, 4.500, 20.154)
$openMarket2026 = [decimal[]]@(225, 1.6)
$interestPaidAccrued9m = [decimal]153
$interestQ3 = [decimal]81
$operatingIncomeQ3 = [decimal]385
$cashAndSecurities = [decimal[]]@(2393, 4568)
$debtPrincipal = [decimal[]]@(2100, 750, 1500, 600, 650, 1250, 750)
$debtRates = [decimal[]]@(0.0405, 0.0425, 0.014, 0.047, 0.0505, 0.054, 0.063)
$armisPrice = [decimal]7637
$armisARR = [decimal]340 # Lower bound at December 2025 announcement, not a closing-date ARR reading.

function Get-TrailingValue([decimal[]]$Values) {
    $Values[0] + $Values[3] - $Values[4]
}
if ((Get-TrailingValue @(100, 90, 80, 75, 65)) -ne [decimal]110) { throw 'Trailing calculation check failed.' }

$workingCapital = @()
$workingCapitalIncludingCommissions = @()
for ($period = 0; $period -lt 5; $period++) {
    $cashChange = [decimal]$data.ReceivablesCash[$period] + $data.PrepaymentsCash[$period] + $data.PayablesCash[$period] + $data.DeferredRevenueCash[$period] + $data.AccruedLiabilitiesCash[$period]
    $workingCapital += -$cashChange
    $workingCapitalIncludingCommissions += -$cashChange + $data.CommissionCash[$period]
}
$data['WorkingCapitalInvestmentExCommission'] = $workingCapital
$data['WorkingCapitalInvestmentIncludingGrossCommission'] = $workingCapitalIncludingCommissions
$data['OpCashLessCapexAndExpenseSBC'] = for ($period = 0; $period -lt 5; $period++) {
    [decimal]$data.OperatingCashFlow[$period] - $data.Capex[$period] - $data.SBCExpense[$period]
}
'Line | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25'
foreach ($entry in $data.GetEnumerator()) {
    '{0} | {1} | {2}' -f $entry.Key, (Get-TrailingValue $entry.Value), ($entry.Value -join ' | ')
}
$trailingRevenue = Get-TrailingValue $data.Revenue
$trailingOperating = Get-TrailingValue $data.OperatingIncome
$trailingSBC = Get-TrailingValue $data.SBCExpense
$trailingSub = Get-TrailingValue $data.Subscription
$trailingSubCost = Get-TrailingValue $data.SubscriptionCost
$interest = [decimal]0
$principal = [decimal]0
for ($index = 0; $index -lt $debtPrincipal.Count; $index++) {
    $principal += $debtPrincipal[$index]
    $interest += $debtPrincipal[$index] * $debtRates[$index]
}
$liquidAssets = $cashAndSecurities[0] + $cashAndSecurities[1]
'Operating margins TTM/FY25/FY24/FY23: {0:P2} / {1:P2} / {2:P2} / {3:P2}' -f ($trailingOperating/$trailingRevenue), ([decimal]1824/13278), ([decimal]1364/10984), ([decimal]762/8971)
'Subscription gross margins TTM/FY25/FY24/FY23: {0:P2} / {1:P2} / {2:P2} / {3:P2}' -f (($trailingSub-$trailingSubCost)/$trailingSub), ([decimal](12883-2569)/12883), ([decimal](10646-1942)/10646), ([decimal](8680-1606)/8680)
'SBC expense / TTM revenue: {0:P2}' -f ($trailingSBC/$trailingRevenue)
'Liquidity {0:N0}, gross debt principal {1:N0}, net debt principal {2:N0}, annualized interest {3:N1}' -f $liquidAssets, $principal, ($principal-$liquidAssets), $interest
'GAAP interest coverage 9M26/Q3/TTM operating income over run-rate coupons: {0:N2}x / {1:N2}x / {2:N2}x' -f ([decimal]$data.OperatingIncome[3]/$interestPaidAccrued9m), ($operatingIncomeQ3/$interestQ3), ($trailingOperating/$interest)
'Latest diluted point estimate: {0:N3}m; basic change since year-end {1:P2}' -f ($basicAtQuarterEnd+$quarterDilutedWeighted-$quarterBasicWeighted), ($basicAtQuarterEnd/$yearEndBasic-1)
'Avg buyback FY25/FY24/FY23/9M26 aggregate/9M26 open market (latter approximate): {0:N2} / {1:N2} / {2:N2} / {3:N2} / {4:N2}' -f ([decimal]1840/$buybackShares[0]), ([decimal]696/$buybackShares[1]), ([decimal]538/$buybackShares[2]), ([decimal]2225/$buybackShares[3]), ($openMarket2026[0]/$openMarket2026[1])
'Armis closing cost / announcement-date ARR floor: {0:N1}x' -f ($armisPrice/$armisARR)
