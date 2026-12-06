# Micron Technology, Inc. final-report presentation calculations
# Monetary inputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$TotalRevenue = [decimal]133188
$Segments = @(
    [ordered]@{Name='CMBU'; Revenue=[decimal]43085; PriorRevenue=[decimal]13524; OperatingIncome=[decimal]31225},
    [ordered]@{Name='CDBU'; Revenue=[decimal]37592; PriorRevenue=[decimal]7229; OperatingIncome=[decimal]29539},
    [ordered]@{Name='MCBU'; Revenue=[decimal]36601; PriorRevenue=[decimal]11859; OperatingIncome=[decimal]29208},
    [ordered]@{Name='AEBU'; Revenue=[decimal]15886; PriorRevenue=[decimal]4753; OperatingIncome=[decimal]11217}
)
$Outcomes = @(
    [ordered]@{Name='Architectural memory'; Probability=[decimal]0.25; Value=[decimal]1468.82},
    [ordered]@{Name='Contracted oligopoly'; Probability=[decimal]0.40; Value=[decimal]857.90},
    [ordered]@{Name='Commodity reset'; Probability=[decimal]0.25; Value=[decimal]276.82},
    [ordered]@{Name='Execution displacement'; Probability=[decimal]0.08; Value=[decimal]369.87},
    [ordered]@{Name='Restructuring'; Probability=[decimal]0.02; Value=[decimal]0.00}
)
[decimal]$LatestRegularClose = [decimal]628.82
[decimal]$DebtShare = [decimal]0.0546014275020822131553700014

# Required control using repeated division.
[decimal]$KnownFactor = [decimal]1
$KnownFactor = $KnownFactor / [decimal]1.10
$KnownFactor = $KnownFactor / [decimal]1.10
[decimal]$KnownPresentValue = [decimal]100 * $KnownFactor
[decimal]$ExpectedKnownPresentValue = [decimal]::Parse(
    '82.64462809917355371900826446',
    [Globalization.CultureInfo]::InvariantCulture
)
[decimal]$KnownError = $KnownPresentValue - $ExpectedKnownPresentValue
if ($KnownError -lt [decimal]0) { $KnownError = -$KnownError }
if ($KnownError -gt [decimal]0.0000000000000000000001) {
    throw 'Known decimal calculation failed.'
}

[decimal]$ProbabilitySum = [decimal]0
[decimal]$WeightedFairValue = [decimal]0
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedFairValue += $Outcome.Probability * $Outcome.Value
}
if ($ProbabilitySum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

Write-Output ('KNOWN_PRESENT_VALUE=' + $KnownPresentValue)
Write-Output 'SEGMENT|REVENUE_SHARE|GROWTH|OPERATING_MARGIN'
foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue / $TotalRevenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - [decimal]1
    [decimal]$OperatingMargin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output (($Segment.Name,$RevenueShare,$Growth,$OperatingMargin) -join '|')
}
Write-Output ('WEIGHTED_FAIR_VALUE=' + $WeightedFairValue)
Write-Output ('WEIGHTED_ROUNDED_DOLLARS=' + [decimal]::Round($WeightedFairValue,0,[MidpointRounding]::AwayFromZero))
Write-Output ('QUOTE_ROUNDED_DOLLARS=' + [decimal]::Round($LatestRegularClose,0,[MidpointRounding]::AwayFromZero))
Write-Output ('FAIR_VALUE_MINUS_QUOTE=' + ($WeightedFairValue-$LatestRegularClose))
Write-Output ('QUOTE_DISCOUNT_TO_FAIR_VALUE=' + (($WeightedFairValue-$LatestRegularClose)/$WeightedFairValue))
Write-Output ('FAIR_VALUE_UPSIDE_FROM_QUOTE=' + (($WeightedFairValue/$LatestRegularClose)-[decimal]1))
Write-Output ('DEBT_SHARE=' + $DebtShare)
