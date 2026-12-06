$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.50 # Integrated Continuity
    B = [decimal]0.15 # Siri Monetization
    C = [decimal]0.15 # App Fee Reset
    D = [decimal]0.10 # Search Payment Reset
    E = [decimal]0.09 # Ecosystem Unbundles
    F = [decimal]0.01 # Financial Restructuring
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability -lt [decimal]0.01 -or $probability -gt [decimal]1 -or $probability % $step -ne 0) {
        throw "Probability for $($outcome.Key) is out of bounds or uses an invalid increment."
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) { throw "Probabilities total $total instead of 1.00." }
'Total {0:F2}' -f $total
