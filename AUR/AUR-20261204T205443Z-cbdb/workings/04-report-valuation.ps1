$ErrorActionPreference = 'Stop'

# Refutation outcome table. Use its published per-share values without alteration.
$outcomes = @(
    [pscustomobject]@{ Name='Integrated Platform'; Probability=[decimal]'0.20'; Value=[decimal]'4.45' }
    [pscustomobject]@{ Name='Competitive Licensing'; Probability=[decimal]'0.40'; Value=[decimal]'0.00' }
    [pscustomobject]@{ Name='Regional Carrier'; Probability=[decimal]'0.20'; Value=[decimal]'0.00' }
    [pscustomobject]@{ Name='Distressed Exit'; Probability=[decimal]'0.20'; Value=[decimal]'0.00' }
)

# Market return judgment set before reading the session close. Freight demand and
# rates co-move with the economy, and largely fixed engineering costs amplify
# that exposure. Zero funded debt limits financial amplification. The sensitivity
# is an estimate of market exposure alone. Commercial failure stays in the cases.
[decimal]$treasury = '0.0508'
[decimal]$marketPremium = '0.0462'
[decimal]$marketSensitivity = '1.5'
[decimal]$roundingIncrement = '0.005'

if ([decimal]'0.25' * [decimal]'4.00' -ne [decimal]1) {
    throw 'Known decimal calculation failed.'
}

[decimal]$totalProbability = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne 1) {
    throw 'Outcome probabilities do not sum to one.'
}

$unroundedMarketReturn = $treasury + $marketSensitivity * $marketPremium
$marketReturn = [Math]::Round($unroundedMarketReturn / $roundingIncrement, 0, [MidpointRounding]::AwayFromZero) * $roundingIncrement
[pscustomobject]@{
    ProbabilitySum = $totalProbability
    WeightedFairValue = $weightedValue
    LowOutcome = ($outcomes | Measure-Object -Property Value -Minimum).Minimum
    HighOutcome = ($outcomes | Measure-Object -Property Value -Maximum).Maximum
    MarketReturn = $marketReturn
} | Format-List
