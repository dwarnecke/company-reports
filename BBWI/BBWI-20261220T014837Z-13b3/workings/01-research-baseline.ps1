$ErrorActionPreference = 'Stop'

# USD millions except shares (millions), percentages and per-share prices.
# Annual statements: FY25 10-K Item 8; interim statements: Q3 FY26 10-Q Item 1.
$annual = @(
    [ordered]@{ Period='FY2025'; Revenue=7291; EBIT=1126; NetIncome=649; DA=254; Capex=237; AR=25; Inventory=37; APAndOther=111; SBC=31; CFO=1102; Interest=276; Buybacks=401; Dividends=167; AssetProceeds=9 },
    [ordered]@{ Period='FY2024'; Revenue=7307; EBIT=1266; NetIncome=798; DA=282; Capex=226; AR=18; Inventory=-26; APAndOther=-50; SBC=40; CFO=886; Interest=312; Buybacks=401; Dividends=177; AssetProceeds=40 },
    [ordered]@{ Period='FY2023'; Revenue=7429; EBIT=1285; NetIncome=878; DA=269; Capex=298; AR=2; Inventory=-2; APAndOther=-109; SBC=43; CFO=954; Interest=345; Buybacks=148; Dividends=182; AssetProceeds=0 }
)
$priorYtd = @{ Revenue=4567; EBIT=527; NetIncome=246; DA=191; Capex=174; AR=36; Inventory=-516; APAndOther=390; SBC=25; CFO=225; Interest=208; Buybacks=344; Dividends=126; AssetProceeds=9 }
$latestYtd = @{ Revenue=4469; EBIT=555; NetIncome=339; DA=177; Capex=155; AR=3; Inventory=-582; APAndOther=475; SBC=17; CFO=251; Interest=190; Buybacks=59; Dividends=120; AssetProceeds=8 }
$cash = 318
$availableABL = 741
$priorSeasonalABL = 473
$bookDebt = 3367
$notePrincipal = @(444,232,844,284,802,575,201)
$noteRates = @(.0525,.075,.06625,.0695,.06875,.0675,.076)
$coverShares = 197.824759
$incrementalAwardShares = 1
$interchangeInEBIT = 88
$tariffRefundInEBIT = 80
$tariffRefundAndInterestCash = 85
$transformationAnnual = 15
$leadershipTransitionAnnual = 15
$transformationLatestYtd = 30
$transformationsPriorYtd = 0
$supplierFinanceCurrent = 321
$supplierFinancePriorYear = 231
$sellingSquareFeetCurrent = 5576
$sellingSquareFeetPriorYear = 5498
$nonUSAnnual = 707
$nonUSLatestYtd = 487
$nonUSPriorYtd = 461
$taxForOperatingReturn = .25
# AR, inventory, net PP&E, goodwill, trade name from FY22/FY24/FY25 10-Ks and Q3 10-Q.
$assets = @{
    FY2022 = @(226,709,1193,628,165)
    FY2023 = @(224,710,1220,628,165)
    FY2024 = @(205,734,1127,628,165)
    FY2025 = @(180,699,1127,628,165)
    Q32025 = @(169,1251,1142,628,165)
    Q32026 = @(177,1281,1103,628,165)
}
$greatRecessionSales = @(2556,2494,2374,2383,2515,2674)
$greatRecessionEBIT = @(456,330,215,358,464,513)
$recessionRestated2007EBIT = 302
$pandemicPeak = @(7882,2009)
$modernDownturnSales = @(7882,7560,7429,7307,7291)
$modernDownturnEBIT = @(2009,1376,1285,1266,1126)
$yankeeSales = @(708.0,681.1)
$yankeeGrossProfit = @(373.0,404.3)
$industryRealCare2008 = 102.671
$industryRealCare2009 = 100.649
$operatingLeaseCurrent = 198
$operatingLeaseLongTerm = 914
$eastonsTaxPaymentsFY2024 = 65

$trailing = [ordered]@{Period='TTM'}
foreach ($key in $latestYtd.Keys) {
    $trailing[$key] = $annual[0][$key] + $latestYtd[$key] - $priorYtd[$key]
}
foreach ($period in @($trailing) + $annual) {
    $period['WCInvestment'] = -($period.AR + $period.Inventory + $period.APAndOther)
    $period['CFOlessCapex'] = $period.CFO - $period.Capex
    $period['OperatingMarginPct'] = [math]::Round(100 * $period.EBIT / $period.Revenue, 2)
    [pscustomobject]$period | Format-List
}

