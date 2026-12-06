$ErrorActionPreference = 'Stop'
$ownerCashYield = [decimal]0.065
$sustainableGrowth = [decimal]0.025
$roundingStep = [decimal]0.005
$outcomesFile = Join-Path $PSScriptRoot '03-refute-outcomes-verified.json'

if (([decimal]0.20 * [decimal]10 + [decimal]0.80 * [decimal]5) -ne [decimal]6) {
    throw 'Decimal check failed'
}

$outcomes = Get-Content -LiteralPath $outcomesFile -Raw | ConvertFrom-Json
[decimal]$weightedValue = 0
[decimal]$totalProbability = 0
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($totalProbability -ne 1) { throw 'The outcome probabilities do not sum to one' }

$marketRate = [decimal]::Round(($ownerCashYield + $sustainableGrowth) / $roundingStep, 0) * $roundingStep
[pscustomobject]@{
    TotalProbability = $totalProbability
    WeightedFairValue = $weightedValue
    DisplayFairValue = [decimal]::Round($weightedValue, 0)
    MarketRate = $marketRate
}
