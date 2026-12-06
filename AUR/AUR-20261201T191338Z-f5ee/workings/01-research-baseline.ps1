$ErrorActionPreference = 'Stop'

# Aurora FY2025 Form 10-K and September 2026 Form 10-Q. USD millions.
$periods = [ordered]@{
    FY2025 = @{ Revenue=3; CostOfRevenue=17; RD=745; SGA=142; EBIT=-901; NetIncome=-816; DA=30; Capex=31; SBC=188; OtherAssetsCF=-9; OtherLiabilitiesCF=67; LeaseLiabilitiesCF=-29; OCF=-581; DerivativeIncome=29; OtherIncome=56; ShareIssuanceProceeds=916; EquityAwardTaxes=79 }
    FY2024 = @{ Revenue=0; CostOfRevenue=0; RD=676; SGA=110; EBIT=-786; NetIncome=-748; DA=21; Capex=34; SBC=144; OtherAssetsCF=-22; OtherLiabilitiesCF=-3; LeaseLiabilitiesCF=-26; OCF=-611; DerivativeIncome=-24; OtherIncome=62; ShareIssuanceProceeds=497; EquityAwardTaxes=2 }
    FY2023 = @{ Revenue=0; CostOfRevenue=0; RD=716; SGA=119; EBIT=-835; NetIncome=-796; DA=21; Capex=15; SBC=160; OtherAssetsCF=1; OtherLiabilitiesCF=22; LeaseLiabilitiesCF=-25; OCF=-598; DerivativeIncome=-20; OtherIncome=59; ShareIssuanceProceeds=840; EquityAwardTaxes=7 }
    YTD2026 = @{ Revenue=6; CostOfRevenue=21; RD=609; SGA=143; EBIT=-767; NetIncome=-727; DA=18; Capex=92; SBC=160; OtherAssetsCF=-2; OtherLiabilitiesCF=2; LeaseLiabilitiesCF=-19; OCF=-554; DerivativeIncome=-4; OtherIncome=44; ShareIssuanceProceeds=293; EquityAwardTaxes=67 }
    YTD2025 = @{ Revenue=2; CostOfRevenue=11; RD=551; SGA=103; EBIT=-663; NetIncome=-610; DA=17; Capex=23; SBC=140; OtherAssetsCF=-6; OtherLiabilitiesCF=46; LeaseLiabilitiesCF=-21; OCF=-435; DerivativeIncome=12; OtherIncome=41; ShareIssuanceProceeds=896; EquityAwardTaxes=66 }
}

# FY2022 comparatives and Toyota collaboration receipts, FY2024 Form 10-K.
$fy2022OperatingLoss = [decimal]-1852
$fy2022GoodwillImpairment = [decimal]1114
$fy2022CollaborationRevenue = [decimal]68
$fy2022CollaborationReceipts = [decimal]100
$fy2022OCF = [decimal]-508
$fy2022Capex = [decimal]15
$fy2022OtherAssetsCF = [decimal]47
$fy2022OtherLiabilitiesCF = [decimal]-10

# 10-Q cover counts as of October 21 and September 30 Note 6 awards.
# October 27 reference price from the October 28 Form 424B5 cover.
$classA = [decimal]1730329427
$classB = [decimal]290118430
$yearEndBasic2023M = [decimal]1529
$yearEndBasic2022M = [decimal]1166
$rsuM = [decimal]109
$optionM = [decimal]77
$optionStrike = [decimal]2.26
$earnoutM = [decimal]5
$referenceSharePrice = [decimal]5.12
$sharesPerMillion = [decimal]1000000
$classBVotes = [decimal]10

# September and December liquidity reported in MD&A.
$septemberCash = [decimal]141
$septemberShortInvestments = [decimal]893
$decemberCash = [decimal]221
$decemberShortInvestments = [decimal]1055
$decemberLongInvestments = [decimal]183
$quarterCashUseTarget = [decimal]250
$atmSep2026Net = [decimal]270
$atmSep2026Gross = [decimal]277
$atmOctGrossLimit = [decimal]1000

# ATA American Trucking Trends and Aurora Investor Day, slides 22, 41 and 45.
$ata2024RevenueB = [decimal]906
$ata2025RevenueB = [decimal]936.4
$ata2024TonsB = [decimal]11.27
$ata2025TonsB = [decimal]11.46
$taasPrice = [decimal]2.00
$taasMiles = [decimal]200000
$daasPrice = [decimal]0.85
$daasMiles = [decimal]250000
$conventionalTco = [decimal]2.50
$autonomousTco = [decimal]2.00
$atScaleSAMMilesB = [decimal]150
$currentSAMMultiple = [decimal]40

$factor = [decimal]1
for ($year = 1; $year -le 2; $year++) {
    $factor *= [decimal]1.1
}
if ([decimal]::Round([decimal]100 / $factor, 6) -ne [decimal]82.644628) {
    throw 'Known calculation failed. Present value of 100 in two years at 10% should round to 82.644628.'
}

$ttm = @{}
foreach ($key in $periods.FY2025.Keys) {
    $ttm[$key] = [decimal]$periods.FY2025[$key] + [decimal]$periods.YTD2026[$key] - [decimal]$periods.YTD2025[$key]
}
$allPeriods = [ordered]@{ TTM = $ttm }
foreach ($name in $periods.Keys) {
    $allPeriods[$name] = $periods[$name]
}

