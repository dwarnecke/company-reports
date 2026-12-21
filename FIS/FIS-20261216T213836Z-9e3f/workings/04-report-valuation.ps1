$ErrorActionPreference = 'Stop'

# Final tested FIS outcome table, in table order.
$probabilities = [decimal[]]@(0.60,0.20,0.15,0.04,0.01)
$perShareValues = [decimal[]]@(74.22,106.07,22.81,30.60,0.00)

# Market return judgment set before the quote. The financing anchor is FIS's
# mature incumbent borrowing cost. The premium reflects duration, residual
# claim priority, and exposure to ordinary activity within operating outcomes.
$incumbentFinancingCost = [decimal]'0.047'
$residualEquityPremium = [decimal]'0.043'
$halfPercent = [decimal]'0.005'

$revenue = [decimal[]]@(7285,3196)
$previousRevenue = [decimal[]]@(6892,2979)
$adjustedEbitda = [decimal[]]@(3165,1657)
$reportedRevenue = [decimal]10677
$round = [MidpointRounding]::AwayFromZero

if ([decimal]'1.05' * [decimal]'1.05' -ne [decimal]'1.1025') { throw 'Decimal check failed.' }
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
for ($i=0; $i -lt $probabilities.Count; $i++) {
    $probabilitySum += $probabilities[$i]
    $weightedValue += $probabilities[$i] * $perShareValues[$i]
}
if ($probabilitySum -ne 1 -or $weightedValue -ne [decimal]'70.3915') { throw 'Final outcome table did not reconcile.' }
$marketRate = [Math]::Round(($incumbentFinancingCost+$residualEquityPremium)/$halfPercent,0,$round)*$halfPercent
'Weighted value: {0:N4}; reported whole dollars: {1:N0}; market rate: {2:P1}' -f $weightedValue,([Math]::Round($weightedValue,0,$round)),$marketRate
for ($i=0; $i -lt $revenue.Count; $i++) {
    'Segment {0}: revenue share {1:P1}; revenue growth {2:P1}; adjusted EBITDA margin {3:P1}' -f ($i+1),($revenue[$i]/$reportedRevenue),($revenue[$i]/$previousRevenue[$i]-1),($adjustedEbitda[$i]/$revenue[$i])
}
