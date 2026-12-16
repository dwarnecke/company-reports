$gasPrice = @{ 2014 = 4.37d; 2016 = 2.52d; 2018 = 3.15d; 2019 = 2.56d; 2020 = 2.03d; 2021 = 3.89d; 2022 = 6.45d; 2024 = 2.19d; 2025 = 3.52d }
$marketedGasTcf = @{ 2014 = 27.497754d; 2016 = 28.400049d; 2018 = 33.008867d; 2019 = 36.446918d; 2020 = 36.520826d; 2021 = 37.337860d; 2022 = 39.329457d; 2024 = 41.347917d; 2025 = 43.434963d }
$gasSpend = @{ 2018 = 157.790d; 2019 = 150.307d; 2020 = 135.005d; 2022 = 270.228d; 2024 = 177.517d }
$ercotPrice = @{ 2019 = 47.06d; 2020 = 25.73d; 2021 = 167.88d; 2022 = 74.92d; 2024 = 31.91d }
$ercotLoadTWh = @{ 2019 = (382d / 0.994d); 2020 = 382d; 2021 = 400d; 2022 = 430d; 2024 = (55.745d / 1.061d * 8.784d) }
$legacyBkv = [ordered]@{ 2020 = @(143.289d, -9.907d); 2021 = @(505.682d, 20.323d); 2022 = @(1030.522d, 304.564d); 2023 = @(980.230d, 157.620d); 2024 = @(580.981d, -154.801d) }
$legacyCash = [ordered]@{
    2020 = @((-38.991d - 1.628d - 0.095d - 25.221d), (9.340d + 1.187d), (501.712d + 2.064d - 0.311d))
    2021 = @((-19.568d - 3.498d - 0.339d - 2.097d + 94.299d), (63.932d + 2.249d), (2.528d + 5.024d))
    2022 = @((-39.394d + 3.082d + 62.539d - 49.043d), 248.097d, 619.437d)
}

function Get-PercentageChange([decimal] $Start, [decimal] $End) { ($End / $Start - 1d) * 100d }

if ((Get-PercentageChange 20d 15d) -ne -25d) { throw 'Percentage check failed.' }

foreach ($pair in @(@(2014, 2016), @(2018, 2020), @(2019, 2020), @(2022, 2024))) {
    $start, $end = $pair
    $valueStart = $gasPrice[$start] * $marketedGasTcf[$start]
    $valueEnd = $gasPrice[$end] * $marketedGasTcf[$end]
    '{0}-{1} gas benchmark proxy ${2:F2}bn to ${3:F2}bn, {4:F1}%. Price {5:F1}%, volume {6:F1}%.' -f $start, $end, $valueStart, $valueEnd, (Get-PercentageChange $valueStart $valueEnd), (Get-PercentageChange $gasPrice[$start] $gasPrice[$end]), (Get-PercentageChange $marketedGasTcf[$start] $marketedGasTcf[$end])
    if ($gasSpend.ContainsKey($start) -and $gasSpend.ContainsKey($end)) {
        'Gas expenditures: {0:F1}%' -f (Get-PercentageChange $gasSpend[$start] $gasSpend[$end])
    }
}
foreach ($pair in @(@(2019, 2020), @(2021, 2024), @(2022, 2024))) {
    $start, $end = $pair
    $valueStart = $ercotPrice[$start] * $ercotLoadTWh[$start] / 1000d
    $valueEnd = $ercotPrice[$end] * $ercotLoadTWh[$end] / 1000d
    '{0}-{1} ERCOT benchmark proxy ${2:F2}bn to ${3:F2}bn, {4:F1}%. Price {5:F1}%, volume {6:F1}%.' -f $start, $end, $valueStart, $valueEnd, (Get-PercentageChange $valueStart $valueEnd), (Get-PercentageChange $ercotPrice[$start] $ercotPrice[$end]), (Get-PercentageChange $ercotLoadTWh[$start] $ercotLoadTWh[$end])
}
$margins = @{}
foreach ($line in $legacyBkv.GetEnumerator()) {
    $margins[$line.Key] = $line.Value[1] / $line.Value[0] * 100d
    '{0} BKV legacy operating margin {1:F2}%' -f $line.Key, $margins[$line.Key]
}
'2022-24 BKV legacy simple average: {0:F2}%' -f (($margins[2022] + $margins[2023] + $margins[2024]) / 3d)
'FY24 recast consolidated and power operating margins: {0:F2}% and {1:F2}%' -f (-64.238d / 1037.781d * 100d), (84.677d / 459.880d * 100d)
foreach ($line in $legacyCash.GetEnumerator()) {
    '{0} BKV legacy working capital investment {1:F2}m, capex {2:F2}m, net cash acquisitions {3:F2}m' -f $line.Key, (-$line.Value[0]), $line.Value[1], $line.Value[2]
}
