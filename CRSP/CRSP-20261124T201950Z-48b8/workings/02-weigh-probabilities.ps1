$ErrorActionPreference = 'Stop'

# Outcome probabilities. These are judgments, not model outputs.
[decimal]$platformFranchise = 0.20
[decimal]$casgevyHarvest = 0.30
[decimal]$singleAssetRenewal = 0.20
[decimal]$managedRetrenchment = 0.25
[decimal]$terminalFailure = 0.05

# Small known decimal check required by the common policy.
[decimal]$decimalCheck = [decimal]0.1 + [decimal]0.2
if ($decimalCheck -ne [decimal]0.3) {
    throw "Decimal arithmetic check failed: $decimalCheck"
}

[decimal]$probabilityTotal =
    $platformFranchise +
    $casgevyHarvest +
    $singleAssetRenewal +
    $managedRetrenchment +
    $terminalFailure

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must total exactly 1.00; got $probabilityTotal"
}

Write-Output "Decimal check: 0.1 + 0.2 = $decimalCheck"
Write-Output "Platform franchise: $platformFranchise"
Write-Output "CASGEVY harvest: $casgevyHarvest"
Write-Output "Single-asset renewal: $singleAssetRenewal"
Write-Output "Managed retrenchment: $managedRetrenchment"
Write-Output "Terminal failure: $terminalFailure"
Write-Output "Total probability: $probabilityTotal"
