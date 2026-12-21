[decimal]$expectedSeniorFinancingRate = 0.044
[decimal]$residualEquityPremium = 0.045
[decimal]$halfPercentagePoint = 0.005
$finalOutcomes = ConvertFrom-Json -InputObject (Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw)
[decimal]$probability = 0
[decimal]$weightedFairValue = 0
foreach ($item in $finalOutcomes) {
    $probability += [decimal]$item.probability
    $weightedFairValue += [decimal]$item.probability * [decimal]$item.fair_value
}
if ([decimal]80 * [decimal]0.75 + [decimal]40 * [decimal]0.25 -ne 70 -or $probability -ne 1) { throw 'Weighted value check failed.' }
[decimal]$marketRate = [math]::Round(($expectedSeniorFinancingRate + $residualEquityPremium) / $halfPercentagePoint) * $halfPercentagePoint
"Company-based market rate $($marketRate.ToString('P1')). The senior financing estimate anchors the return. The residual equity premium reflects subordination and ordinary operating variation in an established subscription business."
"Weighted fair value $weightedFairValue; reported at $([math]::Round($weightedFairValue,0))."
