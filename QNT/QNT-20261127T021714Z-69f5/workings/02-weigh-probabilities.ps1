# Inputs: scenario probabilities. Keep these in decimal form so the model stage
# can change them without introducing binary floating-point rounding.
[decimal]$platformStandard = 0.20
[decimal]$computeLeader = 0.25
[decimal]$researchFranchise = 0.30
[decimal]$modalityEclipse = 0.20
[decimal]$capitalFailure = 0.05

# Known check: one quarter plus three quarters must equal exactly one.
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
[decimal]$knownSum = $knownLeft + $knownRight
if ($knownSum -ne [decimal]1.00) {
    throw "Decimal arithmetic check failed: expected 1.00, got $knownSum"
}

[decimal[]]$probabilities = @(
    $platformStandard,
    $computeLeader,
    $researchFranchise,
    $modalityEclipse,
    $capitalFailure
)

[decimal]$probabilitySum = 0
foreach ($probability in $probabilities) {
    if ($probability -lt 0 -or $probability -gt 1) {
        throw "Probability outside [0,1]: $probability"
    }
    $probabilitySum += $probability
}

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}

Write-Output ("Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $knownLeft, $knownRight, $knownSum)
Write-Output ("O1 Platform standard: {0:N2}" -f $platformStandard)
Write-Output ("O2 Compute leader: {0:N2}" -f $computeLeader)
Write-Output ("O3 Research franchise: {0:N2}" -f $researchFranchise)
Write-Output ("O4 Modality eclipse: {0:N2}" -f $modalityEclipse)
Write-Output ("O5 Capital failure: {0:N2}" -f $capitalFailure)
Write-Output ("Probability sum: {0:N2}" -f $probabilitySum)
