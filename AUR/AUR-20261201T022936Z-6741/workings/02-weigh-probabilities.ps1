$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.25
    B = [decimal]0.35
    C = [decimal]0.20
    D = [decimal]0.20
}

if (([decimal]0.20 + [decimal]0.30) -ne [decimal]0.50) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1) {
        throw "Outcome $($outcome.Key) is outside the probability range."
    }
    $increment = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $increment = [decimal]0.01
    }
    if ($probability % $increment -ne 0) {
        throw "Outcome $($outcome.Key) does not use the required increment."
    }
    $total += $probability
    '{0}  {1:F2}' -f $outcome.Key, $probability
}

'Total  {0:F2}' -f $total
if ($total -ne [decimal]1.00) {
    throw 'Probabilities must sum to 1.00.'
}
