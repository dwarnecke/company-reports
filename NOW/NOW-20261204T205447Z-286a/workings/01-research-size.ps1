$ErrorActionPreference = 'Stop'

# Counts are full buyer organizations or normalized buyer equivalents.
# Revenue per buyer is USD millions, including allocated ancillary revenue.
# 2022 U.S. Census SUSB size bins. Estimate 250-299 as half the 200-299 bin.
$us300OrMore = @(8904, 5451, 6974, 3426, 3412, 1777, 1091, 2099, 2262)
$us200To299 = [decimal]18798
$euLargeEnterprises = [decimal]55000
$otherCurrentBuyers = [decimal]100000
$growthAndMix = [decimal]50000
$ttmRevenueBn = [decimal]15.431
$paths = @(
    @{ID='A'; Probability=[decimal]0.50; P5Buyers=12500; P5RevenuePer=[decimal]2.4;  P10Buyers=16000; P10RevenuePer=[decimal]2.8},
    @{ID='B'; Probability=[decimal]0.25; P5Buyers=14000; P5RevenuePer=[decimal]2.7;  P10Buyers=21000; P10RevenuePer=[decimal]3.3},
    @{ID='C'; Probability=[decimal]0.20; P5Buyers=10000; P5RevenuePer=[decimal]2.2;  P10Buyers=10000; P10RevenuePer=[decimal]2.1},
    @{ID='D'; Probability=[decimal]0.04; P5Buyers=12000; P5RevenuePer=[decimal]2.25; P10Buyers=15000; P10RevenuePer=[decimal]2.8}
)
$defaultProbability = [decimal]0.01
if (([decimal]1000 * [decimal]2.5 / 1000) -ne [decimal]2.5) { throw 'Decimal check failed' }
$usMarket = $us200To299 / 2
foreach ($bin in $us300OrMore) {
    $usMarket += [decimal]$bin
}
$unroundedMarket = $usMarket + $euLargeEnterprises + $otherCurrentBuyers + $growthAndMix
$marketBuyers = [decimal]::Round($unroundedMarket / 10000, 0) * 10000
'Period-10 buyer market: {0}; unrounded proxy: {1}; U.S. 250+ baseline: {2}' -f $marketBuyers,$unroundedMarket,$usMarket
$probabilityTotal = $defaultProbability
foreach ($path in $paths) {
    $probabilityTotal += $path.Probability
    $revenue5 = $path.P5Buyers * $path.P5RevenuePer / 1000
    $revenue10 = $path.P10Buyers * $path.P10RevenuePer / 1000
    '{0} | {1:N2} | {2:N1} | {3:N1} | {4:P1} | {5:N2}x | {6:N2}x' -f $path.ID,$path.Probability,$revenue5,$revenue10,($path.P10Buyers / $marketBuyers),($revenue5 / $ttmRevenueBn),($revenue10 / $revenue5)
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probability sum is not one' }
'E | {0:N2} | Distress and restructuring' -f $defaultProbability
'Probability sum: {0:N2}' -f $probabilityTotal
