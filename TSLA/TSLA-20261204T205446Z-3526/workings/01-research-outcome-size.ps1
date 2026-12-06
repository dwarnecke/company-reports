$ErrorActionPreference = 'Stop'
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }

# Vehicle volumes are millions, selling prices are USD thousands, energy is GWh,
# and storage realizations are USD billions per GWh. All revenue is USD billions.
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.30; Units = 2.65, 3.8; VehiclePrice = 36, 34
       GWh = 100, 180; EnergyPrice = 0.18, 0.15; Other = 19, 28 }
    @{ ID = 'B'; Probability = [decimal]0.20; Units = 1.75, 1.8; VehiclePrice = 33, 30
       GWh = 75, 115; EnergyPrice = 0.16, 0.125; Other = 14, 17 }
    @{ ID = 'C'; Probability = [decimal]0.15; Units = 2.6, 3.0; VehiclePrice = 35, 31
       GWh = 100, 180; EnergyPrice = 0.18, 0.15; Other = 19, 25
       PaidMilesBillions = 6, 90; FarePerMile = 1.25, 1.10 }
    @{ ID = 'D'; Probability = [decimal]0.10; Units = 2.0, 2.1; VehiclePrice = 35, 32
       GWh = 195, 520; EnergyPrice = 0.17, 0.145; Other = 17, 20 }
    @{ ID = 'E'; Probability = [decimal]0.04; Units = 2.4, 2.7; VehiclePrice = 35, 32
       GWh = 100, 180; EnergyPrice = 0.18, 0.15; Other = 19, 22
       NewBotsMillions = 0.25, 3; HardwarePriceThousands = 25, 22
       InstalledBotsMillions = 0.45, 7; ServicePriceThousands = 5, 6 }
    @{ ID = 'F'; Probability = [decimal]0.20; Units = 2.65, 3.8; VehiclePrice = 36, 34
       GWh = 100, 180; EnergyPrice = 0.18, 0.15; Other = 19, 28
       BroadbandLinesMillions = 55, 175; MonthlyBroadbandArpu = 55, 55; OtherConnectivity = 9, 24.5
       Space = 9, 15; Computing = 42, 105; Eliminations = 2, 5 }
    @{ ID = 'G'; Probability = [decimal]0.01 }
)
[decimal]$vehicleMarketMillions = 105
[decimal]$personalMilesBillions = 3200
[decimal]$flexibilityMarketGW = 500
[decimal]$storageDurationHours = 4
[decimal]$automationTaskHoursBillions = 60
[decimal]$hoursPerRobot = 1200
[decimal]$broadbandMarketMillions = 2250

[decimal]$probability = 0
$sizes = foreach ($case in $cases) {
    $probability += $case.Probability
    if ($case.ID -eq 'G') { continue }
    for ($i = 0; $i -lt 2; $i++) {
        $vehicles = [decimal]$case.Units[$i] * [decimal]$case.VehiclePrice[$i]
        $energy = [decimal]$case.GWh[$i] * [decimal]$case.EnergyPrice[$i]
        $other = [decimal]$case.Other[$i]
        [decimal]$newBusiness = 0
        switch ($case.ID) {
            'C' { $newBusiness = [decimal]$case.PaidMilesBillions[$i] * [decimal]$case.FarePerMile[$i] }
            'E' { $newBusiness = [decimal]$case.NewBotsMillions[$i] * [decimal]$case.HardwarePriceThousands[$i] +
                    [decimal]$case.InstalledBotsMillions[$i] * [decimal]$case.ServicePriceThousands[$i] }
            'F' { $newBusiness = [decimal]$case.BroadbandLinesMillions[$i] *
                    [decimal]$case.MonthlyBroadbandArpu[$i] * 12 / 1000 + [decimal]$case.OtherConnectivity[$i] +
                    [decimal]$case.Space[$i] + [decimal]$case.Computing[$i] - [decimal]$case.Eliminations[$i] }
        }
        [pscustomobject]@{ ID = $case.ID; Period = ($i + 1) * 5; Vehicles = $vehicles; Energy = $energy
            Other = $other; NewBusinessNet = $newBusiness; Total = $vehicles + $energy + $other + $newBusiness }
    }
}
if ($probability -ne [decimal]1) { throw "Probabilities sum to $probability." }
$sizes | Format-Table -AutoSize
Write-Output "Probability total: $probability"
$marketShare = foreach ($case in $cases) {
    if ($case.ID -eq 'G') { continue }
    [decimal]$share = switch ($case.ID) {
        'C' { [decimal]$case.PaidMilesBillions[1] / $personalMilesBillions }
        'D' { [decimal]$case.GWh[1] / $storageDurationHours / $flexibilityMarketGW }
        'E' { [decimal]$case.InstalledBotsMillions[1] * $hoursPerRobot / 1000 / $automationTaskHoursBillions }
        'F' { [decimal]$case.BroadbandLinesMillions[1] / $broadbandMarketMillions }
        default { [decimal]$case.Units[1] / $vehicleMarketMillions }
    }
    [pscustomobject]@{ ID = $case.ID; MainMarketSharePercent = [decimal]::Round($share * 100, 2) }
}
$marketShare | Format-Table -AutoSize
