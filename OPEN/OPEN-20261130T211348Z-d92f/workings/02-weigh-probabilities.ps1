$ErrorActionPreference = 'Stop'

# Judgmental weights from the outcomes table in 02-weigh.md.
$probabilities = [ordered]@{
    A = [decimal]0.40 # Disciplined Resale
    B = [decimal]0.15 # Underwriting Advantage
    C = [decimal]0.20 # Fee Pivot
    D = [decimal]0.20 # Financial Restructuring
    E = [decimal]0.05 # Solvent Runoff
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probability = $probabilities[$id]
    if ($probability -lt 0 -or $probability -gt 1) {
        throw "Probability outside the valid range for $id."
    }
    $total += $probability
    '{0} {1:F2}' -f $id, $probability
}
if ($total -ne [decimal]1) {
    throw 'Probabilities must sum to one.'
}
'Total {0:F2}' -f $total

