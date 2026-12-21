$ErrorActionPreference = 'Stop'

$outcomesPath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$forecastPath = Join-Path $PSScriptRoot '03-refute-Corrected-annual.csv'
[decimal]$upstreamSales = 3366.164
[decimal]$midstreamSales = 715.245
[decimal]$priorUpstreamSales = 3177.807
[decimal]$priorMidstreamSales = 639.611
[decimal]$upstreamOperatingIncome = 1064.891
[decimal]$midstreamOperatingIncome = 278.269
[decimal]$latestRegularClose = 43.35
[decimal]$marketRate = 0.110

if ([decimal]1.2 * [decimal]2.5 -ne [decimal]3) { throw 'Known decimal calculation failed.' }
[object[]]$outcomes = ConvertFrom-Json (Get-Content -LiteralPath $outcomesPath -Raw)
[decimal]$fairValue = 0
[decimal]$probability = 0
foreach ($outcome in $outcomes) {
    $fairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
}
if ($probability -ne 1 -or [decimal]::Round($fairValue,2) -ne [decimal]77.14) {
    throw 'Outcome aggregation did not reconcile.'
}
$totalSegmentSales = $upstreamSales + $midstreamSales
'Fair value {0:F4}; report {0:F0}; regular-session close {1:F2}; market rate {2:P1}' -f $fairValue,$latestRegularClose,$marketRate
'E&P: revenue share {0:P1}, growth {1:P1}, margin {2:P1}' -f
    ($upstreamSales/$totalSegmentSales),($upstreamSales/$priorUpstreamSales-1),($upstreamOperatingIncome/$upstreamSales)
'Midstream: revenue share {0:P1}, growth {1:P1}, margin {2:P1}' -f
    ($midstreamSales/$totalSegmentSales),($midstreamSales/$priorMidstreamSales-1),($midstreamOperatingIncome/$midstreamSales)
Import-Csv -LiteralPath $forecastPath | Where-Object P -eq '10' | ForEach-Object {
    '{0}: nominal tenth-year revenue {1:F2} billion' -f $_.ID,([decimal]$_.Sales/1000)
}
