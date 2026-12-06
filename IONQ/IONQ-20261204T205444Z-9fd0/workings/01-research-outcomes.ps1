$ErrorActionPreference = 'Stop'

# Middle-case judgments, in USD millions. See the research outcomes table for evidence.
# Compute cohorts describe accepted dedicated systems plus support, usage and milestones.
$paths = @(
    @{ Id = 'A'; Probability = [decimal]0.20; Systems5 = 35; Price5 = 25; OtherCompute5 = 475; Adjacent5 = 450; Foundry5 = 700; Systems10 = 115; Price10 = 25; OtherCompute10 = 3375; Adjacent10 = 1000; Foundry10 = 1250; IonQUnits = 350; MarketUnits = 3000 },
    @{ Id = 'B'; Probability = [decimal]0.30; Systems5 = 10; Price5 = 20; OtherCompute5 = 150; Adjacent5 = 450; Foundry5 = 700; Systems10 = 30; Price10 = 20; OtherCompute10 = 1000; Adjacent10 = 550; Foundry10 = 850; IonQUnits = 100; MarketUnits = 3000 },
    @{ Id = 'C'; Probability = [decimal]0.35; Platform5 = 350; Foundry5 = 550; Platform10 = 400; Foundry10 = 800; IonQUnits = 400000; MarketUnits = 12000000 },
    @{ Id = 'E'; Probability = [decimal]0.10; Platform5 = 500; Foundry5 = 0; Platform10 = 650; Foundry10 = 0; IonQUnits = 400; MarketUnits = 12000 },
    @{ Id = 'D'; Probability = [decimal]0.05 }
)
$foundryRatedAnnualWafers = [decimal]100000000
$foundryUtilization = [decimal]0.80
$addressableRegionShare = [decimal]0.15
$foundryPricePerWafer = [decimal]1200
$foundryDevelopment10 = [decimal]280
$foundryTools10 = [decimal]40
$legacySemisPeak = [decimal]468.8
$legacySemisTrough = [decimal]412.1
$recentSemisPeak = [decimal]574.1
$recentSemisTrough = [decimal]526.8
$silicon2018Revenue = [decimal]11.38
$silicon2019Revenue = [decimal]11.15
$silicon2018Area = [decimal]12732
$silicon2019Area = [decimal]11810
$silicon2022Revenue = [decimal]13.8
$silicon2023Revenue = [decimal]12.3
$silicon2022Area = [decimal]14713
$silicon2023Area = [decimal]12602
$skyOperating22 = [decimal]-29.767
$skyRevenue22 = [decimal]212.941
$skyOperating23 = [decimal]-14.788
$skyRevenue23 = [decimal]286.682
$skyOperating24 = [decimal]6.560
$skyRevenue24 = [decimal]342.269

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal check failed.' }
$probabilityTotal = [decimal]0
foreach ($path in $paths) {
    $probabilityTotal += $path.Probability
    if ($path.Id -eq 'D') {
        'D: restructuring, going-concern revenue endpoints do not apply.'
        continue
    }
    $period5 = [decimal]$path.Foundry5 + [decimal]$path.Platform5 + [decimal]$path.Systems5 * [decimal]$path.Price5 + [decimal]$path.OtherCompute5 + [decimal]$path.Adjacent5
    $period10 = [decimal]$path.Foundry10 + [decimal]$path.Platform10 + [decimal]$path.Systems10 * [decimal]$path.Price10 + [decimal]$path.OtherCompute10 + [decimal]$path.Adjacent10
    '{0}: P5 ${1:F0}m; P10 ${2:F0}m; period-10 unit share {3:P2}; probability {4:F2}' -f $path.Id, $period5, $period10, ([decimal]$path.IonQUnits / [decimal]$path.MarketUnits), $path.Probability
}
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal." }
'Total probability = {0:F2}' -f $probabilityTotal
'C period-10 foundry unit market = {0:F0}' -f ($foundryRatedAnnualWafers * $foundryUtilization * $addressableRegionShare)
'C period-10 foundry revenue check = ${0:F0}m' -f (([decimal]$paths[2].IonQUnits * $foundryPricePerWafer / 1000000) + $foundryDevelopment10 + $foundryTools10)
'2018-19 world chip sales change = {0:P2}' -f ($legacySemisTrough / $legacySemisPeak - 1)
'2022-23 world chip sales change = {0:P2}' -f ($recentSemisTrough / $recentSemisPeak - 1)
'2018-19 implied raw silicon price and mix change = {0:P2}' -f (($silicon2019Revenue / $silicon2018Revenue) / ($silicon2019Area / $silicon2018Area) - 1)
'2022-23 implied raw silicon price and mix change = {0:P2}' -f (($silicon2023Revenue / $silicon2022Revenue) / ($silicon2023Area / $silicon2022Area) - 1)
'SkyWater FY22/23/24 operating margins = {0:P2}, {1:P2}, {2:P2}' -f ($skyOperating22 / $skyRevenue22), ($skyOperating23 / $skyRevenue23), ($skyOperating24 / $skyRevenue24)
'SkyWater 2022-24 revenue-weighted operating margin = {0:P2}' -f (($skyOperating22 + $skyOperating23 + $skyOperating24) / ($skyRevenue22 + $skyRevenue23 + $skyRevenue24))