foreach ($name in $allPeriods.Keys) {
    $row = $allPeriods[$name]
    $grossProfit = [decimal]$row.Revenue - [decimal]$row.CostOfRevenue
    $grossMarginPct = if ($row.Revenue -ne 0) { [decimal]::Round(100 * $grossProfit / [decimal]$row.Revenue, 1) }
    $wcInvestment = -([decimal]$row.OtherAssetsCF + [decimal]$row.OtherLiabilitiesCF)
    $reportedCashFlowAfterCapex = [decimal]$row.OCF - [decimal]$row.Capex
    if ($grossProfit - [decimal]$row.RD - [decimal]$row.SGA -ne [decimal]$row.EBIT) {
        throw "Operating income does not reconcile in $name."
    }
    if ([decimal]$row.EBIT + [decimal]$row.DerivativeIncome + [decimal]$row.OtherIncome -ne [decimal]$row.NetIncome) {
        throw "Net income does not reconcile in $name."
    }
    "${name}: gross profit $grossProfit; gross margin % $grossMarginPct; working capital investment (excluding leases) $wcInvestment; CFO less capex $reportedCashFlowAfterCapex"
    ($row.GetEnumerator() | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join ', '
}

$basicM = ($classA + $classB) / $sharesPerMillion
$incrementalOptionM = $optionM * [math]::Max([decimal]0, [decimal]1 - $optionStrike / $referenceSharePrice)
$fullyDilutedTreasuryM = $basicM + $rsuM + $incrementalOptionM
$grossAwardM = $basicM + $rsuM + $optionM
$classBVotePct = 100 * ($classBVotes * $classB) / ($classA + $classBVotes * $classB)
$shareGrowthFrom2023Pct = 100 * ($basicM / $yearEndBasic2023M - 1)
$shareGrowthFrom2022Pct = 100 * ($basicM / $yearEndBasic2022M - 1)
$septemberLiquidity = $septemberCash + $septemberShortInvestments
$decemberLiquidity = $decemberCash + $decemberShortInvestments + $decemberLongInvestments
$sourcedQuarterRunRateMonths = 3 * $septemberLiquidity / $quarterCashUseTarget
$ttmRunRateMonths = 12 * $septemberLiquidity / (-$ttm.OCF + $ttm.Capex)
$cumulativeRD = [decimal]$periods.FY2023.RD + [decimal]$periods.FY2024.RD + [decimal]$periods.FY2025.RD + [decimal]$periods.YTD2026.RD

[pscustomobject][ordered]@{
    BasicClassAEquivalentMillions = $basicM
    IncrementalTreasuryOptionMillions = $incrementalOptionM
    IllustrativeTreasuryDilutedMillionsBeforeEarnout = $fullyDilutedTreasuryM
    GrossAwardDilutedMillionsBeforeEarnout = $grossAwardM
    GrossAwardDilutedMillionsIncludingEarnout = $grossAwardM + $earnoutM
    GrossOptionExerciseProceedsMillions = $optionM * $optionStrike
    ClassBVotePercent = $classBVotePct
    ShareGrowthFrom2023YearEndPercent = $shareGrowthFrom2023Pct
    ShareGrowthFrom2022YearEndPercent = $shareGrowthFrom2022Pct
    SeptemberLiquidityMillions = $septemberLiquidity
    DecemberLiquidityMillions = $decemberLiquidity
    LiquidityChangeMillions = $septemberLiquidity - $decemberLiquidity
    SeptemberLiquidityAtTTMCashUseMonths = $ttmRunRateMonths
    SeptemberLiquidityAtQuarterCashUseTargetMonths = $sourcedQuarterRunRateMonths
    CumulativeRDExpense2023ToSeptember2026Millions = $cumulativeRD
    ATMSeptemberNetMillions = $atmSep2026Net
    ATMSeptemberGrossMillions = $atmSep2026Gross
    ATMOctoberAuthorizedGrossMillions = $atmOctGrossLimit
    ATATruckingRevenueGrowthPercent = 100 * ($ata2025RevenueB / $ata2024RevenueB - 1)
    ATATruckingTonnageGrowthPercent = 100 * ($ata2025TonsB / $ata2024TonsB - 1)
    IllustrativeTaaSAnnualRevenuePerTruck = $taasPrice * $taasMiles
    IllustrativeDaaSAnnualRevenuePerTruck = $daasPrice * $daasMiles
    IllustrativeDaaSCustomerSavingsPercent = 100 * (1 - $autonomousTco / $conventionalTco)
    ImpliedCurrentSAMMilesBillions = $atScaleSAMMilesB / $currentSAMMultiple
    FY2022OperatingLossExGoodwill = $fy2022OperatingLoss + $fy2022GoodwillImpairment
    FY2022OperatingLossExGoodwillAndToyotaRevenue = $fy2022OperatingLoss + $fy2022GoodwillImpairment - $fy2022CollaborationRevenue
    FY2022CFOAfterCapex = $fy2022OCF - $fy2022Capex
    FY2022CFOAfterCapexAndToyotaReceipts = $fy2022OCF - $fy2022Capex - $fy2022CollaborationReceipts
    FY2022WorkingCapitalInvestmentExcludingLeases = -($fy2022OtherAssetsCF + $fy2022OtherLiabilitiesCF)
} | Format-List
