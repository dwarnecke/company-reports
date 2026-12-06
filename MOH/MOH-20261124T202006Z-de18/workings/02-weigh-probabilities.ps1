# Inputs: outcome probabilities are judgments as of 2026-11-24.
[decimal]$rateReset = 0.40
[decimal]$dualFlywheel = 0.15
[decimal]$policyRetreat = 0.15
[decimal]$contractErosion = 0.10
[decimal]$costTrap = 0.15
[decimal]$capitalBreak = 0.05

# Small known calculation check required by the common policy.
[decimal]$knownLeft = 0.10
[decimal]$knownRight = 0.20
[decimal]$knownExpected = 0.30
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilityTotal =
    $rateReset +
    $dualFlywheel +
    $policyRetreat +
    $contractErosion +
    $costTrap +
    $capitalBreak

Write-Output "Known decimal check: $knownLeft + $knownRight = $knownActual"
Write-Output "Rate Reset:       $rateReset"
Write-Output "Dual Flywheel:    $dualFlywheel"
Write-Output "Policy Retreat:   $policyRetreat"
Write-Output "Contract Erosion: $contractErosion"
Write-Output "Cost Trap:        $costTrap"
Write-Output "Capital Break:    $capitalBreak"
Write-Output "Probability total: $probabilityTotal"

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilityTotal"
}
