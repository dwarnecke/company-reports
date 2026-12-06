Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Judgment weights as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.35
    B = [decimal]0.55
    C = [decimal]0.08
    D = [decimal]0.02
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal calculation failed.'
}
'Known decimal calculation passed: 0.10 + 0.20 = 0.30.'

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]0.01 -ne 0) {
        throw "Invalid probability for $($entry.Key)."
    }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) {
        throw "Probability for $($entry.Key) must be in steps of 0.05."
    }
    $total += $probability
    '{0} {1:F2}' -f $entry.Key, $probability
}

if ($total -ne [decimal]1) {
    throw "Probability total must be 1.00. Actual total: $total."
}
'Total {0:F2}' -f $total

