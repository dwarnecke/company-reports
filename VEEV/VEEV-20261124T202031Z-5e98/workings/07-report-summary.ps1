Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: probabilities, USD per-share values, and latest completed regular-session close.
$Outcomes = @(
    [pscustomobject]@{ Name='Integrated Standard'; Probability=[decimal]0.25; FairValue=[decimal]201.02 },
    [pscustomobject]@{ Name='Durable Specialist'; Probability=[decimal]0.50; FairValue=[decimal]157.22 },
    [pscustomobject]@{ Name='Commercial Fracture'; Probability=[decimal]0.15; FairValue=[decimal]113.52 },
    [pscustomobject]@{ Name='Horizontal Breakout'; Probability=[decimal]0.05; FairValue=[decimal]167.86 },
    [pscustomobject]@{ Name='Suite Commoditized'; Probability=[decimal]0.05; FairValue=[decimal]57.57 }
)
[decimal]$LatestClose = 268.65
[datetime]$LatestCloseDate = [datetime]'2026-11-23'

# Known calculation check.
[decimal]$Known = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]'90.90909090909090909090909091'
[decimal]$KnownDifference = $Known - $KnownExpected
if ($KnownDifference -lt 0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]'0.00000000000000000000000001') { throw 'Known calculation failed.' }

[decimal]$ProbabilitySum = 0
[decimal]$WeightedFairValue = 0
[decimal]$LowValue = $Outcomes[0].FairValue
[decimal]$HighValue = $Outcomes[0].FairValue
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedFairValue += $Outcome.Probability * $Outcome.FairValue
    if ($Outcome.FairValue -lt $LowValue) { $LowValue = $Outcome.FairValue }
    if ($Outcome.FairValue -gt $HighValue) { $HighValue = $Outcome.FairValue }
}
if ($ProbabilitySum -ne [decimal]1) { throw "Probability sum is $ProbabilitySum." }

[decimal]$FairValueRelativeToClose = ($WeightedFairValue / $LatestClose) - [decimal]1
[decimal]$ClosePremiumToFairValue = ($LatestClose / $WeightedFairValue) - [decimal]1
[decimal]$CloseAboveHigh = $LatestClose - $HighValue

"Known calculation={0:N12}" -f $Known
"Probability sum={0:N9}" -f $ProbabilitySum
"Weighted fair value from printed outcomes={0:N4}" -f $WeightedFairValue
"Outcome range={0:N2} to {1:N2}" -f $LowValue,$HighValue
"Completed close={0:N2} on {1:yyyy-MM-dd}" -f $LatestClose,$LatestCloseDate
"Fair value relative to close={0:P2}" -f $FairValueRelativeToClose
"Close premium to fair value={0:P2}" -f $ClosePremiumToFairValue
"Close above modeled high={0:N2}" -f $CloseAboveHigh
