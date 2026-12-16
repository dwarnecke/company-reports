# The market return is determined before obtaining a closing quote.
$ErrorActionPreference = 'Stop'
$operatingCapitalReturn = [decimal]0.08
$normalRefinancingRate = [decimal]0.071
$normalTaxRate = [decimal]0.245
$financingShare = [decimal]8114 / 13718
$roundingIncrement = [decimal]0.005
$checkDiscount = [decimal]1
foreach ($year in 1..2) { $checkDiscount *= [decimal]1.10 }
if ([decimal]121 / $checkDiscount -ne 100) { throw 'Decimal check failed.' }

$netFinancingRate = $normalRefinancingRate * (1 - $normalTaxRate)
$marketReturn = ($operatingCapitalReturn - $financingShare * $netFinancingRate) / (1 - $financingShare)
$roundedMarketReturn = [decimal]::Round($marketReturn / $roundingIncrement, 0, [MidpointRounding]::AwayFromZero) * $roundingIncrement
$outcomes = ConvertFrom-Json -InputObject (Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw)
$weightedFairValue = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weightedFairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 6 -or $probability -ne 1) { throw 'Outcome check failed.' }
"After-tax refinancing cost $netFinancingRate"
"Implied market return $marketReturn"
"Rounded market return $roundedMarketReturn"
"Weighted fair value from the final outcome table $weightedFairValue"
