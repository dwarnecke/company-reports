$ErrorActionPreference = 'Stop'

# USD millions and millions of shares, except prices and percentages.
# FY inputs: Lilly 2025 Form 10-K, Item 8 statements and Notes 11, 13 and 17.
# Nine-month inputs: Lilly September 2026 Form 10-Q, Part I Item 1 and Notes 10 and 11.
# Operating asset/liability changes are entered as positive cash investment.
$filingInputs = [ordered]@{
    Revenue               = @(65179, 45043, 34124, 67170, 45887)
    CostOfSales           = @(11052, 8418, 7082, 10778, 7680)
    Research              = @(13337, 10991, 9313, 11576, 9536)
    SellingAndAdmin       = @(11094, 8594, 7404, 9489, 7963)
    AcquiredResearchCost  = @(2910, 3280, 3800, 7541, 2381)
    SpecialCharges        = @(484, 861, 68, 1285, 400)
    OtherNetExpense       = @(571, 219, -97, -2, 462)
    PretaxIncome          = @(25731, 12680, 6554, 26503, 17465)
    IncomeTax             = @(5091, 2090, 1314, 5561, 3463)
    NetIncome             = @(20640, 10590, 5240, 20942, 14002)
    DepreciationAndAmort  = @(1997, 1767, 1527, 1588, 1411)
    ShareCompensation     = @(626, 646, 629, 562, 490)
    PlantCapex            = @(7841, 5058, 3448, 8437, 5294)
    LongLivedSpend        = @(8672, 5561, 3830, 8983, 5821)
    AcquiredResearchCash  = @(3008, 3346, 3944, 7548, 2584)
    BusinessPurchaseCash  = @(661, 948, 1044, 10692, 549)
    OperatingCashFlow     = @(16813, 8818, 4240, 27420, 13588)
    InterestExpense       = @(895, 781, 486, 1055, 672)
    CashBuybacks          = @(4108, 2500, 750, 4334, 2600)
    Dividends             = @(5384, 4680, 4069, 4635, 4039)
    BuybackShares         = @(4.8d, 3.0d, 2.3d, 4.7d, 3.3d)
    DilutedAverageShares  = @(899.3d, 904.1d, 903.3d, 894.4d, 899.7d)
}
$periodNames = @('FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025')
$annualReceivablesUse = @(7000, 2155, 2451)
$annualInventoryUse = @(4671, 2507, 1425)
$annualPrepaidsAndOtherUse = @(6609, 3331, 3453)
$annualPayablesAndOtherSource = @(10187, 2609, 4274)
$interimOperatingAssetsAndLiabilitiesUse = @(1899, 4419)
$daysFirstNineMonths = [decimal]273
$daysInYear = [decimal]365

# October 26 10-Q cover count, FY2025 Note 13 trust share count and Q3 EPS share counts.
$coverShares = [decimal]940.745031
$benefitTrustShares = [decimal]50
$quarterBasicShares = [decimal]891.9
$quarterDilutedShares = [decimal]893.4
$issuedSharesSeptember2026 = [decimal]941.2
$issuedSharesDecember2023 = [decimal]949.8

