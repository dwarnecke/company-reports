$ErrorActionPreference = 'Stop'

# Final reviewed table inputs, USD per Nasdaq common share.
$probabilities = [decimal[]]@(0.40, 0.20, 0.10, 0.25, 0.05)
$outcomeValues = [decimal[]]@(6.91, 7.94, 4.25, 1.01, 0.00)
# ChartExchange labels this print as the November 30, 2026 Nasdaq regular-session close.
$regularClose = [decimal]43.42
$marketRatePct = [decimal]10.50

function Get-WeightedValue([decimal[]]$Weights,[decimal[]]$Values) {
    [decimal]$total = 0
    for ($index = 0; $index -lt $Weights.Count; $index++) {
        $total += $Weights[$index] * $Values[$index]
    }
    return $total
}
function Format-ReportAmount([decimal]$Value) {
    $places = 0
    if ([Math]::Abs($Value) -lt [decimal]5) { $places = 2 }
    return [Math]::Round($Value, $places, [MidpointRounding]::AwayFromZero).ToString("F$places")
}
if ((Get-WeightedValue @(0.60,0.40) @(80,12.50)) -ne [decimal]53) {
    throw 'Known-answer weighted-value check failed.'
}
[decimal]$weightSum = 0
foreach ($p in $probabilities) { $weightSum += $p }
if ($weightSum -ne 1 -or $marketRatePct % [decimal]0.5 -ne 0) {
    throw 'Probability or market-rate rounding requirement failed.'
}
$weightedValue = Get-WeightedValue $probabilities $outcomeValues
"Weighted result before report rounding: $weightedValue"
"Weighted result as displayed: $(Format-ReportAmount $weightedValue)"
"Outcomes as displayed: $(($outcomeValues | ForEach-Object { Format-ReportAmount $_ }) -join ', ')"
"Regular-session close as displayed: $(Format-ReportAmount $regularClose)"
"Market rate: $marketRatePct percent"
