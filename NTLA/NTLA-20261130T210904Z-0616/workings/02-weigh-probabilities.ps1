$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.10
    B = [decimal]0.15
    C = [decimal]0.05
    D = [decimal]0.10
    E = [decimal]0.15
    F = [decimal]0.25
    G = [decimal]0.01
    H = [decimal]0.04
    I = [decimal]0.01
    J = [decimal]0.04
    K = [decimal]0.05
    L = [decimal]0.05
}

if (([decimal]0.10 + [decimal]0.15) -ne [decimal]0.25) {
    throw 'Decimal addition check failed.'
}

$sum = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt [decimal]0.01 -or $probability -gt [decimal]1 -or
        $probability % [decimal]0.01 -ne [decimal]0 -or
        ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne [decimal]0)) {
        throw "Invalid probability increment for outcome $($outcome.Key)."
    }
    $sum += $probability
    '{0} {1:N2}' -f $outcome.Key, $probability
}
if ($sum -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}

'Total {0:N2}' -f $sum
