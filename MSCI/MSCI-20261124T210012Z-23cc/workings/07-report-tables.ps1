# Inputs: final reviewed outcomes and reported financial history.
[decimal]$KnownNumerator = 1.00
[decimal]$KnownDenominator = 4.00

$Outcomes = @(
    [pscustomobject]@{ Name = 'Durable core'; Probability = [decimal]0.55; FairValue = [decimal]421.33 },
    [pscustomobject]@{ Name = 'Data platform'; Probability = [decimal]0.20; FairValue = [decimal]477.62 },
    [pscustomobject]@{ Name = 'Moat erosion'; Probability = [decimal]0.20; FairValue = [decimal]200.47 },
    [pscustomobject]@{ Name = 'Trust fracture'; Probability = [decimal]0.04; FairValue = [decimal]99.97 },
    [pscustomobject]@{ Name = 'Financial restructuring'; Probability = [decimal]0.01; FairValue = [decimal]0.00 }
)

$Segments = @(
    [pscustomobject]@{ Name = 'Index'; Revenue2025 = [decimal]1786.808; Revenue2024 = [decimal]1596.145; AdjustedEbitda2025 = [decimal]1366.008 },
    [pscustomobject]@{ Name = 'Analytics'; Revenue2025 = [decimal]714.397; Revenue2024 = [decimal]675.089; AdjustedEbitda2025 = [decimal]342.530 },
    [pscustomobject]@{ Name = 'Sustainability and Climate'; Revenue2025 = [decimal]353.915; Revenue2024 = [decimal]326.601; AdjustedEbitda2025 = [decimal]128.477 },
    [pscustomobject]@{ Name = 'Private Assets'; Revenue2025 = [decimal]279.339; Revenue2024 = [decimal]258.293; AdjustedEbitda2025 = [decimal]69.437 }
)

[decimal]$TotalRevenue2025 = 3134.459
[decimal]$DebtCarryingValue = 6716.9
[decimal]$ReportedEquity = -3016.4
[decimal]$TreasurySharesAtCost = 10958.2
[decimal]$Cash = 261.0
[decimal]$Quote = 633.92
[decimal]$WeightedProbability = 0.00
[decimal]$WeightedFairValue = 0.00

$KnownResult = $KnownNumerator / $KnownDenominator
if ($KnownResult -ne [decimal]0.25) {
    throw 'Decimal arithmetic check failed.'
}

foreach ($Outcome in $Outcomes) {
    $WeightedProbability += $Outcome.Probability
    $WeightedFairValue += $Outcome.Probability * $Outcome.FairValue
}
if ($WeightedProbability -ne [decimal]1.00) {
    throw 'Outcome probabilities do not sum to one.'
}

[decimal]$AdjustedInvestedCapital = $DebtCarryingValue + $ReportedEquity + $TreasurySharesAtCost - $Cash
[decimal]$DebtShare = $DebtCarryingValue / $AdjustedInvestedCapital
[decimal]$QuotePremiumToWeighted = ($Quote / $WeightedFairValue) - [decimal]1.00
[decimal]$QuotePremiumToHighest = ($Quote / (($Outcomes | Measure-Object FairValue -Maximum).Maximum)) - [decimal]1.00

Write-Output ('Known decimal check: {0:N2}' -f $KnownResult)
Write-Output ('Probability sum: {0:N2}' -f $WeightedProbability)
Write-Output ('Weighted fair value from printed outcomes: {0:N4}' -f $WeightedFairValue)
Write-Output ('Debt share: {0:P4}' -f $DebtShare)
Write-Output ('Quote premium to weighted fair value: {0:P2}' -f $QuotePremiumToWeighted)
Write-Output ('Quote premium to highest outcome value: {0:P2}' -f $QuotePremiumToHighest)

Write-Output 'Segment calculations:'
foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue2025 / $TotalRevenue2025
    [decimal]$RevenueGrowth = ($Segment.Revenue2025 / $Segment.Revenue2024) - [decimal]1.00
    [decimal]$AdjustedEbitdaMargin = $Segment.AdjustedEbitda2025 / $Segment.Revenue2025
    Write-Output ('{0}: share {1:P2}; growth {2:P2}; adjusted EBITDA margin {3:P2}' -f $Segment.Name, $RevenueShare, $RevenueGrowth, $AdjustedEbitdaMargin)
}