# Date, gross debt, reported equity, and cash. FY2023 from FY2024 10-K
# balance sheet and Note 11. September 2025 from the original Q3 2025 10-Q.
$capitalInputs = @{
    December2023  = @(25225.3d, 10863.7d, 2818.6d)
    December2024  = @(33644, 14272, 3268)
    December2025  = @(42503, 26535, 7268)
    September2025 = @(42506.6d, 23850.8d, 9791.9d)
    September2026 = @(49503, 40271, 4885)
}
$currentDebt = [decimal]2517
$undrawnFacilities = [decimal]10100
$endowmentSharesSeptember2026 = [decimal]90.066978
$jardianceMilestoneNineMonths = [decimal]910
$jardianceMilestoneQuarter = [decimal]410
$quarterDisclosedRevenueBenefits = [decimal]900
# FY2025 Form 10-K Note 3 divestiture and amendment revenue in the indicated years.
$annualRevenueItems = @{
    FY2025 = @(370, 200)
    FY2024 = @(300)
    FY2023 = @(1400, 579)
}
# Dec 2025 10-K Note 11 maturity buckets at the filed dollar values, plus new
# USD note principal from the May 2026 8-K, Item 8.01. No FX or carrying value updates.
$maturityBridge = [ordered]@{
    '2027'      = @(2516, 0)
    '2028'      = @(3256, 750)
    '2029'      = @(3077, 1250)
    '2030'      = @(2132, 0)
    '2031-2040' = @(11582, 4250)
    '2041-2050' = @(4543, 0)
    '2051-2060' = @(8280, 1750)
    '2061-2070' = @(5824, 1000)
}
$productInputs = [ordered]@{
    Mounjaro = @(22965, 11540, 29328, 15556)
    Zepbound = @(13542, 4926, 14440, 9281)
    Verzenio = @(5723, 5307, 4286, 4118)
    Jardiance = @(3432, 3341, 3924, 2663)
}
$therapyAreaInputs = [ordered]@{
    Cardiometabolic = @(33864, 14357, 21850, 7671, 53877, 33729)
    Oncology = @(5352, 4024, 5036, 3717, 7437, 6769)
    Immunology = @(2964, 2283, 2458, 1935, 4055, 3706)
    Neuroscience = @(997, 394, 780, 694, 1254, 932)
    Other = @(304, 639, 251, 652, 546, 752)
}

