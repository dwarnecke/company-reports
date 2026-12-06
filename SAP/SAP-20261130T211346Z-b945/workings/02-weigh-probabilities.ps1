$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.65'
    B = [decimal]'0.20'
    C = [decimal]'0.10'
    D = [decimal]'0.04'
    E = [decimal]'0.01'
}

if (([decimal]'0.05' + [decimal]'0.95') -ne [decimal]'1.00') {
    throw 'Known calculation failed'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % [decimal]'0.01') -ne 0) {
        throw "Invalid probability increment for outcome $($outcome.Key)"
    }
    if ($probability -ge [decimal]'0.10' -and ($probability % [decimal]'0.05') -ne 0) {
        throw "Use increments of 0.05 for outcome $($outcome.Key)"
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]'1.00') {
    throw "Outcome probabilities sum to $total"
}
'Total {0:F2}' -f $total
