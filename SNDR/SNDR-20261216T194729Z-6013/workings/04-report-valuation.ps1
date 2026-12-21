$ErrorActionPreference = 'Stop'

# Valuation Summary inputs, already reported. Outside beta is the FRC company statistical summary.
$treasuryYield = [decimal]'0.0484'
$equityRiskPremium = [decimal]'0.0462'
$observedEquityBeta = [decimal]'1.21'
$roundingInterval = [decimal]'.005'
$outcomes = @(
    [pscustomobject]@{Name='Fleet Continuity'; Probability=[decimal]'.55'; Value=[decimal]'12.71'}
    [pscustomobject]@{Name='Rail Conversion'; Probability=[decimal]'.20'; Value=[decimal]'18.22'}
    [pscustomobject]@{Name='Fleet Insourcing'; Probability=[decimal]'.15'; Value=[decimal]'9.45'}
    [pscustomobject]@{Name='Rail Squeeze'; Probability=[decimal]'.06'; Value=[decimal]'9.40'}
    [pscustomobject]@{Name='Autonomous Commoditization'; Probability=[decimal]'.03'; Value=[decimal]'8.50'}
    [pscustomobject]@{Name='Financial Restructuring'; Probability=[decimal]'.01'; Value=[decimal]'0.00'}
)

if (([decimal]120 * [decimal]'.25') -ne 30) { throw 'Decimal control failed.' }
$sum = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($sum -ne 1) { throw 'The probabilities do not sum to 1.' }
$marketRateEstimate = $treasuryYield + $observedEquityBeta * $equityRiskPremium
$marketRate = [decimal]::Round($marketRateEstimate/$roundingInterval,0,[MidpointRounding]::AwayFromZero)*$roundingInterval
'Discount rate {0:P2}; probability-weighted value {1:F4}; rounded report value {1:F0}; market rate {2:P1}.' -f ($treasuryYield + $equityRiskPremium),$fairValue,$marketRate
'Pre-quote check time {0:o}.' -f (Get-Date)
