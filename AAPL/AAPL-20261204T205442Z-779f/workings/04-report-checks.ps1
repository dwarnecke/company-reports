$ErrorActionPreference = 'Stop'

# Inputs are the final reviewed outcomes and FY2026 segment disclosures.
$outcomes = @(
    @('Ecosystem Compounds', 0.40d, 142.10d, 168.16d, 123.29d, 133.22d, 140.55d),
    @('Apple Interface Expands', 0.20d, 170.00d, 202.96d, 146.26d, 158.21d, 167.82d),
    @('Distribution Opens', 0.15d, 119.09d, 139.82d, 104.09d, 111.80d, 118.68d),
    @('Search Payments End', 0.08d, 124.52d, 146.82d, 108.41d, 116.67d, 123.35d),
    @('Interface Shifts Away', 0.10d, 66.20d, 73.84d, 60.35d, 59.59d, 64.47d),
    @('China Ecosystem Fractures', 0.05d, 115.78d, 136.02d, 101.14d, 108.66d, 113.88d),
    @('Foundry Supply Severed', 0.02d, 102.72d, 122.33d, 88.65d, 94.81d, 95.46d)
)
$segments = @(
    @('Americas', 198.083d, 178.353d, 86.008d),
    @('Europe', 127.604d, 111.032d, 58.098d),
    @('Greater China', 82.378d, 64.377d, 35.326d),
    @('Japan', 30.908d, 28.703d, 14.650d),
    @('Rest of Asia Pacific', 39.861d, 33.696d, 18.386d)
)
$reportedSales = 478.834d
$unallocatedCosts = -54.405d
$reportedOperatingIncome = 158.063d
$close = 346.33d
$treasury = 0.0508d
$riskPremium = 0.0462d
$marketCashYield = 0.055d
$longRunGrowth = 0.035d

function Round-ForReport([decimal]$amount, [int]$places) {
    [decimal]::Round($amount, $places, [MidpointRounding]::AwayFromZero)
}

if ((Round-ForReport 2.5d 0) -ne 3 -or 80d * 0.25d -ne 20d) { throw 'Decimal check failed' }
$probability = 0d
$fairValue = 0d
$low = [decimal]::MaxValue
$high = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $probability += $outcome[1]
    $fairValue += $outcome[1] * $outcome[2]
    $low = [math]::Min($low, $outcome[2])
    $high = [math]::Max($high, $outcome[2])
    $figures = foreach ($figure in $outcome[2..6]) { Round-ForReport $figure 0 }
    "{0} ({1:0.00}) | {2}" -f $outcome[0], $outcome[1], ($figures -join ' | ')
}
if ($probability -ne 1d -or $fairValue -ne 133.1285d) { throw 'Outcome reconciliation failed' }
"Exact weighted value $fairValue; report value $(Round-ForReport $fairValue 0); range $(Round-ForReport $low 0) to $(Round-ForReport $high 0); close $(Round-ForReport $close 0)"
"Discount rate $($treasury + $riskPremium); market return $($marketCashYield + $longRunGrowth)"
$segmentSales = 0d
$segmentOperatingIncome = $unallocatedCosts
foreach ($segment in $segments) {
    $segmentSales += $segment[1]
    $segmentOperatingIncome += $segment[3]
    $share = Round-ForReport (100d * $segment[1] / $reportedSales) 1
    $growth = Round-ForReport (100d * ($segment[1] / $segment[2] - 1d)) 1
    $margin = Round-ForReport (100d * $segment[3] / $segment[1]) 1
    "{0} | {1}% | {2}% | {3} | {4}%" -f $segment[0], $share, $growth, (Round-ForReport $segment[3] 2), $margin
}
if ($segmentSales -ne $reportedSales -or $segmentOperatingIncome -ne $reportedOperatingIncome) { throw 'Segment reconciliation failed' }
"Unallocated $(Round-ForReport $unallocatedCosts 2)"
