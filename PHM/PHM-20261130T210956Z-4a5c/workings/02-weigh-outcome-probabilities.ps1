$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Del Webb Premium' = [decimal]0.35
    'B - Competitive Builder' = [decimal]0.55
    'C - Contracted Lot Model' = [decimal]0.08
    'D - Credit Restructuring' = [decimal]0.02
}
$standardStep = [decimal]0.05
$rareStep = [decimal]0.01
$rareThreshold = [decimal]0.10

if ([decimal]0.20 + [decimal]0.30 -ne [decimal]0.50) {
    throw 'Known decimal sum failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.Keys) {
    $probability = $probabilities[$outcome]
    $step = $standardStep
    if ($probability -lt $rareThreshold) { $step = $rareStep }
    if ($probability -le 0 -or $probability -ge 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for $outcome."
    }
    $total += $probability
    '{0,-28} {1:F2}' -f $outcome, $probability
}
if ($total -ne [decimal]1) { throw 'The unscaled probability total must equal 1.' }
'{0,-28} {1:F2}' -f 'Total', $total
