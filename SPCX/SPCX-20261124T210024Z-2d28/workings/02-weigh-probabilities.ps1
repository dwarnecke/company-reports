$ErrorActionPreference = 'Stop'

# Outcome probabilities. Keep these inputs at the top so later stages can edit
# and rerun the probability check without changing the calculation logic.
[decimal]$integratedFlywheel = 0.20
[decimal]$connectivityCore   = 0.25
[decimal]$terrestrialSI      = 0.15
[decimal]$teslaCombination   = 0.25
[decimal]$moatErosion        = 0.10
[decimal]$restructuring      = 0.05

# Small known calculation to verify decimal arithmetic in this shell.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum =
    $integratedFlywheel +
    $connectivityCore +
    $terrestrialSI +
    $teslaCombination +
    $moatErosion +
    $restructuring

Write-Output "Known decimal check: $knownLeft + $knownRight = $knownActual"
Write-Output "Integrated flywheel: $integratedFlywheel"
Write-Output "Connectivity core:   $connectivityCore"
Write-Output "Terrestrial SI:      $terrestrialSI"
Write-Output "Tesla combination:   $teslaCombination"
Write-Output "Moat erosion:        $moatErosion"
Write-Output "Restructuring:       $restructuring"
Write-Output "Probability sum:     $probabilitySum"

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}
