# Nebius Group outcome probabilities as of November 30, 2026.
$ErrorActionPreference = 'Stop'
$probabilities = [ordered]@{
    A = 0.30d # Integrated Cloud
    B = 0.10d # Partner Platform
    C = 0.40d # Commodity Compute
    D = 0.15d # Buildout Retrenchment
    E = 0.05d # Financial Restructuring
}
[decimal]$preferredStep = 0.05d

if ((0.15d + 0.35d) -ne 0.50d) {
    throw 'Known decimal probability check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -lt 0d -or $probability -gt 1d -or $probability % $preferredStep -ne 0d) {
        throw "Outcome $($outcome.Key) must be in [0, 1] and use the preferred step."
    }
    $total += $probability
    '{0} {1:0.00}' -f $outcome.Key, $probability
}

if ($total -ne 1.00d) {
    throw "Expected a total of 1.00, got $total."
}
'Total {0:0.00}' -f $total

