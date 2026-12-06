$ErrorActionPreference = 'Stop'
$outcomes = @((Get-Content .\03-refute-outcomes-check.json -Raw | ConvertFrom-Json))
$segments = @(
    @{Name='Upstream'; Current=[decimal]39.389; Prior=[decimal]37.131; Operating=[decimal]26.503},
    @{Name='Energy Products'; Current=[decimal]244.451; Prior=[decimal]260.856; Operating=[decimal]8.695},
    @{Name='Chemical Products'; Current=[decimal]22.209; Prior=[decimal]22.896; Operating=[decimal]0.083},
    @{Name='Specialty Products'; Current=[decimal]17.771; Prior=[decimal]18.253; Operating=[decimal]3.525}
)
$groupSales = [decimal]323.905
$ownerCashYield = [decimal]0.07
$nominalGrowth = [decimal]0.02
$probe = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($probe, 6) -ne [decimal]82.644628) { throw 'Decimal check failed' }
$weighted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
}
if ($outcomes.Count -ne 6 -or $probability -ne 1 -or $weighted -ne [decimal]88.3206) { throw 'Outcome totals failed' }
'Weighted share value: {0}; Market rate: {1:P1}' -f $weighted,($ownerCashYield + $nominalGrowth)
foreach ($segment in $segments) {
    '{0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f $segment.Name,($segment.Current/$groupSales),($segment.Current/$segment.Prior-1),($segment.Operating/$segment.Current)
}
'Debt share: {0:P1}' -f ([decimal]34.250/[decimal]300.617)
