$ErrorActionPreference = 'Stop'

# Weigh-stage judgment probabilities. Values have not been rescaled.
$probabilities = [ordered]@{
    A = [decimal]0.50
    B = [decimal]0.20
    C = [decimal]0.10
    D = [decimal]0.10
    E = [decimal]0.09
    F = [decimal]0.01
}

if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1 -or ($probability % [decimal]0.01) -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }
    if ($probability -ge [decimal]0.10 -and ($probability % [decimal]0.05) -ne 0) {
        throw "Outcome $($outcome.Key) must use 0.05 steps."
    }
    $total += $probability
    '{0}: {1:0.00}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1.00) {
    throw "Probabilities sum to $total."
}
'Total: {0:0.00}' -f $total
