Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Disciplined Expansion'; Probability = [decimal]'0.70'; Value = [decimal]'355.91' }
    @{ Name = 'Overseas Replication'; Probability = [decimal]'0.20'; Value = [decimal]'455.48' }
    @{ Name = 'Advantage Erosion'; Probability = [decimal]'0.09'; Value = [decimal]'179.97' }
    @{ Name = 'Liquidity Failure'; Probability = [decimal]'0.01'; Value = [decimal]'0.00' }
)
$segments = @(
    @{ Name = 'United States'; Revenue = [decimal]219823; PriorRevenue = [decimal]200046; OperatingIncome = [decimal]7647 }
    @{ Name = 'Canada'; Revenue = [decimal]40561; PriorRevenue = [decimal]36923; OperatingIncome = [decimal]2107 }
    @{ Name = 'Other International'; Revenue = [decimal]42770; PriorRevenue = [decimal]38266; OperatingIncome = [decimal]1931 }
)
$totalRevenue = [decimal]303154
$debt = [decimal]'7.575'
$investedCapital = [decimal]'28.39147'
$treasuryYield = [decimal]'5.08'
$equityRiskPremium = [decimal]'4.62'
$marketRate = [decimal]'8.0'
$regularSessionClose = [decimal]'1105.52'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed.'
}

$probability = [decimal]0
$weightedValue = [decimal]0
$highValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    $highValue = [Math]::Max($highValue, $outcome.Value)
    '{0}: {1:P0}, report value {2}' -f $outcome.Name, $outcome.Probability, [Math]::Round($outcome.Value)
}
if ($probability -ne [decimal]1) {
    throw 'The final outcome probabilities must sum to one.'
}
'Weighted value: {0}, report value {1}' -f $weightedValue, [Math]::Round($weightedValue)

foreach ($segment in $segments) {
    $share = $segment.Revenue / $totalRevenue
    $growth = $segment.Revenue / $segment.PriorRevenue - [decimal]1
    $margin = $segment.OperatingIncome / $segment.Revenue
    '{0}: share {1:P1}, growth {2:P1}, operating income {3:N2} billion, margin {4:P1}' -f $segment.Name, $share, $growth, ($segment.OperatingIncome / [decimal]1000), $margin
}
'Debt share of invested capital: {0:P1}' -f ($debt / $investedCapital)
'Discount rate percent: {0:N2}' -f ($treasuryYield + $equityRiskPremium)
'Market rate percent: {0:N1}' -f $marketRate
'Regular-session close: {0:N0}, above highest outcome: {1}' -f $regularSessionClose, ($regularSessionClose -gt $highValue)