$principal = ($notePrincipal | Measure-Object -Sum).Sum
$coupons = 0
for ($i = 0; $i -lt $notePrincipal.Length; $i++) { $coupons += $notePrincipal[$i] * $noteRates[$i] }
$underlyingEBIT = $trailing.EBIT - $interchangeInEBIT - $tariffRefundInEBIT
$transformation = $transformationAnnual + $transformationLatestYtd - $transformationsPriorYtd
$supplierFinanceChange = $supplierFinanceCurrent - $supplierFinancePriorYear
[pscustomobject]@{
    DilutedShares = $coverShares + $incrementalAwardShares
    Principal = $principal
    BookDebt = $bookDebt
    NetPrincipalDebt = $principal - $cash
    CashPlusABL = $cash + $availableABL
    ABLAvailabilityPriorFiscalYearEnd = $priorSeasonalABL
    PrincipalDueThrough2028 = $notePrincipal[0]
    PrincipalDueThrough2030 = $notePrincipal[0] + $notePrincipal[1] + $notePrincipal[2]
    AnnualCoupons = [math]::Round($coupons, 2)
    ReportedEBITCoverage = [math]::Round($trailing.EBIT / $trailing.Interest, 2)
    UnderlyingEBITCoverage = [math]::Round($underlyingEBIT / $trailing.Interest, 2)
    UnderlyingEBIT = $underlyingEBIT
    UnderlyingEBITMarginPct = [math]::Round(100 * $underlyingEBIT / $trailing.Revenue, 2)
    FullyAdjustedEBIT = $underlyingEBIT + $transformation
    FullyAdjustedEBITMarginPct = [math]::Round(100 * ($underlyingEBIT + $transformation) / $trailing.Revenue, 2)
    FundsAfterCapexExcludingSpecialReceipts = $trailing.CFOlessCapex - $interchangeInEBIT - $tariffRefundAndInterestCash
    FundsAfterCapexExcludingSpecialReceiptsAndSCFChange = $trailing.CFOlessCapex - $interchangeInEBIT - $tariffRefundAndInterestCash - $supplierFinanceChange
    YearOverYearSellingSpacePct = [math]::Round(100 * ($sellingSquareFeetCurrent / $sellingSquareFeetPriorYear - 1),2)
    TrailingUSSales = $trailing.Revenue - ($nonUSAnnual + $nonUSLatestYtd - $nonUSPriorYtd)
    OperatingLeaseLiabilities = $operatingLeaseCurrent + $operatingLeaseLongTerm
    FY2024CashAfterCapexExcludingEastonTax = $annual[1].CFOlessCapex + $eastonsTaxPaymentsFY2024
} | Format-List

$returns = @(
    @{ Period='FY2023'; Begin='FY2022'; End='FY2023'; EBIT=$annual[2].EBIT },
    @{ Period='FY2024'; Begin='FY2023'; End='FY2024'; EBIT=$annual[1].EBIT },
    @{ Period='FY2025'; Begin='FY2024'; End='FY2025'; EBIT=$annual[0].EBIT + $transformationAnnual + $leadershipTransitionAnnual },
    @{ Period='TTM'; Begin='Q32025'; End='Q32026'; EBIT=$underlyingEBIT }
)
$returnResults = foreach ($period in $returns) {
    $beginning = ($assets[$period.Begin] | Measure-Object -Sum).Sum
    $ending = ($assets[$period.End] | Measure-Object -Sum).Sum
    $average = ($beginning + $ending) / 2
    [pscustomobject]@{ Period=$period.Period; OperatingEBIT=$period.EBIT; AverageOperatingAssets=$average; AfterTaxOperatingReturnPct=[math]::Round(100 * $period.EBIT * (1 - $taxForOperatingReturn) / $average,2) }
}
$returnResults | Format-Table -AutoSize

$oldMargins = for ($i = 0; $i -lt $greatRecessionSales.Length; $i++) { 100 * $greatRecessionEBIT[$i] / $greatRecessionSales[$i] }
$modernMargins = for ($i = 0; $i -lt $modernDownturnSales.Length; $i++) { 100 * $modernDownturnEBIT[$i] / $modernDownturnSales[$i] }
$modernMargins += 100 * ($underlyingEBIT + $transformation) / $trailing.Revenue
[pscustomobject]@{
    OldMarginsPct = ($oldMargins | ForEach-Object { [math]::Round($_,2) }) -join ', '
    OldFullCycleMarginPct = [math]::Round(($oldMargins | Measure-Object -Average).Average,2)
    Old2007RestatedMarginPct = [math]::Round(100 * $recessionRestated2007EBIT / $greatRecessionSales[1],2)
    OldPeakToTroughSalesPct = [math]::Round(100 * ($greatRecessionSales[2] / $greatRecessionSales[0] - 1),2)
    OldPeakToTroughMarginPoints = [math]::Round($oldMargins[0] - $oldMargins[2],2)
    Yankee2007And2009GrossMarginPct = ($yankeeSales | ForEach-Object -Begin { $i=0 } -Process { [math]::Round(100 * $yankeeGrossProfit[$i] / $_,2); $i++ }) -join ', '
    IndustryRealCare2008To2009Pct = [math]::Round(100 * ($industryRealCare2009 / $industryRealCare2008 - 1),2)
    ModernMarginsPct = ($modernMargins | ForEach-Object { [math]::Round($_,2) }) -join ', '
    ModernAvePeakToLatestPct = [math]::Round(($modernMargins | Measure-Object -Average).Average,2)
    ModernPeakToLatestSalesPct = [math]::Round(100 * ($trailing.Revenue / $pandemicPeak[0] - 1),2)
    ModernPeakToLatestMarginPoints = [math]::Round($modernMargins[0] - $modernMargins[-1],2)
} | Format-List
