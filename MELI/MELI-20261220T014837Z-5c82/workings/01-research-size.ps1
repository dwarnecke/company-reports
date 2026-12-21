$ErrorActionPreference = 'Stop'

# USD billions. Company revenue and GMV from FY25 and September 2026 filings.
$revenueFY23 = 15.107
$revenueFY24 = 20.777
$revenueFY25 = 28.893
$revenueNineMonths26 = 29.764
$revenueNineMonths25 = 20.134
$gmvFY23 = 44.749
$gmvFY25 = 65.037
$gmvNineMonths26 = 63.694
$gmvNineMonths25 = 45.131
$commerceRevenue = 21.749
$fintechRevenue = 16.774

# Rounded judgments for gross regional retail spend including physical stores.
$marketToday = 1760.0 # Dashboard 2026 online sales of $202.3bn at 11.5% penetration.
$marketP10 = 2700.0
$retailOnline2023 = 141.7
$retailOnline2026 = 202.3
$retailShareOnline2023 = 0.095
$retailShareOnline2026 = 0.115
$scenarios = @(
    [pscustomobject]@{ ID = 'A'; Probability = 0.40D; RevenueP5 = 92; RevenueP10 = 165; RetailShareP10 = 0.107 }
    [pscustomobject]@{ ID = 'B'; Probability = 0.20D; RevenueP5 = 110; RevenueP10 = 215; RetailShareP10 = 0.116 }
    [pscustomobject]@{ ID = 'C'; Probability = 0.20D; RevenueP5 = 67; RevenueP10 = 100; RetailShareP10 = 0.076 }
    [pscustomobject]@{ ID = 'D'; Probability = 0.10D; RevenueP5 = 81; RevenueP10 = 139; RetailShareP10 = 0.098 }
    [pscustomobject]@{ ID = 'E'; Probability = 0.04D; RevenueP5 = 76; RevenueP10 = 125; RetailShareP10 = 0.102 }
    [pscustomobject]@{ ID = 'F'; Probability = 0.01D; RevenueP5 = $null; RevenueP10 = $null; RetailShareP10 = $null }
    [pscustomobject]@{ ID = 'G'; Probability = 0.05D; RevenueP5 = 83; RevenueP10 = 145; RetailShareP10 = 0.100 }
)

function Get-AnnualGrowth($start, $end, $years) {
    [Math]::Pow($end / $start, 1.0 / $years) - 1
}

$trailingRevenue = $revenueFY25 + $revenueNineMonths26 - $revenueNineMonths25
$trailingGMV = $gmvFY25 + $gmvNineMonths26 - $gmvNineMonths25
$probabilitySum = ($scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
if ([decimal]$probabilitySum -ne 1D) { throw "Probabilities sum to $probabilitySum" }

'Revenue growth FY24, FY25 and 9M26 YoY: {0:P1}, {1:P1}, {2:P1}' -f ($revenueFY24 / $revenueFY23 - 1),
    ($revenueFY25 / $revenueFY24 - 1), ($revenueNineMonths26 / $revenueNineMonths25 - 1)
'FY23 to FY25 CAGR, revenue and GMV: {0:P1} and {1:P1}' -f (Get-AnnualGrowth $revenueFY23 $revenueFY25 2), (Get-AnnualGrowth $gmvFY23 $gmvFY25 2)
'TTM revenue and GMV: ${0:N3}bn and ${1:N3}bn' -f $trailingRevenue, $trailingGMV
'TTM Commerce and Fintech split: {0:P1} and {1:P1}' -f ($commerceRevenue / $trailingRevenue), ($fintechRevenue / $trailingRevenue)
'Dashboard implied total retail and online retail 2023-26 CAGR: {0:P1} and {1:P1}' -f `
    (Get-AnnualGrowth ($retailOnline2023 / $retailShareOnline2023) ($retailOnline2026 / $retailShareOnline2026) 3), `
    (Get-AnnualGrowth $retailOnline2023 $retailOnline2026 3)
'TTM group revenue / GMV: {0:P1}' -f ($trailingRevenue / $trailingGMV)
'Retail share today: {0:P1}. Market CAGR: {1:P1}. Probability sum: {2:N2}.' -f ($trailingGMV / $marketToday), (Get-AnnualGrowth $marketToday $marketP10 10), $probabilitySum

foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.RevenueP5) {
        '{0}: probability {1:N2}; no going-concern size' -f $scenario.ID, $scenario.Probability
        continue
    }
    $year10GMV = $scenario.RetailShareP10 * $marketP10
    '{0}: probability {1:N2}; revenue P5/P10 ${2}bn/${3}bn; CAGR P0-P5/P5-P10/P0-P10 {4:P1}/{5:P1}/{6:P1}; P10 retail share {7:P1}; implied GMV ${8:N0}bn, {9:P1} CAGR; implied group revenue / GMV {10:P1}' -f $scenario.ID,
        $scenario.Probability, $scenario.RevenueP5, $scenario.RevenueP10,
        (Get-AnnualGrowth $trailingRevenue $scenario.RevenueP5 5), (Get-AnnualGrowth $scenario.RevenueP5 $scenario.RevenueP10 5),
        (Get-AnnualGrowth $trailingRevenue $scenario.RevenueP10 10), $scenario.RetailShareP10, $year10GMV,
        (Get-AnnualGrowth $trailingGMV $year10GMV 10), ($scenario.RevenueP10 / $year10GMV)
}
