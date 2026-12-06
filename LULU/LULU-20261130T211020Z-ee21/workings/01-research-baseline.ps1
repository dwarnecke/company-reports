$ErrorActionPreference = 'Stop'

# lululemon FY2025 Form 10-K and Q2 FY2026 Form 10-Q. Dollar inputs are USD thousands.
# Column order is FY2025, FY2024, FY2023, H1 FY2026, H1 FY2025.
$filing = [ordered]@{
    Revenue             = 11102600, 10588126, 9619278, 4887234, 4895879
    GrossProfit         = 6284132, 6270811, 5609405, 2800696, 2860328
    OperatingIncome     = 2210615, 2505697, 2132676, 730599, 962439
    NetIncome           = 1579183, 1814616, 1550190, 524271, 685477
    TaxExpense          = 659784, 761461, 625545, 229157, 298485
    PretaxIncome        = 2238967, 2576077, 2175735, 753428, 983962
    DA                  = 496228, 446524, 379384, 277667, 234244
    IntangibleAmortization = 6961, 2735, 5010, 3777, 3360
    SBC                 = 62203, 90011, 93560, 50275, 21247
    Capex               = 680802, 689232, 651865, 277056, 330161
    Acquisitions        = 0, 154146, 0, 0, 0
    OtherInvesting      = 8521, 5009, 658, 1939, 3250
    OperatingCashFlow   = 1602477, 2272713, 2296164, 589278, 209722
    Repurchases         = 1178349, 1636879, 558652, 695105, 715672
    DilutedWeightedAvg  = 119068, 123935, 127060, 114201, 120262
}

# Cash flow statement signs. Positive values are cash sources.
$changes = [ordered]@{
    Receivables         = -65755, 1626, 6580, 20370, -15929
    Inventory           = -188710, -156085, 66584, -14350, -237903
    PrepaidTaxes        = -170216, -2031, 1908, -132203, -140974
    OtherCurrentAssets  = 47779, -71789, 40587, 16308, 69037
    OtherNoncurrentAssets = -70351, -73205, -53280, -40626, -33330
    Payables            = 45856, -57044, 177367, 21715, 91154
    AccruedLiabilities  = 98421, 193139, -71734, -72446, -131640
    AccruedCompensation = -24737, -112110, 70327, -63487, -61249
    IncomeTaxesPayable  = -150496, 157205, -173196, 22805, -165214
    GiftCardLiability   = 41253, 42410, 84315, -37628, -59616
    NetLeaseChange      = 6884, 23501, 37535, 25201, -2776
    OtherLiabilities    = 20632, 2488, 12230, -299, -30885
}
$coreAccounts = 'Receivables', 'Inventory', 'OtherCurrentAssets', 'Payables', 'AccruedLiabilities', 'AccruedCompensation'

# USD thousands, except where indicated.
$tariffRefund = [decimal]134500
$tariffInterest = [decimal]4100
$tariffBenefitAfterTaxPerShare = [decimal]0.86
$q2DilutedSharesThousands = [decimal]112919
$q2Revenue = [decimal]2415631
$q2GrossProfit = [decimal]1461878
$q2OperatingIncome = [decimal]453653
$q2PriorRevenue = [decimal]2525219
$q2PriorGrossProfit = [decimal]1477202
$q2PriorOperatingIncome = [decimal]523814
$studioPretax = [decimal]98210
$studioAfterTax = [decimal]72125
$extraWeekRevenue = [decimal]163200
$commonSharesAug28 = [decimal]105594064
$exchangeableSharesAug28 = [decimal]5115961
$q2IncrementalDilutionShares = [decimal]21000
$cashAug2 = [decimal]1389737
$leaseCurrentAug2 = [decimal]366649
$leaseNoncurrentAug2 = [decimal]1774478
$inventoryAug2 = [decimal]1711450
$inventoryFY25 = [decimal]1700753
$inventoryFY24 = [decimal]1442081
$storeRevenue = [decimal]5049744, [decimal]5007872
$onlineRevenue = [decimal]4918697, [decimal]4570446
$otherChannelRevenue = [decimal]1134159, [decimal]1009808
$usRevenue = [decimal]6328380, [decimal]6483183
$storesAtYearEnd = [decimal]811, [decimal]767
$salesPerSquareFoot = [decimal]1426, [decimal]1574
$segmentNames = 'Americas', 'China Mainland', 'Rest of World'
$segmentRevenueFY25 = 7847044, 1754799, 1500757
$segmentRevenueFY24 = 7928156, 1361337, 1298633
$segmentOpFY25 = 2560658, 701123, 345901
$segmentOpFY24 = 3015557, 509859, 314946
$segmentRevenueH126 = 3237982, 885490, 763762
$segmentRevenueH125 = 3432775, 760999, 702105
$segmentOpH126 = 1002893, 354339, 144396
$segmentOpH125 = 1208725, 306125, 154099
$corporateFY25 = [decimal]1397067
$corporateFY24 = [decimal]1334665
$corporateH126 = [decimal]771029
$corporateH125 = [decimal]706510
$fy25ExecutiveTransition = [decimal]15200
$fy25ProxyContest = [decimal]5100
$fy25Q4OperatingIncome = [decimal]812290
$fy22OperatingIncome = [decimal]1328408
$fy22StudioObsolescence = [decimal]62928
$fy22StudioImpairments = [decimal]407913
$fy22DisposalGain = [decimal]10180
$fy22CoreCashChanges = -58987, -573438, -54833, -107280, 65364, 47254

