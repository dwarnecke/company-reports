$ErrorActionPreference = 'Stop'
# USD per BA common share, using the final outcome table's printed inputs.
$cases = @(
    [pscustomobject]@{ Name='Incumbent Recovery'; Probability=.65d; Value=103.32d; Lower=130.56d; Higher=84.22d; NoDebt=70.47d; PreFade=112.70d }
    [pscustomobject]@{ Name='Production Impairment'; Probability=.20d; Value=6.91d; Lower=15.01d; Higher=1.39d; NoDebt=0d; PreFade=3.39d }
    [pscustomobject]@{ Name='Third Supplier'; Probability=.10d; Value=61.00d; Lower=76.99d; Higher=49.74d; NoDebt=34.82d; PreFade=62.65d }
    [pscustomobject]@{ Name='Distressed Restructuring'; Probability=.05d; Value=0d; Lower=0d; Higher=0d; NoDebt=0d; PreFade=0d }
)
# Mature sales mix in USD billions and segment market-return judgments.
$totalRevenue = 89.463d
$segments = @(
    [pscustomobject]@{ Name='Commercial Airplanes'; Current=41.494d; Prior=22.861d; Operating=-7.079d; MatureSales=101.76d; MarketReturn=.105d }
    [pscustomobject]@{ Name='Defense, Space & Security'; Current=27.234d; Prior=23.918d; Operating=-.128d; MatureSales=44.90d; MarketReturn=.080d }
    [pscustomobject]@{ Name='Global Services'; Current=20.923d; Prior=19.954d; Operating=13.474d; MatureSales=33.96d; MarketReturn=.085d }
)

function Format-Dollar([decimal]$value) {
    if ($value -lt 5d) { return '\$' + ('{0:F2}' -f $value) }
    return '\$' + ('{0:F0}' -f ([decimal]::Round($value,0,[MidpointRounding]::AwayFromZero)))
}

[decimal]$fair = 0d
[decimal]$probability = 0d
foreach ($case in $cases) {
    $fair += $case.Probability * $case.Value
    $probability += $case.Probability
}
if ($probability -ne 1d -or $fair -ne 74.64d) { throw 'Final table does not reconcile.' }
[decimal]$weightedSegmentReturn = 0d
[decimal]$matureSales = 0d
foreach ($segment in $segments) {
    $weightedSegmentReturn += $segment.MarketReturn * $segment.MatureSales
    $matureSales += $segment.MatureSales
}
$marketReturn = [decimal]::Round(200d * $weightedSegmentReturn / $matureSales,0,[MidpointRounding]::AwayFromZero) / 200d
'Weighted fair value {0} shown as {1}' -f $fair,(Format-Dollar $fair)
'Market return {0:P1}' -f $marketReturn
'| Segment | Revenue share | Growth | Operating income, USD bn | Margin |'
'|---|---:|---:|---:|---:|'
foreach ($segment in $segments) {
    '| {0} | {1:P1} | {2:P1} | {3:F2} | {4:P1} |' -f $segment.Name,($segment.Current/$totalRevenue),($segment.Current/$segment.Prior-1d),$segment.Operating,($segment.Operating/$segment.Current)
}
'| Outcome | Probability | Value |'
'|---|---:|---:|'
foreach ($case in $cases) {
    '| {0} | {1:F2} | {2} |' -f $case.Name,$case.Probability,(Format-Dollar $case.Value)
}
'| Outcome | Lower rate | Higher rate | Without borrowing | Pre-fade |'
'|---|---:|---:|---:|---:|'
foreach ($case in $cases) {
    '| {0} | {1} | {2} | {3} | {4} |' -f $case.Name,(Format-Dollar $case.Lower),(Format-Dollar $case.Higher),(Format-Dollar $case.NoDebt),(Format-Dollar $case.PreFade)
}
