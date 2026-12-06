$ErrorActionPreference = 'Stop'

# November 30, 2026 research judgments. Outcomes are unconditional and mutually exclusive.
$probabilities = [ordered]@{
    A = [decimal]0.15 # Exchange Franchise
    B = [decimal]0.25 # Rival Venues
    C = [decimal]0.45 # Licensed Core
    D = [decimal]0.10 # License Erosion
    E = [decimal]0.05 # Financial Restructuring
}

$knownPresentValue = [decimal]105 / ([decimal]1 + [decimal]0.05)
if ($knownPresentValue -ne [decimal]100) { throw 'Known arithmetic check failed.' }

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability is outside the allowed range for outcome $($outcome.Key)."
    }
    $step = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability % $step -ne [decimal]0) { throw "Invalid probability step for outcome $($outcome.Key)." }
    $total += $probability
    '{0}: {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
'Total: {0:F2}' -f $total
