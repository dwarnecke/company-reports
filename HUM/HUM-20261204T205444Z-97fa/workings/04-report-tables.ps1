$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Disciplined Repair'; Probability = [decimal]0.50; Value = [decimal]400.98 }
    @{ Name = 'Franchise Erosion'; Probability = [decimal]0.25; Value = [decimal]83.61 }
    @{ Name = 'Integrated Expansion'; Probability = [decimal]0.15; Value = [decimal]664.02 }
    @{ Name = 'Payment Reset'; Probability = [decimal]0.08; Value = [decimal]66.89 }
    @{ Name = 'Capital Restructuring'; Probability = [decimal]0.02; Value = [decimal]0 }
)
$consolidatedRevenue = [decimal]129664
$segments = @(
    @{ Name = 'Insurance'; External = [decimal]123842; Prior = [decimal]113070; RevenueForMargin = [decimal]123842; Income = [decimal]1664 }
    @{ Name = 'CenterWell'; External = [decimal]4816; Prior = [decimal]3465; RevenueForMargin = [decimal]22470; Income = [decimal]1339 }
)

if (([decimal]1 / [decimal]1.25 / [decimal]1.25) -ne [decimal]0.64) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$totalProbability = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities do not total one.' }
'Weighted value before presentation rounding: {0:F4}' -f $weightedValue
'Weighted value, report display: {0:F0}' -f $weightedValue

foreach ($segment in $segments) {
    $share = $segment.External / $consolidatedRevenue
    $growth = $segment.External / $segment.Prior - 1
    $margin = $segment.Income / $segment.RevenueForMargin
    '{0}: revenue share {1:P1}, external revenue growth {2:P1}, operating margin {3:P1}' -f $segment.Name, $share, $growth, $margin
}
