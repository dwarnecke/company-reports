$ErrorActionPreference = 'Stop'

# Revenues in USD millions. Flight counts are equivalent external missions.
$smallLaunchPrice = [decimal]9
$smallLaunchCounts = @(32, 40)
$mediumLaunchCounts = @(7, 17)
$mediumLaunchPrices = @(65, 59)
$scaledShipCounts = @(25, 50)
$scaledShipPrices = @(28, 28)
$otherShipCounts = @(22, 40)
$otherShipPrices = @(25, 25)
$otherSystemsSales = @(600, 800)
$protectedConnectivity = @(1100, 1500)
$erodedConnectivity = @(900, 800)
$spacecraftMarket = [decimal]6500
$comparableSpacecraftMarket = [decimal]1500
$connectivityMarket = [decimal]225000000
$protectedIot = [decimal]4000000
$erodedIot = [decimal]2000000
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.45; Scale = $true; Connectivity = $protectedConnectivity },
    @{ ID = 'B'; Probability = [decimal]0.10; Scale = $true; Connectivity = $erodedConnectivity },
    @{ ID = 'C'; Probability = [decimal]0.25; Scale = $false; Connectivity = $protectedConnectivity },
    @{ ID = 'D'; Probability = [decimal]0.07; Scale = $false; Connectivity = $erodedConnectivity },
    @{ ID = 'E'; Probability = [decimal]0.07; Scale = $true; Connectivity = @(0, 0) },
    @{ ID = 'F'; Probability = [decimal]0.05; Scale = $false; Connectivity = @(0, 0) }
)
$defaultProbability = [decimal]0.01

$totalProbability = $defaultProbability
$result = foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $ships = $otherShipCounts
    $prices = $otherShipPrices
    if ($outcome.Scale) {
        $ships = $scaledShipCounts
        $prices = $scaledShipPrices
    }
    foreach ($index in 0..1) {
        $smallLaunch = [decimal]($smallLaunchCounts[$index]) * $smallLaunchPrice
        $medium = [decimal]0
        if ($outcome.Scale) {
            $medium = [decimal]($mediumLaunchCounts[$index]) * [decimal]($mediumLaunchPrices[$index])
        }
        $systems = [decimal]($ships[$index]) * [decimal]($prices[$index]) + [decimal]($otherSystemsSales[$index])
        $service = [decimal]($outcome.Connectivity[$index])
        [pscustomobject]@{ ID = $outcome.ID; Period = @(5, 10)[$index]; Probability = $outcome.Probability;
            SmallLaunch = $smallLaunch; Neutron = $medium; Systems = $systems; Service = $service;
            Total = $smallLaunch + $medium + $systems + $service; Spacecraft = $ships[$index] }
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
$result | Format-Table -AutoSize
'Broad spacecraft share, scaled and unscaled: {0:P2}, {1:P2}' -f ([decimal]($scaledShipCounts[1]) / $spacecraftMarket), ([decimal]($otherShipCounts[1]) / $spacecraftMarket)
'Comparable spacecraft share, scaled and unscaled: {0:P2}, {1:P2}' -f ([decimal]($scaledShipCounts[1]) / $comparableSpacecraftMarket), ([decimal]($otherShipCounts[1]) / $comparableSpacecraftMarket)
'Protected and eroded IoT shares: {0:P2}, {1:P2}' -f ($protectedIot / $connectivityMarket), ($erodedIot / $connectivityMarket)
