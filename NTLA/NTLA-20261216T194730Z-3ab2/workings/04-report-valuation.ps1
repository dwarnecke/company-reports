$ErrorActionPreference = 'Stop'
$publishedReview = Join-Path $PSScriptRoot '..\03-refute.md'
$review = Get-Content -LiteralPath $publishedReview -Raw -Encoding UTF8
$blocks = [regex]::Matches($review, '(?s)```json\s*(\[.*?\])\s*```')
if ($blocks.Count -eq 0) { throw 'Outcome array is missing.' }
$outcomes = $blocks[$blocks.Count - 1].Groups[1].Value | ConvertFrom-Json
$weight = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $weight += $probability
    $fairValue += $probability * $value
    '{0} | {1:F2} | {2:F2}' -f $outcome.name, $probability, $value
}
if ($weight -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'Probability-weighted fair value before report rounding: {0:F4}' -f $fairValue
'Report fair value: {0:F0}' -f $fairValue
'Market return: 10.5%'
