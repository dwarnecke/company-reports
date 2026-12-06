$ErrorActionPreference = 'Stop'

# Scenario probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.25
    B = [decimal]0.45
    C = [decimal]0.25
    D = [decimal]0.05
}
[decimal]$step = 0.05
[decimal]$expectedTotal = 1.00

if ([decimal]0.45 + [decimal]0.55 -ne $expectedTotal) {
    throw 'Known decimal addition check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key): $probability"
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne $expectedTotal) { throw "Probabilities sum to $total." }
'Total {0:F2}' -f $total
