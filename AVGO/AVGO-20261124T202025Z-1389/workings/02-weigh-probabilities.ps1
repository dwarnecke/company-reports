$ErrorActionPreference = 'Stop'

# Inputs: judgmental outcome probabilities as of 2026-11-24.
[decimal]$openStandard = 0.20
[decimal]$designInHarvest = 0.45
[decimal]$siliconDisplacement = 0.15
[decimal]$softwareEscape = 0.10
[decimal]$financingUnwind = 0.07
[decimal]$restructuring = 0.03

# Small known calculation required by the run policy.
[decimal]$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) {
    throw "Known decimal arithmetic check failed."
}

[decimal]$total = $openStandard + $designInHarvest + $siliconDisplacement +
    $softwareEscape + $financingUnwind + $restructuring

Write-Output "Known decimal check: 1 + 2 = $known"
Write-Output "O1 Open Standard: $openStandard"
Write-Output "O2 Design-In Harvest: $designInHarvest"
Write-Output "O3 Silicon Displacement: $siliconDisplacement"
Write-Output "O4 Software Escape: $softwareEscape"
Write-Output "O5 Financing Unwind: $financingUnwind"
Write-Output "O6 Restructuring: $restructuring"
Write-Output "Probability sum: $total"

if ($total -ne [decimal]1) {
    throw "Outcome probabilities do not sum to 1."
}
