$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities are judgments as of 2026-11-24.
[decimal]$platformControlPlane = 0.40
[decimal]$durableSpecialist    = 0.30
[decimal]$suiteDisplacement    = 0.15
[decimal]$trustFracture        = 0.10
[decimal]$capitalReset         = 0.05

# Small known calculation check required by the run policy.
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
[decimal]$knownTotal = $knownLeft + $knownRight
if ($knownTotal -ne [decimal]1.00) {
    throw "Decimal arithmetic check failed: expected 1.00, got $knownTotal"
}

[decimal]$probabilityTotal =
    $platformControlPlane +
    $durableSpecialist +
    $suiteDisplacement +
    $trustFracture +
    $capitalReset

Write-Output ("Known decimal check: {0:N2}" -f $knownTotal)
Write-Output ("Platform control plane: {0:P0}" -f $platformControlPlane)
Write-Output ("Durable specialist: {0:P0}" -f $durableSpecialist)
Write-Output ("Suite displacement: {0:P0}" -f $suiteDisplacement)
Write-Output ("Trust fracture: {0:P0}" -f $trustFracture)
Write-Output ("Capital reset: {0:P0}" -f $capitalReset)
Write-Output ("Probability total: {0:N2}" -f $probabilityTotal)

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilityTotal"
}
