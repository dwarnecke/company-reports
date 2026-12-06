# Industry amounts in USD billions. Company amounts in USD millions.
$cycles = [ordered]@{
    '2018-2020' = @{
        ChipPeak = [decimal]468.8; ChipTrough = [decimal]412.1
        Revenue = 3121.058, 3360.694, 3685.281
        OperatingIncome = 360.225, 520.231, 620.141
        Equipment = 64.5, 59.8
    }
    '2022-2024' = @{
        ChipPeak = [decimal]574.1; ChipTrough = [decimal]526.8
        Revenue = 4615.714, 5318.014, 6127.436
        OperatingIncome = 1148.714, 1273.239, 1355.711
        Equipment = 107.6, 106.3
    }
}
$oldWorkingCapital = [ordered]@{
    FY18 = -95785, -65751, -12652, 49043, 105329
    FY19 = -8575, -17396, -49779, -19280, 125717
    FY20 = -236806, -55024, -11298, 113773, 148722
    FY21 = 201706, -48046, -102174, 125133, 160325
    FY22 = -251390, 1320, -89983, -34066, 414251
}
$ansysRevenue = [decimal]2.544809
$ansysDeal = [decimal]34.858480
$ansysOperatingCashFlow = [decimal]0.795740
$chinaRevenueYtd = [decimal]706.951
$chinaRevenueYtdPrior = [decimal]578.742
$chinaRevenueFY25 = [decimal]814.324
$combinedTTM = [decimal]9416.465

if (([decimal]3 / [decimal]4) -ne [decimal]0.75) { throw 'Decimal quotient test failed.' }
foreach ($name in $cycles.Keys) {
    $cycle = $cycles[$name]
    $margins = for ($i = 0; $i -lt $cycle.Revenue.Count; $i++) {
        [decimal]$cycle.OperatingIncome[$i] / [decimal]$cycle.Revenue[$i]
    }
    $sum = [decimal]0
    foreach ($margin in $margins) { $sum += $margin }
    '{0}: chip growth {1:P2}, equipment growth {2:P2}, margins {3:P2}, {4:P2}, {5:P2}, mean {6:P2}' -f
        $name, ($cycle.ChipTrough / $cycle.ChipPeak - 1),
        ([decimal]$cycle.Equipment[1] / [decimal]$cycle.Equipment[0] - 1),
        $margins[0], $margins[1], $margins[2], ($sum / $margins.Count)
}
foreach ($year in $oldWorkingCapital.Keys) {
    $investment = [decimal]0
    foreach ($item in $oldWorkingCapital[$year]) { $investment -= [decimal]$item }
    '{0} working-capital investment: {1:N3}m' -f $year, ($investment / 1000)
}
'Ansys price/standalone FY24 sales: {0:N2}x' -f ($ansysDeal / $ansysRevenue)
'Ansys standalone FY24 operating cash flow / price: {0:P2}' -f ($ansysOperatingCashFlow / $ansysDeal)
$chinaTTM = $chinaRevenueFY25 + $chinaRevenueYtd - $chinaRevenueYtdPrior
'TTM China revenue and share: {0:N3}m, {1:P1}' -f $chinaTTM, ($chinaTTM / $combinedTTM)
