$ErrorActionPreference = 'Stop'

# Revenue in USD billions, volumes in million short tons, price in USD per short ton.
$ttmRevenue = [decimal]20.073
$ttmTons = [decimal]16.229 + [decimal]12.283 - [decimal]12.459
$usa2025MetricTons = [decimal]90.9
$canada2025MetricTons = [decimal]12.6
$usa2026Growth = [decimal]0.02
$shortTonsPerMetricTon = [decimal]1.10231131
$localSalesProxy = ([decimal]15887 + [decimal]2071) / [decimal]18610
$cycleRevenueDrawdown = [decimal]0.29
$historicalRevenue = @(
    @{ Name='FY21–FY25'; Initial=20.444; Final=18.610; Years=4 },
    @{ Name='FY22–FY25'; Initial=22.989; Final=18.610; Years=3 },
    @{ Name='Pro forma FY23–FY25'; Initial=24.158; Final=18.610; Years=2 },
    @{ Name='Steel Dynamics FY20–FY25'; Initial=9.6; Final=18.176581; Years=5 }
)
$outcomes = @(
    @{Id='A'; P=0.40; Tons5=16.5; Price5=1180; Other5=2.3; Tons10=17.0; Price10=1300; Other10=2.7; Market10=126},
    @{Id='B'; P=0.15; Tons5=19.0; Price5=1250; Other5=2.7; Tons10=20.5; Price10=1410; Other10=3.1; Market10=126},
    @{Id='C'; P=0.20; Tons5=13.5; Price5=1050; Other5=2.3; Tons10=13.0; Price10=1200; Other10=2.4; Market10=126},
    @{Id='D'; P=0.15; Tons5=15.5; Price5=1010; Other5=2.3; Tons10=16.0; Price10=1100; Other10=2.4; Market10=128},
    @{Id='F'; P=0.05; Tons5=16.4; Price5=1170; Other5=2.3; Tons10=16.75; Price10=1280; Other10=2.7; Market10=126}
)
$defaultProbability = [decimal]0.05

function Get-AnnualGrowth([decimal]$initial, [decimal]$final, [int]$years) {
    $low = [decimal]0
    $high = [decimal]3
    $ratio = $final / $initial
    for ($i = 0; $i -lt 60; $i++) {
        $mid = ($low + $high) / 2
        $product = [decimal]1
        for ($j = 0; $j -lt $years; $j++) { $product *= $mid }
        if ($product -gt $ratio) { $high = $mid } else { $low = $mid }
    }
    return [decimal]::Round(100 * (($low + $high) / 2 - 1), 2)
}
if ((Get-AnnualGrowth 100 121 2) -ne 10) { throw 'Annual-growth check failed.' }
$currentMarket = ($usa2025MetricTons * (1 + $usa2026Growth) + $canada2025MetricTons) * $shortTonsPerMetricTon
$currentShare = 100 * $ttmTons * $localSalesProxy / $currentMarket
'Market today: {0:N2} million net tons. TTM shipments {1:N3} million, local proxy share {2:N2}%.' -f $currentMarket,$ttmTons,$currentShare
'Peak-to-trough revenue factor for going concerns: {0:N2}.' -f (1 - $cycleRevenueDrawdown)
$probabilityTotal = $defaultProbability
foreach ($path in $outcomes) {
    $probabilityTotal += [decimal]$path.P
    $revenue5 = [decimal]$path.Tons5 * [decimal]$path.Price5 / 1000 + [decimal]$path.Other5
    $revenue10 = [decimal]$path.Tons10 * [decimal]$path.Price10 / 1000 + [decimal]$path.Other10
    [pscustomobject]@{
        ID = $path.Id
        P5Revenue = $revenue5
        P10Revenue = $revenue10
        CAGR0to5 = Get-AnnualGrowth $ttmRevenue $revenue5 5
        CAGR0to10 = Get-AnnualGrowth $ttmRevenue $revenue10 10
        CAGR5to10 = Get-AnnualGrowth $revenue5 $revenue10 5
        P10MarketShare = [decimal]::Round(100 * [decimal]$path.Tons10 * $localSalesProxy / [decimal]$path.Market10, 2)
    }
}
if ($probabilityTotal -ne [decimal]1) { throw "Outcome probabilities sum to $probabilityTotal." }
foreach ($history in $historicalRevenue) {
    '{0}: {1:N2}%' -f $history.Name,(Get-AnnualGrowth $history.Initial $history.Final $history.Years)
}
