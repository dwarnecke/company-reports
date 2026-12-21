$ErrorActionPreference = 'Stop'

# Filing anchors, USD billions except volumes in million barrels/day.
$trailingSales = [decimal]388.232
$revenue2025 = [decimal]323.905
$revenue2022 = [decimal]398.675
$revenue2018 = [decimal]279.332
$energySales = [decimal]244.451
$upstreamSales = [decimal]39.389
$otherSales = [decimal]40.065
$benchmarkBrent = [decimal]69.14
$currentMarket = [decimal]100
$currentCompanyVolumes = [decimal]5.694
$currentElectricDisplacement = [decimal]2.3
$latestBrent = [decimal]83.33
$inflation = [decimal]0.02

# Price, volume/mix and sensitivities are scenario judgments, not operating forecasts.
$energyPassThrough = [decimal]0.8
$upstreamPassThrough = [decimal]0.75
$otherPassThrough = [decimal]0.25
$scenarios = @(
    @{ Id='A'; Probability=[decimal]0.50; Brent=72; Energy=@(1.03,1.04); Upstream=@(1.14,1.18); Other=@(1.12,1.26); Increment=@(0,0); Market10=104; Electric10=10 }
    @{ Id='B'; Probability=[decimal]0.20; Brent=55; Energy=@(0.94,0.87); Upstream=@(1.08,1.06); Other=@(1.08,1.17); Increment=@(0,0); Market10=94; Electric10=15 }
    @{ Id='C'; Probability=[decimal]0.20; Brent=92; Energy=@(1.04,1.07); Upstream=@(1.15,1.24); Other=@(1.15,1.34); Increment=@(0,0); Market10=108; Electric10=9 }
    @{ Id='D'; Probability=[decimal]0.07; Brent=72; Energy=@(1.03,1.04); Upstream=@(1.035,1.04); Other=@(1.12,1.26); Increment=@(0,0); Market10=104; Electric10=10 }
    @{ Id='E'; Probability=[decimal]0.02; Brent=72; Energy=@(1.03,1.04); Upstream=@(1.14,1.18); Other=@(1.12,1.26); Increment=@(1,5); Market10=104; Electric10=10 }
    @{ Id='F'; Probability=[decimal]0.01 }
)
$referenceProductVolume = [decimal]5.593
$downturnBrentDraw = [decimal]0.50
$downturnIndustryVolumeDraw = [decimal]0.08
$downturnCompanyRevenueDraw = [decimal]0.35

function Get-Factor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $years; $i++) { $factor *= (1 + $rate) }
    $factor
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]-0.99
    $upper = [decimal]2
    $target = $end / $start
    for ($i = 0; $i -lt 55; $i++) {
        $mid = ($lower + $upper) / 2
        if ((Get-Factor $mid $years) -lt $target) { $lower = $mid }
        else { $upper = $mid }
    }
    ($lower + $upper) / 2
}

if ((Get-Factor 0.1 2) -ne [decimal]1.21 -or [decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.1) {
    throw 'Known growth example failed.'
}
$probability = [decimal]0
foreach ($scenario in $scenarios) { $probability += $scenario.Probability }
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }
if ($energySales + $upstreamSales + $otherSales -ne $revenue2025) { throw 'Filing anchor fails to tie.' }

'Check passed: 100 growing to 121 over two years compounds at 10%. Probabilities sum to 1.'
'Current physical share: {0:P2}' -f ($currentCompanyVolumes / $currentMarket)
'Current EV-inclusive share: {0:P2}; current benchmarked annual liquids value ${1:N2}tn.' -f ($currentCompanyVolumes / ($currentMarket + $currentElectricDisplacement)), ($currentMarket * $latestBrent * 365 / [decimal]1000000)
'Historical nominal revenue growth: FY2018–FY2025 {0:P2}; FY2022–FY2025 {1:P2}' -f (Get-AnnualGrowth $revenue2018 $revenue2025 7), (Get-AnnualGrowth $revenue2022 $revenue2025 3)
foreach ($s in $scenarios) {
    if ($s.Id -eq 'F') { continue }
    $priceChange = [decimal]$s.Brent / $benchmarkBrent - 1
    $rows = foreach ($j in 0, 1) {
        $years = 5 * ($j + 1)
        $realRevenue = $energySales * (1 + $energyPassThrough * $priceChange) * [decimal]$s.Energy[$j] +
            $upstreamSales * (1 + $upstreamPassThrough * $priceChange) * [decimal]$s.Upstream[$j] +
            $otherSales * (1 + $otherPassThrough * $priceChange) * [decimal]$s.Other[$j] + [decimal]$s.Increment[$j]
        [decimal]::Round($realRevenue * (Get-Factor $inflation $years) / 5, 0) * 5
    }
    $productVolume = $referenceProductVolume * [decimal]$s.Energy[1]
    $serviceMarket = [decimal]$s.Market10 + [decimal]$s.Electric10
    '{0}: P5 ${1}bn ({2:P2}); P10 ${3}bn ({4:P2}); P5-P10 CAGR {5:P2}; P10 liquids share {6:P2}; cyclical Brent ${7}/bbl real; P10 EV-inclusive share {8:P2}; P10 annual liquids value ${9:N2}tn real.' -f $s.Id, $rows[0], (Get-AnnualGrowth $trailingSales $rows[0] 5), $rows[1], (Get-AnnualGrowth $trailingSales $rows[1] 10), (Get-AnnualGrowth $rows[0] $rows[1] 5), ($productVolume / [decimal]$s.Market10), ([decimal]$s.Brent * (1 - $downturnBrentDraw)), ($productVolume / $serviceMarket), ([decimal]$s.Market10 * [decimal]$s.Brent * 365 / [decimal]1000000)
}
'Cycle local peak-to-trough, market volume {0:P0}; company annual sales {1:P0}.' -f (-$downturnIndustryVolumeDraw), (-$downturnCompanyRevenueDraw)
