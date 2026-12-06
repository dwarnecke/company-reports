$ErrorActionPreference = 'Stop'

$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Name = 'Standard Holds'; Probability = 0.50d }
    [pscustomobject]@{ ID = 'B'; Name = 'Lender Substitution'; Probability = 0.40d }
    [pscustomobject]@{ ID = 'C'; Name = 'Bureau Squeeze'; Probability = 0.08d }
    [pscustomobject]@{ ID = 'D'; Name = 'Financial Restructuring'; Probability = 0.02d }
)

if ((0.10d + 0.20d) -ne 0.30d) {
    throw 'Decimal arithmetic check failed.'
}

$total = 0d
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability
}

if ($total -ne 1.00d) {
    throw "Outcome probabilities sum to $total."
}

$outcomes | Format-Table -AutoSize
Write-Output "Total probability: $total"
