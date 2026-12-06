$ErrorActionPreference = 'Stop'

$reviewedOutcomes = @(
    @{ Name = 'Brazil Deepening'; Probability = [decimal]0.40; Value = [decimal]17.15 }
    @{ Name = 'Regional Replication'; Probability = [decimal]0.25; Value = [decimal]18.79 }
    @{ Name = 'Cross-Border Scale'; Probability = [decimal]0.05; Value = [decimal]19.62 }
    @{ Name = 'Competitive Convergence'; Probability = [decimal]0.20; Value = [decimal]9.07 }
    @{ Name = 'Capital Retrenchment'; Probability = [decimal]0.08; Value = [decimal]4.87 }
    @{ Name = 'Distressed Resolution'; Probability = [decimal]0.02; Value = [decimal]0.00 }
)
$matureSecuredFundingRatePercent = [decimal]7.6
$commonEquityPremiumPoints = [decimal]4.5
$financialBillsBillions = [decimal]3.081238
$investedCapitalBillions = [decimal]15.826175

$knownFactor = [decimal]1.10 * [decimal]1.10
if (([decimal]121 / $knownFactor) -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

$probability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $reviewedOutcomes) {
    $probability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    $digits = 0
    if ($outcome.Value -lt [decimal]5) { $digits = 2 }
    Write-Output ('{0} | {1:F2} | {2}' -f $outcome.Name, $outcome.Probability, $outcome.Value.ToString("F$digits"))
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities must add to one.' }
$marketRatePercent = [math]::Round(($matureSecuredFundingRatePercent + $commonEquityPremiumPoints) * [decimal]2, 0) / [decimal]2
$debtSharePercent = [decimal]100 * $financialBillsBillions / $investedCapitalBillions
Write-Output ('Weighted value before report rounding: {0:F4}' -f $weightedValue)
Write-Output ('Reported weighted value per share: {0:F0}' -f $weightedValue)
Write-Output ('Market return: {0:F1}%' -f $marketRatePercent)
Write-Output ('Debt share: {0:F1}%' -f $debtSharePercent)

