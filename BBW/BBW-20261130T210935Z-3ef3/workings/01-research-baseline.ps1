$ErrorActionPreference = 'Stop'

# Monetary inputs are USD thousands unless identified otherwise.
# Build-A-Bear FY2025 Form 10-K, consolidated statements and Notes 2, 3, 15.
# Q2 FY2026 Form 10-Q, consolidated statements, Notes 2, 6, 9, 11 and MD&A.
# FY2023, FY2022 and FY2020 Forms 10-K, consolidated statements, for the older comparison.
# Working capital inputs use cash flow signs and follow this order:
# inventories, receivables, prepaid and other assets, payables and accrued expenses,
# gift cards and customer deposits, deferred revenue. Operating leases are separate.
$periods = [ordered]@{
    FY25 = @{ Revenue=529832; GrossProfit=295629; SGA=229203; Pretax=67227; NetIncome=52203; DA=14952; Capex=25545; SBC=2930; CFO=65052; FilmCashFlow=-272; LeaseCashFlow=-698; DilutedShares=13083436; WorkingCapital=@(-11317,-5433,3340,8021,-586,1147) }
    FY24 = @{ Revenue=496404; GrossProfit=272518; SGA=206238; Pretax=67141; NetIncome=51785; DA=14772; Capex=19317; SBC=2175; CFO=47087; FilmCashFlow=513; LeaseCashFlow=-3302; DilutedShares=13621075; WorkingCapital=@(-6550,-7742,-750,-3480,-2298,427) }
    FY23 = @{ Revenue=486114; GrossProfit=264392; SGA=198992; Pretax=66329; NetIncome=52805; DA=13657; Capex=18295; SBC=2089; CFO=64310; FilmCashFlow=-1913; LeaseCashFlow=-5175; DilutedShares=14471875; WorkingCapital=@(7102,5870,6776,-11083,-1310,-2987) }
    FY22 = @{ Revenue=467937; GrossProfit=245872; SGA=183929; Pretax=61924; NetIncome=47985; DA=12482; Capex=13634; SBC=2559; CFO=47276; FilmCashFlow=-2453; LeaseCashFlow=-5899; DilutedShares=15249819; WorkingCapital=@(357,-3045,-6067,-335,-1485,2895) }
    FY21 = @{ Revenue=411522; GrossProfit=217955; SGA=167250; Pretax=50710; NetIncome=47265; DA=12276; Capex=8130; SBC=2631; CFO=28077; LeaseCashFlow=-8193; DilutedShares=16122583; WorkingCapital=@(-25126,-3233,-2579,9561,1917,1371) }
    FY20 = @{ Revenue=255310; GrossProfit=97409; SGA=117585; Pretax=-20186; NetIncome=-22983; DA=13292; Capex=5046; SBC=1525; CFO=13386; LeaseCashFlow=201; WorkingCapital=@(6785,2747,-2063,4028,-1209,-471) }
    FY19 = @{ Revenue=338543; GrossProfit=153623; SGA=152047; Pretax=1561; NetIncome=261; DA=13705; Capex=12384; SBC=2877; CFO=21609; LeaseCashFlow=-490; WorkingCapital=@(5053,-805,5839,-2439,-1369,-615) }
    H126 = @{ Revenue=240561; GrossProfit=142361; SGA=107536; Pretax=35511; NetIncome=27059; DA=8114; Capex=15421; SBC=-189; CFO=26146; FilmCashFlow=-66; LeaseCashFlow=-399; DilutedShares=12526722; WorkingCapital=@(881,5066,-1730,-9813,-1482,-1399) }
    H125 = @{ Revenue=252642; GrossProfit=144498; SGA=109955; Pretax=34949; NetIncome=27686; DA=7368; Capex=6328; SBC=1172; CFO=32017; FilmCashFlow=0; LeaseCashFlow=-481; DilutedShares=13142443; WorkingCapital=@(-11240,2928,2950,3657,-1513,-83) }
}

