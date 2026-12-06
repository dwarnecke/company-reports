$ErrorActionPreference = 'Stop'

# Period-end figures are judgmental US dollar billions by channel.
$cases = @(
    [pscustomobject]@{ ID='A'; Probability=0.45d; Wholesale5=3.1d; Retail5=3.1d; Wholesale10=3.4d; Retail10=3.6d; USMix=0.89d }
    [pscustomobject]@{ ID='B'; Probability=0.20d; Wholesale5=3.3d; Retail5=4.0d; Wholesale10=3.8d; Retail10=5.4d; USMix=0.86d }
    [pscustomobject]@{ ID='C'; Probability=0.15d; Wholesale5=2.5d; Retail5=2.7d; Wholesale10=2.7d; Retail10=2.9d; USMix=0.90d }
    [pscustomobject]@{ ID='D'; Probability=0.15d; Wholesale5=2.5d; Retail5=3.1d; Wholesale10=2.9d; Retail10=3.6d; USMix=0.89d }
)
$distressProbability = 0.05d
$population2026 = 349d
$populationGrowth = 0.003d
$years = 10
$piecesPerPerson = 17d
$wholesalePrice10 = 5.25d
$retailChannelPrice10 = 3.65d
$wholesaleCycleDrop = 0.32d
$retailCycleDrop = 0.14d

if ((1.1d * 1.1d) -ne 1.21d) { throw 'Decimal check failed.' }
$population2036 = $population2026
for ($year=0; $year -lt $years; $year++) {
    $population2036 *= 1d + $populationGrowth
}
$marketBillions = $population2036 * $piecesPerPerson / 1000d
'2036 US population (millions) and basics market (billions of units): {0:N2}, {1:N2}' -f $population2036,$marketBillions
$totalProbability = $distressProbability
foreach ($case in $cases) {
    $totalProbability += $case.Probability
    $sales5 = $case.Wholesale5 + $case.Retail5
    $sales10 = $case.Wholesale10 + $case.Retail10
    $domesticUnits = $case.USMix * ($case.Wholesale10/$wholesalePrice10 + $case.Retail10/$retailChannelPrice10)
    $cycleImpact = ($case.Wholesale5*$wholesaleCycleDrop + $case.Retail5*$retailCycleDrop)/$sales5
    '{0}  P5 {1:N1}  P10 {2:N1}  US units {3:N2}  US unit share {4:P1}  Cycle impact using P5 mix {5:P1}' -f $case.ID,$sales5,$sales10,$domesticUnits,($domesticUnits/$marketBillions),$cycleImpact
}
if ($totalProbability -ne 1d) { throw "Invalid probability total $totalProbability" }
'Probability total = {0:N2}' -f $totalProbability
