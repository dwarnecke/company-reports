$ErrorActionPreference = 'Stop'

# Unconditional probabilities at the November 30, 2026 valuation date.
$probabilities = [ordered]@{
    'W1 Protected Platform' = [decimal]0.15
    'W2 Competitive Compute' = [decimal]0.25
    'W3 Research Franchise' = [decimal]0.40
    'W4 Software Pivot' = [decimal]0.10
    'W5 Capital Failure' = [decimal]0.10
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal calculation failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if (($probability % $step) -ne 0) {
        throw "Invalid probability increment for $($outcome.Key)."
    }
    $total += $probability
    '{0,-25} {1:F2}' -f $outcome.Key, $probability
}

'{0,-25} {1:F2}' -f 'Total', $total
if ($total -ne [decimal]1) {
    throw 'Probabilities do not sum to one.'
}
