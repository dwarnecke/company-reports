$probabilities = [ordered]@{
    A = [decimal]0.35 # Stage One
    B = [decimal]0.35 # Jujuy Buildout
    C = [decimal]0.15 # Salta Development
    D = [decimal]0.05 # Salar Impairment
    E = [decimal]0.05 # Partner Reset
    F = [decimal]0.05 # Creditor Restructuring
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % [decimal]0.05 -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }

    $total += $probability
    '{0} {1:0.00}' -f $outcome.Key, $probability
}

'Total {0:0.00}' -f $total
if ($total -ne [decimal]1) {
    throw 'Outcome probabilities must sum to exactly 1.00.'
}
