$ErrorActionPreference = 'Stop'

# Apple FY2026 Form 10-K, Item 7 and Note 14. USD millions.
$categories = 'iPhone', 'Mac', 'iPad', 'Wearables, Home and Accessories', 'Services'
[decimal[]]$categorySales2026 = 254098, 37929, 27929, 35577, 123301
[decimal[]]$categorySales2025 = 209586, 33708, 28023, 35686, 109158
[decimal[]]$categorySales2024 = 201183, 29984, 26694, 37005, 96169
$regions = 'Americas', 'Europe', 'Greater China', 'Japan', 'Rest of Asia Pacific'
[decimal[]]$segmentSales2026 = 198083, 127604, 82378, 30908, 39861
[decimal[]]$segmentSales2025 = 178353, 111032, 64377, 28703, 33696
[decimal[]]$segmentIncome2026 = 86008, 58098, 35326, 14650, 18386
[decimal]$unallocatedResearchAndDevelopment = 45765
[decimal]$unallocatedGeneralAndAdministrative = 8640
[decimal]$reportedOperatingIncome = 158063
[decimal]$reportedTotalSales = 478834
[decimal]$reportedPriorYearSales = 416161
[decimal]$productsRevenue2026 = 355533
[decimal]$productsCostOfSales2026 = 215874
[decimal]$servicesRevenue2026 = 123301
[decimal]$servicesCostOfSales2026 = 29358
[decimal]$reportedGrossProfit = 233602

# Apple Q4 FY2026 financial statements, first page, and IDC Smartphone Market Share.
[decimal]$q4IPhoneSales2026 = 57583
[decimal]$q4IPhoneSales2025 = 49025
[decimal]$q4ChinaSales2026 = 17539
[decimal]$q4ChinaSales2025 = 14493
[decimal]$calendarQ3IPhoneShipments2026 = 57.4
[decimal]$calendarQ3IPhoneShipments2025 = 59.7

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$consolidatedGrowthDollars = $reportedTotalSales - $reportedPriorYearSales
$categoryResults = for ($i = 0; $i -lt $categories.Count; $i++) {
    [pscustomobject]@{
        Category = $categories[$i]
        FY2026Sales = $categorySales2026[$i]
        FY2025Sales = $categorySales2025[$i]
        FY2024Sales = $categorySales2024[$i]
        FY2026GrowthPercent = [decimal]::Round(100 * ($categorySales2026[$i] / $categorySales2025[$i] - 1), 2)
        FY2026RevenueSharePercent = [decimal]::Round(100 * $categorySales2026[$i] / $reportedTotalSales, 2)
        FY2026GrowthContributionPercent = [decimal]::Round(100 * ($categorySales2026[$i] - $categorySales2025[$i]) / $consolidatedGrowthDollars, 2)
    }
}
$categoryResults | Format-Table -AutoSize

$regionalRevenue = [decimal]0
$regionalIncome = [decimal]0
$segmentResults = for ($i = 0; $i -lt $regions.Count; $i++) {
    $regionalRevenue += $segmentSales2026[$i]
    $regionalIncome += $segmentIncome2026[$i]
    [pscustomobject]@{
        Segment = $regions[$i]
        FY2026Sales = $segmentSales2026[$i]
        FY2025Sales = $segmentSales2025[$i]
        FY2026OperatingIncome = $segmentIncome2026[$i]
        FY2026GrowthPercent = [decimal]::Round(100 * ($segmentSales2026[$i] / $segmentSales2025[$i] - 1), 2)
        FY2026OperatingMarginPercent = [decimal]::Round(100 * $segmentIncome2026[$i] / $segmentSales2026[$i], 2)
    }
}
$segmentResults | Format-Table -AutoSize

$unallocatedCosts = $unallocatedResearchAndDevelopment + $unallocatedGeneralAndAdministrative
if ($regionalRevenue -ne $reportedTotalSales -or $regionalIncome - $unallocatedCosts -ne $reportedOperatingIncome) {
    throw 'Regional figures do not reconcile to consolidated figures.'
}

$servicesGrossProfit = $servicesRevenue2026 - $servicesCostOfSales2026
[pscustomobject]@{
    ConsolidatedRevenueGrowthUSDm = $consolidatedGrowthDollars
    FY2026ProductsCostPer100DollarsRevenue = [decimal]::Round(100 * $productsCostOfSales2026 / $productsRevenue2026, 2)
    FY2026ServicesCostPer100DollarsRevenue = [decimal]::Round(100 * $servicesCostOfSales2026 / $servicesRevenue2026, 2)
    FY2026ServicesGrossProfitUSDm = $servicesGrossProfit
    FY2026ServicesShareOfGrossProfitPercent = [decimal]::Round(100 * $servicesGrossProfit / $reportedGrossProfit, 2)
    FY2026UnallocatedCostsUSDm = $unallocatedCosts
    FY2026ReconciledOperatingIncomeUSDm = $regionalIncome - $unallocatedCosts
    FY2026Q4AppleIPhoneRevenueGrowthPercent = [decimal]::Round(100 * ($q4IPhoneSales2026 / $q4IPhoneSales2025 - 1), 2)
    FY2026Q4GreaterChinaRevenueGrowthPercent = [decimal]::Round(100 * ($q4ChinaSales2026 / $q4ChinaSales2025 - 1), 2)
    Calendar2026Q3IDCIPhoneShipmentGrowthFromRoundedVolumesPercent = [decimal]::Round(100 * ($calendarQ3IPhoneShipments2026 / $calendarQ3IPhoneShipments2025 - 1), 2)
} | Format-List
