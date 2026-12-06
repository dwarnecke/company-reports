$ErrorActionPreference = 'Stop'

# Subjective outcome probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    'A - Cluster Expansion' = [decimal]0.30
    'B - Regional Focus' = [decimal]0.45
    'C - Price Convergence' = [decimal]0.20
    'D - Lease Liquidity Crisis' = [decimal]0.05
}

if ([decimal]0.05 + [decimal]0.95 -ne [decimal]1) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    if ($outcome.Value -le [decimal]0 -or $outcome.Value -gt [decimal]1) {
        throw "Probability out of range for $($outcome.Key)."
    }
    $step = [decimal]0.05
    if ($outcome.Value -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if ($outcome.Value % $step -ne [decimal]0) {
        throw "Invalid probability step for $($outcome.Key)."
    }
    $total += $outcome.Value
    '{0} | {1:F2}' -f $outcome.Key, $outcome.Value
}
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
'Total | {0:F2}' -f $total
