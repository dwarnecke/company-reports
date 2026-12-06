$ErrorActionPreference = 'Stop'

# Source inputs are the final audited outcomes and the ordinary-operating borrowing-cost estimate.
$outcomePath = Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'
$borrowingCost = 0.0550d
$commonEquityAllowance = 0.0400d
$halfPercent = 0.005d

if (121d / (1.10d * 1.10d) -ne 100d) { throw 'Decimal calculation check failed.' }

$outcomes = Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json
$totalProbability = 0d
$weightedValue = 0d
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $totalProbability += $probability
    $weightedValue += $probability * $value
    $decimalPlaces = if ($value -lt 5d) { 2 } else { 0 }
    '{0}: probability {1:F2}, report value {2}' -f $outcome.name, $probability, [Math]::Round($value, $decimalPlaces, [MidpointRounding]::AwayFromZero)
}
if ($totalProbability -ne 1d) { throw 'Outcome probabilities must sum to one.' }

$marketRate = [Math]::Round(($borrowingCost + $commonEquityAllowance) / $halfPercent, 0, [MidpointRounding]::AwayFromZero) * $halfPercent
'Probability sum: {0:F2}' -f $totalProbability
'Weighted fair value: {0:F4}; report value: {1:F0}' -f $weightedValue, [Math]::Round($weightedValue, 0, [MidpointRounding]::AwayFromZero)
'Market rate: {0:P1}' -f $marketRate
