$outcomes = @(
    @{ Name = 'Integrated Platform'; Probability = [decimal]0.30; Value = [decimal]545.31 }
    @{ Name = 'Durable Franchises'; Probability = [decimal]0.35; Value = [decimal]281.03 }
    @{ Name = 'Solver Substitution'; Probability = [decimal]0.05; Value = [decimal]214.66 }
    @{ Name = 'IP Insourcing'; Probability = [decimal]0.10; Value = [decimal]244.49 }
    @{ Name = 'Workflow Displacement'; Probability = [decimal]0.10; Value = [decimal]163.80 }
    @{ Name = 'Market Fragmentation'; Probability = [decimal]0.08; Value = [decimal]205.13 }
    @{ Name = 'Financial Restructuring'; Probability = [decimal]0.02; Value = [decimal]0 }
)

$totalRevenue = [decimal]7054.2
$segments = @(
    @{ Name = 'Design Automation'; Revenue = [decimal]5302.3; PriorRevenue = [decimal]4221.1; OperatingIncome = [decimal]2213.5 }
    @{ Name = 'Design IP'; Revenue = [decimal]1751.8; PriorRevenue = [decimal]1906.3; OperatingIncome = [decimal]419.3 }
)

if ((([decimal]0.25 * [decimal]80) + ([decimal]0.75 * [decimal]12)) -ne [decimal]29) {
    throw 'The decimal weighted-average check failed.'
}

$probability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}

if ($probability -ne [decimal]1) {
    throw 'Outcome probabilities do not sum to one.'
}

'Weighted fair value per share: {0}' -f $weightedValue
'Rounded weighted fair value per share: {0:N0}' -f $weightedValue
foreach ($segment in $segments) {
    $revenueShare = $segment.Revenue / $totalRevenue
    $revenueGrowth = $segment.Revenue / $segment.PriorRevenue - [decimal]1
    $margin = $segment.OperatingIncome / $segment.Revenue
    '{0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f $segment.Name, $revenueShare, $revenueGrowth, $margin
}
