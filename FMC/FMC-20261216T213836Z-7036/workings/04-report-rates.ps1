$ErrorActionPreference = 'Stop'

# Inputs recorded in the analysis. Financial amounts are USD millions.
$treasuryYield = 0.0490d
$equityPremium = 0.0462d
$channelRepairYearTwoOperatingIncome = 547.73d
$channelRepairYearTwoInterest = 277.33d
$operatingMarketSensitivity = 0.60d
$marketRateIncrement = 0.005d
$outcomes = @(
    @{ Name='Channel Repair'; Probability=0.45d; FairValue=7.32d },
    @{ Name='Partner-led Adoption'; Probability=0.25d; FairValue=24.30d },
    @{ Name='Generic Displacement'; Probability=0.10d; FairValue=0d },
    @{ Name='Creditor Restructuring'; Probability=0.20d; FairValue=0d }
)
if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Decimal arithmetic check failed' }

# Judge the operating exposure to broad market movements before allowing for fixed interest.
# Crop and pest cycles temper broad market exposure, while farm income and dealer credit transmit it.
$pretaxEarnings = $channelRepairYearTwoOperatingIncome - $channelRepairYearTwoInterest
$interestAmplification = $channelRepairYearTwoOperatingIncome / $pretaxEarnings
$shareMarketSensitivity = $operatingMarketSensitivity * $interestAmplification
$unroundedMarketRate = $treasuryYield + $equityPremium * $shareMarketSensitivity
$marketRate = [decimal]::Round($unroundedMarketRate / $marketRateIncrement, 0) * $marketRateIncrement
$weightedValue = 0d
$totalProbability = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.FairValue
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne 1d) { throw 'Outcome probabilities do not sum to one' }
'Market rate before presentation rounding: {0:P6}' -f $unroundedMarketRate
'Market rate: {0:P1}' -f $marketRate
'Weighted fair value before presentation rounding: ${0:F4}' -f $weightedValue
'Whole-dollar weighted fair value: ${0:F0}' -f $weightedValue
