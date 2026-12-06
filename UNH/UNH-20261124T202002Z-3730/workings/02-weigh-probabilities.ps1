# UnitedHealth Group weigh-stage outcome probabilities.
# Probabilities are judgments, expressed as decimals, and are the only scenario
# figures set in this stage.

# Known decimal-arithmetic check.
[decimal]$KnownA = 0.4
[decimal]$KnownB = 0.6
[decimal]$KnownExpected = 1.0

# Outcome probability inputs.
[decimal]$IntegratedRecovery = 0.40
[decimal]$RegulatedUtility = 0.35
[decimal]$ExecutionRelapse = 0.20
[decimal]$StructuralSeparation = 0.05

if (($KnownA + $KnownB) -ne $KnownExpected) {
    throw "Known decimal check failed."
}

[decimal]$ProbabilityTotal = $IntegratedRecovery + $RegulatedUtility + $ExecutionRelapse + $StructuralSeparation
if ($ProbabilityTotal -ne 1.0) {
    throw "Outcome probabilities do not sum to 1.0: $ProbabilityTotal"
}

Write-Output "Known decimal check: $KnownA + $KnownB = $($KnownA + $KnownB) (PASS)"
Write-Output "Integrated recovery: $IntegratedRecovery"
Write-Output "Regulated utility: $RegulatedUtility"
Write-Output "Execution relapse: $ExecutionRelapse"
Write-Output "Structural separation: $StructuralSeparation"
Write-Output "Total probability: $ProbabilityTotal (PASS)"
