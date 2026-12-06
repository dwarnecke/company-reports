$ErrorActionPreference = 'Stop'

# Scenario judgments as of November 30, 2026. This script validates the weights.
$probabilities = [ordered]@{
    W1 = [decimal]0.10 # Workflow Adoption
    W2 = [decimal]0.40 # Scarce Capacity
    W3 = [decimal]0.25 # Competitive Compute
    W4 = [decimal]0.10 # Delivery Retrenchment
    W5 = [decimal]0.15 # Financial Restructuring
}

$standardStep = [decimal]0.05
$fineStep = [decimal]0.01
$fineStepThreshold = [decimal]0.10

if (([decimal]0.15 + [decimal]0.85) -ne [decimal]1) {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known decimal check passed: 0.15 + 0.85 = 1.00.'

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = $standardStep
    if ($probability -lt $fineStepThreshold) {
        $step = $fineStep
    }
    if ($probability -le 0 -or $probability -ge 1 -or ($probability % $step) -ne 0) {
        throw "Invalid probability for $($outcome.Key): $probability"
    }
    $total += $probability
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) {
    throw "Probabilities must sum to 1.00. Total: $total."
}
Write-Output ('Total {0:F2}' -f $total)
