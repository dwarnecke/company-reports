$ErrorActionPreference = 'Stop'
$marketRate = [decimal]0.090
$sessionClose = [decimal]218.65
$annualSales = [decimal]23769
$segments = @(
    @{Name='Digital Media'; Latest=[decimal]17649; Previous=[decimal]15864},
    @{Name='Digital Experience'; Latest=[decimal]5864; Previous=[decimal]5366},
    @{Name='Publishing and Advertising'; Latest=[decimal]256; Previous=[decimal]275}
)
if ([decimal]100 * [decimal]0.20 + [decimal]50 * [decimal]0.80 -ne 60) { throw 'Weighted arithmetic control' }
$outcomes = ConvertFrom-Json (Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Raw)
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1 -or [decimal]::Round($weighted, 2) -ne [decimal]342.74) { throw 'Outcome table does not reconcile' }
$segmentSum = [decimal]0
foreach ($segment in $segments) { $segmentSum += $segment.Latest }
if ($segmentSum -ne $annualSales) { throw 'Reported segment sales do not sum' }
'Weighted fair value {0:F4}, report {1:F0}' -f $weighted, $weighted
'Market rate {0:P1}, latest completed regular-session close {1:F2}, report {1:F0}' -f $marketRate, $sessionClose
foreach ($segment in $segments) {
    '{0}: share {1:P1}, growth {2:P1}' -f $segment.Name, ($segment.Latest / $annualSales), ($segment.Latest / $segment.Previous - 1)
}

