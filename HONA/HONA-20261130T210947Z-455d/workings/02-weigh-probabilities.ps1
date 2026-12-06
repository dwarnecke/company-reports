$ErrorActionPreference = 'Stop'

# Probabilities are scenario judgments as of November 30, 2026.
$probabilities = [ordered]@{
    A = 0.60d
    B = 0.20d
    C = 0.15d
    D = 0.05d
}

if ((0.10d + 0.20d) -ne 0.30d) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check: 0.10 + 0.20 = 0.30.'

[decimal]$total = 0d
foreach ($id in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$id]
    if ($probability -lt 0d -or $probability -gt 1d -or $probability % 0.01d -ne 0d) {
        throw ('Invalid probability for outcome ' + $id)
    }
    if ($probability -ge 0.10d -and $probability % 0.05d -ne 0d) {
        throw ('Probability for outcome ' + $id + ' must use a 0.05 increment.')
    }
    $total += $probability
    Write-Output ('{0} = {1:F2}' -f $id, $probability)
}

Write-Output ('Sum = {0:F2}' -f $total)
if ($total -ne 1d) {
    throw 'Probabilities must sum to 1.00 as entered.'
}

