$outcomes = @(
    @{ Name = 'Enterprise Platform'; Probability = [decimal]0.25; Value = [decimal]185.84 }
    @{ Name = 'Contracted Utility'; Probability = [decimal]0.45; Value = [decimal]86.95 }
    @{ Name = 'Contract Reset'; Probability = [decimal]0.20; Value = [decimal]3.41 }
    @{ Name = 'Franchise Erosion'; Probability = [decimal]0.07; Value = [decimal]21.53 }
    @{ Name = 'Financial Restructuring'; Probability = [decimal]0.03; Value = [decimal]0.00 }
)
$consolidatedRevenue = [decimal]67357
$segments = @(
    @{ Name = 'Cloud and software'; Revenue = [decimal]58530; PriorRevenue = [decimal]49230; Income = [decimal]34468 }
    @{ Name = 'Hardware'; Revenue = [decimal]3084; PriorRevenue = [decimal]2936; Income = [decimal]2017 }
    @{ Name = 'Services'; Revenue = [decimal]5743; PriorRevenue = [decimal]5233; Income = [decimal]1533 }
)

if (([decimal]0.25 * [decimal]12 + [decimal]0.75 * [decimal]4) -ne [decimal]6) {
    throw 'Weighted-value arithmetic check failed.'
}

$totalProbability = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne [decimal]1) {
    throw 'The outcome probabilities do not sum to one.'
}
"Probability sum: $totalProbability"
"Weighted value per share: $fairValue"

foreach ($segment in $segments) {
    $revenueShare = $segment.Revenue / $consolidatedRevenue
    $revenueGrowth = $segment.Revenue / $segment.PriorRevenue - [decimal]1
    $operatingMargin = $segment.Income / $segment.Revenue
    '{0}: revenue share {1:P1}, revenue growth {2:P1}, operating margin {3:P1}' -f $segment.Name, $revenueShare, $revenueGrowth, $operatingMargin
}
