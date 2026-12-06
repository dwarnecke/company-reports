$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.55
    B = [decimal]0.15
    C = [decimal]0.25
    D = [decimal]0.05
}

if (([decimal]0.20 + [decimal]0.30) -ne [decimal]0.50) {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $allowedStep = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability -le [decimal]0 -or $probability -gt [decimal]1 -or ($probability % $allowedStep) -ne [decimal]0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}

'Total {0:F2}' -f $total
