$ErrorActionPreference = 'Stop'

# USD millions unless indicated. Share counts shown here are in millions.
# Q3 2026 Form 10-Q cover, balance sheet and Notes 5-10, FY2025 Form 10-K
# statement of equity and Note 5, plus October 28, 2026 Form 424B5 cover.
$classAShares = [decimal]1730.329427
$classBShares = [decimal]290.118430
$fiscal2022EndCommonShares = [decimal]1166
$unvestedRsus = [decimal]109
$optionCount = [decimal]77
$optionAverageStrike = [decimal]2.26
# ChartExchange, AUR Historical Prices, November 30, 2026 close.
$previousClose = [decimal]4.16
# Company-reported Nasdaq last sale on October 27, 2026 in Form 424B5.
$prospectusClose = [decimal]5.12
$cash = [decimal]141
$shortTermInvestments = [decimal]893
$latestOperatingCashUse = [decimal]554
$latestCapex = [decimal]92
$elapsedMonths = [decimal]9
$latestAwardTaxes = [decimal]67
$atmCapacityAtAmendment = [decimal]1000
$nineMonthAtmGross = [decimal]277
$nineMonthAtmShares = [decimal]39
$historicalOperatingCashUse = [decimal[]](598, 611, 581)
$historicalCapex = [decimal[]](15, 34, 31)

# Company illustrative unit assumptions, 2026 Analyst & Investor Day, slide 44.
# ATA 2026 American Trucking Trends, October 26, 2026, headline metrics.
$taasPricePerMile = [decimal]2
$taasMilesPerTruck = [decimal]200000
$daasPricePerMile = [decimal]0.85
$daasMilesPerTruck = [decimal]250000
$industryRevenue2025 = [decimal]936.4
$industryRevenue2024 = [decimal]906
$industryTons2025 = [decimal]11.46
$industryTons2024 = [decimal]11.27

$basicShares = $classAShares + $classBShares
$liquidity = $cash + $shortTermInvestments
$nineMonthOperatingAndCapitalUse = $latestOperatingCashUse + $latestCapex
$threeYearOperatingAndCapitalUse = [decimal]0
for ($year = 0; $year -lt $historicalOperatingCashUse.Count; $year++) {
    $threeYearOperatingAndCapitalUse += $historicalOperatingCashUse[$year] + $historicalCapex[$year]
}

[pscustomobject][ordered]@{
    PointInTimeBasicCommonSharesMillions = $basicShares
    GrossShareCountWithOutstandingAwardsMillions = $basicShares + $unvestedRsus + $optionCount
    BasicSharesIncreaseSinceFY2022Percent = [decimal]100 * ($basicShares / $fiscal2022EndCommonShares - [decimal]1)
    UnrestrictedLiquidityMillions = $liquidity
    MechanicalRunwayMonthsBeforeAwardTaxes = $liquidity / ($nineMonthOperatingAndCapitalUse / $elapsedMonths)
    MechanicalRunwayMonthsAfterAwardTaxes = $liquidity / (($nineMonthOperatingAndCapitalUse + $latestAwardTaxes) / $elapsedMonths)
    ThreeYearOperatingCashUsePlusCapexMillions = $threeYearOperatingAndCapitalUse
    NineMonthGrossAtmProceedsPerShare = $nineMonthAtmGross / $nineMonthAtmShares
    IllustrativeSharesForFullAtmAtPreviousCloseMillions = $atmCapacityAtAmendment / $previousClose
    AnnualTaaSRevenuePerTruckAtInvestorDayInputs = $taasPricePerMile * $taasMilesPerTruck
    AnnualDaaSRevenuePerTruckAtInvestorDayInputs = $daasPricePerMile * $daasMilesPerTruck
    TruckingRevenueGrowthPercent = [decimal]100 * ($industryRevenue2025 / $industryRevenue2024 - [decimal]1)
    TruckingTonnageGrowthPercent = [decimal]100 * ($industryTons2025 / $industryTons2024 - [decimal]1)
} | Format-List

foreach ($referencePrice in @($previousClose, $prospectusClose)) {
    $netOptions = [decimal]0
    if ($referencePrice -gt $optionAverageStrike) {
        $netOptions = $optionCount * ($referencePrice - $optionAverageStrike) / $referencePrice
    }
    [pscustomobject][ordered]@{
        ReferenceSharePrice = $referencePrice
        TreasuryMethodNetOptionSharesMillions = $netOptions
        BasicPlusRsusAndNetOptionsMillions = $basicShares + $unvestedRsus + $netOptions
    } | Format-List
}
