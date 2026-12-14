# 01-research-outcomes.ps1. Revenue and market inputs in USD billions.
$currentRevenue = 9.773958d
$priorRevenue = 7.054178d
$fy24Revenue = 6.127436d
$fy23Revenue = 5.318014d
$currentMarket = 22.5d + 13.5d - 3d + 12d
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=.50d; P5EDA=8.1d; P5Simulation=5.1d; P5IP=3.2d; P10EDA=11.9d; P10Simulation=7d; P10IP=4.6d; Market10=85d }
    [pscustomobject]@{ ID='B'; Probability=.25d; P5EDA=9.4d; P5Simulation=5.7d; P5IP=4.3d; P10EDA=16.5d; P10Simulation=10.6d; P10IP=6.9d; Market10=100d }
    [pscustomobject]@{ ID='C'; Probability=.15d; P5EDA=6.4d; P5Simulation=4.6d; P5IP=2.1d; P10EDA=7.3d; P10Simulation=5.7d; P10IP=2.5d; Market10=80d }
    [pscustomobject]@{ ID='D'; Probability=.09d; P5EDA=7.3d; P5Simulation=4.8d; P5IP=2.7d; P10EDA=10.4d; P10Simulation=6.7d; P10IP=3.7d; Market10=85d }
)
$distressProbability = .01d
function Get-AnnualGrowth {
    param([decimal]$From, [decimal]$To, [int]$Years)
    $lower = -1d
    $upper = 1d
    $target = $To / $From
    for ($step = 0; $step -lt 60; $step++) {
        $mid = ($lower + $upper) / 2d
        $compound = 1d
        for ($year = 0; $year -lt $Years; $year++) { $compound *= (1d + $mid) }
        if ($compound -ge $target) { $upper = $mid } else { $lower = $mid }
    }
    [decimal]::Round(100d * ($lower + $upper) / 2d, 2)
}
if ((Get-AnnualGrowth -From 100d -To 121d -Years 2) -ne 10d) { throw 'Decimal growth test failed.' }
$probability = $distressProbability
$results = foreach ($path in $outcomes) {
    $probability += $path.Probability
    $p5 = $path.P5EDA + $path.P5Simulation + $path.P5IP
    $p10 = $path.P10EDA + $path.P10Simulation + $path.P10IP
    [pscustomobject]@{
        ID=$path.ID; Period5=$p5; Period10=$p10
        CAGRto5=(Get-AnnualGrowth $currentRevenue $p5 5)
        CAGRto10=(Get-AnnualGrowth $currentRevenue $p10 10)
        CAGR5to10=(Get-AnnualGrowth $p5 $p10 5)
        Market10=$path.Market10
        MarketCAGR=(Get-AnnualGrowth $currentMarket $path.Market10 10)
        Share10=[decimal]::Round(100d * $p10 / $path.Market10, 2)
    }
}
if ($probability -ne 1d) { throw 'Outcome probabilities must sum to 1.' }
$results | Format-Table -AutoSize
[pscustomobject]@{
    ProbabilityTotal=$probability; CurrentMarket=$currentMarket
    CurrentSharePct=[decimal]::Round(100d * $currentRevenue / $currentMarket,2)
    FY23to25CAGR=(Get-AnnualGrowth $fy23Revenue $priorRevenue 2)
    FY23to24Growth=(Get-AnnualGrowth $fy23Revenue $fy24Revenue 1)
    FY23to26CAGR=(Get-AnnualGrowth $fy23Revenue $currentRevenue 3)
} | Format-List
