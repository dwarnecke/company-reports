$ErrorActionPreference = 'Stop'

# Probabilities are judgment inputs from the weigh stage.
$probabilities = [ordered]@{
    A = [decimal]0.35
    B = [decimal]0.40
    C = [decimal]0.15
    D = [decimal]0.05
    E = [decimal]0.05
}

if ([decimal]0.35 + [decimal]0.65 -ne [decimal]1) {
    throw 'Known decimal sum failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($probability -le 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }
    $total += $probability
    '{0}  {1:0.00}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]1) { throw 'Probabilities must sum to 1.00 without rescaling.' }
'Total  {0:0.00}' -f $total
