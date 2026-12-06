$ErrorActionPreference = 'Stop'

# U.S. Census AIES and BEA/FRED series.
$restaurantSales = [decimal]740126681, [decimal]614684449, [decimal]783904709
$realFoodOutput = [decimal]386536, [decimal]353317, [decimal]457937, [decimal]346250
# Shift4 FY2021 Form 10-K/A, 2019–2021.
$shift4Gross = [decimal]731.4, [decimal]766.9, [decimal]1367.5
$shift4Ebit = [decimal](-4.4), [decimal](-57.6), [decimal](-49.2)
$oldTangibleCapex = [decimal]8.2, [decimal]19.3, [decimal]54.1
$oldSoftware = [decimal]8.4, [decimal]9.7, [decimal]21.0
$oldWorkingCashDrivers = @(
    @(-18.6, -2.4, -2.7, -1.7, 12.3, 6.0),
    @(-19.3, -0.6, -1.2, 1.2, -2.0, -5.3),
    @(-120.7, -0.3, -0.4, 1.8, 56.5, 5.1)
)
# Global Blue Forms 20-F, FY2020–24. Use EUR values to derive ratios only.
$globalBlueGross = [decimal]420.4, [decimal]44.7, [decimal]125.948, [decimal]311.490, [decimal]422.303
$globalBlueEbit = [decimal]41.2, [decimal](-430.5), [decimal](-86.629), [decimal]14.140, [decimal]97.878

if (([decimal]75 / [decimal]100 - 1) -ne [decimal](-0.25)) {
    throw 'Percent change calculation check failed.'
}
'Census restaurant sales contraction {0:P1}' -f ($restaurantSales[1] / $restaurantSales[0] - 1)
'BEA food services real output contraction: 2007-09 {0:P1}; 2019-20 {1:P1}' -f ($realFoodOutput[1] / $realFoodOutput[0] - 1), ($realFoodOutput[3] / $realFoodOutput[2] - 1)
$grossSum = [decimal]0
$ebitSum = [decimal]0
for ($index = 0; $index -lt $shift4Gross.Length; $index++) {
    $grossSum += $shift4Gross[$index]
    $ebitSum += $shift4Ebit[$index]
    $capitalUse = [decimal]0
    foreach ($item in $oldWorkingCashDrivers[$index]) { $capitalUse -= [decimal]$item }
    'Shift4 {0}: EBIT margin {1:P1}; working-capital use {2}; total capex {3}' -f (2019 + $index), ($shift4Ebit[$index] / $shift4Gross[$index]), $capitalUse, ($oldTangibleCapex[$index] + $oldSoftware[$index])
}
'Shift4 revenue-weighted 2019-21 EBIT margin {0:P1}' -f ($ebitSum / $grossSum)
$grossSum = [decimal]0
$ebitSum = [decimal]0
for ($index = 0; $index -lt $globalBlueGross.Length; $index++) {
    $grossSum += $globalBlueGross[$index]
    $ebitSum += $globalBlueEbit[$index]
    'Global Blue FY{0} EBIT margin {1:P1}' -f (2020 + $index), ($globalBlueEbit[$index] / $globalBlueGross[$index])
}
'Global Blue revenue contraction {0:P1}; revenue-weighted FY2020-24 EBIT margin {1:P1}' -f ($globalBlueGross[1] / $globalBlueGross[0] - 1), ($ebitSum / $grossSum)
