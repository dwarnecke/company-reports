# Inputs: outcome probabilities. These are judgments, not financial-model inputs.
[decimal]$O1PlatformLeader = 0.20
[decimal]$O2SovereignSpecialist = 0.35
[decimal]$O3SoftwareSurvivor = 0.10
[decimal]$O4ModalityDisplaced = 0.20
[decimal]$O5Failure = 0.15

# Known arithmetic check before the task calculation.
[decimal]$known = [decimal]1.2 + [decimal]3.4
if ($known -ne [decimal]4.6) {
    throw "Decimal arithmetic check failed: expected 4.6, got $known"
}

[decimal[]]$probabilities = @(
    $O1PlatformLeader,
    $O2SovereignSpecialist,
    $O3SoftwareSurvivor,
    $O4ModalityDisplaced,
    $O5Failure
)

[decimal]$total = 0
foreach ($probability in $probabilities) {
    $total += $probability
}

Write-Output ("Known decimal check: {0:N1}" -f $known)
Write-Output ("O1 Platform leader: {0:N2}" -f $O1PlatformLeader)
Write-Output ("O2 Sovereign specialist: {0:N2}" -f $O2SovereignSpecialist)
Write-Output ("O3 Software survivor: {0:N2}" -f $O3SoftwareSurvivor)
Write-Output ("O4 Modality displaced: {0:N2}" -f $O4ModalityDisplaced)
Write-Output ("O5 Failure: {0:N2}" -f $O5Failure)
Write-Output ("Probability total: {0:N2}" -f $total)

if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; calculated $total"
}
