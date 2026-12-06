$ErrorActionPreference = 'Stop'
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }

# Revenue, profit and cash flow in USD millions unless the series name states otherwise.
$cyclePairs = [ordered]@{
    GFC_USDealerRevenue = 67900, 48564
    GFC_USAnnualizedVehicles = 17.169, 9.223
    GFC_USNewVehicleCPI = 136.201, 133.415
    GFC_USDealerInventory = 150293, 115608
    GFC_FordCapexFrom2007 = 5666, 4043
    GFC_FordCapexFrom2008 = 6416, 4043
    Covid_USDealerRevenueMatchedMonth = 103837, 68666
    Covid_USAnnualizedVehicles = 17.130, 8.919
    Covid_WorldAnnualVehicles = 92065258, 79668636
    Covid_USNewVehicleCPI = 148.230, 146.838
    Covid_USDealerInventoryThroughMay = 229037, 189270
    Covid_FordCapex = 7600, 5700
}
$cyclicHistorical = @(
    @{ Year = 2007; Revenue = 0.073; EBIT = -79.933; Net = -78.157; DAI = 2.895; SBC = 0.198; RnD = 62.753
       PPE = 9.802; SolarPPE = 0; LeaseVehicleInvestment = 0; Acquisitions = 0; Intangibles = 0
       WorkingCapitalCash = -0.059, -2.108, -1.884, 8.095, 0 }
    @{ Year = 2008; Revenue = 14.742; EBIT = -78.504; Net = -82.782; DAI = 4.157; SBC = 0.437; RnD = 53.714
       PPE = 10.630; SolarPPE = 0; LeaseVehicleInvestment = 0; Acquisitions = 0; Intangibles = 0
       WorkingCapitalCash = -3.261, -18.839, 0.750, 11.448, 4.073 }
    @{ Year = 2009; Revenue = 111.943; EBIT = -51.897; Net = -55.740; DAI = 6.940; SBC = 1.434; RnD = 19.282
       PPE = 11.884; SolarPPE = 0; LeaseVehicleInvestment = 0; Acquisitions = 0; Intangibles = 0
       WorkingCapitalCash = -0.168, -7.925, -2.042, 4.289, -1.456 }
    @{ Year = 2017; Revenue = 11758.751; EBIT = -1632.086; Net = -2240.578; DAI = 1636.003
       SBC = 466.760; RnD = 1378.073; PPE = 3414.814; SolarPPE = 666.540; LeaseVehicleInvestment = 1522.573
       Acquisitions = 114.523; Intangibles = 0
       WorkingCapitalCash = -24.635, -178.850, -72.084, 388.206, 468.902 }
    @{ Year = 2018; Revenue = 21461; EBIT = -388; Net = -1063; DAI = 1901; SBC = 749; RnD = 1460
       PPE = 2101; SolarPPE = 218; LeaseVehicleInvestment = 215; Acquisitions = 18; Intangibles = 0
       WorkingCapitalCash = -497, -1023, -82, 1797, 406 }
    @{ Year = 2019; Revenue = 24578; EBIT = -69; Net = -775; DAI = 2154; SBC = 898; RnD = 1343
       PPE = 1327; SolarPPE = 105; LeaseVehicleInvestment = 764; Acquisitions = 45; Intangibles = 5
       WorkingCapitalCash = -367, -429, -288, 646, 801 }
    @{ Year = 2020; Revenue = 31536; EBIT = 1994; Net = 862; DAI = 2322; SBC = 1734; RnD = 1491
       PPE = 3157; SolarPPE = 75; LeaseVehicleInvestment = 1072; Acquisitions = 13; Intangibles = 10
       WorkingCapitalCash = -652, -422, -251, 2102, 321 }
    @{ Year = 2021; Revenue = 53823; EBIT = 6523; Net = 5644; DAI = 2911; SBC = 2121; RnD = 2593
       PPE = 6482; SolarPPE = 32; LeaseVehicleInvestment = 2114; Acquisitions = 0; Intangibles = 0
       WorkingCapitalCash = -130, -1709, -271, 4578, 793 }
    @{ Year = 2022; Revenue = 81462; EBIT = 13656; Net = 12587; DAI = 3747; SBC = 1560; RnD = 3075
       PPE = 7158; SolarPPE = 5; LeaseVehicleInvestment = 1570; Acquisitions = 0; Intangibles = 9
       WorkingCapitalCash = -1124, -6465, -1417, 6029, 1131 }
)
# FY 2023–2025 delivery and deployment metrics come from Tesla's year-end releases.
$unitInputs = @(
    @{ Year = 2023; DeliveriesMillions = 1.808581; AutomotiveSales = 78509; AutomotiveCost = 65121
       StorageGWh = 14.7; EnergyRevenue = 6035; EnergyCost = 4894 }
    @{ Year = 2024; DeliveriesMillions = 1.789226; AutomotiveSales = 72480; AutomotiveCost = 61870
       StorageGWh = 31.4; EnergyRevenue = 10086; EnergyCost = 7446 }
    @{ Year = 2025; DeliveriesMillions = 1.636129; AutomotiveSales = 65821; AutomotiveCost = 56267
       StorageGWh = 46.7; EnergyRevenue = 12771; EnergyCost = 8969 }
)

