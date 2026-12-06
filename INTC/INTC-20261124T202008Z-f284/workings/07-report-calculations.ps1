$ErrorActionPreference = 'Stop'

# Inputs: final reviewed outcomes, FY2025 segment results, and the latest regular-session close.
[decimal]$KnownLeft = 2
[decimal]$KnownRight = 3

$Outcomes = @(
    [pscustomobject]@{ Name = 'Foundry Breakout'; Probability = [decimal]'0.25'; FairValue = [decimal]'37.67' }
    [pscustomobject]@{ Name = 'Internal IDM'; Probability = [decimal]'0.40'; FairValue = [decimal]'17.93' }
    [pscustomobject]@{ Name = 'Fabless Pivot'; Probability = [decimal]'0.20'; FairValue = [decimal]'24.65' }
    [pscustomobject]@{ Name = 'Franchise Erosion'; Probability = [decimal]'0.10'; FairValue = [decimal]'4.46' }
    [pscustomobject]@{ Name = 'Financial Restructuring'; Probability = [decimal]'0.05'; FairValue = [decimal]'0.00' }
)

[decimal]$ConsolidatedRevenue2025 = 52853
$Segments = @(
    [pscustomobject]@{ Name = 'CCPG'; Revenue2025 = [decimal]32228; Revenue2024 = [decimal]33346; OperatingIncome2025 = [decimal]9317 }
    [pscustomobject]@{ Name = 'DCAI'; Revenue2025 = [decimal]16919; Revenue2024 = [decimal]16125; OperatingIncome2025 = [decimal]3422 }
    [pscustomobject]@{ Name = 'Intel Foundry'; Revenue2025 = [decimal]17826; Revenue2024 = [decimal]17317; OperatingIncome2025 = [decimal]-10318 }
    [pscustomobject]@{ Name = 'All Other'; Revenue2025 = [decimal]3563; Revenue2024 = [decimal]3601; OperatingIncome2025 = [decimal]264 }
)

[decimal]$LatestClose = [decimal]'54.80'
[decimal]$Debt = 50134
[decimal]$InvestedCapital = [decimal]'124876.2'

if (($KnownLeft + $KnownRight) -ne 5) { throw 'Known calculation failed.' }
Write-Output 'Known check: 2 + 3 = 5'

[decimal]$ProbabilitySum = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.FairValue
}

Write-Output ("Probability sum: {0}" -f $ProbabilitySum)
Write-Output ("Weighted value from printed outcome values: {0:N4}" -f $WeightedValue)
Write-Output ("Quote less weighted value: {0:N4}" -f ($LatestClose - $WeightedValue))
Write-Output ("Quote / weighted value: {0:N4}x" -f ($LatestClose / $WeightedValue))
Write-Output ("Debt share: {0:P10}" -f ($Debt / $InvestedCapital))

foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue2025 / $ConsolidatedRevenue2025
    [decimal]$Growth = ($Segment.Revenue2025 / $Segment.Revenue2024) - [decimal]1
    [decimal]$Margin = $Segment.OperatingIncome2025 / $Segment.Revenue2025
    Write-Output ("{0}: revenue share {1:P4}; growth {2:P4}; operating margin {3:P4}" -f $Segment.Name, $RevenueShare, $Growth, $Margin)
}
