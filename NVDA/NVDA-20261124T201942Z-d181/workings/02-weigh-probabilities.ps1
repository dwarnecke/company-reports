$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities are judgments stated in decimal form.
[decimal]$platformStandard = 0.35
[decimal]$workloadBifurcation = 0.30
[decimal]$openStackDisplacement = 0.15
[decimal]$capitalCycleReset = 0.10
[decimal]$regulatoryFragmentation = 0.09
[decimal]$commitmentRestructuring = 0.01

# Small known calculation required by the common policy.
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) {
    throw "Decimal arithmetic check failed."
}

[decimal]$sum =
    $platformStandard +
    $workloadBifurcation +
    $openStackDisplacement +
    $capitalCycleReset +
    $regulatoryFragmentation +
    $commitmentRestructuring

Write-Output ("Known decimal check: 2 + 3 = {0}" -f $known)
Write-Output ("Platform standard: {0:P0}" -f $platformStandard)
Write-Output ("Workload bifurcation: {0:P0}" -f $workloadBifurcation)
Write-Output ("Open-stack displacement: {0:P0}" -f $openStackDisplacement)
Write-Output ("Capital-cycle reset: {0:P0}" -f $capitalCycleReset)
Write-Output ("Regulatory fragmentation: {0:P0}" -f $regulatoryFragmentation)
Write-Output ("Commitment restructuring: {0:P0}" -f $commitmentRestructuring)
Write-Output ("Probability sum: {0:N2}" -f $sum)

if ($sum -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00."
}
