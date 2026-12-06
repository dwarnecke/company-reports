Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: judgment probabilities for the four mutually exclusive outcomes.
[decimal]$serviceRecovery = 0.35
[decimal]$durablePlateau = 0.40
[decimal]$franchiseErosion = 0.20
[decimal]$debtRestructuring = 0.05

# Small known calculation check required by the run policy.
[decimal]$knownLeft = 0.10
[decimal]$knownRight = 0.20
[decimal]$knownExpected = 0.30
[decimal]$knownActual = $knownLeft + $knownRight

if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum =
    $serviceRecovery +
    $durablePlateau +
    $franchiseErosion +
    $debtRestructuring

Write-Output "Known decimal check (0.10 + 0.20): $knownActual"
Write-Output "Service Recovery: $serviceRecovery"
Write-Output "Durable Plateau: $durablePlateau"
Write-Output "Franchise Erosion: $franchiseErosion"
Write-Output "Debt Restructuring: $debtRestructuring"
Write-Output "Probability sum: $probabilitySum"

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00: $probabilitySum"
}
