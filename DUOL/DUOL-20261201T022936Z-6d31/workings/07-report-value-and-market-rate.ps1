$ErrorActionPreference = 'Stop'

# USD millions, except per-share prices and rates.
# Trailing revenue is from the financial baseline. Return premiums are judgments
# about systematic spending exposure, conditional on the business continuing.
[decimal]$totalRevenue = 1182.296
[decimal]$subscriptionRevenue = 1021.214
[decimal]$treasuryYield = 0.0493
[decimal]$subscriptionPremium = 0.04
[decimal]$otherRevenuePremium = 0.06
[decimal]$marketRateStep = 0.005

# Stock Analysis Historical Data, November 30, 2026 regular-session Close.
$quoteDate = [datetime]'2026-11-30'
[decimal]$regularClose = 151.73

[decimal]$check = 1
for ($year = 1; $year -le 2; $year++) { $check *= [decimal]1.10 }
if ([decimal]121 / $check -ne 100) { throw 'Decimal discount test failed.' }

$subscriptionWeight = $subscriptionRevenue / $totalRevenue
$marketRate = $treasuryYield + $subscriptionWeight * $subscriptionPremium + (1 - $subscriptionWeight) * $otherRevenuePremium
$roundedMarketRate = [math]::Round($marketRate / $marketRateStep, [MidpointRounding]::AwayFromZero) * $marketRateStep
'Subscription revenue share {0:P6}; unrounded market rate {1:P6}; reported market rate {2:P1}' -f $subscriptionWeight,$marketRate,$roundedMarketRate

$review = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\06-review.md') -Raw -Encoding UTF8
$outcomeArray = [regex]::Match($review, '(?ms)^```json\s*(\[.*?\])\s*^```')
if (!$outcomeArray.Success) { throw 'Reviewed outcomes missing.' }
$outcomes = ConvertFrom-Json -InputObject $outcomeArray.Groups[1].Value
[decimal]$weightTotal = 0
[decimal]$weightedValue = 0
[decimal]$rangeLow = [decimal]::MaxValue
[decimal]$rangeHigh = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.probability
    $v = [decimal]$outcome.fair_value
    $weightTotal += $p
    $weightedValue += $p * $v
    $rangeLow = [math]::Min($rangeLow,$v)
    $rangeHigh = [math]::Max($rangeHigh,$v)
}
if ($weightTotal -ne 1) { throw 'Reviewed probabilities do not sum to one.' }
'Weighted fair value {0:F4}; reported fair value {1:F0}' -f $weightedValue,$weightedValue
'Regular close on {0:yyyy-MM-dd} was {1:F2}; model range {2:F2} to {3:F2}; close above range {4}' -f
    $quoteDate,$regularClose,$rangeLow,$rangeHigh,($regularClose -gt $rangeHigh)
