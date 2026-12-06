$ErrorActionPreference = 'Stop'

# November 30, 2026 reviewed equity outcomes, in USD per share.
$outcomes = @(
    @{ Name = 'Underwriting Repair'; Probability = 0.55d; Value = 467.28d }
    @{ Name = 'Integrated Advantage'; Probability = 0.20d; Value = 687.15d }
    @{ Name = 'Network Erosion'; Probability = 0.15d; Value = 122.95d }
    @{ Name = 'Payment Reset'; Probability = 0.08d; Value = 177.66d }
    @{ Name = 'Capital Restructuring'; Probability = 0.02d; Value = 0d }
)
# Humana FY2025 Form 10-K reportable segment results before eliminations, in USD millions.
$segments = @(
    @{ Name = 'Insurance'; Fy2025Revenue = 124563d; Fy2024Revenue = 113764d; Fy2025OperatingIncome = 1664d }
    @{ Name = 'CenterWell'; Fy2025Revenue = 22473d; Fy2024Revenue = 19936d; Fy2025OperatingIncome = 1339d }
)
# September 2026 adjusted financing debt and invested capital, in USD millions.
$financingDebt = 13059d
$investedCapital = 31497d

if (0.20d * 100d + 0.80d * 25d -ne 40d) { throw 'Known weighted-average calculation failed.' }

$weight = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($weight -ne 1d) { throw "Expected total weight of 1, got $weight." }
if ([decimal]::Round($fairValue, 2) -ne 427.09d) { throw "Unexpected reviewed fair value of $fairValue." }

$segmentRevenue = 0d
foreach ($segment in $segments) { $segmentRevenue += $segment.Fy2025Revenue }
$segmentMetrics = foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueSharePct = 100d * $segment.Fy2025Revenue / $segmentRevenue
        RevenueGrowthPct = 100d * ($segment.Fy2025Revenue / $segment.Fy2024Revenue - 1d)
        OperatingMarginPct = 100d * $segment.Fy2025OperatingIncome / $segment.Fy2025Revenue
    }
}
[pscustomobject]@{
    ReviewedWeightedValuePerShare = $fairValue
    WeightedValueRoundedForReport = [decimal]::Round($fairValue, 0)
    DebtSharePct = 100d * $financingDebt / $investedCapital
    SegmentMetrics = @($segmentMetrics)
} | ConvertTo-Json -Depth 4