$changes = foreach ($entry in $cyclePairs.GetEnumerator()) {
    [pscustomobject]@{ Series = $entry.Key; Peak = $entry.Value[0]; Trough = $entry.Value[1]
        PercentChange = [decimal]::Round(([decimal]$entry.Value[1] / [decimal]$entry.Value[0] - 1) * 100, 2) }
}
$changes | Format-Table -AutoSize
$marginByYear = @{}
$annual = foreach ($year in $cyclicHistorical) {
    [decimal]$investment = 0
    foreach ($cashFlow in $year.WorkingCapitalCash) { $investment -= [decimal]$cashFlow }
    $marginByYear[$year.Year] = [decimal]$year.EBIT / [decimal]$year.Revenue * 100
    [pscustomobject]@{ Year = $year.Year; Revenue = $year.Revenue; EBIT = $year.EBIT; Net = $year.Net
        DAI = $year.DAI; CashCapex = [decimal]$year.PPE + [decimal]$year.SolarPPE; WCInvestment = $investment
        LeaseInvestment = $year.LeaseVehicleInvestment; SBC = $year.SBC; RnD = $year.RnD
        Acquisitions = $year.Acquisitions; Intangibles = $year.Intangibles
        OperatingMargin = [decimal]::Round($marginByYear[$year.Year], 2) }
}
$annual | Format-Table -AutoSize | Out-String -Width 230
[pscustomobject]@{
    AverageTeslaOperatingMargin2019And2020 = [decimal]::Round(($marginByYear[2019] + $marginByYear[2020]) / 2, 2)
    Tesla2009OperatingMargin = [decimal]::Round([decimal](-51897) / 111943 * 100, 2)
} | Format-List
$unitEconomics = foreach ($year in $unitInputs) {
    [pscustomobject]@{ Year = $year.Year
        VehicleSalesPerDeliveryThousands = [decimal]::Round([decimal]$year.AutomotiveSales /
            [decimal]$year.DeliveriesMillions / 1000, 2)
        VehicleCostPerDeliveryThousands = [decimal]::Round([decimal]$year.AutomotiveCost /
            [decimal]$year.DeliveriesMillions / 1000, 2)
        EnergyRevenuePerKWh = [decimal]::Round([decimal]$year.EnergyRevenue / [decimal]$year.StorageGWh, 2)
        EnergyCostPerKWh = [decimal]::Round([decimal]$year.EnergyCost / [decimal]$year.StorageGWh, 2) }
}
$unitEconomics | Format-Table -AutoSize
