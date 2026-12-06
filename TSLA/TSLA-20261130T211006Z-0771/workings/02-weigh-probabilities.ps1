$ErrorActionPreference = 'Stop'

# Unconditional judgments as of November 30, 2026.
$probabilities = [ordered]@{
    M = [decimal]'0.30' # SpaceX Combination
    A = [decimal]'0.20' # Autonomy Network
    R = [decimal]'0.08' # Industrial Robotics
    E = [decimal]'0.15' # Integrated Storage
    C = [decimal]'0.15' # Scaled Manufacturer
    P = [decimal]'0.10' # Competitive Erosion
    D = [decimal]'0.02' # Financial Distress
}

if ([decimal]'0.1' + [decimal]'0.2' -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    [decimal]$step = if ($probability -lt [decimal]'0.10') { [decimal]'0.01' } else { [decimal]'0.05' }
    if ($probability -le 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key): $probability"
    }
    $total += $probability
    '{0} {1:0.00}' -f $outcome.Key, $probability
}

'Total {0:0.00}' -f $total
if ($total -ne 1) {
    throw 'Outcome probabilities must sum to one.'
}
