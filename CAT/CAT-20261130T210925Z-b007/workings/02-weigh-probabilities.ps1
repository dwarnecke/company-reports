$ErrorActionPreference = 'Stop'

# Evidence-based judgments as of November 30, 2026.
$probabilities = [ordered]@{
    W1 = [decimal]0.55
    W2 = [decimal]0.35
    W3 = [decimal]0.08
    W4 = [decimal]0.02
}

if (([decimal]0.2 + [decimal]0.3) -ne [decimal]0.5) {
    throw 'Decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $total += $outcome.Value
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $outcome.Value)
}

Write-Output ('Total {0:F2}' -f $total)
if ($total -ne [decimal]1) {
    throw 'Outcome probabilities must sum to 1.00.'
}
