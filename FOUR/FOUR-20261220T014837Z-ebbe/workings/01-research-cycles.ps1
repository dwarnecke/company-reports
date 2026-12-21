$ErrorActionPreference = 'Stop'
# USD millions except payment volume in billions. Global Blue originals are EUR millions.
$usdPerEur = 1.0704
$shift4 = @(
    [pscustomobject]@{Year=2018;Revenue=560.6;EBIT=-13.1;NetIncome=-55.4;NetRevenue=252.7;Volume=16.145},
    [pscustomobject]@{Year=2019;Revenue=731.4;EBIT=-4.4;NetIncome=-56.6;NetRevenue=305.5;Volume=22.125},
    [pscustomobject]@{Year=2020;Revenue=766.9;EBIT=-57.6;NetIncome=-111.4;NetRevenue=323.0;Volume=24.284},
    [pscustomobject]@{Year=2021;Revenue=1367.5;EBIT=-49.2;NetIncome=-74.0;NetRevenue=529.0;Volume=46.663},
    [pscustomobject]@{Year=2022;Revenue=1993.6;EBIT=94.7;NetIncome=86.7;NetRevenue=727.5;Volume=71.588}
)
$globalBlue = @(
    [pscustomobject]@{Year=2019;Revenue=412.956;EBIT=58.523},
    [pscustomobject]@{Year=2020;Revenue=420.400;EBIT=41.199},
    [pscustomobject]@{Year=2021;Revenue=44.696;EBIT=-441.398},
    [pscustomobject]@{Year=2022;Revenue=125.948;EBIT=-83.877},
    [pscustomobject]@{Year=2023;Revenue=311.490;EBIT=14.140},
    [pscustomobject]@{Year=2024;Revenue=422.303;EBIT=97.878},
    [pscustomobject]@{Year=2025;Revenue=507.879;EBIT=134.665}
)
$q2Gross = @(180.5,141.8)
$q2Net = @(75.3,67.4)
$q2Volume = @(5.5,4.2)
$diningMonth = @(65192,29776,65084)
$hotelPeakTrough08 = @(140.6,127.2)
$tourismReceipts = @(1499,564)
$tourismArrivals = @(1469,410)
$globalBlueCapex = @(33.4,37.7,21.2)

$shift4 | ForEach-Object { $_ | Add-Member -NotePropertyName EBITMargin -NotePropertyValue ($_.EBIT / $_.Revenue) -PassThru } | Format-Table -AutoSize
$globalBlue | ForEach-Object {
    [pscustomobject]@{Year=$_.Year;RevenueEUR=$_.Revenue;EBITEUR=$_.EBIT;RevenueUSD=$_.Revenue*$usdPerEur;EBITUSD=$_.EBIT*$usdPerEur;EBITMargin=$_.EBIT/$_.Revenue}
} | Format-Table -AutoSize
$shiftCycle = @($shift4 | Where-Object Year -ge 2019)
$gbCycle = @($globalBlue | Where-Object { $_.Year -ge 2020 -and $_.Year -le 2024 })
[pscustomobject]@{
    Shift4CycleRevenueWeightedEBITMargin = ($shiftCycle | Measure-Object EBIT -Sum).Sum / ($shiftCycle | Measure-Object Revenue -Sum).Sum
    BlueCycleRevenueWeightedEBITMargin = ($gbCycle | Measure-Object EBIT -Sum).Sum / ($gbCycle | Measure-Object Revenue -Sum).Sum
    Shift4Q2GrossChange = $q2Gross[1]/$q2Gross[0]-1
    Shift4Q2NetChange = $q2Net[1]/$q2Net[0]-1
    Shift4Q2VolumeChange = $q2Volume[1]/$q2Volume[0]-1
    PeakMonthlyDiningChange = $diningMonth[1]/$diningMonth[0]-1
    Hotel2009TotalRevenueChange = $hotelPeakTrough08[1]/$hotelPeakTrough08[0]-1
    PandemicTourismReceiptsChange = $tourismReceipts[1]/$tourismReceipts[0]-1
    PandemicTourismArrivalsChange = $tourismArrivals[1]/$tourismArrivals[0]-1
    BluePeakToTroughRevenueChange = $globalBlue[2].Revenue/$globalBlue[1].Revenue-1
    BlueCapexInUSD = ($globalBlueCapex | ForEach-Object { '{0:N1}' -f ($_ * $usdPerEur) }) -join ', '
} | Format-List
