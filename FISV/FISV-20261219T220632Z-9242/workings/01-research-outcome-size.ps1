$ErrorActionPreference = 'Stop'

# USD billions for Fiserv revenue. Payment volume and market in USD trillions.
$ltmRevenue = [decimal] 20.799
$fy23Revenue = [decimal] 19.093
$fy25Revenue = [decimal] 21.193
$fy22Revenue = [decimal] 17.737
$pos2025 = [decimal] 28.5
$online2025 = [decimal] 7.6
$pos2030 = [decimal] 33.7
$online2030 = [decimal] 11.0
$posGrowth = [decimal] 0.034
$onlineGrowthTo2030 = [decimal] 0.075
$onlineGrowthAfter2030 = [decimal] 0.050
$currentFiservVolume = [decimal] 4.6

# Rounded conditional revenue and throughput judgments, not detailed forecasts.
# Revenue vectors are Merchant, Financial, and Corporate and Other.
$outcomes = @(
    @{ ID = 'A'; P5 = @(13.0,10.5,1.5); P10 = @(17.0,12.4,1.6); GPV10 = 7.8; Probability = 0.45 }
    @{ ID = 'B'; P5 = @(16.5,11.0,1.5); P10 = @(24.5,13.8,1.7); GPV10 = 9.5; Probability = 0.20 }
    @{ ID = 'C'; P5 = @(12.8,7.3,1.4); P10 = @(16.3,7.2,1.5); GPV10 = 7.5; Probability = 0.15 }
    @{ ID = 'D'; P5 = @(10.2,10.4,1.4); P10 = @(12.2,11.8,1.5); GPV10 = 5.8; Probability = 0.10 }
    @{ ID = 'E'; P5 = @(11.5,9.1,1.4); P10 = @(13.7,10.8,1.5); GPV10 = 8.0; Probability = 0.08 }
)
$defaultProbability = [decimal] 0.02

function Get-DecimalPower([decimal] $Base, [int] $Years) {
    $result = [decimal] 1
    for ($i = 0; $i -lt $Years; $i++) { $result *= $Base }
    $result
}

function Get-Cagr([decimal] $Start, [decimal] $End, [int] $Years) {
    $low = [decimal] 0
    $high = [decimal] 10
    for ($i = 0; $i -lt 80; $i++) {
        $mid = ($low + $high) / 2
        if ((Get-DecimalPower $mid $Years) -lt ($End / $Start)) { $low = $mid } else { $high = $mid }
    }
    ($low + $high) / 2 - 1
}

$growthCheck = Get-Cagr 100 121 2
if ((Get-DecimalPower ([decimal] 1.1) 2) -ne [decimal] 1.21 -or
    $growthCheck -lt [decimal] 0.0999999 -or $growthCheck -gt [decimal] 0.1000001) { throw 'Compounding check failed.' }

$marketNow = $pos2025 * (1 + $posGrowth) + $online2025 * (1 + $onlineGrowthTo2030)
$market10 = $pos2030 * (Get-DecimalPower (1 + $posGrowth) 6) + $online2030 * (Get-DecimalPower (1 + $onlineGrowthAfter2030) 6)
$probability = $defaultProbability
'Market now {0:N2}T, market period 10 {1:N2}T, current share proxy {2:P2}' -f $marketNow, $market10, ($currentFiservVolume / $marketNow)
'Growth history FY22 to FY25 {0:P2}, FY23 to FY25 {1:P2}, LTM versus full FY25 {2:P2}' -f (Get-Cagr $fy22Revenue $fy25Revenue 3), (Get-Cagr $fy23Revenue $fy25Revenue 2), ($ltmRevenue / $fy25Revenue - 1)
foreach ($outcome in $outcomes) {
    $p5 = [decimal] $outcome.P5[0] + [decimal] $outcome.P5[1] + [decimal] $outcome.P5[2]
    $p10 = [decimal] $outcome.P10[0] + [decimal] $outcome.P10[1] + [decimal] $outcome.P10[2]
    $probability += [decimal] $outcome.Probability
    '{0} P5 {1:N1}B / P10 {2:N1}B, CAGR {3:P2} / {4:P2} / {5:P2} (P5 to P10), P10 share {6:P2}' -f $outcome.ID, $p5, $p10, (Get-Cagr $ltmRevenue $p5 5), (Get-Cagr $ltmRevenue $p10 10), (Get-Cagr $p5 $p10 5), ([decimal] $outcome.GPV10 / $market10)
}
if ($probability -ne [decimal] 1) { throw "Probabilities add to $probability." }
'Probability total = {0:N2}' -f $probability
