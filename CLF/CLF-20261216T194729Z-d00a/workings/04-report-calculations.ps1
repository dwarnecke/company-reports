$OutcomeTablePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
[decimal]$TreasuryYieldPercent = 4.84
[decimal]$EquityRiskPremiumPercent = 4.62
[decimal]$CyclicalMarketSensitivity = 1.5
[decimal]$MarketRateRoundingStep = 0.5
[decimal]$RegularSessionClose = 10.71

$ErrorActionPreference = 'Stop'
$rounding = [MidpointRounding]::AwayFromZero
$check = [decimal]0.4 * [decimal]10 + [decimal]0.6 * [decimal]20
if ($check -ne 16) {
    throw 'The weighted-value check failed.'
}

$outcomes = Get-Content -LiteralPath $OutcomeTablePath -Raw | ConvertFrom-Json
[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probabilitySum -ne 1) {
    throw 'Outcome probabilities must sum to one.'
}

$discountRate = $TreasuryYieldPercent + $EquityRiskPremiumPercent
$estimatedMarketRate = $TreasuryYieldPercent + $CyclicalMarketSensitivity * $EquityRiskPremiumPercent
$marketRate = [decimal]::Round($estimatedMarketRate / $MarketRateRoundingStep, 0, $rounding) * $MarketRateRoundingStep

[pscustomobject]@{
    OutcomeCount = $outcomes.Count
    ProbabilitySum = $probabilitySum
    WeightedValue = $weightedValue
    DisplayedFairValue = [decimal]::Round($weightedValue, 2, $rounding)
    DiscountRatePercent = $discountRate
    MarketRatePercent = $marketRate
    RegularSessionClose = $RegularSessionClose
    DisplayedClose = [decimal]::Round($RegularSessionClose, 0, $rounding)
} | Format-List
