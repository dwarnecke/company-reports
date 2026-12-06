$ErrorActionPreference = 'Stop'

# Subjective scenario probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    A = 0.55d # Rate Realignment
    B = 0.25d # Funding Reset
    C = 0.15d # Contract Displacement
    D = 0.05d # Financial Restructuring
}

if ((0.25d + 0.75d) -ne 1d) {
    throw 'Known decimal calculation check failed.'
}

$total = 0d
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = [decimal]$outcome.Value
    if ($probability -le 0d -or $probability -gt 1d -or
        ($probability % 0.01d) -ne 0d -or
        ($probability -ge 0.10d -and ($probability % 0.05d) -ne 0d)) {
        throw "Invalid probability or increment for outcome $($outcome.Key)."
    }
    $total += $probability
    '{0}  {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne 1d) {
    throw "Probabilities total $total instead of 1.00."
}
'Total  {0:F2}' -f $total
