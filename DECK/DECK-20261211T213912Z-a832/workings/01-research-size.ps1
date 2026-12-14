$ErrorActionPreference = 'Stop'

# USD billions and billions of pairs unless indicated otherwise.
$ttm = [decimal]5.577003
$fy21 = [decimal]2.545641
$fy23 = [decimal]3.627286
$fy26 = [decimal]5.472296
$baseRetailMarket = [decimal]440
$basePairsMarket = [decimal]24.6
$nominalMarketGrowth = [decimal]0.035
$pairMarketGrowth = [decimal]0.012
$ttmDeckersUnits = [decimal]0.0783
$footwearFraction = [decimal]0.97
$wholesaleMix = [decimal]0.59
$wholesaleRetailMultiplier = [decimal]1.8
$paths = [ordered]@{
    A = @{ Probability=[decimal]0.40; Five=[decimal[]]@(4.20,3.30,0.20); Ten=[decimal[]]@(5.60,4.20,0.20) }
    B = @{ Probability=[decimal]0.20; Five=[decimal[]]@(5.85,3.35,0.20); Ten=[decimal[]]@(8.90,4.30,0.20) }
    C = @{ Probability=[decimal]0.20; Five=[decimal[]]@(2.00,3.35,0.15); Ten=[decimal[]]@(2.20,4.00,0.20) }
    D = @{ Probability=[decimal]0.15; Five=[decimal[]]@(4.10,2.05,0.15); Ten=[decimal[]]@(5.50,1.50,0.20) }
    E = @{ Probability=[decimal]0.05; Five=[decimal[]]@(1.85,1.60,0.15); Ten=[decimal[]]@(2.05,1.45,0.15) }
}

function Get-GrowthFactor([decimal]$factor, [int]$years) {
    $result = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $result *= $factor }
    return $result
}

function Get-AnnualGrowth([decimal]$initial, [decimal]$final, [int]$years) {
    $low = [decimal]0
    $high = [decimal]2
    $ratio = $final/$initial
    for ($step = 0; $step -lt 48; $step++) {
        $midpoint = ($low + $high)/[decimal]2
        if ((Get-GrowthFactor $midpoint $years) -lt $ratio) { $low = $midpoint }
        else { $high = $midpoint }
    }
    return (($high + $low)/[decimal]2) - [decimal]1
}

function Get-Sum([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    return $total
}

if ((Get-GrowthFactor ([decimal]1.1) 2) -ne [decimal]1.21) { throw 'Growth factor check failed.' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) { throw 'Annual growth check failed.' }
$totalProbability = Get-Sum @($paths.Values | ForEach-Object { [decimal]$_.Probability })
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

$retailFactor = $footwearFraction * (([decimal]1 - $wholesaleMix) + $wholesaleMix*$wholesaleRetailMultiplier)
$dollarFactor = Get-GrowthFactor (1 + $nominalMarketGrowth) 10
$pairFactor = Get-GrowthFactor (1 + $pairMarketGrowth) 10
$futureRetailMarket = $baseRetailMarket * $dollarFactor
$futurePairsMarket = $basePairsMarket * $pairFactor
$todayPairs = $ttmDeckersUnits * $footwearFraction
$todayNetRevenuePerUnit = $ttm/$ttmDeckersUnits
$futureNetRevenuePerUnit = $todayNetRevenuePerUnit * $dollarFactor/$pairFactor
Write-Output ('Market USD bn {0:F1} to {1:F1}, pairs bn {2:F2} to {3:F2}; today Deckers pairs mn {4:F1}, pair share {5:P2}, company revenue proxy {6:P2}, retailized proxy {7:P2}' -f $baseRetailMarket, $futureRetailMarket, $basePairsMarket, $futurePairsMarket, ($todayPairs*1000), ($todayPairs/$basePairsMarket), ($ttm/$baseRetailMarket), ($ttm*$retailFactor/$baseRetailMarket))
Write-Output ('Historical FY21-FY26 CAGR {0:P2}, FY23-FY26 CAGR {1:P2}' -f (Get-AnnualGrowth $fy21 $fy26 5), (Get-AnnualGrowth $fy23 $fy26 3))
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    $five = Get-Sum $path.Five
    $ten = Get-Sum $path.Ten
    $futurePairs = $ten*$footwearFraction/$futureNetRevenuePerUnit
    Write-Output ('{0} P={1:F2} P5={2:F2} P10={3:F2} CAGR5={4:P2} CAGR10={5:P2} CAGR_P5_P10={6:P2} pairs_mn={7:F1} pair_share={8:P2} net_share_proxy={9:P2} retail_share_proxy={10:P2}' -f $id,[decimal]$path.Probability,$five,$ten,(Get-AnnualGrowth $ttm $five 5),(Get-AnnualGrowth $ttm $ten 10),(Get-AnnualGrowth $five $ten 5),($futurePairs*1000),($futurePairs/$futurePairsMarket),($ten/$futureRetailMarket),($ten*$retailFactor/$futureRetailMarket))
}
