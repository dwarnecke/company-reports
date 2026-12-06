$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Franchise Compounds'; Probability = [decimal]0.55; Value = [decimal]351.85 }
    @{ Name = 'Settlement Network'; Probability = [decimal]0.09; Value = [decimal]363.37 }
    @{ Name = 'Deposit Disintermediation'; Probability = [decimal]0.15; Value = [decimal]324.73 }
    @{ Name = 'Wholesale Retrenchment'; Probability = [decimal]0.10; Value = [decimal]312.81 }
    @{ Name = 'Wealth Unbundling'; Probability = [decimal]0.05; Value = [decimal]335.52 }
    @{ Name = 'Parent Resolution'; Probability = [decimal]0.01; Value = [decimal]0.00 }
    @{ Name = 'Wholesale Payments Migration'; Probability = [decimal]0.05; Value = [decimal]330.36 }
)
$segments = @(
    @{ Name = 'Consumer & Community Banking'; Revenue2025 = [decimal]76.029; Revenue2024 = [decimal]71.507; Pretax2025 = [decimal]24.269 }
    @{ Name = 'Commercial & Investment Bank'; Revenue2025 = [decimal]78.454; Revenue2024 = [decimal]70.114; Pretax2025 = [decimal]37.623 }
    @{ Name = 'Asset & Wealth Management'; Revenue2025 = [decimal]24.073; Revenue2024 = [decimal]21.578; Pretax2025 = [decimal]8.644 }
)
$corporateRevenue2025 = [decimal]7.025
$normalizedReturn2024 = [decimal]0.1092
$normalizedReturn2025 = [decimal]0.1132
$marketRateIncrement = [decimal]0.005
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$financingDebt = [decimal]246.679
$investedCapital = [decimal]619.047
$regularSessionClose = [decimal]322.31

$knownDiscountFactor = [decimal]1
for ($period = 1; $period -le 2; $period++) {
    $knownDiscountFactor *= [decimal]1.1
}
if (([decimal]121 / $knownDiscountFactor) -ne [decimal]100) {
    throw 'Known discount example failed.'
}

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    '{0}: {1:P0} at {2:F2}, displays as {3:F2}' -f $outcome.Name, $outcome.Probability, $outcome.Value, [decimal]::Round($outcome.Value, 0, 'AwayFromZero')
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Probabilities do not total one.'
}

$managedRevenue = $corporateRevenue2025
foreach ($segment in $segments) {
    $managedRevenue += $segment.Revenue2025
}
foreach ($segment in $segments) {
    $share = $segment.Revenue2025 / $managedRevenue
    $growth = $segment.Revenue2025 / $segment.Revenue2024 - [decimal]1
    $margin = $segment.Pretax2025 / $segment.Revenue2025
    '{0}: revenue share {1:P1}, revenue growth {2:P1}, pretax margin {3:P1}' -f $segment.Name, $share, $growth, $margin
}

$returnAnchor = ($normalizedReturn2024 + $normalizedReturn2025) / [decimal]2
$marketRate = [decimal]::Round($returnAnchor / $marketRateIncrement, 0, 'AwayFromZero') * $marketRateIncrement
'Weighted value before display rounding: {0:F6}' -f $weightedValue
'Weighted fair value, whole dollars: {0:F0}' -f [decimal]::Round($weightedValue, 0, 'AwayFromZero')
'Market rate: {0:P1}, from the normalized return anchor of {1:P2}' -f $marketRate, $returnAnchor
'Discount rate: {0:P2}; financing debt share: {1:P1}' -f ($treasuryYield + $equityRiskPremium), ($financingDebt / $investedCapital)
'Regular-session close: {0:F2}, displays as {1:F0}' -f $regularSessionClose, [decimal]::Round($regularSessionClose, 0, 'AwayFromZero')