$factor = [decimal]1
for ($period = 0; $period -lt 2; $period++) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Decimal calculation check failed.' }
Write-Output 'Decimal check passed: 121 discounted at 10% for two years equals 100.'

function Get-TrailingAmount($values) {
    return ([decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4])
}

$allOperatingInvestment = [decimal[]]::new(5)
$coreInvestment = [decimal[]]::new(5)
for ($column = 0; $column -lt 5; $column++) {
    foreach ($account in $changes.Keys) { $allOperatingInvestment[$column] -= [decimal]$changes[$account][$column] }
    foreach ($account in $coreAccounts) { $coreInvestment[$column] -= [decimal]$changes[$account][$column] }
}
if (($allOperatingInvestment[4] - $allOperatingInvestment[3]) -ne [decimal]464685) {
    throw 'H1 changes in operating assets and liabilities do not reconcile to the filed cash-flow discussion.'
}
$filing['CoreWCInvestment'] = $coreInvestment
$filing['AllOperatingAssetLiabilityInvestment'] = $allOperatingInvestment
$filing['CashFlowBeforeAcquisitions'] = foreach ($column in 0..4) { [decimal]$filing.OperatingCashFlow[$column] - [decimal]$filing.Capex[$column] }

$filing.GetEnumerator() | ForEach-Object {
    $values = $_.Value
    $ttm = Get-TrailingAmount $values
    if ($_.Key -eq 'DilutedWeightedAvg') {
        $ttm = [decimal]$values[0] + ([decimal]$values[3] - [decimal]$values[4]) / [decimal]2
    }
    [pscustomobject]@{ Line = $_.Key; TTM = $ttm; FY25 = $values[0]; FY24 = $values[1]; FY23 = $values[2]; H126 = $values[3]; H125 = $values[4] }
} | Format-Table -AutoSize

$ttmRevenue = Get-TrailingAmount $filing.Revenue
$ttmGrossProfit = Get-TrailingAmount $filing.GrossProfit
$ttmOperatingIncome = Get-TrailingAmount $filing.OperatingIncome
$ttmNetIncome = Get-TrailingAmount $filing.NetIncome
$ttmOperatingCash = Get-TrailingAmount $filing.OperatingCashFlow
$estimatedNetRefund = $tariffBenefitAfterTaxPerShare * $q2DilutedSharesThousands
$ttmAdjustedOperatingIncome = $ttmOperatingIncome - $tariffRefund
$ttmAmericasOperatingIncome = [decimal]$segmentOpFY25[0] + [decimal]$segmentOpH126[0] - [decimal]$segmentOpH125[0]
$ttmAmericasRevenue = [decimal]$segmentRevenueFY25[0] + [decimal]$segmentRevenueH126[0] - [decimal]$segmentRevenueH125[0]