$discountFactor = [decimal]1
1..2 | ForEach-Object { $discountFactor *= [decimal]1.10 }
if (([decimal]121 / $discountFactor) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output "Decimal check: 121 / $discountFactor = 100"

$data = [ordered]@{}
for ($index = 0; $index -lt $periodNames.Count; $index++) {
    $period = [ordered]@{}
    foreach ($metric in $filingInputs.Keys) {
        $period[$metric] = [decimal]($filingInputs[$metric][$index])
    }
    if ($index -lt $annualReceivablesUse.Count) {
        $period.WorkingCapitalUse = [decimal]$annualReceivablesUse[$index] +
            $annualInventoryUse[$index] + $annualPrepaidsAndOtherUse[$index] -
            $annualPayablesAndOtherSource[$index]
    } else {
        $period.WorkingCapitalUse = [decimal]$interimOperatingAssetsAndLiabilitiesUse[$index - 3]
    }
    $data[$periodNames[$index]] = $period
}

$trailing = [ordered]@{}
foreach ($metric in $data.FY2025.Keys) {
    $trailing[$metric] = $data.FY2025[$metric] + $data.'9M2026'[$metric] - $data.'9M2025'[$metric]
}
$trailing.DilutedAverageShares = $data.FY2025.DilutedAverageShares +
    ($data.'9M2026'.DilutedAverageShares - $data.'9M2025'.DilutedAverageShares) *
    $daysFirstNineMonths / $daysInYear
$data['LTM'] = $trailing

foreach ($period in $data.Values) {
    $period.GrossProfit = $period.Revenue - $period.CostOfSales
    $period.OperatingIncome = $period.GrossProfit - $period.Research - $period.SellingAndAdmin -
        $period.AcquiredResearchCost - $period.SpecialCharges
    if ([math]::Abs([decimal]($period.OperatingIncome - $period.OtherNetExpense - $period.PretaxIncome)) -gt 1 -or
        [math]::Abs([decimal]($period.PretaxIncome - $period.IncomeTax - $period.NetIncome)) -gt 1) {
        throw 'Operating or net income does not tie to the filed statements within rounding.'
    }
    $period.OperatingMarginPct = [decimal]100 * $period.OperatingIncome / $period.Revenue
    $period.GrossMarginPct = [decimal]100 * $period.GrossProfit / $period.Revenue
    $period.EffectiveTaxRatePct = [decimal]100 * $period.IncomeTax / $period.PretaxIncome
    $period.InterestCoverage = $period.OperatingIncome / $period.InterestExpense
    $period.TotalBusinessDevelopmentCash = $period.AcquiredResearchCash + $period.BusinessPurchaseCash
    $period.LongLivedSpendLessPlantCapex = $period.LongLivedSpend - $period.PlantCapex
    $period.CashAfterLongLivedSpend = $period.OperatingCashFlow - $period.LongLivedSpend
    $period.CashAfterLongLivedAndBusinessDevelopment = $period.CashAfterLongLivedSpend -
        $period.TotalBusinessDevelopmentCash
    $period.CashPerRepurchasedShare = $period.CashBuybacks / $period.BuybackShares
}

$metricRows = foreach ($metric in $trailing.Keys) {
    [pscustomobject]@{
        Metric = $metric
        LTM    = [decimal]::Round($trailing[$metric], 2)
        FY2025 = [decimal]::Round($data.FY2025[$metric], 2)
        FY2024 = [decimal]::Round($data.FY2024[$metric], 2)
        FY2023 = [decimal]::Round($data.FY2023[$metric], 2)
        '9M26' = [decimal]::Round($data.'9M2026'[$metric], 2)
        '9M25' = [decimal]::Round($data.'9M2025'[$metric], 2)
    }
}
$metricRows | Format-Table -AutoSize

$investedCapital = @{}
foreach ($date in $capitalInputs.Keys) {
    $debt, $equity, $cash = $capitalInputs[$date]
    $investedCapital[$date] = [decimal]$debt + $equity - $cash
}
$returnPeriods = @(
    @{ Period = 'FY2024'; Begin = 'December2023'; End = 'December2024' },
    @{ Period = 'FY2025'; Begin = 'December2024'; End = 'December2025' },
    @{ Period = 'LTM'; Begin = 'September2025'; End = 'September2026' }
)
foreach ($entry in $returnPeriods) {
    $period = $data[$entry.Period]
    $averageCapital = ($investedCapital[$entry.Begin] + $investedCapital[$entry.End]) / [decimal]2
    $afterTaxOperatingProfit = $period.OperatingIncome * (1 - $period.EffectiveTaxRatePct / [decimal]100)
    Write-Output ('{0} simple book ROIC: {1:N2}% on NOPAT {2:N2} and mean capital {3:N2}' -f
        $entry.Period, ([decimal]100 * $afterTaxOperatingProfit / $averageCapital),
        $afterTaxOperatingProfit, $averageCapital)
}

$dilution = $quarterDilutedShares - $quarterBasicShares
$cashAtSeptember2026 = [decimal]$capitalInputs.September2026[2]
$grossDebtAtSeptember2026 = [decimal]$capitalInputs.September2026[0]
Write-Output ('Diluted economic share proxy: {0:N6} million' -f ($coverShares - $benefitTrustShares + $dilution))
Write-Output ('Trust-inclusive diluted share sensitivity: {0:N6} million' -f ($coverShares + $dilution))
Write-Output ('Issued shares change since Dec 2023: {0:N2}%' -f
    ([decimal]100 * ($issuedSharesSeptember2026 / $issuedSharesDecember2023 - 1)))
Write-Output ('Endowment percent of Oct 26 cover count (mixed dates): {0:N2}%' -f
    ([decimal]100 * $endowmentSharesSeptember2026 / $coverShares))
Write-Output ('Net debt: {0}; cash plus undrawn facilities less current debt: {1}' -f
    ($grossDebtAtSeptember2026 - $cashAtSeptember2026),
    ($cashAtSeptember2026 + $undrawnFacilities - $currentDebt))
Write-Output ('LTM revenue less known 2026 Jardiance milestones: {0}' -f
    ($trailing.Revenue - $jardianceMilestoneNineMonths))
Write-Output ('LTM revenue less milestones and inferred other Q3 benefits: ~{0}' -f
    ($trailing.Revenue - $jardianceMilestoneNineMonths -
        ($quarterDisclosedRevenueBenefits - $jardianceMilestoneQuarter)))
foreach ($year in @('FY2025', 'FY2024', 'FY2023')) {
    $revenueLessIdentifiedItems = $data[$year].Revenue
    foreach ($item in $annualRevenueItems[$year]) {
        $revenueLessIdentifiedItems -= [decimal]$item
    }
    Write-Output ("{0} revenue less identified collaboration or sale items: {1}" -f
        $year, $revenueLessIdentifiedItems)
}

$maturityRows = foreach ($year in $maturityBridge.Keys) {
    $filedBalance, $issuance = $maturityBridge[$year]
    [pscustomobject]@{
        Years = $year
        Filed2025 = $filedBalance
        May2026Issuance = $issuance
        Illustrative = [decimal]$filedBalance + $issuance
    }
}
$maturityRows | Format-Table -AutoSize

$productRows = foreach ($product in $productInputs.Keys) {
    $fiscal2025, $fiscal2024, $nine2026, $nine2025 = $productInputs[$product]
    [pscustomobject]@{
        Product = $product
        FY2025 = $fiscal2025
        FY2024 = $fiscal2024
        '9M2026' = $nine2026
        '9M2025' = $nine2025
        LTM = [decimal]$fiscal2025 + $nine2026 - $nine2025
    }
}
$productRows | Format-Table -AutoSize
$tirzepatideLtm = $productRows[0].LTM + $productRows[1].LTM
$tirzepatide2025 = [decimal]$productRows[0].FY2025 + $productRows[1].FY2025
$tirzepatide2024 = [decimal]$productRows[0].FY2024 + $productRows[1].FY2024
$revenueGrowth2025 = $data.FY2025.Revenue - $data.FY2024.Revenue
$revenueGrowthLtm = $trailing.Revenue - $data.FY2025.Revenue
Write-Output ('Tirzepatide share of revenue, FY2024/FY2025/LTM: {0:N2}% / {1:N2}% / {2:N2}%' -f
    ([decimal]100 * $tirzepatide2024 / $data.FY2024.Revenue),
    ([decimal]100 * $tirzepatide2025 / $data.FY2025.Revenue),
    ([decimal]100 * $tirzepatideLtm / $trailing.Revenue))
Write-Output ('Tirzepatide share of revenue added in FY2025 and LTM versus FY2025: {0:N2}% / {1:N2}%' -f
    ([decimal]100 * ($tirzepatide2025 - $tirzepatide2024) / $revenueGrowth2025),
    ([decimal]100 * ($tirzepatideLtm - $tirzepatide2025) / $revenueGrowthLtm))
Write-Output ('Incremental gross margin, FY2025 and LTM versus FY2025: {0:N2}% / {1:N2}%' -f
    ([decimal]100 * ($data.FY2025.GrossProfit - $data.FY2024.GrossProfit) / $revenueGrowth2025),
    ([decimal]100 * ($trailing.GrossProfit - $data.FY2025.GrossProfit) / $revenueGrowthLtm))

$therapyRows = foreach ($area in $therapyAreaInputs.Keys) {
    $us2025, $international2025, $us2024, $international2024, $nine2026, $nine2025 = $therapyAreaInputs[$area]
    $fiscal2025 = [decimal]$us2025 + $international2025
    [pscustomobject]@{
        Area = $area
        FY2025 = $fiscal2025
        FY2024 = [decimal]$us2024 + $international2024
        '9M2026' = $nine2026
        '9M2025' = $nine2025
        LTM = $fiscal2025 + $nine2026 - $nine2025
    }
}
$therapyRows | Format-Table -AutoSize
