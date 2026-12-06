$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.65'
    B = [decimal]'0.09'
    C = [decimal]'0.25'
    D = [decimal]'0.01'
}

if (([decimal]'0.60' + [decimal]'0.40') -ne [decimal]1) {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probability = $probabilities[$id]
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability for $id is outside zero to one."
    }

    $step = [decimal]'0.05'
    if ($probability -lt [decimal]'0.10') {
        $step = [decimal]'0.01'
    }
    if ($probability % $step -ne [decimal]0) {
        throw "Probability for $id is not in increments of $step."
    }

    $total += $probability
    '{0}  {1:F2}' -f $id, $probability
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
'Total  {0:F2}' -f $total
