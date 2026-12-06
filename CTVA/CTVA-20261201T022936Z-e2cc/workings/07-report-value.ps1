# USD per NYSE common share. Values and probabilities come from the Review outcome table.
[decimal]$seniorCoupon = 0.06
[decimal]$commonEquityPremium = 0.03
[decimal]$treasury = 0.0493
[decimal]$equityRiskPremium = 0.0441
# ChartExchange, November 30, 2026 regular-session close.
[decimal]$closingQuote = 8.12
$outcomes = @(
    @{ Name = 'Portfolio Renewal'; Probability = [decimal]0.50; Value = [decimal]12.09 }
    @{ Name = 'Generic Erosion'; Probability = [decimal]0.30; Value = [decimal]7.12 }
    @{ Name = 'Claims Constrain Capital'; Probability = [decimal]0.15; Value = [decimal]9.35 }
    @{ Name = 'Financial Restructuring'; Probability = [decimal]0.05; Value = [decimal]0.00 }
)
# Sensitivities as last published for each outcome, in the report's column order.
$sensitivities = [ordered]@{
    'Portfolio Renewal' = [decimal[]](13.77,10.74,11.94,12.34)
    'Generic Erosion' = [decimal[]](8.03,6.40,7.10,6.28)
    'Claims Constrain Capital' = [decimal[]](10.73,8.25,9.22,9.33)
    'Financial Restructuring' = [decimal[]](0,0,0)
}
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[decimal]$denominator = 1
for ($year = 1; $year -le 2; $year++) { $denominator *= [decimal]1.10 }
if ([decimal]121 / $denominator -ne 100) { throw 'Decimal arithmetic check failed.' }

function Format-ShareValue([decimal]$value) {
    if ($value -lt 5) { return ('{0:F2}' -f [Math]::Round($value, 2, [MidpointRounding]::AwayFromZero)) }
    return ('{0:F0}' -f [Math]::Round($value, 0, [MidpointRounding]::AwayFromZero))
}
[decimal]$weightedValue = 0
[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probabilitySum += $outcome.Probability
    '{0} {1:F2} {2}' -f $outcome.Name,$outcome.Probability,(Format-ShareValue $outcome.Value)
}
if ($probabilitySum -ne 1) { throw 'Outcome weights do not sum to one.' }
[decimal]$roundingStep = 0.005
[decimal]$marketRate = [Math]::Round(($seniorCoupon + $commonEquityPremium) / $roundingStep, 0,
    [MidpointRounding]::AwayFromZero) * $roundingStep
'Weighted value {0:F4}, displayed {1}; discount rate {2:P2}; market rate {3:P1}; close displayed {4}.' -f
    $weightedValue,(Format-ShareValue $weightedValue),($treasury + $equityRiskPremium),$marketRate,(Format-ShareValue $closingQuote)
'The unrounded close falls between Generic Erosion and Claims Constrain Capital: {0}.' -f
    ($closingQuote -gt $outcomes[1].Value -and $closingQuote -lt $outcomes[2].Value)
foreach ($name in $sensitivities.Keys) {
    '{0} {1}' -f $name,(($sensitivities[$name] | ForEach-Object { Format-ShareValue $_ }) -join ' ')
}

