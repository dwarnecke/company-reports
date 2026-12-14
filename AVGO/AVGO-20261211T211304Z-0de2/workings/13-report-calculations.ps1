$ErrorActionPreference = 'Stop'

# FY2026 segment sales in USD billions and judgmental segment equity return requirements.
$chipSales = [decimal]74.897
$softwareSales = [decimal]31.634
$priorChipSales = [decimal]36.858
$priorSoftwareSales = [decimal]27.029
$chipEquityReturn = [decimal]0.115
$softwareEquityReturn = [decimal]0.085
$halfPoint = [decimal]0.005

if ([decimal]100 * ([decimal]0.7 * [decimal]0.115 + [decimal]0.3 * [decimal]0.085) -ne [decimal]10.6) {
    throw 'Known weighted return calculation failed.'
}

$sales = $chipSales + $softwareSales
$marketReturn = ($chipEquityReturn * $chipSales + $softwareEquityReturn * $softwareSales) / $sales
$marketRate = [decimal]::Round($marketReturn / $halfPoint, 0, [System.MidpointRounding]::AwayFromZero) * $halfPoint
'Market rate  {0:P1}' -f $marketRate
'Chip share   {0:P1}' -f ($chipSales / $sales)
'Chip growth  {0:P1}' -f ($chipSales / $priorChipSales - 1)
'Software share  {0:P1}' -f ($softwareSales / $sales)
'Software growth {0:P1}' -f ($softwareSales / $priorSoftwareSales - 1)

$outcomes = ConvertFrom-Json (Get-Content -LiteralPath (Join-Path $PSScriptRoot '10-refute-outcomes.json') -Raw)
$weighted = [decimal]0
$probabilities = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $weighted += $probability * [decimal]$outcome.fair_value
    $probabilities += $probability
    '{0}  {1:P0}  {2:C0}' -f $outcome.name, $probability, [decimal]$outcome.fair_value
}
if ($probabilities -ne 1 -or [decimal]::Round($weighted,2) -ne [decimal]281.09) {
    throw 'Final outcome table and weighted value do not reconcile.'
}
'Weighted per share {0:C2} / display {0:C0}' -f $weighted
