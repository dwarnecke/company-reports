[CmdletBinding()]
param()

# Inputs: Stage 2 outcome probabilities. These are judgments, not model outputs.
[decimal]$oncologyTransition = 0.45
[decimal]$respiratoryEquilibrium = 0.25
[decimal]$rareDiseaseFoothold = 0.10
[decimal]$managedContraction = 0.15
[decimal]$restructuring = 0.05

# Known arithmetic check required by the run policy.
[decimal]$knownCheck = ([decimal]0.20 + [decimal]0.30)
if ($knownCheck -ne [decimal]0.50) {
    throw "Decimal arithmetic check failed."
}

[decimal]$total = $oncologyTransition + $respiratoryEquilibrium +
    $rareDiseaseFoothold + $managedContraction + $restructuring

Write-Output ("Known check: {0:N2}" -f $knownCheck)
Write-Output ("O1 Oncology transition: {0:N2}" -f $oncologyTransition)
Write-Output ("O2 Respiratory equilibrium: {0:N2}" -f $respiratoryEquilibrium)
Write-Output ("O3 Rare-disease foothold: {0:N2}" -f $rareDiseaseFoothold)
Write-Output ("O4 Managed contraction: {0:N2}" -f $managedContraction)
Write-Output ("O5 Restructuring: {0:N2}" -f $restructuring)
Write-Output ("Probability total: {0:N2}" -f $total)

if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00."
}
