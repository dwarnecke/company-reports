$ErrorActionPreference = 'Stop'
$marketReturn = 11.0d
# Judgment based on Tesla's exposure to financed vehicle demand, fixed manufacturing costs,
# and the long duration of compute and factory investment, moderated by liquidity and storage orders.
$revenue2025 = 94827d
$segmentInputs = @(
    @{Name='Automotive'; CurrentRevenue=82056d; PriorRevenue=87604d},
    @{Name='Energy generation and storage'; CurrentRevenue=12771d; PriorRevenue=10086d}
)
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability*[decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
}
if (121d/(1.1d*1.1d) -ne 100d -or $probability -ne 1d) { throw 'Calculation control failed' }
'Weighted fair value before presentation rounding: {0:F4}' -f $weighted
'Market return fixed before the quote lookup: {0:F1}%' -f $marketReturn
foreach ($segment in $segmentInputs) {
    '{0}: revenue share {1:P1}, FY2025 growth {2:P1}' -f $segment.Name,($segment.CurrentRevenue/$revenue2025),($segment.CurrentRevenue/$segment.PriorRevenue-1d)
}
