$ErrorActionPreference = 'Stop'

# Final Review outcome values and probabilities, in USD per diluted share.
[decimal[]]$probabilities = .25,.45,.25,.05
[decimal[]]$outcomeValues = 102.69,87.07,49.60,0.00

# FY2026 segment disclosure, in filing order, excluding Corporate and Other.
$segmentNames = 'Health and Wellness','Household','Lifestyle','International'
[decimal[]]$currentSales = 2697,1787,1123,1113
[decimal[]]$priorSales = 2697,2001,1303,1065
[decimal[]]$adjustedOperatingIncome = 678,192,208,113
[decimal]$consolidatedSales = 6720
[decimal]$financingDebt = 5236
[decimal]$investedCapital = 5504.434245

# Market return judgment fixed before the quote: twice the midpoint of the May notes' coupons.
[decimal]$lowestCouponPercent = 4.70
[decimal]$highestCouponPercent = 5.25
[decimal]$percentRoundingInterval = .50

# ChartExchange CLX header labelled At Close, regular session November 30, 2026.
[decimal]$closingPrice = 111.64

# Last full sensitivity table, in outcome order.
$sensitivities = @(
    [decimal[]]@(121.49,88.76,92.63,106.55),
    [decimal[]]@(101.56,76.07,80.01,91.07),
    [decimal[]]@(56.06,44.49,46.93,48.96),
    [decimal[]]@(0.00,0.00,0.00)
)

function Format-ShareAmount([decimal]$Amount) {
    if ([math]::Abs($Amount) -lt [decimal]5) { return '{0:F2}' -f $Amount }
    '{0:F0}' -f $Amount
}

if ([math]::Abs(([decimal]1 / [decimal]1.10) * 110 - 100) -gt [decimal]0.000000001) {
    throw 'Known one-period discount check failed.'
}

[decimal]$weightedFairValue = 0
[decimal]$totalProbability = 0
[decimal]$highestOutcomeValue = $outcomeValues[0]
for ($i = 0; $i -lt $probabilities.Count; $i++) {
    $weightedFairValue += $probabilities[$i] * $outcomeValues[$i]
    $totalProbability += $probabilities[$i]
    $highestOutcomeValue = [math]::Max($highestOutcomeValue,$outcomeValues[$i])
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities do not sum to 1.' }

'Weighted fair value from Review rows: {0:F4}; display: {1:F0}' -f $weightedFairValue,$weightedFairValue
'Segment | Revenue share | Revenue growth | Adjusted EBIT margin'
for ($i = 0; $i -lt $segmentNames.Count; $i++) {
    '{0} | {1:P1} | {2:P1} | {3:P1}' -f $segmentNames[$i],($currentSales[$i]/$consolidatedSales),($currentSales[$i]/$priorSales[$i]-1),($adjustedOperatingIncome[$i]/$currentSales[$i])
}
'Debt share of invested capital: {0:P1}' -f ($financingDebt/$investedCapital)
[decimal]$marketRatePercent = [math]::Round(($lowestCouponPercent+$highestCouponPercent)/$percentRoundingInterval,0)*$percentRoundingInterval
'Market rate: {0:F1}%' -f $marketRatePercent
'Close for display: {0}; above all modeled outcomes: {1}' -f (Format-ShareAmount $closingPrice),($closingPrice -gt $highestOutcomeValue)
'Sensitivity rows, in outcome order:'
foreach ($sensitivityRow in $sensitivities) {
    ($sensitivityRow | ForEach-Object { Format-ShareAmount $_ }) -join ' | '
}
