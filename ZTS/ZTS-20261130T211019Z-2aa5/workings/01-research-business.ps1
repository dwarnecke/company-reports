# USD millions. Sources: Zoetis FY2025 Form 10-K and September 2026 Form 10-Q,
# May 7 supplemental recast, November 5 earnings release, and HealthforAnimals.
$ErrorActionPreference = 'Stop'
$year2025Total = [decimal]9467
$year2025Companion = [decimal]6587
$year2025Parasites = [decimal]2341
$year2025Derm = [decimal]1754
$year2025OperatingIncome = [decimal]3546
$year2025USRevenue = [decimal]5097
$year2025USGrossProfit = [decimal]4255
$year2025USOperatingExpense = [decimal]817
$year2025IntlRevenue = [decimal]4254
$year2025IntlGrossProfit = [decimal]2942
$year2025IntlOperatingExpense = [decimal]677
$year2025OtherEarnings = [decimal]-562
$year2025Pretax = [decimal]3360
$year2025USReportedEarnings = [decimal]3438
$year2025IntlReportedEarnings = [decimal]2264
$year2025CompanyRevenueRecast = [decimal]9353
$year2024CompanyRevenueRecast = [decimal]9268
$year2024Zoetis = [decimal]9256
$year2024Top20 = [decimal]38600
$nineMonth2026USCompanion = [decimal]2889
$nineMonth2025USCompanion = [decimal]3218
$nineMonth2026IntlCompanion = [decimal]1903
$nineMonth2025IntlCompanion = [decimal]1763
$nineMonth2026Livestock = [decimal]2248
$nineMonth2025Livestock = [decimal]2024
$nineMonth2026USGrossMarginPct = [decimal]'82.5'
$nineMonth2025USGrossMarginPct = [decimal]'83.7'
$nineMonth2026US = [decimal]2364
$nineMonth2025US = [decimal]2608
$nineMonth2026Intl = [decimal]1900
$nineMonth2025Intl = [decimal]1682
$nineMonthRevenue = [decimal]7121
$guidanceRevenueLow = [decimal]9220
$guidanceRevenueHigh = [decimal]9320
$nineMonth2026NetIncome = [decimal]1883
$nineMonth2026AfterTaxAdjustments = [decimal]264
$q4Recast2025AdjustedNI = [decimal]580

if ([decimal]121 / ([decimal]'1.10' * [decimal]'1.10') -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$usOperatingIncome = $year2025USGrossProfit - $year2025USOperatingExpense
$intlOperatingIncome = $year2025IntlGrossProfit - $year2025IntlOperatingExpense
[pscustomobject]@{
    FY2025CompanionSharePct = [decimal]100 * $year2025Companion / $year2025Total
    FY2025ParasiteAndDermSharePct = [decimal]100 * ($year2025Parasites + $year2025Derm) / $year2025Total
    FY2025OperatingMarginPct = [decimal]100 * $year2025OperatingIncome / $year2025Total
    FY2025USGrossMarginPct = [decimal]100 * $year2025USGrossProfit / $year2025USRevenue
    FY2025IntlGrossMarginPct = [decimal]100 * $year2025IntlGrossProfit / $year2025IntlRevenue
    FY2025USOperatingIncome = $usOperatingIncome
    FY2025IntlOperatingIncome = $intlOperatingIncome
    FY2025USOperatingContributionMarginPct = [decimal]100 * $usOperatingIncome / $year2025USRevenue
    FY2025IntlOperatingContributionMarginPct = [decimal]100 * $intlOperatingIncome / $year2025IntlRevenue
    FY2025OtherUnallocatedOperatingResidual = $year2025OperatingIncome -
        $usOperatingIncome - $intlOperatingIncome - $year2025OtherEarnings
    FY2025FiledPretaxUnallocatedAdjustments = $year2025Pretax -
        $year2025USReportedEarnings - $year2025IntlReportedEarnings - $year2025OtherEarnings
    FY2025RecastReportedRevenueGrowthPct = [decimal]100 *
        ($year2025CompanyRevenueRecast / $year2024CompanyRevenueRecast - [decimal]1)
    FY2024ZoetisRevenueToTop20Pct = [decimal]100 * $year2024Zoetis / $year2024Top20
    NineMonthUSCompanionGrowthPct = [decimal]100 *
        ($nineMonth2026USCompanion / $nineMonth2025USCompanion - [decimal]1)
    NineMonthIntlCompanionGrowthPct = [decimal]100 *
        ($nineMonth2026IntlCompanion / $nineMonth2025IntlCompanion - [decimal]1)
    NineMonthLivestockGrowthPct = [decimal]100 *
        ($nineMonth2026Livestock / $nineMonth2025Livestock - [decimal]1)
    NineMonthUSGrossMarginChangePoints = $nineMonth2026USGrossMarginPct - $nineMonth2025USGrossMarginPct
    NineMonthUSEarningsChange = $nineMonth2026US - $nineMonth2025US
    NineMonthIntlEarningsChange = $nineMonth2026Intl - $nineMonth2025Intl
    ManagementGuideImpliedQ4RevenueLow = $guidanceRevenueLow - $nineMonthRevenue
    ManagementGuideImpliedQ4RevenueHigh = $guidanceRevenueHigh - $nineMonthRevenue
    TTMManagementAdjustedNI = $nineMonth2026NetIncome + $nineMonth2026AfterTaxAdjustments +
        $q4Recast2025AdjustedNI
} | Format-List