# Revenue, reported gross profit, and reported contribution before overhead.
$segments = [ordered]@{
    DTC = @{ FY25=@(485956,272727,125995); FY24=@(460325,253125,119049); H126=@(220010,130690,59843); H125=@(234224,134101,65566) }
    Commercial = @{ FY25=@(38750,21551,20589); FY24=@(31387,17948,16782); H126=@(19034,11232,10142); H125=@(16251,9818,9625) }
    Franchising = @{ FY25=@(5126,1351,1351); FY24=@(4692,1445,1445); H126=@(1517,439,133); H125=@(2167,579,579) }
}
$overhead = @{ FY25=81509; FY24=70996; H126=35293; H125=41227 }
$quarterRetailRevenue = [decimal]106544
$priorQuarterRetailRevenue = [decimal]114635
$quarterRetailCost = [decimal]48982
$priorQuarterRetailCost = [decimal]48552
$quarterPretax = [decimal]11631
$priorQuarterPretax = [decimal]15318
$quarterRevenue = [decimal]115291
$priorQuarterRevenue = [decimal]124247
$priorYearRefund = [decimal]7000
$initialRefundCostCredit = [decimal]10400
$inventoryRelatedRefund = [decimal]2800
$h126AdjustedNetIncome = [decimal]21721
$fy25FourthQuarterRevenue = [decimal]154500
$reportedSeptemberShares = [decimal]12319335
$latestQuarterBasicShares = [decimal]12420379
$latestQuarterDilutedShares = [decimal]12431533
$fy25SecondHalfWeeks = [decimal]26
$fy25FirstHalfWeeks = [decimal]26
$fy26FirstHalfWeeks = [decimal]26
$fy25FullWeeks = $fy25SecondHalfWeeks + $fy25FirstHalfWeeks
$fy25NorthAmericaSales = [decimal]451218

$checkFactor = [decimal]1
for ($year = 0; $year -lt 2; $year++) {
    $checkFactor *= [decimal]1.10
}
if ([decimal]121 / $checkFactor -ne [decimal]100) {
    throw 'Known decimal calculation failed.'
}

$results = [ordered]@{}
foreach ($entry in $periods.GetEnumerator()) {
    $inputs = $entry.Value
    $workingCapitalCashFlow = [decimal]0
    foreach ($change in $inputs.WorkingCapital) {
        $workingCapitalCashFlow += [decimal]$change
    }
    $periodResult = [ordered]@{}
    foreach ($metric in $inputs.Keys | Where-Object { $_ -ne 'WorkingCapital' }) {
        $periodResult[$metric] = [decimal]$inputs[$metric]
    }
    $periodResult.OperatingIncome = [decimal]$inputs.GrossProfit - [decimal]$inputs.SGA
    $periodResult.WorkingCapitalInvestment = -$workingCapitalCashFlow
    $periodResult.CFOAfterCapex = [decimal]$inputs.CFO - [decimal]$inputs.Capex
    $results[$entry.Key] = $periodResult
}

$ttm = [ordered]@{}
foreach ($metric in $results.FY25.Keys | Where-Object { $_ -ne 'DilutedShares' }) {
    $ttm[$metric] = $results.FY25[$metric] + $results.H126[$metric] - $results.H125[$metric]
}
$ttm.DilutedShares = (
    $results.FY25.DilutedShares * $fy25FullWeeks -
    $results.H125.DilutedShares * $fy25FirstHalfWeeks +
    $results.H126.DilutedShares * $fy26FirstHalfWeeks
) / ($fy25SecondHalfWeeks + $fy26FirstHalfWeeks)
$fullRefundCostCredit = $initialRefundCostCredit + $inventoryRelatedRefund

