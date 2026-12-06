$ErrorActionPreference = 'Stop'

[decimal]$totalSales = 46398
$segments = @(
    @{ Name = 'North America'; Sales = 20511d; PriorSales = 19572d; Operating = 5362d },
    @{ Name = 'Europe, Middle East and Africa'; Sales = 12572d; PriorSales = 12257d; Operating = 2418d },
    @{ Name = 'Greater China'; Sales = 5847d; PriorSales = 6586d; Operating = 1222d },
    @{ Name = 'Asia Pacific and Latin America'; Sales = 6243d; PriorSales = 6251d; Operating = 1380d },
    @{ Name = 'Converse'; Sales = 1174d; PriorSales = 1692d; Operating = 17d }
)
[decimal]$unallocatedGlobal = -4607
[decimal]$unallocatedCorporate = -1995
$displayedValues = @(
    @{ Probability = 0.35d; Value = 46.91d },
    @{ Probability = 0.45d; Value = 31.45d },
    @{ Probability = 0.15d; Value = 5.95d },
    @{ Probability = 0.04d; Value = 26.64d },
    @{ Probability = 0.01d; Value = 0.00d }
)

if ((0.1d + 0.2d) -ne 0.3d) { throw 'Decimal check failed' }
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($outcome in $displayedValues) {
    $weighted += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1d -or [decimal]::Round($weighted, 2) -ne 32.53d) { throw 'Valuation check failed' }
$judgmentRate = 3d + 6d
'Weighted fair value {0:F4}; report value {0:F0}; market rate {1:F1}%' -f $weighted, $judgmentRate
foreach ($segment in $segments) {
    '{0} | {1:F1}% | {2:F1}% | {3:F2}bn | {4:F1}%' -f $segment.Name, ($segment.Sales / $totalSales * 100d), (($segment.Sales / $segment.PriorSales - 1d) * 100d), ($segment.Operating / 1000d), ($segment.Operating / $segment.Sales * 100d)
}
'Unallocated operating income {0:F2}bn' -f (($unallocatedGlobal + $unallocatedCorporate) / 1000d)
