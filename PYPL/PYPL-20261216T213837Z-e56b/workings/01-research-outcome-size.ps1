$ErrorActionPreference = 'Stop'

# USD billions except market volume and merchant payment volume (USD trillions).
$baseRevenue = [decimal]34.295
$fy19Revenue = [decimal]17.772
$fy21Revenue = [decimal]25.371
$fy23Revenue = [decimal]29.771
$fy24Revenue = [decimal]31.797
$fy25Revenue = [decimal]33.172
$nine26Revenue = [decimal]25.619
$nine25Revenue = [decimal]24.496

# PayPal Q3 2026 earnings presentation, slide 14, Q4 2025 through Q3 2026.
$quarterTpv = [decimal[]](475.135, 463.955, 486.448, 487.138)
$quarterP2p = [decimal[]](109.810, 108.643, 115.198, 116.058)

# Worldpay GPR 2026, pp. 38–39. Post-2030 rates are research judgments.
$online2025 = [decimal]7.6
$pos2025 = [decimal]28.5
$online2030 = [decimal]11.0
$pos2030 = [decimal]33.7
$onlineAfter2030 = [decimal]0.06
$posAfter2030 = [decimal]0.033
$yearsBeyondIndustryForecast = 6
$industryCycleLoss = [decimal]0.105 # McKinsey's 2009 global payments revenue contraction

# Merchant yield excludes the remaining revenue allowance and is expressed as a fraction.
# Residual covers non-merchant fees and OVAS that are not included in the yield.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.45; P5Volume = [decimal]2.05; P10Volume = [decimal]2.85; P5Yield = [decimal]0.0186; P10Yield = [decimal]0.0175; P5Residual = [decimal]5.9; P10Residual = [decimal]7.1 }
    @{ Id = 'B'; Probability = [decimal]0.20; P5Volume = [decimal]2.35; P10Volume = [decimal]3.40; P5Yield = [decimal]0.0195; P10Yield = [decimal]0.0195; P5Residual = [decimal]6.2; P10Residual = [decimal]9.7 }
    @{ Id = 'C'; Probability = [decimal]0.30; P5Volume = [decimal]1.85; P10Volume = [decimal]2.24; P5Yield = [decimal]0.0164; P10Yield = [decimal]0.0145; P5Residual = [decimal]5.7; P10Residual = [decimal]6.5 }
    @{ Id = 'D'; Probability = [decimal]0.04; P5Volume = [decimal]1.90; P10Volume = [decimal]2.55; P5Yield = [decimal]0.0159; P10Yield = [decimal]0.0149; P5Residual = [decimal]5.8; P10Residual = [decimal]7.0 }
    @{ Id = 'E'; Probability = [decimal]0.01 }
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $low = [decimal]0
    $high = [decimal]2
    for ($i = 0; $i -lt 64; $i++) {
        $mid = ($low + $high) / 2
        $factor = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $factor *= $mid }
        if ($factor -lt $target) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2) - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 10) -ne [decimal]0.10) {
    throw 'Decimal growth check failed.'
}
$probability = [decimal]0
foreach ($outcome in $outcomes) { $probability += $outcome.Probability }
if ($probability -ne 1) { throw 'Probabilities must sum to 1.' }

$onlineGrowth = Get-AnnualGrowth $online2025 $online2030 5
$posGrowth = Get-AnnualGrowth $pos2025 $pos2030 5
$currentMarket = $online2025 * (1 + $onlineGrowth) + $pos2025 * (1 + $posGrowth)
$futureOnline = $online2030
$futurePos = $pos2030
for ($year = 1; $year -le $yearsBeyondIndustryForecast; $year++) {
    $futureOnline *= 1 + $onlineAfter2030
    $futurePos *= 1 + $posAfter2030
}
$futureMarket = $futureOnline + $futurePos
$totalTpv = [decimal]0
$totalP2p = [decimal]0
for ($quarter = 0; $quarter -lt $quarterTpv.Count; $quarter++) {
    $totalTpv += $quarterTpv[$quarter]
    $totalP2p += $quarterP2p[$quarter]
}
$merchantProxy = ($totalTpv - $totalP2p) / 1000

[pscustomobject]@{
    ProbabilityTotal = $probability
    CurrentMarketTrillions = [decimal]::Round($currentMarket, 2)
    FutureOnlineMarketTrillions = [decimal]::Round($futureOnline, 2)
    FuturePosMarketTrillions = [decimal]::Round($futurePos, 2)
    FutureMarketTrillions = [decimal]::Round($futureMarket, 2)
    TotalTpvBillions = $totalTpv
    P2pBillions = $totalP2p
    MerchantProxyTrillions = $merchantProxy
    CurrentMerchantSharePct = [decimal]::Round(100 * $merchantProxy / $currentMarket, 2)
    FY19To25RevenueCagrPct = [decimal]::Round(100 * (Get-AnnualGrowth $fy19Revenue $fy25Revenue 6), 2)
    FY21To25RevenueCagrPct = [decimal]::Round(100 * (Get-AnnualGrowth $fy21Revenue $fy25Revenue 4), 2)
    FY23To25RevenueCagrPct = [decimal]::Round(100 * (Get-AnnualGrowth $fy23Revenue $fy25Revenue 2), 2)
    FY25GrowthPct = [decimal]::Round(100 * ($fy25Revenue / $fy24Revenue - 1), 2)
    NineMonth26GrowthPct = [decimal]::Round(100 * ($nine26Revenue / $nine25Revenue - 1), 2)
    TtmTransactionYieldCeilingPct = [decimal]::Round(100 * [decimal]30.863 / ($merchantProxy * 1000), 2)
} | Format-List

foreach ($outcome in $outcomes) {
    if ($outcome.Id -eq 'E') { continue }
    $p5 = 1000 * $outcome.P5Volume * $outcome.P5Yield + $outcome.P5Residual
    $p10 = 1000 * $outcome.P10Volume * $outcome.P10Yield + $outcome.P10Residual
    $growth5 = Get-AnnualGrowth $baseRevenue $p5 5
    $p2 = $baseRevenue * (1 + $growth5) * (1 + $growth5)
    $p3 = $p2 * (1 - $industryCycleLoss)
    [pscustomobject]@{
        Id = $outcome.Id
        P2RevenueBeforeShock = [decimal]::Round($p2, 2)
        P3RevenueAfterShock = [decimal]::Round($p3, 2)
        P5Revenue = [decimal]::Round($p5, 2)
        P10Revenue = [decimal]::Round($p10, 2)
        P5CagrPct = [decimal]::Round(100 * $growth5, 2)
        P10CagrPct = [decimal]::Round(100 * (Get-AnnualGrowth $baseRevenue $p10 10), 2)
        P5To10CagrPct = [decimal]::Round(100 * (Get-AnnualGrowth $p5 $p10 5), 2)
        P10MerchantSharePct = [decimal]::Round(100 * $outcome.P10Volume / $futureMarket, 2)
    } | Format-List
}
