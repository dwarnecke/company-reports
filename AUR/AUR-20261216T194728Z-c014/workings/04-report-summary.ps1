$ErrorActionPreference = 'Stop'

# Final outcome table, USD per Class A equivalent, in report order.
$outcomes = @(
    [pscustomobject]@{ Name = 'Differentiated Driver'; Probability = 0.30d; Value = 7.64d }
    [pscustomobject]@{ Name = 'Competitive Drivers'; Probability = 0.35d; Value = 1.06d }
    [pscustomobject]@{ Name = 'Regional Corridors'; Probability = 0.20d; Value = 0.52d }
    [pscustomobject]@{ Name = 'Capital Exhaustion'; Probability = 0.15d; Value = 0.00d }
)

if (0.25d * 8.00d + 0.75d * 4.00d -ne 5.00d) { throw 'Decimal calculation check failed.' }
$totalProbability = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($totalProbability -ne 1d) { throw 'The probabilities must sum to one.' }
$outcomes | Format-Table -AutoSize
'Probability-weighted fair value per share: {0:C2} (before display rounding: {1})' -f $fairValue, $fairValue
