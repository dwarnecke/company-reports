$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$WeightedFairValue = 170.223665
[decimal]$Quote = 277.36
[decimal]$HighestOutcome = 226.052899

$Outcomes = @(
    [pscustomobject]@{ Name = 'Embedded AI'; Probability = [decimal]0.35; Value = [decimal]226.05 },
    [pscustomobject]@{ Name = 'Agent Displacement'; Probability = [decimal]0.20; Value = [decimal]76.64 },
    [pscustomobject]@{ Name = 'Compute Platform'; Probability = [decimal]0.15; Value = [decimal]203.53 },
    [pscustomobject]@{ Name = 'Capacity Trap'; Probability = [decimal]0.15; Value = [decimal]154.81 },
    [pscustomobject]@{ Name = 'Court Unbundling'; Probability = [decimal]0.08; Value = [decimal]107.24 },
    [pscustomobject]@{ Name = 'Autonomy Network'; Probability = [decimal]0.05; Value = [decimal]190.50 },
    [pscustomobject]@{ Name = 'Structural Split'; Probability = [decimal]0.02; Value = [decimal]196.11 }
)

[decimal]$TotalRevenue = 402.836
$Segments = @(
    [pscustomobject]@{ Name = 'Google Services'; Revenue = [decimal]342.721; PriorRevenue = [decimal]304.930; OperatingIncome = [decimal]139.404 },
    [pscustomobject]@{ Name = 'Google Cloud'; Revenue = [decimal]58.705; PriorRevenue = [decimal]43.229; OperatingIncome = [decimal]13.910 },
    [pscustomobject]@{ Name = 'Other Bets'; Revenue = [decimal]1.537; PriorRevenue = [decimal]1.648; OperatingIncome = [decimal]-7.515 }
)

# Required known-value check, using repeated decimal multiplication.
[decimal]$KnownFactor = 1
$KnownFactor *= [decimal]1.10
$KnownFactor *= [decimal]1.10
[decimal]$KnownPresentValue = [decimal]1 / $KnownFactor
if ([decimal]::Round($KnownPresentValue, 6) -ne [decimal]0.826446) {
    throw 'Known-value check failed.'
}

[decimal]$ProbabilityTotal = 0
[decimal]$WeightedFromPrintedValues = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedFromPrintedValues += $Outcome.Probability * $Outcome.Value
}

Write-Output ("Known-value check: {0:N6}" -f $KnownPresentValue)
Write-Output ("Probability total: {0:N9}" -f $ProbabilityTotal)
Write-Output ("Weighted value from printed outcome values: {0:N6}" -f $WeightedFromPrintedValues)
Write-Output ("Full-precision weighted fair value: {0:N6}" -f $WeightedFairValue)
Write-Output ("Quote premium to weighted fair value: {0:N2}%" -f ((($Quote / $WeightedFairValue) - [decimal]1) * [decimal]100))
Write-Output ("Quote premium to highest outcome: {0:N2}%" -f ((($Quote / $HighestOutcome) - [decimal]1) * [decimal]100))
Write-Output ("Quote minus weighted fair value: `${0:N2}" -f ($Quote - $WeightedFairValue))
Write-Output ("Quote minus highest outcome: `${0:N2}" -f ($Quote - $HighestOutcome))

foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue / $TotalRevenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - [decimal]1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ("{0}: share {1:P1}; growth {2:P1}; margin {3:P1}" -f $Segment.Name, $RevenueShare, $Growth, $Margin)
}
