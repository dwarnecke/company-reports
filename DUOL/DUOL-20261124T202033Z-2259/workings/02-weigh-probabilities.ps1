[CmdletBinding()]
param()

# Inputs: judgment probabilities for the four mutually exclusive outcomes.
[decimal]$EducationPlatform = 0.25
[decimal]$CoreLanguageLeader = 0.50
[decimal]$AICommoditization = 0.20
[decimal]$TrustBreak = 0.05

# Required small known calculation check before the task calculation.
[decimal]$KnownLeft = 0.25
[decimal]$KnownRight = 0.75
[decimal]$KnownExpected = 1.00
[decimal]$KnownActual = $KnownLeft + $KnownRight
if ($KnownActual -ne $KnownExpected) {
    throw "Known decimal-arithmetic check failed: $KnownActual"
}

[decimal]$ProbabilitySum =
    $EducationPlatform +
    $CoreLanguageLeader +
    $AICommoditization +
    $TrustBreak

Write-Output ("Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $KnownLeft, $KnownRight, $KnownActual)
Write-Output ("Education Platform: {0:N2}" -f $EducationPlatform)
Write-Output ("Core Language Leader: {0:N2}" -f $CoreLanguageLeader)
Write-Output ("AI Commoditization: {0:N2}" -f $AICommoditization)
Write-Output ("Trust Break: {0:N2}" -f $TrustBreak)
Write-Output ("Probability sum: {0:N2}" -f $ProbabilitySum)

if ($ProbabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; actual sum is $ProbabilitySum"
}
