[decimal]$ControlA = 1.25
[decimal]$ControlB = 0.75

[decimal]$TotalRevenue = 331.839
[decimal]$PbpRevenue = 139.996
[decimal]$PbpPriorRevenue = 120.810
[decimal]$IcRevenue = 137.791
[decimal]$IcPriorRevenue = 106.265
[decimal]$MpcRevenue = 54.052
[decimal]$MpcPriorRevenue = 54.649

[decimal]$StackProbability = 0.40
[decimal]$StackValue = 456.916329
[decimal]$UtilityProbability = 0.30
[decimal]$UtilityValue = 290.501919
[decimal]$AgentProbability = 0.15
[decimal]$AgentValue = 177.213886
[decimal]$RegulatedProbability = 0.15
[decimal]$RegulatedValue = 236.349707

[decimal]$RegularSessionClose = 489.93

$Control = $ControlA + $ControlB
$ProbabilityTotal = $StackProbability + $UtilityProbability + $AgentProbability + $RegulatedProbability
$WeightedValue = ($StackProbability * $StackValue) + ($UtilityProbability * $UtilityValue) + ($AgentProbability * $AgentValue) + ($RegulatedProbability * $RegulatedValue)
$HighestOutcome = $StackValue
$QuotePremiumToHighest = $RegularSessionClose - $HighestOutcome
$QuotePremiumToWeighted = $RegularSessionClose - $WeightedValue
$QuotePremiumPercent = $QuotePremiumToWeighted / $WeightedValue

Write-Output "Decimal control: $ControlA + $ControlB = $Control"
Write-Output "PBP revenue share: $($PbpRevenue / $TotalRevenue)"
Write-Output "PBP revenue growth: $(($PbpRevenue / $PbpPriorRevenue) - 1)"
Write-Output "Intelligent Cloud revenue share: $($IcRevenue / $TotalRevenue)"
Write-Output "Intelligent Cloud revenue growth: $(($IcRevenue / $IcPriorRevenue) - 1)"
Write-Output "MPC revenue share: $($MpcRevenue / $TotalRevenue)"
Write-Output "MPC revenue growth: $(($MpcRevenue / $MpcPriorRevenue) - 1)"
Write-Output "Probability total: $ProbabilityTotal"
Write-Output "Weighted fair value: $WeightedValue"
Write-Output "Quote premium to highest outcome: $QuotePremiumToHighest"
Write-Output "Quote premium to weighted value: $QuotePremiumToWeighted"
Write-Output "Quote premium percentage: $QuotePremiumPercent"
