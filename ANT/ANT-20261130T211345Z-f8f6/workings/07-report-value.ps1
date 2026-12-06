param([string]$Review = (Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'))
$ErrorActionPreference = 'Stop'

# November 30, 2026 regular-session close in USD, confirmed in Investing.com ANT Historical Data.
$regularClose = [decimal]106.45
$knownTotal = [decimal]0.4 * [decimal]80 + [decimal]0.6 * [decimal]12.50
if ($knownTotal -ne [decimal]39.50) { throw 'Weighted value check failed.' }

$reviewText = Get-Content -LiteralPath $Review -Raw -Encoding UTF8
$jsonFence = [regex]::Match($reviewText, '(?s)```json\s*(\[.*?\])\s*```\s*$')
if (-not $jsonFence.Success) { throw 'Final reviewed outcome array missing.' }
$outcomes = ConvertFrom-Json -InputObject $jsonFence.Groups[1].Value

function Format-ShareValue([decimal]$value) {
    $precision = 0
    if ($value -lt [decimal]5) { $precision = 2 }
    return [decimal]::Round($value, $precision, [MidpointRounding]::AwayFromZero).ToString("F$precision", [Globalization.CultureInfo]::InvariantCulture)
}

[decimal]$probability = 0
[decimal]$fairValue = 0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    [pscustomobject]@{ Outcome = $outcome.name; Probability = [decimal]$outcome.probability; Value = (Format-ShareValue $outcome.fair_value) }
}
if ($probability -ne [decimal]1) { throw 'Total probability error.' }
[pscustomobject]@{ Weighted = $fairValue; ReportedWeighted = (Format-ShareValue $fairValue); ReportedClose = (Format-ShareValue $regularClose) }
