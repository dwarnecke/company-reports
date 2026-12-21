$ErrorActionPreference = 'Stop'

# USD millions. These inputs describe CoreWeave's hypothetical project, not a forecast.
# December 2026 Supplementary Investor Presentation, illustrative project yield slide.
$equipmentCapex = [decimal]2000
$annualDirectOperatingCost = [decimal]250
$annualFixedContractRevenue = [decimal]1000
$termYears = 5
# Gartner's published illustrative ROIC hurdle, applied here to a pre-tax cash example.
$illustrativeHurdle = [decimal]0.12

function Get-AnnuityFactor([decimal]$Hurdle, [int]$Years) {
    $discountDenominator = [decimal]1
    $periodGrowth = [decimal]1 + $Hurdle
    $annuityFactor = [decimal]0
    for ($year = 1; $year -le $Years; $year++) {
        $discountDenominator *= $periodGrowth
        $annuityFactor += [decimal]1 / $discountDenominator
    }
    return $annuityFactor
}

if ((Get-AnnuityFactor 0 2) -ne [decimal]2) { throw 'Annuity check failed.' }
if ([decimal]::Round((Get-AnnuityFactor 0.10 1) * 110, 8) -ne [decimal]100) {
    throw 'Discount check failed.'
}

$annuityFactor = Get-AnnuityFactor $illustrativeHurdle $termYears
$requiredRevenue = $annualDirectOperatingCost + $equipmentCapex / $annuityFactor
$directCashFlow = $annualFixedContractRevenue - $annualDirectOperatingCost
"Illustrative annual direct contribution before capex (USD millions): {0:F1}" -f $directCashFlow
"Illustrative undiscounted total direct cash flow / upfront capex: {0:F3}x" -f (
    $directCashFlow * $termYears / $equipmentCapex)
"Illustrative annual new-build revenue at the specified hurdle (USD millions): {0:F1}" -f $requiredRevenue
"Illustrative hurdle revenue as proportion of initial contract revenue: {0:P1}" -f (
    $requiredRevenue / $annualFixedContractRevenue)
"Illustrative direct operating cost as proportion of contract revenue: {0:P1}" -f (
    $annualDirectOperatingCost / $annualFixedContractRevenue)
