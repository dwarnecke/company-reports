$ErrorActionPreference = 'Stop'

# Inputs from the recorded analysis. USD millions except per-share values.
[decimal]$TotalRevenue = 47704
$Segments = @(
    [pscustomobject]@{ Name = 'Production & Precision Agriculture'; Revenue = [decimal]15682; PriorRevenue = [decimal]17311; OperatingIncome = [decimal]1778 },
    [pscustomobject]@{ Name = 'Small Agriculture & Turf'; Revenue = [decimal]11739; PriorRevenue = [decimal]10224; OperatingIncome = [decimal]1771 },
    [pscustomobject]@{ Name = 'Construction & Forestry'; Revenue = [decimal]13871; PriorRevenue = [decimal]11382; OperatingIncome = [decimal]1473 },
    [pscustomobject]@{ Name = 'Financial Services'; Revenue = [decimal]5502; PriorRevenue = [decimal]5821; OperatingIncome = [decimal]1129 }
)
$Outcomes = @(
    [pscustomobject]@{ Name = 'Platform leadership'; Probability = [decimal]0.25; FairValue = [decimal]368.12 },
    [pscustomobject]@{ Name = 'Cyclical incumbent'; Probability = [decimal]0.50; FairValue = [decimal]291.58 },
    [pscustomobject]@{ Name = 'Open-stack erosion'; Probability = [decimal]0.15; FairValue = [decimal]190.93 },
    [pscustomobject]@{ Name = 'Finance retrenchment'; Probability = [decimal]0.08; FairValue = [decimal]177.38 },
    [pscustomobject]@{ Name = 'Severe restructuring'; Probability = [decimal]0.02; FairValue = [decimal]0.00 }
)
[decimal]$RegularSessionClose = 641.02

# Small known decimal-arithmetic check.
[decimal]$KnownResult = [decimal]100 / [decimal]1.10
if ([decimal]::Round($KnownResult, 4) -ne [decimal]90.9091) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output ("Known check: 100 / 1.10 = {0:N4}" -f $KnownResult)

foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue / $TotalRevenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - [decimal]1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ("{0}: revenue share {1:P4}; growth {2:P4}; operating margin {3:P4}" -f $Segment.Name, $RevenueShare, $Growth, $Margin)
}

[decimal]$ProbabilityTotal = [decimal]0
[decimal]$WeightedFairValue = [decimal]0
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedFairValue += $Outcome.Probability * $Outcome.FairValue
}
[decimal]$QuotePremiumToWeighted = ($RegularSessionClose / $WeightedFairValue) - [decimal]1
[decimal]$QuotePremiumToHighOutcome = ($RegularSessionClose / (($Outcomes | Measure-Object -Property FairValue -Maximum).Maximum)) - [decimal]1

Write-Output ("Probability total: {0:N10}" -f $ProbabilityTotal)
Write-Output ("Weighted fair value: {0:N4}" -f $WeightedFairValue)
Write-Output ("Regular-session close: {0:N2}" -f $RegularSessionClose)
Write-Output ("Close premium to weighted value: {0:P4}" -f $QuotePremiumToWeighted)
Write-Output ("Close premium to highest outcome value: {0:P4}" -f $QuotePremiumToHighOutcome)
