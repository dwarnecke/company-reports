# USD millions except ratios and GW. Historical OEM cycle data from GE 2004 and 2019
# Forms 10-K. Bloom rows from the 2019, 2020 and 2022 Forms 10-K.
$gePowerRevenue = [decimal]29.4, [decimal]22.1, [decimal]18.6
$geGasRevenue = [decimal]17.1, [decimal]13.3, [decimal]13.1
$gePowerBubbleRevenue = [decimal]23.6, [decimal]19.1, [decimal]17.3
$geHeavyDutyShipments = 323, 175, 122
$bloom2017to2019Revenue = 365.623, 632.648, 785.177
$bloom2017to2019Ebit = -155.072, -165.009, -232.804
$bloom2019to2021Revenue = 785.177, 794.247, 972.176
$bloom2019to2021Ebit = -232.804, -80.785, -114.502
$stationaryMW = [decimal]222.3, [decimal]220.6, [decimal]274.8, [decimal]325.1, [decimal]348.8
$acceptedKW = 119400, 132600
$acceptedBillingsUSD = 681034000, 543868000
$acceptedCost = 2881, 2368
$annualCFO = -372.531, 91.998, 113.949
$annualCapex = 83.739, 58.852, 56.759
$annualJVCash = [decimal]36.491
$ttmEbit = [decimal]567.405
$ttmSales = [decimal]3829.939
$fy25Ebit = [decimal]72.802
$fy25Interest = [decimal]53.888
# Legacy cash flow statements. Excludes separately identified financing
# receivables and long-term assets/liabilities from operating working capital.
$legacyWorkingCapital = [ordered]@{
    FY17 = 3242, -10636, -31278, -982, 7076, -7365, 7997, 48322
    FY18 = -55023, -36974, 14223, -8032, 18307, 1498, -5984, -21774
    FY19 = 51952, 18425, -21992, 8643, -11310, -6603, 6728, 37146
    FY20 = -61702, 0, -33004, 19910, -3124, -622, -241, 17753, -12972
    FY21 = 8608, -21874, -885, 17567, 1520, 13017, 1481, -2144, -22677
    FY22 = -162864, -21525, -124878, -24282, -17590, 86498, 5586, 43243, 35156
}
if (([decimal]1.25 * [decimal]1.25) -ne [decimal]1.5625) { throw 'Decimal multiplication check failed.' }
foreach ($year in $legacyWorkingCapital.Keys) {
    $investment = [decimal]0
    foreach ($amount in $legacyWorkingCapital[$year]) { $investment -= [decimal]$amount }
    Write-Output "$year working capital investment (USD thousands): $investment"
}
foreach ($series in @(
    ,$gePowerRevenue
    ,$geGasRevenue
    ,$gePowerBubbleRevenue
    ,$geHeavyDutyShipments
)) {
    Write-Output "$($series -join ' / ') | peak-to-trough percent $([decimal]::Round(100 * ([decimal]$series[-1] / [decimal]$series[0] - 1), 2))"
}
foreach ($case in @(
    @{ Years = '2017-19'; Revenue = $bloom2017to2019Revenue; Ebit = $bloom2017to2019Ebit }
    @{ Years = '2019-21'; Revenue = $bloom2019to2021Revenue; Ebit = $bloom2019to2021Ebit }
)) {
    $totalMargin = [decimal]0
    for ($i = 0; $i -lt 3; $i++) {
        $margin = 100 * [decimal]$case.Ebit[$i] / [decimal]$case.Revenue[$i]
        $totalMargin += $margin
        Write-Output "Bloom $($case.Years) year index $i margin % $([decimal]::Round($margin, 2))"
    }
    Write-Output "Bloom $($case.Years) simple average margin % $([decimal]::Round($totalMargin / 3, 2))"
}
$earlierPrice = [decimal]$acceptedBillingsUSD[0] / $acceptedKW[0]
$laterPrice = [decimal]$acceptedBillingsUSD[1] / $acceptedKW[1]
Write-Output "Product billings / accepted kW USD: $([decimal]::Round($earlierPrice)) / $([decimal]::Round($laterPrice)); percent change $([decimal]::Round(100 * ($laterPrice / $earlierPrice - 1), 2))"
Write-Output "Stationary MW 2017-18 decline percent: $([decimal]::Round(100 * ($stationaryMW[1] / $stationaryMW[0] - 1), 2))"
$cycleCash = -$annualJVCash
for ($i = 0; $i -lt 3; $i++) {
    $cycleCash += [decimal]$annualCFO[$i] - [decimal]$annualCapex[$i]
}
Write-Output "Bloom FY23-25 aggregate CFO less capex and JV cash investment (USD millions): $cycleCash"
Write-Output "Bloom FY25 EBIT / gross interest: $([decimal]::Round($fy25Ebit / $fy25Interest, 2)); TTM EBIT margin: $([decimal]::Round(100 * $ttmEbit / $ttmSales, 2))%"

