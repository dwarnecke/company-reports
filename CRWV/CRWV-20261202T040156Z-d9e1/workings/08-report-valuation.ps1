$ErrorActionPreference = 'Stop'

# Read the cent-denominated outcome values in the final review.
$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '07-review.md'
$close = [decimal]51.03
# Judgment formed before checking the close. The modeled rates are the mature
# financing costs in the two continuing, large-fleet outcomes.
$lowerMatureBorrowingRate = [decimal]0.072
$upperMatureBorrowingRate = [decimal]0.078
$commonEquityPremium = [decimal]0.05
$marketRateIncrement = [decimal]0.005

$divisor = [decimal]1
foreach ($year in 1..2) { $divisor *= [decimal]1.10 }
if ([decimal]121 / $divisor -ne [decimal]100) { throw 'Discount check failed.' }

$review = Get-Content -Raw -Encoding UTF8 -LiteralPath $reviewPath
$outcomeJson = [regex]::Match($review, '(?s)```json\s*(\[.*?\])\s*```')
if (!$outcomeJson.Success) { throw 'Could not locate the final reviewed outcome array.' }
$outcomes = $outcomeJson.Groups[1].Value | ConvertFrom-Json
$invariant = [Globalization.CultureInfo]::InvariantCulture
$probabilityTotal = [decimal]0
$weighted = [decimal]0
$rangeLow = [decimal]::MaxValue
$rangeHigh = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $fairValue = [decimal]$outcome.fair_value
    $probabilityPattern = [regex]::Escape($probability.ToString('F2',$invariant))
    $valuePattern = [regex]::Escape($fairValue.ToString('F2',$invariant))
    $namePattern = [regex]::Escape($outcome.name)
    $tablePattern = '(?m)^\| [A-D] \| {0} \| {1} \| \${2} \|' -f $namePattern,$probabilityPattern,$valuePattern
    if ($review -notmatch $tablePattern) { throw "Reviewed table differs for $($outcome.name)." }
    $probabilityTotal += $probability
    $weighted += $probability * $fairValue
    $rangeLow = [math]::Min($rangeLow,$fairValue)
    $rangeHigh = [math]::Max($rangeHigh,$fairValue)
    '{0}: probability {1:F2}; fair value {2:F2}' -f $outcome.name,$probability,$fairValue
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
$marketRateBeforeRounding = ($lowerMatureBorrowingRate + $upperMatureBorrowingRate) / 2 + $commonEquityPremium
$marketRate = [math]::Round($marketRateBeforeRounding / $marketRateIncrement,0) * $marketRateIncrement
'Weighted from the reviewed outcome table: {0:F3}; displayed to the nearest dollar: {1:F0}' -f $weighted,$weighted
'Market return judgment: {0:P1}' -f $marketRate
'USD regular-session close {0:F2}; outcome range {1:F2} to {2:F2}; above the weighted value: {3}; within the range: {4}' -f
    $close,$rangeLow,$rangeHigh,($close -gt $weighted),($close -ge $rangeLow -and $close -le $rangeHigh)
