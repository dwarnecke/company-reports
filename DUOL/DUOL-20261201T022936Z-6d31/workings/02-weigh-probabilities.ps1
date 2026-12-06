$ErrorActionPreference = 'Stop'

# Duolingo scenario probabilities as of 2026-11-30. Inputs are judgments.
$probabilities = [ordered]@{
    'A Language Franchise'     = [decimal]0.55
    'B Multi-Subject Platform' = [decimal]0.15
    'C Habit Displacement'     = [decimal]0.25
    'D Gatekeeper Capture'     = [decimal]0.04
    'E Forced Restructuring'   = [decimal]0.01
}

if (([decimal]0.15 + [decimal]0.25) -ne [decimal]0.40) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    [decimal]$probability = $entry.Value
    if ($probability -lt 0 -or $probability -gt 1) {
        throw "Probability falls outside zero to one for $($entry.Key)."
    }
    if (($probability % [decimal]0.01) -ne 0 -or
        ($probability -ge [decimal]0.10 -and ($probability % [decimal]0.05) -ne 0)) {
        throw "Invalid probability increment for $($entry.Key)."
    }
    $total += $probability
    '{0,-26} {1:F2}' -f $entry.Key, $probability
}

if ($total -ne [decimal]1.00) {
    throw "Probabilities sum to $total. Review the inputs."
}
'{0,-26} {1:F2}' -f 'Total', $total
