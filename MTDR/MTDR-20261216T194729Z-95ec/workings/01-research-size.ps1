$ErrorActionPreference = 'Stop'

# USD in 2026 purchasing power. Oil in kb/d, gas in Bcf/d, revenue in USD bn.
$reportedRevenue = [decimal]3.868664
$physicalRevenue = [decimal]4.315113
$todayOil = [decimal]129
$todayMarket = [decimal]99.3
$todayBrent = [decimal]83.33
$days = [decimal]365
$troughOilFactor = [decimal]0.46
$troughGasFactor = [decimal]0.58
$troughVolumeFactor = [decimal]0.93
$troughOtherFactor = [decimal]0.88
$cases = @(
    @{ Id='A'; Probability=[decimal]0.45; Wti=68; Gas=2.85; Oil5=160; Gas5=.72; Other5=.60; Oil10=155; Gas10=.75; Other10=.65; Market=107 },
    @{ Id='B'; Probability=[decimal]0.20; Wti=55; Gas=2.65; Oil5=125; Gas5=.60; Other5=.49; Oil10=100; Gas10=.57; Other10=.47; Market=98 },
    @{ Id='C'; Probability=[decimal]0.15; Wti=85; Gas=3.10; Oil5=183; Gas5=.86; Other5=.72; Oil10=198; Gas10=.96; Other10=.83; Market=112 },
    @{ Id='D'; Probability=[decimal]0.10; Wti=68; Gas=2.85; Oil5=175; Gas5=.88; Other5=.72; Oil10=205; Gas10=1.22; Other10=.95; Market=107 },
    @{ Id='E'; Probability=[decimal]0.07; Wti=68; Gas=2.85; Oil5=110; Gas5=.62; Other5=.45; Oil10=90; Gas10=.53; Other10=.45; Market=107 }
)
$restructuringProbability = [decimal]0.03

function Get-Revenue([decimal]$Oil, [decimal]$Gas, [decimal]$OilPrice, [decimal]$GasPrice, [decimal]$Other) {
    return $days * ($Oil * $OilPrice / 1000000 + $Gas * $GasPrice / 1000) + $Other
}

function Get-AnnualGrowth([decimal]$First, [decimal]$Last, [int]$Years) {
    [decimal]$ratio = $Last / $First
    [decimal]$low = 0
    [decimal]$high = 10
    for ($i = 0; $i -lt 75; $i++) {
        [decimal]$mid = ($low + $high) / 2
        [decimal]$power = 1
        for ($year = 0; $year -lt $Years; $year++) { $power *= $mid }
        if ($power -gt $ratio) { $high = $mid } else { $low = $mid }
    }
    return 100 * (($low + $high) / 2 - 1)
}

if ((Get-Revenue 100 0 50 0 .5) -ne [decimal]2.325 -or
    [decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]10) {
    throw 'Known-value check failed.'
}
[decimal]$totalProbability = $restructuringProbability
foreach ($case in $cases) { $totalProbability += $case.Probability }
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
'Outcome probability total: {0:P0}' -f $totalProbability

'2026 oil share {0:F3}%; indicative market gross sales USD {1:F2}tn' -f (100 * $todayOil / (1000 * $todayMarket)), ($days * $todayMarket * $todayBrent / 1000000)
'Historical 2023-25 revenue CAGR {0:F2}%; 2019-25 {1:F2}%; 2022-25 {2:F2}%' -f (Get-AnnualGrowth 2.806785 3.696277 2), (Get-AnnualGrowth .983670 3.696277 6), (Get-AnnualGrowth 3.058025 3.696277 3)
foreach ($case in $cases) {
    [decimal]$wellheadOil = [decimal]$case.Wti - 1
    [decimal]$brentProxy = [decimal]$case.Wti + 5
    $revenue5 = Get-Revenue $case.Oil5 $case.Gas5 $wellheadOil $case.Gas $case.Other5
    $revenue10 = Get-Revenue $case.Oil10 $case.Gas10 $wellheadOil $case.Gas $case.Other10
    $trough = Get-Revenue ([decimal]$case.Oil5 * $troughVolumeFactor) ([decimal]$case.Gas5 * $troughVolumeFactor) ([decimal]$case.Wti * $troughOilFactor - 1) ([decimal]$case.Gas * $troughGasFactor) ([decimal]$case.Other5 * $troughOtherFactor)
    '{0}: P5 {1:F3}, P10 {2:F3}, CAGR {3:F2}% / {4:F2}%, from physical LTM {5:F2}% / {6:F2}%, P10 market USD {7:F2}tn, oil share {8:F3}%, trough at P5 scale {9:F2} ({10:P1} decline)' -f $case.Id, $revenue5, $revenue10, (Get-AnnualGrowth $reportedRevenue $revenue5 5), (Get-AnnualGrowth $reportedRevenue $revenue10 10), (Get-AnnualGrowth $physicalRevenue $revenue5 5), (Get-AnnualGrowth $physicalRevenue $revenue10 10), ($days * $case.Market * $brentProxy / 1000000), (100 * [decimal]$case.Oil10 / (1000 * [decimal]$case.Market)), $trough, (1 - $trough / $revenue5)
}
