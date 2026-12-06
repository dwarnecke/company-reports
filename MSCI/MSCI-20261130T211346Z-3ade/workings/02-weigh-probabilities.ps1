$ErrorActionPreference = 'Stop'

# Judgment weights as of November 30, 2026. The IDs match the weigh document.
$outcomes = [ordered]@{
    W1 = 0.60d  # Benchmark Continuity
    W2 = 0.20d  # Total Portfolio Adoption
    W3 = 0.10d  # Benchmark Mandate Migration
    W4 = 0.08d  # Workflow Displacement
    W5 = 0.02d  # Debt Restructuring
}

if ((0.10d + 0.20d) -ne 0.30d) {
    throw 'Decimal arithmetic check failed.'
}

$total = 0d
foreach ($id in $outcomes.Keys) {
    $probability = $outcomes[$id]
    $increment = if ($probability -lt 0.10d) { 0.01d } else { 0.05d }
    if ($probability -le 0d -or $probability -ge 1d -or ($probability % $increment) -ne 0d) {
        throw "Probability for $id is outside the allowed range or increment."
    }
    $total += $probability
    '{0} {1:F2}' -f $id, $probability
}

if ($total -ne 1d) {
    throw "Probabilities total $total instead of 1."
}
'Total {0:F2}' -f $total
