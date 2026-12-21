$ErrorActionPreference = 'Stop'
# USD billions and millions of subscriptions. Revenue endpoints and P10 subscriptions are judgments.
$combinedRevenue = 66.464
$legacyRevenue2023 = 54.607
$legacyRevenue2025 = 54.774
$combinedRevenue9M25 = 50.615
$combinedRevenue9M26 = 49.720
$fccJune2025Market = 135.0
$fccAnnualRecentGrowth = 0.016
$yearsSinceFccSnapshot = 1.5
$marketPeriod10 = 154.0
$charterCurrentSubscribers = 34.314
$outcomes = @(
    [pscustomobject]@{ ID='A'; Name='Managed Erosion'; Probability=[decimal]0.40; RevenueP5=66; RevenueP10=72; SubsP10=33 }
    [pscustomobject]@{ ID='B'; Name='Bundle Adoption'; Probability=[decimal]0.25; RevenueP5=75; RevenueP10=86; SubsP10=40 }
    [pscustomobject]@{ ID='C'; Name='Access Parity'; Probability=[decimal]0.15; RevenueP5=56; RevenueP10=54; SubsP10=25 }
    [pscustomobject]@{ ID='D'; Name='Cox Integration Stall'; Probability=[decimal]0.10; RevenueP5=62; RevenueP10=67; SubsP10=31 }
    [pscustomobject]@{ ID='E'; Name='Wholesale Reset'; Probability=[decimal]0.04; RevenueP5=63; RevenueP10=69; SubsP10=32 }
    [pscustomobject]@{ ID='F'; Name='Creditor Restructuring'; Probability=[decimal]0.06; RevenueP5=$null; RevenueP10=$null; SubsP10=$null }
)

$marketToday = [math]::Round($fccJune2025Market * [math]::Pow(1+$fccAnnualRecentGrowth,$yearsSinceFccSnapshot))
$marketCagr = [math]::Pow($marketPeriod10/$marketToday,0.1)-1
'Market today {0:N0}m; P10 {1:N0}m; CAGR {2:P2}; Charter current proxy share {3:P2}' -f $marketToday,$marketPeriod10,$marketCagr,($charterCurrentSubscribers/$marketToday)
'Legacy FY23 to FY25 revenue CAGR {0:P2}; combined 9M26 YoY {1:P2}' -f ([math]::Pow($legacyRevenue2025/$legacyRevenue2023,0.5)-1),($combinedRevenue9M26/$combinedRevenue9M25-1)
[decimal]$totalProbability = 0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    if ($null -eq $outcome.RevenueP5) {
        '{0} {1}: p={2:F2}; event case valued through recovery for old common equity' -f $outcome.ID,$outcome.Name,$outcome.Probability
        continue
    }
    $firstCagr = [math]::Pow($outcome.RevenueP5/$combinedRevenue,0.2)-1
    $secondCagr = [math]::Pow($outcome.RevenueP10/$outcome.RevenueP5,0.2)-1
    $wholeCagr = [math]::Pow($outcome.RevenueP10/$combinedRevenue,0.1)-1
    '{0} {1}: p={2:F2}; revenue {3:N0}/{4:N0}; start-P5/P5-P10/full CAGR {5:P2}/{6:P2}/{7:P2}; P10 subs {8:N0}m, market share {9:P2}' -f $outcome.ID,$outcome.Name,$outcome.Probability,$outcome.RevenueP5,$outcome.RevenueP10,$firstCagr,$secondCagr,$wholeCagr,$outcome.SubsP10,($outcome.SubsP10/$marketPeriod10)
}
if ($totalProbability -ne [decimal]1) {
    throw "Probabilities must sum to 1.00; received $totalProbability."
}
'Total probability: {0:F2}' -f $totalProbability
