# November 30, 2026 judgmental outcome probabilities for post-spin CTVA.
$probabilities = [ordered]@{
    'A Portfolio Renewal' = [decimal]0.50
    'B Generic Erosion' = [decimal]0.30
    'C Claims Constrain Capital' = [decimal]0.15
    'D Financial Restructuring' = [decimal]0.05
}
[decimal]$coarseStep = 0.05
[decimal]$fineStep = 0.01
[decimal]$fineStepThreshold = 0.10

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ([decimal]0.30 + [decimal]0.70 -ne [decimal]1) {
    throw 'Known decimal sum failed.'
}
Write-Output 'Decimal check passed: 0.30 + 0.70 = 1.00.'

[decimal]$total = 0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = $coarseStep
    if ($probability -lt $fineStepThreshold) {
        $step = $fineStep
    }
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for $($outcome.Key)."
    }
    $total += $probability
    '{0}: {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1) {
    throw 'Probabilities must sum to one.'
}
'Total: {0:F2}' -f $total
