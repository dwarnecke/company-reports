$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A Convergence Takes Hold' = [decimal]0.20
    'B Local Scale Holds' = [decimal]0.45
    'C Access Commoditizes' = [decimal]0.30
    'D Debt Restructuring' = [decimal]0.05
}

[decimal]$total = 0
foreach ($outcome in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$outcome]
    $total += $probability
    Write-Output ('{0}: {1:0.00}' -f $outcome, $probability)
}
if ($total -ne [decimal]1) { throw "Outcome probabilities sum to $total." }
Write-Output ('Total: {0:0.00}' -f $total)
