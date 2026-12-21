$ErrorActionPreference='Stop'
$tax=.25
# Expensed R&D (USD M), FY2022 and FY2025 10-K statements of operations.
$research=@{2021=301.970;2022=442.022;2023=617.745;2024=778.714;2025=905.943}
$reportedOperating=@{2024=-67.602;2025=7.379}
# Equity plus funded book debt less liquid investments from annual balance sheets.
$book=@{2023=76.619;2024=142.763;2025=225.788}

function ResearchAsset([int]$year) {
    $research[$year] + (2.0/3.0)*$research[$year-1] + (1.0/3.0)*$research[$year-2]
}
foreach ($year in 2024,2025) {
    $amortization = ($research[$year-1]+$research[$year-2]+$research[$year-3])/3
    $economicOperating = $reportedOperating[$year]+$research[$year]-$amortization
    $averageAssets = (($book[$year] + (ResearchAsset $year)) + ($book[$year-1] + (ResearchAsset ($year-1))))/2
    [pscustomobject]@{
        FiscalYear=$year; ExpenseReclassified=$research[$year]; Amortization=$amortization
        EconomicEBIT=$economicOperating; EconomicAverageCapital=$averageAssets
        EconomicROIC=$economicOperating*(1-$tax)/$averageAssets
    }
}
