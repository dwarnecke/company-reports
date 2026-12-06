Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities. Keep these aligned with 02-weigh.md.
[decimal]$PlatformCompounding = 0.25
[decimal]$ContractHarvest = 0.40
[decimal]$FundingReset = 0.20
[decimal]$CustomerUnwind = 0.10
[decimal]$Restructuring = 0.05

# Small known decimal-arithmetic check required by the common policy.
[decimal]$KnownCheck = [decimal]0.1 + [decimal]0.2
if ($KnownCheck -ne [decimal]0.3) {
    throw "Decimal arithmetic check failed: expected 0.3, got $KnownCheck"
}

[decimal]$Total =
    $PlatformCompounding +
    $ContractHarvest +
    $FundingReset +
    $CustomerUnwind +
    $Restructuring

if ($Total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $Total"
}

Write-Output "Known decimal check: $KnownCheck"
Write-Output "Platform compounding: $PlatformCompounding"
Write-Output "Contract harvest: $ContractHarvest"
Write-Output "Funding reset: $FundingReset"
Write-Output "Customer unwind: $CustomerUnwind"
Write-Output "Restructuring: $Restructuring"
Write-Output "Probability total: $Total"
