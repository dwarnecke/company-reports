$ErrorActionPreference = 'Stop'

# Constant December 2026 dollars. Oil volumes are kb/d, gas volumes Bcf/d.
# The oil-based market is global petroleum and other liquids in million b/d.
# Matador Q4 2026 volume-guidance midpoints and EIA December 2026 STEO demand.
$openingOil = [decimal]137
$openingGas = [decimal]0.618
$openingOilPrice = [decimal]66
$openingGasPrice = [decimal]3.30
$openingOther = [decimal]0.45
$openingWorldVolume = [decimal]102.5
$openingBenchmark = [decimal]68
$days = [decimal]365
$troughDecline = [decimal]0.49
$peakFractionToPeriodFive = [decimal]0.40
$historyFY23Revenue = [decimal]2.806785
$historyFY25Revenue = [decimal]3.696277
$historyFY23Production = [decimal]131813
$historyFY25Production = [decimal]207070

# IDs and probabilities total 1. Oil5, Gas5, Other5; oil10, gas10, other10.
# Realizations OilPrice and GasPrice are unhedged and include local differentials.
$cases = @(
    @{ ID='A'; Prob=0.30; Benchmark=68; OilPrice=66; GasPrice=3.30; Oil5=151; Gas5=0.74; Other5=0.56; Oil10=137; Gas10=0.76; Other10=0.64; Market10=106 },
    @{ ID='B'; Prob=0.20; Benchmark=52; OilPrice=50; GasPrice=2.75; Oil5=124; Gas5=0.64; Other5=0.49; Oil10=94; Gas10=0.52; Other10=0.47; Market10=98 },
    @{ ID='C'; Prob=0.15; Benchmark=86; OilPrice=84; GasPrice=3.70; Oil5=172; Gas5=0.80; Other5=0.66; Oil10=169; Gas10=0.88; Other10=0.76; Market10=114 },
    @{ ID='D'; Prob=0.05; Benchmark=68; OilPrice=66; GasPrice=3.30; Oil5=174; Gas5=0.90; Other5=0.66; Oil10=210; Gas10=1.12; Other10=0.83; Market10=106 },
    @{ ID='E'; Prob=0.10; Benchmark=68; OilPrice=66; GasPrice=3.30; Oil5=119; Gas5=0.67; Other5=0.53; Oil10=84; Gas10=0.52; Other10=0.47; Market10=106 },
    @{ ID='F'; Prob=0.04; Benchmark=68; OilPrice=66; GasPrice=3.30; Oil5=150; Gas5=0.73; Other5=0.43; Oil10=132; Gas10=0.71; Other10=0.38; Market10=106 },
    @{ ID='H'; Prob=0.05; Benchmark=68; OilPrice=66; GasPrice=3.30; Oil5=120; Gas5=0.67; Other5=0.46; Oil10=109; Gas10=0.65; Other10=0.49; Market10=106 },
    @{ ID='J'; Prob=0.10; Benchmark=68; OilPrice=66; GasPrice=4.60; Oil5=151; Gas5=0.86; Other5=0.63; Oil10=137; Gas10=1.02; Other10=0.76; Market10=106 },
    @{ ID='G'; Prob=0.01 }
)

function Get-AnnualRevenue([decimal]$oil, [decimal]$gas, [decimal]$oilPrice, [decimal]$gasPrice, [decimal]$other) {
    return $days * ($oil * $oilPrice / 1000000 + $gas * $gasPrice / 1000) + $other
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    [decimal]$low = 0
    [decimal]$high = 2
    for ($step = 0; $step -lt 60; $step++) {
        $middle = ($low + $high) / 2
        [decimal]$product = 1
        for ($year = 0; $year -lt $years; $year++) { $product *= $middle }
        if ($product -lt $target) { $low = $middle } else { $high = $middle }
    }
    return 100 * (($low + $high) / 2 - 1)
}

if ((Get-AnnualRevenue 100 1 20 3 0.5) -ne [decimal]2.325) { throw 'Annual revenue unit check failed.' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]10) { throw 'Growth check failed.' }
[decimal]$total = 0
foreach ($case in $cases) { $total += [decimal]$case.Prob }
if ($total -ne 1) { throw 'Outcome probabilities must sum to 1.' }

$opening = Get-AnnualRevenue $openingOil $openingGas $openingOilPrice $openingGasPrice $openingOther
$todayMarket = $days * $openingWorldVolume * $openingBenchmark / 1000
$todayShare = 100 * $openingOil / (1000 * $openingWorldVolume)
'Opening commercial revenue at normalized prices: ${0:N3}bn; world oil-market benchmark ${1:N0}bn; oil-volume share {2:N3}%.' -f $opening,$todayMarket,$todayShare
'FY23 to FY25 reported revenue CAGR {0:N2}%; production CAGR {1:N2}%.' -f (Get-AnnualGrowth $historyFY23Revenue $historyFY25Revenue 2),(Get-AnnualGrowth $historyFY23Production $historyFY25Production 2)
'| ID | P2 before cycle $bn | P3 trough $bn | P5 $bn | P10 $bn | P5 growth | P10 growth | P10 market Mb/d | P10 market $bn | P10 share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($case in $cases) {
    if ($case.ID -eq 'G') { continue }
    $periodFive = Get-AnnualRevenue $case.Oil5 $case.Gas5 $case.OilPrice $case.GasPrice $case.Other5
    $periodTen = Get-AnnualRevenue $case.Oil10 $case.Gas10 $case.OilPrice $case.GasPrice $case.Other10
    $caseOpening = Get-AnnualRevenue $openingOil $openingGas $case.OilPrice $case.GasPrice $openingOther
    $peak = $caseOpening + $peakFractionToPeriodFive * ($periodFive - $caseOpening)
    $trough = $peak * (1 - $troughDecline)
    $futureMarket = $days * [decimal]$case.Market10 * [decimal]$case.Benchmark / 1000
    $futureShare = 100 * [decimal]$case.Oil10 / (1000 * [decimal]$case.Market10)
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2}% | {6:N2}% | {7} | {8:N0} | {9:N3}% |' -f
        $case.ID,$peak,$trough,$periodFive,$periodTen,(Get-AnnualGrowth $opening $periodFive 5),
        (Get-AnnualGrowth $opening $periodTen 10),$case.Market10,$futureMarket,$futureShare
}
