$ErrorActionPreference = 'Stop'

$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$valuationDate = 'December 4, 2026'
$marketRate = [decimal]0.120

if (([decimal]0.25 * [decimal]40) -ne 10) { throw 'Decimal calculation check failed.' }

$outcomes = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $outcomePath -Raw)
$probabilities = [decimal]0
$weightedValue = [decimal]0

function Format-PerShare([decimal]$value) {
    $digits = if ([math]::Abs($value) -lt 5) { 2 } else { 0 }
    $rounded = [math]::Round($value, $digits, [MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString("F$digits", [Globalization.CultureInfo]::InvariantCulture)
}

foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probabilities += $probability
    $weightedValue += $probability * $value
    '{0}: {1:P0}, {2}' -f $outcome.name, $probability, (Format-PerShare $value)
}

if ($probabilities -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Valuation date: {0}' -f $valuationDate
'Weighted value: {0} before presentation rounding, {1} as presented' -f $weightedValue, (Format-PerShare $weightedValue)
'Market return judgment: {0:P1}' -f $marketRate