$segmentResults = foreach ($period in @('FY25','FY24','H126','H125')) {
    $contributionTotal = [decimal]0
    foreach ($entry in $segments.GetEnumerator()) {
        $data = $entry.Value[$period]
        $contributionTotal += [decimal]$data[2]
        [pscustomobject]@{
            Period = $period
            Segment = $entry.Key
            Revenue = $data[0]
            GrossMarginPct = [decimal]100 * [decimal]$data[1] / [decimal]$data[0]
            Contribution = $data[2]
            ContributionMarginPct = [decimal]100 * [decimal]$data[2] / [decimal]$data[0]
        }
    }
    if ($contributionTotal - [decimal]$overhead[$period] -ne $results[$period].OperatingIncome) {
        throw "Segment contribution does not reconcile for $period."
    }
}

$results.TTM = $ttm
foreach ($entry in $results.GetEnumerator()) {
    $display = [ordered]@{ Period = $entry.Key }
    foreach ($metric in $entry.Value.Keys | Sort-Object) {
        $display[$metric] = $entry.Value[$metric]
    }
    $display.OperatingMarginPct = [decimal]100 * $entry.Value.OperatingIncome / $entry.Value.Revenue
    [pscustomobject]$display | Format-List | Out-String -Width 160 | Write-Output
}
$segmentResults | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
[pscustomobject]@{
    H126GrossMarginPct = [decimal]100 * $results.H126.GrossProfit / $results.H126.Revenue
    H125GrossMarginPct = [decimal]100 * $results.H125.GrossProfit / $results.H125.Revenue
    H126RetailMarginExPriorRefundPct = [decimal]100 * ([decimal]$segments.DTC.H126[1] - $priorYearRefund) / [decimal]$segments.DTC.H126[0]
    H126PriorRefundRetailMarginBps = [decimal]10000 * $priorYearRefund / [decimal]$segments.DTC.H126[0]
    H126PriorRefundConsolidatedMarginBps = [decimal]10000 * $priorYearRefund / $results.H126.Revenue
    H126OperatingIncomeExPriorRefund = $results.H126.OperatingIncome - $priorYearRefund
    H126OperatingIncomeExFullRefund = $results.H126.OperatingIncome - $fullRefundCostCredit
    TTMEbitda = $ttm.OperatingIncome + $ttm.DA
    TTMOperatingIncomeExPriorRefund = $ttm.OperatingIncome - $priorYearRefund
    TTMOperatingIncomeExFullRefund = $ttm.OperatingIncome - $fullRefundCostCredit
    TTMOperatingMarginExPriorRefundPct = [decimal]100 * ($ttm.OperatingIncome - $priorYearRefund) / $ttm.Revenue
    TTMOperatingMarginExFullRefundPct = [decimal]100 * ($ttm.OperatingIncome - $fullRefundCostCredit) / $ttm.Revenue
    TTMNetIncomeExPriorRefund = $ttm.NetIncome + $h126AdjustedNetIncome - $results.H126.NetIncome
    TTMCFOExRefundPrincipal = $ttm.CFO - $fullRefundCostCredit
    TTMReportedCFOAfterCapexExRefundPrincipal = $ttm.CFOAfterCapex - $fullRefundCostCredit
    Q2RetailMarginPct = [decimal]100 * ($quarterRetailRevenue - $quarterRetailCost) / $quarterRetailRevenue
    PriorQ2RetailMarginPct = [decimal]100 * ($priorQuarterRetailRevenue - $priorQuarterRetailCost) / $priorQuarterRetailRevenue
    Q2PretaxChangePct = [decimal]100 * ($quarterPretax - $priorQuarterPretax) / $priorQuarterPretax
    Q2RevenueChangePct = [decimal]100 * ($quarterRevenue - $priorQuarterRevenue) / $priorQuarterRevenue
    FY25NorthAmericaRevenuePct = [decimal]100 * $fy25NorthAmericaSales / $results.FY25.Revenue
    FY25FourthQuarterRevenuePct = [decimal]100 * $fy25FourthQuarterRevenue / $results.FY25.Revenue
    DilutedPointInTimeProxy = $reportedSeptemberShares + $latestQuarterDilutedShares - $latestQuarterBasicShares
} | Format-List | Out-String -Width 160 | Write-Output
