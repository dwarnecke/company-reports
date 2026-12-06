$ErrorActionPreference = 'Stop'

$treasury = [decimal]0.0508
$premium = [decimal]0.0462
# Set before the closing quote lookup. Concentrated customer capital spending and operating leverage
# imply above-market systematic exposure; strong liquidity and diverse end uses temper the estimate.
$marketBetaJudgment = [decimal]1.20
$marketRateIncrement = [decimal]0.005
$segmentSales = @([decimal]193.479, [decimal]22.459)
$priorSegmentSales = @([decimal]116.193, [decimal]14.304)
$segmentOperatingIncome = @([decimal]130.141, [decimal]9.156)
$unallocated = [decimal](-8.910)

if ([decimal]0.4 * [decimal]20 + [decimal]0.6 * [decimal]30 -ne [decimal]26) {
    throw 'Known weighted average failed.'
}

$marketRate = $treasury + $marketBetaJudgment * $premium
$marketRateRounded = [math]::Round($marketRate / $marketRateIncrement, 0, [MidpointRounding]::AwayFromZero) * $marketRateIncrement
"Discount rate {0:P2}; market beta judgment {1:F2}; market rate {2:P3}; report market rate {3:P1}" -f ($treasury + $premium), $marketBetaJudgment, $marketRate, $marketRateRounded

$outcomes = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-verified.json') | ConvertFrom-Json
[decimal]$weight = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $weight += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($weight -ne 1 -or $weightedValue -ne [decimal]127.5807) {
    throw 'Final outcome table validation failed.'
}
"Probability total {0:F2}; dollar fair value {1:F6}; report fair value {2:F0}" -f $weight, $weightedValue, $weightedValue

$totalSales = $segmentSales[0] + $segmentSales[1]
$totalEbit = $segmentOperatingIncome[0] + $segmentOperatingIncome[1] + $unallocated
if ($totalSales -ne [decimal]215.938 -or $totalEbit -ne [decimal]130.387) {
    throw 'Segment results failed to reconcile.'
}
foreach ($i in 0..1) {
    "Segment {0}: sales share {1:P1}; year-over-year growth {2:P1}; margin {3:P1}" -f $i, ($segmentSales[$i] / $totalSales), ($segmentSales[$i] / $priorSegmentSales[$i] - 1), ($segmentOperatingIncome[$i] / $segmentSales[$i])
}
