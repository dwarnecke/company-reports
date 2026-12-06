$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$flywheelExtension = 0.30
[decimal]$durableMaturity = 0.50
[decimal]$moatErosion = 0.15
[decimal]$franchiseShock = 0.05

# Small known calculation check
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum = $flywheelExtension + $durableMaturity + $moatErosion + $franchiseShock
if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00: got $probabilitySum"
}

Write-Output "Known decimal check: $knownLeft + $knownRight = $knownActual"
Write-Output "O1 Flywheel Extension: $flywheelExtension"
Write-Output "O2 Durable Maturity: $durableMaturity"
Write-Output "O3 Moat Erosion: $moatErosion"
Write-Output "O4 Franchise Shock: $franchiseShock"
Write-Output "Probability sum: $probabilitySum"
