$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.45
    B = [decimal]0.20
    C = [decimal]0.15
    D = [decimal]0.10
    E = [decimal]0.09
    F = [decimal]0.01
}

if ([decimal]0.10 + [decimal]0.20 -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probability = $probabilities[$id]
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]0.01 -ne 0) {
        throw "Invalid probability for outcome $id."
    }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) {
        throw "Outcome $id must use increments of 0.05."
    }
    $total += $probability
    '{0} {1:F2}' -f $id, $probability
}

if ($total -ne [decimal]1) { throw "Expected probability total of 1, received $total." }
'Total {0:F2}' -f $total
