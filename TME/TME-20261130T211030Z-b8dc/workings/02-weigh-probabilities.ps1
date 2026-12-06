$ErrorActionPreference = 'Stop'

# Probability judgments as of 2026-11-30 for the first ten valuation periods.
$probabilities = [ordered]@{
    A = 0.50d # Music retention
    B = 0.15d # Audio integration
    C = 0.30d # Competitive erosion
    D = 0.05d # Forced restructuring
}

if ((0.25d + 0.75d) -ne 1.00d) { throw 'Decimal arithmetic check failed.' }

[decimal]$total = 0
foreach ($id in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$id]
    if ($probability -lt 0d -or $probability -gt 1d) { throw "Out-of-range probability for $id." }
    if ($probability % 0.01d -ne 0d) { throw "Probability for $id is finer than 0.01." }
    if ($probability -ge 0.10d -and $probability % 0.05d -ne 0d) { throw "Probability for $id is finer than 0.05." }
    $total += $probability
    '{0} | {1:F2}' -f $id, $probability
}

if ($total -ne 1.00d) { throw "Probabilities sum to $total." }
'Total | {0:F2}' -f $total

