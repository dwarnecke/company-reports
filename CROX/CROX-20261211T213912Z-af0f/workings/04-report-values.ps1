# Market rate judgment set before retrieving the regular-session quote.
# Crocs' mature refinancing cost is the anchor. The common owners bear
# recurring variability in inventory funding and distribution timing.
$companyRefinancingCost = [decimal]0.060
$commonCashFlowPremium = [decimal]0.040
$marketRate = [decimal]::Round(($companyRefinancingCost+$commonCashFlowPremium)*200,0,[MidpointRounding]::AwayFromZero)/200

# Probabilities and per-share values are transcribed from the final outcome table.
$outcomes = @(
    @{ Probability=[decimal]0.50; Value=[decimal]213.82 }
    @{ Probability=[decimal]0.20; Value=[decimal]305.97 }
    @{ Probability=[decimal]0.20; Value=[decimal]38.07 }
    @{ Probability=[decimal]0.09; Value=[decimal]231.66 }
    @{ Probability=[decimal]0.01; Value=[decimal]0.00 }
)
$check = [decimal]10*[decimal]0.5+[decimal]20*[decimal]0.5
if ($check -ne 15) { throw 'Known probability-weighted calculation failed.' }
$total = [decimal]0
$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability*$outcome.Value
    $sum += $outcome.Probability
}
if ($sum -ne 1) { throw 'Probabilities must sum to one.' }

$latest = [decimal[]]@(3325.807,714.840)
$prior = [decimal[]]@(3277.967,824.141)
$operatingIncome = [decimal[]]@(1111.679,-668.855)
'Market rate {0:P1}' -f $marketRate
'Weighted value {0:F6}, printed {0:F0}' -f $total
for ($index=0; $index -lt $latest.Length; $index++) {
    'Segment {0}: revenue share {1:P1}, growth {2:P1}, margin {3:P1}' -f $index,($latest[$index]/($latest[0]+$latest[1])),($latest[$index]/$prior[$index]-1),($operatingIncome[$index]/$latest[$index])
}
