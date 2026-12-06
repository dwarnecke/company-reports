$ErrorActionPreference = 'Stop'

# Inputs: judgmental outcome probabilities for the research-stage scenario tree.
[decimal]$platformConvergence = 0.40
[decimal]$coreFortress = 0.40
[decimal]$workflowErosion = 0.15
[decimal]$regulatoryRetreat = 0.05

# Required small known calculation check before the task calculation.
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
[decimal]$knownExpected = 1.00
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal sanity check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum =
    $platformConvergence +
    $coreFortress +
    $workflowErosion +
    $regulatoryRetreat

Write-Output "Decimal sanity check (0.25 + 0.75): $knownActual"
Write-Output "Platform convergence: $platformConvergence"
Write-Output "Core fortress: $coreFortress"
Write-Output "Workflow erosion: $workflowErosion"
Write-Output "Regulatory retreat: $regulatoryRetreat"
Write-Output "Probability sum: $probabilitySum"

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}

Write-Output 'Probability check: PASS'
