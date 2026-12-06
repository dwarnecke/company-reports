$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.30
    B = [decimal]0.55
    C = [decimal]0.10
    D = [decimal]0.05
}

if (([decimal]0.50 + [decimal]0.25) -ne [decimal]0.75) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -lt [decimal]0.10) {
        $increment = [decimal]0.01
    } else {
        $increment = [decimal]0.05
    }
    if ($probability -le 0 -or ($probability % $increment) -ne 0) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    $total += $probability
    '{0} {1:F2}' -f $entry.Key, $probability
}

if ($total -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}
'Total {0:F2}' -f $total
