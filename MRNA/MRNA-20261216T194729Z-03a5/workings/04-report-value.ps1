$ErrorActionPreference = 'Stop'
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes-check.json'
$regularSessionClose = 220.83d
$marketRate = 0.11d

if (0.40d * 20.00d + 0.60d * 30.00d -ne 26.00d) {
    throw 'Decimal arithmetic check failed.'
}

$outcomes = ConvertFrom-Json (Get-Content -LiteralPath $outcomePath -Raw)
$weightedFairValue = 0d
$probabilityTotal = 0d
$prices = @()
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probabilityTotal += $probability
    $weightedFairValue += $probability * $value
    $prices += $value
}
if ($probabilityTotal -ne 1d) { throw 'The outcome probabilities must sum to one.' }

$maximumValue = ($prices | Measure-Object -Maximum).Maximum
if ($regularSessionClose -le $maximumValue) { throw 'The quote comparison needs updating.' }

'Weighted fair value: {0} (report: {0:F0})' -f $weightedFairValue
'Highest outcome: {0} (report: {0:F0})' -f $maximumValue
'Regular-session close: {0} (report: {0:F0})' -f $regularSessionClose
'Market rate: {0:P1}' -f $marketRate
'Probabilities: {0:F2}' -f $probabilityTotal
