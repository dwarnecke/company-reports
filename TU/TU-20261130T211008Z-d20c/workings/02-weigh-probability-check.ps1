$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    W1 = [decimal]0.35 # Portfolio Refocus
    W2 = [decimal]0.20 # Integrated Repair
    W3 = [decimal]0.20 # Access Reset
    W4 = [decimal]0.15 # Québecor Combination
    W5 = [decimal]0.05 # Health Recontracting
    W6 = [decimal]0.05 # Creditor Restructuring
}
$increment = [decimal]0.05

if (([decimal]0.05 + [decimal]0.10) -ne [decimal]0.15) {
    throw 'Known decimal addition failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    if ($outcome.Value -le 0 -or $outcome.Value -ge 1 -or $outcome.Value % $increment -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $total += $outcome.Value
    '{0}: {1:F2}' -f $outcome.Key, $outcome.Value
}
if ($total -ne [decimal]1) {
    throw "Expected a sum of 1.00, observed $total."
}
'Total: {0:F2}' -f $total
