$ErrorActionPreference = 'Stop'

# Inputs as shown in the analysis
$marketReturn = [decimal]'0.115'
$treasuryYield = [decimal]'0.0508'
$equityRiskPremium = [decimal]'0.0462'
$latestRevenue = [decimal]'133.188'
$outcomeFile = Join-Path $PSScriptRoot '03-refute-checked-outcomes.json'
$segments = @(
    @{Name = 'Cloud Memory'; Revenue = [decimal]'43.085'; Prior = [decimal]'13.524'; EBIT = [decimal]'31.225'}
    @{Name = 'Core Data Center'; Revenue = [decimal]'37.592'; Prior = [decimal]'7.229'; EBIT = [decimal]'29.539'}
    @{Name = 'Mobile and Client'; Revenue = [decimal]'36.601'; Prior = [decimal]'11.859'; EBIT = [decimal]'29.208'}
    @{Name = 'Automotive and Embedded'; Revenue = [decimal]'15.886'; Prior = [decimal]'4.753'; EBIT = [decimal]'11.217'}
)

# Verify an elementary Decimal calculation before using the inputs.
if (([decimal]'0.5' * [decimal]'80' + [decimal]'0.5' * [decimal]'20') -ne [decimal]'50') {
    throw 'Weighted calculation check failed.'
}

$outcomes = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $outcomeFile -Raw)
$weightedValue = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $weightedValue += $probability * [decimal]$outcome.fair_value
    $totalProbability += $probability
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

'Weighted fair value at full precision: {0}' -f $weightedValue
'Weighted fair value as displayed: {0}' -f [decimal]::Round($weightedValue, 0, [MidpointRounding]::AwayFromZero)
'Discount rate: {0:P2}' -f ($treasuryYield + $equityRiskPremium)
'Market return: {0:P1}' -f $marketReturn
foreach ($segment in $segments) {
    $share = $segment.Revenue / $latestRevenue
    $growth = $segment.Revenue / $segment.Prior - [decimal]1
    $margin = $segment.EBIT / $segment.Revenue
    '{0}: {1:P1} revenue share, {2:P1} growth, {3:F2} billion EBIT, {4:P1} margin' -f $segment.Name, $share, $growth, $segment.EBIT, $margin
}
