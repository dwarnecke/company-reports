$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Durable Ad Franchise' = [decimal]0.50
    'B - AI Commerce Platform' = [decimal]0.20
    'C - Ad Signal Loss' = [decimal]0.15
    'D - Attention Migration' = [decimal]0.10
    'E - Forced Separation' = [decimal]0.03
    'F - Financial Restructuring' = [decimal]0.02
}

$discountFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) {
    $discountFactor *= [decimal]1.10
}
$knownPresentValue = [decimal]::Round([decimal]100 / $discountFactor, 4)
if ($knownPresentValue -ne [decimal]82.6446) { throw 'Decimal arithmetic check failed.' }
"Decimal check = $knownPresentValue"

$total = [decimal]0
foreach ($outcome in $probabilities.Keys) {
    $probability = $probabilities[$outcome]
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]0.01 -ne 0) {
        throw "Invalid probability for $outcome."
    }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) {
        throw "Probability must be a multiple of 0.05 for $outcome."
    }
    $total += $probability
    "{0} = {1:0.00}" -f $outcome, $probability
}
if ($total -ne [decimal]1) { throw "Probabilities sum to $total." }
"Total = {0:0.00}" -f $total

