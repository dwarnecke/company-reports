$recentCustomerRevenue = 4.315113d
$fy2023CustomerRevenue = 2.817621d
$fy2025CustomerRevenue = 3.656514d
$fy2023Production = 131813d
$fy2025Production = 207070d
$todayOil = 12146d / 92d
$todayOilMarket = 102.45d

# Volumes are net. Other revenue includes external midstream, hydrocarbon sales and gross gas marketing.
$cases = @(
    @{Id='A'; Probability=0.45d; Oil5=150d; Oil10=148d; Gas5=720d; Gas10=720d; OilPrice=65d; GasPrice=2.80d; Other5=0.52d; Other10=0.58d; Market10=105d}
    @{Id='B'; Probability=0.20d; Oil5=120d; Oil10=105d; Gas5=660d; Gas10=580d; OilPrice=50d; GasPrice=2.80d; Other5=0.45d; Other10=0.45d; Market10=100d}
    @{Id='C'; Probability=0.15d; Oil5=168d; Oil10=172d; Gas5=800d; Gas10=800d; OilPrice=81d; GasPrice=2.80d; Other5=0.61d; Other10=0.68d; Market10=111d}
    @{Id='D'; Probability=0.10d; Oil5=162d; Oil10=190d; Gas5=800d; Gas10=940d; OilPrice=65d; GasPrice=2.80d; Other5=0.62d; Other10=0.70d; Market10=105d}
    @{Id='E'; Probability=0.05d; Oil5=145d; Oil10=138d; Gas5=690d; Gas10=640d; OilPrice=65d; GasPrice=2.80d; Other5=0.35d; Other10=0.30d; Market10=105d}
    @{Id='F'; Probability=0.03d; Oil5=130d; Oil10=105d; Gas5=650d; Gas10=550d; OilPrice=65d; GasPrice=2.80d; Other5=0.47d; Other10=0.44d; Market10=105d}
)
$restructuringProbability = 0.02d

function Get-CompoundGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$lo = 0
    [decimal]$hi = [Math]::Max(1d, $End/$Start)
    for ($i = 0; $i -lt 70; $i++) {
        $mid = ($lo + $hi) / 2d
        [decimal]$power = 1d
        for ($j = 0; $j -lt $Years; $j++) { $power *= $mid }
        if ($power -lt $End/$Start) { $lo = $mid } else { $hi = $mid }
    }
    ($lo + $hi)/2d - 1d
}

if ((Get-CompoundGrowth 100d 121d 2).ToString('P1') -ne '10.0%') { throw 'Compound growth check failed.' }
$probability = $restructuringProbability
foreach ($c in $cases) { $probability += $c.Probability }
if ($probability -ne 1d) { throw 'Probabilities must total one.' }
'Probability sum: {0:P0}' -f $probability
'Historic two-year CAGR, customer revenue {0:P1}, production {1:P1}' -f (Get-CompoundGrowth $fy2023CustomerRevenue $fy2025CustomerRevenue 2),(Get-CompoundGrowth $fy2023Production $fy2025Production 2)
'| ID | P5 revenue ($bn) | P10 revenue ($bn) | P5 CAGR | P10 CAGR | World liquids today to P10 (Mb/d) | Matador share today to P10 | Net oil kb/d, net gas MMcf/d, and other revenue $bn at P5 → P10 |'
'|---|---:|---:|---:|---:|---|---|---|'
foreach ($c in $cases) {
    $rev5 = ($c.Oil5*$c.OilPrice + $c.Gas5*$c.GasPrice)*365d/1000000d + $c.Other5
    $rev10 = ($c.Oil10*$c.OilPrice + $c.Gas10*$c.GasPrice)*365d/1000000d + $c.Other10
    $cagr5 = Get-CompoundGrowth $recentCustomerRevenue $rev5 5
    $cagr10 = Get-CompoundGrowth $recentCustomerRevenue $rev10 10
    '| {0} | {1:F2} | {2:F2} | {3:P1} | {4:P1} | {5:F1} to {6:F0} | {7:P3} to {8:P3} | {9}/{10}/{11:F2} → {12}/{13}/{14:F2} |' -f $c.Id,$rev5,$rev10,$cagr5,$cagr10,$todayOilMarket,$c.Market10,($todayOil/($todayOilMarket*1000d)),($c.Oil10/($c.Market10*1000d)),$c.Oil5,$c.Gas5,$c.Other5,$c.Oil10,$c.Gas10,$c.Other10
}


