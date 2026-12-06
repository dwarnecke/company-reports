# Intel outcomes as of November 30, 2026. Values are research judgments.
$probabilities = [ordered]@{
    'A - Merchant Foundry'  = [decimal]'0.25'
    'B - Selective Integration' = [decimal]'0.45'
    'C - Outsourced Roadmap' = [decimal]'0.20'
    'D - Franchise Erosion' = [decimal]'0.08'
    'E - Financial Restructuring' = [decimal]'0.02'
}

if (([decimal]'0.10' + [decimal]'0.20') -ne [decimal]'0.30') {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check passed: 0.10 + 0.20 = 0.30.'

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -lt 0 -or $probability -gt 1) {
        throw "Probability out of range for $($outcome.Key)."
    }
    [decimal]$step = if ($probability -lt [decimal]'0.10') { '0.01' } else { '0.05' }
    if ($probability % $step -ne 0) {
        throw "Probability for $($outcome.Key) is off the allowed grid."
    }
    $total += $probability
    Write-Output ('{0}  {1:F2}' -f $outcome.Key, $probability)
}
if ($total -ne 1) {
    throw ('Probabilities must sum to 1.00. Current total: {0:F2}.' -f $total)
}
Write-Output ('Total  {0:F2}' -f $total)
