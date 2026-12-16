$ErrorActionPreference = 'Stop'

# USD millions. Archrock and USA Compression annual filings, see cycles source notes.
$contractSales = @{
    FY15 = @(781.166, 263.816); FY16 = @(647.828, 246.950); FY17 = @(610.921, 264.315)
    FY19 = @(771.539, 681.472); FY20 = @(738.918, 656.616); FY21 = @(648.311, 621.449)
    FY22 = @(677.801, 688.857); FY23 = @(809.439, 823.661)
}
$kodiakHistory = @(606.375, 707.913, 850.381, 1159.311, 1308.100, 1471.542)
$kodiakEbit = @(188.955, 222.091)
$kodiakTtm = [decimal]1471.542
$investedCapital = @(@(2614.647, 1207.396, 3.179), @(2625.097, 1373.607, 4.750))
$taxRateForIllustration = [decimal]0.25
$archrockMarketHp = @(4.571, 4.409, 4.351, 0.526, 0.500, 2.691)
$outsourcedShare = [decimal]0.30
$p10MarketHp = [decimal]73
$todayKgsHp = [decimal]4.515584
$p10PowerMarketGW = [decimal]110
$outcomes = @(
    @{ Id = 'A'; Probability = 0.45; P5 = @(1600, 350, 150); P10 = @(2100, 350, 200); P10Hp = 6.5; P10DataCenterGW = 0.3 },
    @{ Id = 'B'; Probability = 0.30; P5 = @(1600, 1000, 150); P10 = @(2100, 1750, 200); P10Hp = 6.5; P10DataCenterGW = 3.2 },
    @{ Id = 'C'; Probability = 0.15; P5 = @(1150, 350, 150); P10 = @(1350, 350, 150); P10Hp = 4.8; P10DataCenterGW = 0.3 },
    @{ Id = 'D'; Probability = 0.08; P5 = @(1150, 1000, 150); P10 = @(1350, 1750, 150); P10Hp = 4.8; P10DataCenterGW = 3.2 },
    @{ Id = 'E'; Probability = 0.02 }
)

function Get-DecimalSum($values) {
    [decimal]$result = 0
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

function Get-GrowthRate([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$low = -0.99
    [decimal]$high = 2
    for ($attempt = 0; $attempt -lt 70; $attempt++) {
        [decimal]$rate = ($low + $high) / 2
        [decimal]$factor = 1
        for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
        if ($start * $factor -gt $end) { $high = $rate } else { $low = $rate }
    }
    return ($low + $high) / 2
}

$check = Get-GrowthRate 100 121 2
if ($check -lt [decimal]0.099999 -or $check -gt [decimal]0.100001) { throw 'Expected a 10% CAGR' }
$basket = @{}
foreach ($year in $contractSales.Keys) { $basket[$year] = Get-DecimalSum $contractSales[$year] }
"Compression revenue proxy: $($basket | ConvertTo-Json -Compress)"
"Peak to trough, first cycle: $($basket.FY17 / $basket.FY15 - 1); second cycle: $($basket.FY21 / $basket.FY19 - 1)"
"Archrock blended rate proxy 2015/2017 and 2019/2021: $([decimal]781.166/3.620/12), $([decimal]610.921/3.152/12), $([decimal]771.539/3.708/12), $([decimal]648.311/3.282/12)"
"Kodiak FY21/FY22 EBIT margins: $([decimal]$kodiakEbit[0]/$kodiakHistory[0]), $([decimal]$kodiakEbit[1]/$kodiakHistory[1]); 2021 to 2025 and 2023 to 2025 revenue CAGRs: $(Get-GrowthRate $kodiakHistory[0] $kodiakHistory[4] 4), $(Get-GrowthRate $kodiakHistory[2] $kodiakHistory[4] 2)"
$averageCapital = (Get-DecimalSum @(
    ([decimal]$investedCapital[0][0] + [decimal]$investedCapital[0][1] - [decimal]$investedCapital[0][2]),
    ([decimal]$investedCapital[1][0] + [decimal]$investedCapital[1][1] - [decimal]$investedCapital[1][2])
)) / 2
"FY25 return on average invested book capital: $([decimal]340.010*(1-$taxRateForIllustration)/$averageCapital); excluding identified Mexico and sale-leaseback disposal losses: $(([decimal]340.010+[decimal]33.3+[decimal]2.6)*(1-$taxRateForIllustration)/$averageCapital)"
$outsourced = Get-DecimalSum $archrockMarketHp
$todayMarket = $outsourced / $outsourcedShare
"Outsourced and total US compression market (million horsepower): $outsourced, $todayMarket; Kodiak share total: $($todayKgsHp/$todayMarket)"
if ((Get-DecimalSum ($outcomes.Probability)) -ne 1) { throw 'Probabilities must sum to 1' }
foreach ($outcome in $outcomes) {
    if (!$outcome.P5) { continue }
    $p5 = Get-DecimalSum $outcome.P5
    $p10 = Get-DecimalSum $outcome.P10
    [pscustomobject]@{
        Id = $outcome.Id; P5 = $p5; P10 = $p10
        GrowthToP5 = '{0:P1}' -f (Get-GrowthRate $kodiakTtm $p5 5)
        GrowthToP10 = '{0:P1}' -f (Get-GrowthRate $kodiakTtm $p10 10)
        GrowthP5ToP10 = '{0:P1}' -f (Get-GrowthRate $p5 $p10 5)
        CompressionShareP10 = '{0:P1}' -f ([decimal]$outcome.P10Hp / $p10MarketHp)
        PowerShareP10 = '{0:P1}' -f ([decimal]$outcome.P10DataCenterGW / $p10PowerMarketGW)
    }
}
