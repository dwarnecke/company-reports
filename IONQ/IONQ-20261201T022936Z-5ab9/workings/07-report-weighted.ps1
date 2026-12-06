$ErrorActionPreference = 'Stop'

$outcomes = @(
    [pscustomobject]@{ Name = 'Protected Quantum Scale'; Probability = [decimal]0.15; FairValue = [decimal]14.09 }
    [pscustomobject]@{ Name = 'Competitive Quantum Supply'; Probability = [decimal]0.20; FairValue = [decimal]5.18 }
    [pscustomobject]@{ Name = 'Merchant Foundry Pivot'; Probability = [decimal]0.25; FairValue = [decimal]5.72 }
    [pscustomobject]@{ Name = 'Security-Led Pivot'; Probability = [decimal]0.15; FairValue = [decimal]6.22 }
    [pscustomobject]@{ Name = 'Managed Retrenchment'; Probability = [decimal]0.20; FairValue = [decimal]4.08 }
    [pscustomobject]@{ Name = 'Financial Distress'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)
$fundedDebtAndFinanceLeases = [decimal]95.506
$investedCapital = [decimal]5470.396
$regularSessionClose = [decimal]26.26

$knownResult = ([decimal]0.25 * [decimal]4) + ([decimal]0.75 * [decimal]8)
if ($knownResult -ne [decimal]7) {
    throw 'Known weighted-value calculation failed.'
}

$probability = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ($probability -ne [decimal]1) {
    throw 'The outcome probabilities do not add up to 1.'
}

$debtSharePercent = ($fundedDebtAndFinanceLeases / $investedCapital) * [decimal]100
[pscustomobject]@{
    ProbabilityTotal = $probability
    WeightedFairValue = $weightedFairValue
    WeightedFairValueReported = [decimal]::Round($weightedFairValue, 0)
    DebtSharePercent = $debtSharePercent
    DebtSharePercentReported = [decimal]::Round($debtSharePercent, 1)
    SessionCloseReported = [decimal]::Round($regularSessionClose, 0)
} | Format-List
