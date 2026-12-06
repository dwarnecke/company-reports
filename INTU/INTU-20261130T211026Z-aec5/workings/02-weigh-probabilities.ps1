$ErrorActionPreference = 'Stop'

# Unconditional judgment weights as of November 30, 2026.
$probabilities = [ordered]@{
    'A - Embedded Workflows' = [decimal]0.50
    'B - Expert Conversion' = [decimal]0.20
    'C - Consumer Bypass' = [decimal]0.20
    'D - Ledger Displacement' = [decimal]0.09
    'E - Financial Restructuring' = [decimal]0.01
}

if (([decimal]0.05 + [decimal]0.95) -ne [decimal]1) {
    throw 'Known decimal probability check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % $step) -ne 0) {
        throw "Invalid probability or increment for $($outcome.Key)."
    }
    $total += $probability
    '{0} = {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) { throw "Weights sum to $total." }
'Total = {0:F2}' -f $total
