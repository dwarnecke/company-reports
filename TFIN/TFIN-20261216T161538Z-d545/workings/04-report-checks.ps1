$ErrorActionPreference = 'Stop'

$marketRate = [decimal]0.105
$treasury = [decimal]0.0484
$premium = [decimal]0.0462
$annualRevenue = [decimal]439.000
$segments = @(
    @{ Name='Banking'; Current=[decimal]233.833; Prior=[decimal]254.197; Income=[decimal]106.599 }
    @{ Name='Factoring'; Current=[decimal]119.434; Prior=[decimal]110.515; Income=[decimal]48.561 }
    @{ Name='Payments'; Current=[decimal]68.174; Prior=[decimal]55.718; Income=[decimal]-2.783 }
    @{ Name='Intelligence'; Current=[decimal]6.804; Prior=[decimal]0.184; Income=[decimal]-14.522 }
)
$unallocatedRevenue = [decimal]10.755
$unallocatedIncome = [decimal]-104.864
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json

if (([decimal]20*[decimal]0.25) -ne 5) { throw 'Known decimal check failed' }
[decimal]$weighted = 0
[decimal]$probabilities = 0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $weighted += $probability*[decimal]$outcome.fair_value
    $probabilities += $probability
    '{0} | {1:P0} | {2:F2}' -f $outcome.name,$probability,$outcome.fair_value
}
if ($probabilities -ne 1) { throw 'Invalid probabilities' }
if ([math]::Round($weighted,2) -ne [decimal]22.80) { throw 'Final value check failed' }
'Weighted fair value {0:F3}; discount rate {1:P2}; market rate {2:P1}' -f $weighted,($treasury+$premium),$marketRate

$sumRevenue = $unallocatedRevenue
$sumIncome = $unallocatedIncome
foreach ($segment in $segments) {
    $share = $segment.Current/$annualRevenue
    $growth = $segment.Current/$segment.Prior-1
    $margin = $segment.Income/$segment.Current
    $sumRevenue += $segment.Current
    $sumIncome += $segment.Income
    '{0} | share {1:P1} | growth {2:P1} | margin {3:P1}' -f $segment.Name,$share,$growth,$margin
}
if ($sumRevenue -ne $annualRevenue -or $sumIncome -ne [decimal]32.991) { throw 'Segment reconciliation failed' }
