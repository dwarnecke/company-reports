$ErrorActionPreference = 'Stop'

# Inputs: analytical scenario probabilities for the 2026-11-24 weigh stage.
[decimal]$integratedRenewal = 0.25
[decimal]$infrastructurePivot = 0.45
[decimal]$ecosystemSqueeze = 0.25
[decimal]$strategicSale = 0.04
[decimal]$distressRestructuring = 0.01

# Small known-value check required by the run policy.
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
[decimal]$knownExpected = 1.00
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Known calculation failed: $knownLeft + $knownRight = $knownActual, expected $knownExpected"
}

[decimal]$probabilityTotal =
    $integratedRenewal +
    $infrastructurePivot +
    $ecosystemSqueeze +
    $strategicSale +
    $distressRestructuring

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Scenario probabilities sum to $probabilityTotal, not 1.00"
}

Write-Output "Known check: $knownLeft + $knownRight = $knownActual (expected $knownExpected)"
Write-Output "Integrated renewal: $integratedRenewal"
Write-Output "Infrastructure pivot: $infrastructurePivot"
Write-Output "Ecosystem squeeze: $ecosystemSqueeze"
Write-Output "Strategic sale: $strategicSale"
Write-Output "Distress restructuring: $distressRestructuring"
Write-Output "Probability total: $probabilityTotal"
