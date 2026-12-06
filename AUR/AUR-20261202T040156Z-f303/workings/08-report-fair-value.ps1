$ErrorActionPreference = 'Stop'

# Review's final per-share values in USD and outcome probabilities.
$outcomes = @(
    @{ Name='Factory Standard'; Probability=.20D; Value=6.44D }
    @{ Name='Competitive Licensing'; Probability=.35D; Value=0D }
    @{ Name='Regional Carrier'; Probability=.20D; Value=0D }
    @{ Name='Financial Distress'; Probability=.25D; Value=0D }
)
$initialInvestment = 121D
$testRate = .10D
$testYears = 2

$testFactor = 1D
for ($year=0; $year -lt $testYears; $year++) { $testFactor *= 1D+$testRate }
if ($initialInvestment/$testFactor -ne 100D) { throw 'Decimal check failed.' }

function Format-PerShare([decimal]$Amount) {
    $precision = 2
    $format = 'F2'
    if ([math]::Abs($Amount) -ge 5D) { $precision = 0; $format = 'F0' }
    $rounded = [decimal]::Round($Amount,$precision,[MidpointRounding]::AwayFromZero)
    return $rounded.ToString($format,[cultureinfo]::InvariantCulture)
}

$probability = 0D
$weighted = 0D
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
    '{0} | {1:0%} | USD {2}' -f $outcome.Name,$outcome.Probability,(Format-PerShare $outcome.Value)
}
if ($probability -ne 1D) { throw 'Probabilities do not sum to one.' }
'Probability-weighted value before presentation rounding: USD {0}' -f $weighted
'Probability-weighted value for the report: USD {0}' -f (Format-PerShare $weighted)
