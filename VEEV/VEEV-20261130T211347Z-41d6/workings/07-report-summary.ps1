# Review's printed values in USD per VEEV Class A share and decimal probabilities.
$outcomes = @(
    @{Name='Suite Expansion'; Probability=[decimal]0.45; Value=[decimal]183.66}
    @{Name='Labor Automation'; Probability=[decimal]0.15; Value=[decimal]185.65}
    @{Name='Commercial Fragmentation'; Probability=[decimal]0.25; Value=[decimal]152.23}
    @{Name='Workflow Displacement'; Probability=[decimal]0.09; Value=[decimal]89.65}
    @{Name='Horizontal CRM'; Probability=[decimal]0.05; Value=[decimal]178.39}
    @{Name='Liquidity Failure'; Probability=[decimal]0.01; Value=[decimal]0.00}
)
$treasuryYield = [decimal]0.0493
# Judgment for annual renewal and concentration risk, tempered by recurring sales and cash funding.
$companyRiskAllowance = [decimal]0.04
$marketRateIncrement = [decimal]0.005

if (([decimal]0.25 * [decimal]80 + [decimal]0.75 * [decimal]20) -ne 35) {
    throw 'Known weighted-value check failed.'
}

$totalProbability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne 1) { throw 'The reviewed probabilities did not sum to one.' }

$marketRate = [math]::Round(($treasuryYield + $companyRiskAllowance) / $marketRateIncrement,0,[MidpointRounding]::AwayFromZero) * $marketRateIncrement
'Weighted value before rounding: {0:0.00} USD per share' -f $weightedValue
'Weighted value for publication: {0:0} USD per share' -f $weightedValue
'Market rate: {0:P1}' -f $marketRate
