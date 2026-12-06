$ErrorActionPreference = 'Stop'

# Unconditional scenario judgments at November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.65 # Global Scale
    B = [decimal]0.08 # Partner Distribution
    C = [decimal]0.25 # Content Fragmentation
    D = [decimal]0.02 # Financial Restructuring
}

if ([decimal]0.65 + [decimal]0.35 -ne [decimal]1) {
    throw 'Known decimal calculation failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability for $($outcome.Key) is outside the range from zero to one."
    }
    $increment = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $increment = [decimal]0.01 }
    if ($probability % $increment -ne [decimal]0) {
        throw "Probability for $($outcome.Key) is outside the allowed increments."
    }
    $total += $probability
    '{0} = {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
'Total = {0:F2}' -f $total
