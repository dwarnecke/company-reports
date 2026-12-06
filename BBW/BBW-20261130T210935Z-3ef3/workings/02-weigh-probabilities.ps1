$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.50
    B = [decimal]0.20
    C = [decimal]0.25
    D = [decimal]0.03
    E = [decimal]0.02
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal calculation failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -le 0 -or $probability -gt 1 -or
        $probability % [decimal]0.01 -ne 0 -or
        ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0)) {
        throw "Invalid probability for outcome $($entry.Key)."
    }

    $total += $probability
    '{0} {1:F2}' -f $entry.Key, $probability
}

if ($total -ne [decimal]1) {
    throw "Outcome probabilities sum to $total."
}
'Total {0:F2}' -f $total
