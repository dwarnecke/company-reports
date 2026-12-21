$ErrorActionPreference = 'Stop'

# Dollar units are billions. The revenue base is the rounded full-ownership trailing estimate.
$baseRevenue = [decimal]3.63
$censusTruckload2024 = [decimal]161.329027
$marketBridge = [decimal]1.04
$privateFleetAllowance = [decimal]0.30
$marketGrowthFactor = [decimal]1.037
$autonomyPriceFactor = [decimal]0.92
$usFraction = [decimal]0.95
$currentTruckloadMix = [decimal]0.74
$cases = @(
    @{ ID='A'; P5=[decimal]4.30; P10=[decimal]5.00; TruckloadP10=[decimal]3.75; Probability=[decimal]0.55 },
    @{ ID='B'; P5=[decimal]5.20; P10=[decimal]6.80; TruckloadP10=[decimal]5.45; Probability=[decimal]0.20 },
    @{ ID='C'; P5=[decimal]3.55; P10=[decimal]3.90; TruckloadP10=[decimal]2.65; Probability=[decimal]0.15 },
    @{ ID='D'; P5=[decimal]3.85; P10=[decimal]4.05; TruckloadP10=[decimal]2.55; Probability=[decimal]0.07 }
)
$restructuringProbability = [decimal]0.03
$historicalRevenue = @{ 2018=[decimal]2457.914; 2020=[decimal]2372.178; 2022=[decimal]3289.978; 2025=[decimal]2974.396 }
$jbhDcs = [decimal[]](2196, 3380)
$wernerAnnualMargins = @{
    2018=[decimal]224.215/2457.914; 2019=[decimal]225.472/2463.701; 2020=[decimal]227.438/2372.178
    2021=[decimal]309.146/2734.372; 2022=[decimal]323.076/3289.978; 2023=[decimal]176.416/3283.499
    2024=[decimal]66.148/3030.258; 2025=[decimal]11.657/2974.396
}

function Get-CompoundFactor([decimal]$Factor, [int]$Years) {
    $product = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $product *= $Factor }
    return $product
}

function Get-Growth([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = [decimal]0.01
    $high = [decimal]3
    for ($step = 0; $step -lt 64; $step++) {
        $middle = ($low + $high) / 2
        if ((Get-CompoundFactor $middle $Years) -lt ($End / $Start)) { $low = $middle }
        else { $high = $middle }
    }
    return (($low + $high) / 2 - 1)
}

if ((Get-CompoundFactor ([decimal]1.10) 2) -ne [decimal]1.21) { throw 'Decimal compound check failed.' }
if ([decimal]::Round((Get-Growth 100 121 2), 10) -ne [decimal]0.1) { throw 'Decimal growth check failed.' }
Write-Output 'Checks: 1.10 squared = 1.21; 100 to 121 over two years = 10% annualized.'

$marketToday = $censusTruckload2024 * (Get-CompoundFactor $marketBridge 2) * (1 + $privateFleetAllowance)
$ordinaryMarketP10 = $marketToday * (Get-CompoundFactor $marketGrowthFactor 10)
$currentShare = $baseRevenue * $currentTruckloadMix * $usFraction / $marketToday
$probabilityTotal = $restructuringProbability
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    $futureMarket = $ordinaryMarketP10
    if ($case.ID -eq 'D') { $futureMarket *= $autonomyPriceFactor }
    $futureShare = $case.TruckloadP10 * $usFraction / $futureMarket
    Write-Output ('{0}: market {1:F1} / {2:F1}; shares {3:P2} / {4:P2}; growth P5 {5:P2}, P10 {6:P2}, P5-P10 {7:P2}' -f $case.ID, $marketToday, $futureMarket, $currentShare, $futureShare, (Get-Growth $baseRevenue $case.P5 5), (Get-Growth $baseRevenue $case.P10 10), (Get-Growth $case.P5 $case.P10 5))
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
Write-Output ('Probability sum: {0:F2}' -f $probabilityTotal)
foreach ($start in @(2018, 2020, 2022)) {
    Write-Output ('Werner {0}-2025: {1:P2}' -f $start, (Get-Growth $historicalRevenue[$start] $historicalRevenue[2025] (2025-$start)))
}
Write-Output ('J.B. Hunt Dedicated 2020-2025: {0:P2}' -f (Get-Growth $jbhDcs[0] $jbhDcs[1] 5))
$marginSum = [decimal]0
foreach ($year in 2018..2020) { $marginSum += $wernerAnnualMargins[$year] }
Write-Output ('Werner cycle 2018-2020: {0:P2}, {1:P2}, annual mean {2:P2}' -f $wernerAnnualMargins[2018], $wernerAnnualMargins[2020], ($marginSum / 3))
$marginSum = [decimal]0
foreach ($year in 2022..2025) { $marginSum += $wernerAnnualMargins[$year] }
Write-Output ('Werner cycle 2022-2025: {0:P2}, {1:P2}, annual mean {2:P2}' -f $wernerAnnualMargins[2022], $wernerAnnualMargins[2025], ($marginSum / 4))
