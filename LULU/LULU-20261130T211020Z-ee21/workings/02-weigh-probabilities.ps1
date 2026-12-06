$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.35
    B = [decimal]0.20
    C = [decimal]0.40
    D = [decimal]0.05
}

if (([decimal]0.35 + [decimal]0.65) -ne [decimal]1) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    if ($outcome.Value -lt 0 -or $outcome.Value -gt 1) {
        throw "Probability for outcome $($outcome.Key) is outside [0, 1]."
    }
    $total += $outcome.Value
    Write-Output ('{0}: {1:F2}' -f $outcome.Key, $outcome.Value)
}
if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
Write-Output ('Total: {0:F2}' -f $total)
