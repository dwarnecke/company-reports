$ErrorActionPreference = 'Stop'

# Review's final table, with no revaluation of its outcomes.
$outcomes = @(
    @{Name='Merchant Foundry'; Probability=[decimal]0.25; Value=[decimal]36.65}
    @{Name='Selective Integration'; Probability=[decimal]0.45; Value=[decimal]25.11}
    @{Name='Outsourced Roadmap'; Probability=[decimal]0.20; Value=[decimal]24.63}
    @{Name='Franchise Erosion'; Probability=[decimal]0.08; Value=[decimal]5.97}
    @{Name='Financial Restructuring'; Probability=[decimal]0.02; Value=[decimal]0.00}
)

# Market return build-up, selected before observing the share quote.
# Intel April 2026 issue, notes maturing in 2036, and November 1 broad U.S. equity premium.
[decimal]$intelSeniorCoupon = 0.0530
[decimal]$commonEquityPremium = 0.0441
[decimal]$marketIncrement = 0.005

[decimal]$fy25ConsolidatedRevenue = 52853
$fy25Segments = @(
    @{Name='Client Computing Group'; Revenue=32228; PriorRevenue=33346; OperatingIncome=9317}
    @{Name='Data Center and AI'; Revenue=16919; PriorRevenue=16125; OperatingIncome=3422}
    @{Name='Intel Foundry'; Revenue=17826; PriorRevenue=17317; OperatingIncome=-10318}
)

[decimal]$factor = 1
foreach ($period in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne 100) { throw 'Known decimal discount calculation failed.' }

[decimal]$marketRate = [math]::Round(($intelSeniorCoupon + $commonEquityPremium)/$marketIncrement,0) * $marketIncrement
[decimal]$weightedFairValue = 0
[decimal]$weight = 0
foreach ($outcome in $outcomes) {
    $weightedFairValue += $outcome.Probability*$outcome.Value
    $weight += $outcome.Probability
}
if ($weight -ne 1) { throw 'Outcome probabilities must sum to one.' }
[pscustomobject]@{WeightedFairValue=$weightedFairValue; MarketRate=$marketRate} | Format-List

foreach ($segment in $fy25Segments) {
    [decimal]$revenue = $segment.Revenue
    [pscustomobject][ordered]@{
        Segment=$segment.Name; RevenueShare=$revenue/$fy25ConsolidatedRevenue
        RevenueGrowth=$revenue/[decimal]$segment.PriorRevenue-1
        OperatingMargin=[decimal]$segment.OperatingIncome/$revenue
    }
}
