$ErrorActionPreference = 'Stop'

# Weigh-stage judgments as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.60
    B = [decimal]0.07
    C = [decimal]0.30
    D = [decimal]0.03
}

if ([decimal]0.25 + [decimal]0.75 -ne [decimal]1.00) {
    throw 'Known decimal addition failed.'
}

$total = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probability = $probabilities[$id]
    $increment = [decimal]0.01
    if ($probability -ge [decimal]0.10) {
        $increment = [decimal]0.05
    }
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % $increment -ne 0) {
        throw "Invalid probability for outcome $id."
    }
    $total += $probability
    '{0}  {1:F2}' -f $id, $probability
}

if ($total -ne [decimal]1.00) {
    throw "Probabilities sum to $total."
}
'Total  {0:F2}' -f $total
