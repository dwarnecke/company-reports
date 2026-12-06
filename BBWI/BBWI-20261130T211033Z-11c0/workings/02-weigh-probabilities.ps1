$ErrorActionPreference = 'Stop'

# Research judgments as of November 30, 2026.
$probabilities = [ordered]@{
    'A - Owned Retail Renewal' = [decimal]0.35
    'B - Partner Channel Pivot' = [decimal]0.15
    'C - Store Demand Erosion' = [decimal]0.45
    'D - Supply Moat Loss' = [decimal]0.04
    'E - Creditor Restructuring' = [decimal]0.01
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $weight = $outcome.Value
    $increment = [decimal]0.05
    if ($weight -lt [decimal]0.10) {
        $increment = [decimal]0.01
    }
    if ($weight -le 0 -or $weight -gt 1 -or ($weight % $increment) -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }

    $total += $weight
    '{0,-32} {1:0.00}' -f $outcome.Key, $weight
}

if ($total -ne [decimal]1.00) {
    throw "Outcomes sum to $total and must sum to 1.00."
}
'{0,-32} {1:0.00}' -f 'Total', $total
