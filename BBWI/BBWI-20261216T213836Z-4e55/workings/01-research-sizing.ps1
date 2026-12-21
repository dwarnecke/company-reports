$ErrorActionPreference = 'Stop'

# USD billions. The U.S. spending proxy sums category estimates with an
# allowance for omitted categories, net of overlap.
$startingRevenue = [decimal]7.193
$usSalesFY25 = [decimal]6.584
$globalSalesFY25 = [decimal]7.291
$usPerfume = [decimal]8.1
$usBathShower = [decimal]9.7
$usHomeFragrance = [decimal]3.6
$netAdditionalCategories = [decimal]4.6
$marketGrowth = [decimal]0.035
$cycleDepth = [decimal]1 - [decimal]22562 / [decimal]25700
$fiscal2019Revenue = [decimal]5.405
$fiscal2022Revenue = [decimal]7.560
$fiscal2025Revenue = [decimal]7.291
$abercrombieFY22 = [decimal]3.697751
$abercrombieFY25 = [decimal]5.266292
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.50; P2 = [decimal]7.2; P5 = [decimal]7.7; P10 = [decimal]8.8; UsMix = [decimal]0.90 }
    @{ Id = 'B'; Probability = [decimal]0.15; P2 = [decimal]7.7; P5 = [decimal]8.6; P10 = [decimal]11.4; UsMix = [decimal]0.85 }
    @{ Id = 'C'; Probability = [decimal]0.30; P2 = [decimal]6.7; P5 = [decimal]6.0; P10 = [decimal]5.8; UsMix = [decimal]0.94 }
)
$distressProbability = [decimal]0.05

function Get-CompoundGrowth([decimal]$factor, [int]$periods) {
    $result = [decimal]1
    for ($period = 0; $period -lt $periods; $period++) { $result *= $factor }
    return $result
}

function Get-AnnualGrowth([decimal]$startingValue, [decimal]$endValue, [int]$years) {
    $ratio = $endValue / $startingValue
    $lower = [decimal]0
    $upper = [decimal]2
    for ($iteration = 0; $iteration -lt 64; $iteration++) {
        $candidate = ($lower + $upper) / 2
        if ((Get-CompoundGrowth $candidate $years) -lt $ratio) {
            $lower = $candidate
        } else {
            $upper = $candidate
        }
    }
    return ($lower + $upper) / 2 - 1
}

if ((Get-CompoundGrowth ([decimal]1.1) 2) -ne [decimal]1.21 -or
    [decimal]::Round((Get-AnnualGrowth 100 121 2), 10) -ne [decimal]0.10) {
    throw 'Growth check failed.'
}

$probabilitySum = $distressProbability
$currentMarket = $usPerfume + $usBathShower + $usHomeFragrance + $netAdditionalCategories
$marketP10 = $currentMarket * (Get-CompoundGrowth (1 + $marketGrowth) 10)
$currentUsSales = $startingRevenue * $usSalesFY25 / $globalSalesFY25
'Market: USD {0:F2}bn now, {1:F2}bn P10; BBWI estimated U.S. sales {2:F2}bn and share {3:P1}' -f $currentMarket, $marketP10, $currentUsSales, ($currentUsSales / $currentMarket)
'Historical CAGR FY2019-FY2025 {0:P2}; FY2022-FY2025 {1:P2}' -f (Get-AnnualGrowth $fiscal2019Revenue $fiscal2025Revenue 6), (Get-AnnualGrowth $fiscal2022Revenue $fiscal2025Revenue 3)
'Abercrombie FY2022-FY2025 CAGR {0:P2}' -f (Get-AnnualGrowth $abercrombieFY22 $abercrombieFY25 3)
'Cycle depth {0:P2}' -f $cycleDepth
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $trough = $outcome.P2 * (1 - $cycleDepth)
    '{0} prob {1:P0}: P2 {2:F2}; P3 {3:F2}; P5 {4:F2}, CAGR {5:P2}; P10 {6:F2}, CAGR {7:P2}; P5 to P10 CAGR {8:P2}; P10 market share {9:P1}' -f
        $outcome.Id, $outcome.Probability, $outcome.P2, $trough, $outcome.P5,
        (Get-AnnualGrowth $startingRevenue $outcome.P5 5), $outcome.P10,
        (Get-AnnualGrowth $startingRevenue $outcome.P10 10), (Get-AnnualGrowth $outcome.P5 $outcome.P10 5),
        ($outcome.P10 * $outcome.UsMix / $marketP10)
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
'Probabilities sum to {0:F2}' -f $probabilitySum
