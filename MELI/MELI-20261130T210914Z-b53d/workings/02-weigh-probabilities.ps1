$ErrorActionPreference = 'Stop'

# Judgmental outcome probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.55
    B = [decimal]0.15
    C = [decimal]0.15
    D = [decimal]0.10
    E = [decimal]0.05
}
$expectedTotal = [decimal]1
$standardStep = [decimal]0.05
$minimumStep = [decimal]0.01
$unlikelyCutoff = [decimal]0.10

if ([decimal]0.10 + [decimal]0.20 -ne [decimal]0.30) { throw 'Decimal arithmetic check failed.' }
$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1 -or $probability % $minimumStep -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key)."
    }
    if ($probability -ge $unlikelyCutoff -and $probability % $standardStep -ne 0) {
        throw "Invalid probability increment for outcome $($outcome.Key)."
    }
    $total += $probability
    '{0}  {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne $expectedTotal) { throw "Outcome probabilities add to $total." }
'Total  {0:F2}' -f $total

