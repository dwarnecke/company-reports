# Inputs are USD billions. Source anchor: Grand View 2026–2033 Animal Health report,
# Market Summary and Key Market Trends, 2025 total and production animal share.
[decimal]$market2025 = 68.7
[decimal]$productionAnimalShare = 0.627
[decimal]$longRunNominalGrowth = 0.0625 # Judgment from scope-adjusted market evidence.
$marketGrowthYears = 11
[decimal]$roundMarketTo = 5
[decimal]$fy2022Zoetis = 8.080
[decimal]$fy2025Zoetis = 9.467
[decimal]$fy2021Elanco = 4.765
[decimal]$fy2025Elanco = 4.715
$cases = @(
    @{ID='A'; Probability=[decimal]0.25; Pet5=[decimal]9.4; Other5=[decimal]3.8; Pet10=[decimal]13.0; Other10=[decimal]5.0}
    @{ID='B'; Probability=[decimal]0.40; Pet5=[decimal]7.8; Other5=[decimal]3.7; Pet10=[decimal]9.3; Other10=[decimal]4.7}
    @{ID='C'; Probability=[decimal]0.20; Pet5=[decimal]6.0; Other5=[decimal]3.6; Pet10=[decimal]7.1; Other10=[decimal]4.5}
    @{ID='D'; Probability=[decimal]0.09; Pet5=[decimal]7.3; Other5=[decimal]3.7; Pet10=[decimal]10.2; Other10=[decimal]4.8}
    @{ID='F'; Probability=[decimal]0.05; Pet5=[decimal]7.1; Other5=[decimal]3.7; Pet10=[decimal]8.3; Other10=[decimal]4.7}
)
[decimal]$defaultProbability = 0.01

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Decimal check failed.' }
$marketBase = $market2025 * (1 - $productionAnimalShare)
$market = $marketBase
for ($year = 1; $year -le $marketGrowthYears; $year++) {
    $market *= 1 + $longRunNominalGrowth
}
$roundedMarket = [decimal]::Round($market / $roundMarketTo, 0) * $roundMarketTo
'2025 companion anchor {0:N3}; 2036 market {1:N2}; rounded market {2:N0}' -f $marketBase,$market,$roundedMarket
'Historical revenue change, Zoetis FY22–FY25 {0:P1}; Elanco FY21–FY25 {1:P1}' -f ($fy2025Zoetis/$fy2022Zoetis-1),($fy2025Elanco/$fy2021Elanco-1)
[decimal]$probabilityTotal = $defaultProbability
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    '{0} | {1:F2} | {2:N1} | {3:N1} | {4:P1}' -f $case.ID,$case.Probability,($case.Pet5+$case.Other5),($case.Pet10+$case.Other10),($case.Pet10/$roundedMarket)
}
'E | {0:F2} | n/a | n/a | n/a' -f $defaultProbability
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal." }
'Total probability {0:F2}' -f $probabilityTotal
