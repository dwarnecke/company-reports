$ErrorActionPreference = 'Stop'

# Judgment probabilities as of November 30, 2026.
$probabilities = [ordered]@{
    'A Protected Franchise' = [decimal]0.40
    'B Successor Franchise' = [decimal]0.20
    'C Durable Coverage' = [decimal]0.15
    'D Branded Displacement' = [decimal]0.15
    'E Early Generics' = [decimal]0.06
    'F Safety Fracture' = [decimal]0.03
    'G Balance Sheet Restructuring' = [decimal]0.01
}

$knownDiscountFactor = [decimal]1
1..2 | ForEach-Object { $knownDiscountFactor *= [decimal]1.10 }
if (([decimal]121 / $knownDiscountFactor) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.Keys) {
    $probability = $probabilities[$outcome]
    if ($probability -le 0 -or $probability -gt 1 -or
        ($probability % [decimal]0.01) -ne 0 -or
        ($probability -ge [decimal]0.10 -and ($probability % [decimal]0.05) -ne 0)) {
        throw "Invalid probability for $outcome."
    }
    $total += $probability
    Write-Output ('{0:N2}  {1}' -f $probability, $outcome)
}
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
Write-Output ('{0:N2}  Total' -f $total)