[pscustomobject]@{
    TTMReportedOperatingMarginPct = $ttmOperatingIncome / $ttmRevenue * 100
    TTMOperatingIncomeExRefund = $ttmAdjustedOperatingIncome
    TTMOperatingMarginExRefundPct = $ttmAdjustedOperatingIncome / $ttmRevenue * 100
    TTMGrossMarginExRefundPct = ($ttmGrossProfit - $tariffRefund) / $ttmRevenue * 100
    TTMNetIncomeExRefundAndInterestApprox = $ttmNetIncome - $estimatedNetRefund
    TTMCashFlowExRefundAndInterestBeforeTaxTiming = $ttmOperatingCash - $tariffRefund - $tariffInterest
    Q2GrossMarginExRefundPct = ($q2GrossProfit - $tariffRefund) / $q2Revenue * 100
    Q2PriorGrossMarginPct = $q2PriorGrossProfit / $q2PriorRevenue * 100
    Q2OperatingMarginExRefundPct = ($q2OperatingIncome - $tariffRefund) / $q2Revenue * 100
    Q2PriorOperatingMarginPct = $q2PriorOperatingIncome / $q2PriorRevenue * 100
    Q2OperatingIncomeExRefund = $q2OperatingIncome - $tariffRefund
    FY23AdjustedOperatingIncome = [decimal]$filing.OperatingIncome[2] + $studioPretax
    FY23AdjustedNetIncome = [decimal]$filing.NetIncome[2] + $studioAfterTax
    FY25OperatingIncomeExTransitionAndProxy = [decimal]$filing.OperatingIncome[0] + $fy25ExecutiveTransition + $fy25ProxyContest
    FY22AdjustedOperatingIncome = $fy22OperatingIncome + $fy22StudioObsolescence + $fy22StudioImpairments - $fy22DisposalGain
    FY22CoreWCInvestment = -([decimal]$fy22CoreCashChanges[0] + $fy22CoreCashChanges[1] + $fy22CoreCashChanges[2] + $fy22CoreCashChanges[3] + $fy22CoreCashChanges[4] + $fy22CoreCashChanges[5])
    FY25Q4ShareOfAnnualOperatingIncomePct = $fy25Q4OperatingIncome / $filing.OperatingIncome[0] * 100
    FY25OperatingMarginPct = [decimal]$filing.OperatingIncome[0] / $filing.Revenue[0] * 100
    FY24OperatingMarginPct = [decimal]$filing.OperatingIncome[1] / $filing.Revenue[1] * 100
    FY25RevenueGrowthPct = ([decimal]$filing.Revenue[0] / $filing.Revenue[1] - 1) * 100
    FY25RevenueGrowthExExtraWeekPct = ($filing.Revenue[0] / ([decimal]$filing.Revenue[1] - $extraWeekRevenue) - 1) * 100
    H1OperatingAssetLiabilityCashFlowImprovement = $allOperatingInvestment[4] - $allOperatingInvestment[3]
    H1CoreWorkingCapitalCashFlowImprovement = $coreInvestment[4] - $coreInvestment[3]
    TTMEffectiveTaxRatePct = (Get-TrailingAmount $filing.TaxExpense) / (Get-TrailingAmount $filing.PretaxIncome) * 100
    FY25InventoryGrowthPct = ($inventoryFY25 / $inventoryFY24 - 1) * 100
    InventoryAug2 = $inventoryAug2
    USRevenueShareFY25Pct = $usRevenue[0] / $filing.Revenue[0] * 100
    USRevenueGrowthFY25Pct = ($usRevenue[0] / $usRevenue[1] - 1) * 100
    StoreRevenueShareFY25Pct = $storeRevenue[0] / $filing.Revenue[0] * 100
    OnlineRevenueShareFY25Pct = $onlineRevenue[0] / $filing.Revenue[0] * 100
    OtherChannelShareFY25Pct = $otherChannelRevenue[0] / $filing.Revenue[0] * 100
    StoreRevenuePerYearEndStoreFY25 = $storeRevenue[0] / $storesAtYearEnd[0]
    StoreRevenuePerYearEndStoreFY24 = $storeRevenue[1] / $storesAtYearEnd[1]
    SalesPerSquareFootChangePct = ($salesPerSquareFoot[0] / $salesPerSquareFoot[1] - 1) * 100
    CommonEquivalentSharesAug28 = $commonSharesAug28 + $exchangeableSharesAug28
    EstimatedDilutedCommonEquivalentShares = $commonSharesAug28 + $exchangeableSharesAug28 + $q2IncrementalDilutionShares
    CashAug2 = $cashAug2
    LeaseLiabilitiesAug2 = $leaseCurrentAug2 + $leaseNoncurrentAug2
    TTMAmericasMarginExRefundPct = ($ttmAmericasOperatingIncome - $tariffRefund) / $ttmAmericasRevenue * 100
    TTMCorporateCosts = $corporateFY25 + $corporateH126 - $corporateH125
    FY25CorporateCostsPctOfRevenue = $corporateFY25 / $filing.Revenue[0] * 100
    FY24CorporateCostsPctOfRevenue = $corporateFY24 / $filing.Revenue[1] * 100
} | Format-List

for ($index = 0; $index -lt $segmentNames.Count; $index++) {
    $currentRevenue = [decimal]$segmentRevenueH126[$index]
    $priorRevenue = [decimal]$segmentRevenueH125[$index]
    $currentOp = [decimal]$segmentOpH126[$index]
    $priorOp = [decimal]$segmentOpH125[$index]
    $annualRevenue = [decimal]$segmentRevenueFY25[$index]
    $annualPriorRevenue = [decimal]$segmentRevenueFY24[$index]
    [pscustomobject]@{
        Segment = $segmentNames[$index]
        FY25RevenueGrowthPct = ($annualRevenue / $annualPriorRevenue - 1) * 100
        FY25MarginPct = [decimal]$segmentOpFY25[$index] / $annualRevenue * 100
        FY24MarginPct = [decimal]$segmentOpFY24[$index] / $annualPriorRevenue * 100
        H126RevenueGrowthPct = ($currentRevenue / $priorRevenue - 1) * 100
        H126MarginPct = $currentOp / $currentRevenue * 100
        H125MarginPct = $priorOp / $priorRevenue * 100
        H126MarginExRefundPct = ($currentOp - ($tariffRefund * [decimal]($index -eq 0))) / $currentRevenue * 100
    }
}
