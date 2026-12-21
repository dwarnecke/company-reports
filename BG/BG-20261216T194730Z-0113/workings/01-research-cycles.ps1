$ErrorActionPreference = 'Stop'
# USDA WASDE. Oil million pounds, meal thousand short tons, soy crush million bushels.
$crushData = [ordered]@{
    '2013/14' = @(20130, 38.2, 40685, 489.94, 1734, 13.00)
    '2014/15' = @(21399, 31.60, 45062, 368.49, 1873, 10.10)
    '2015/16' = @(21950, 29.86, 44672, 324.56, 1886, 8.95)
    '2017/18' = @(23772, 30.04, 49226, 345.02, 2055, 9.33)
    '2018/19' = @(24197, 28.26, 48814, 308.28, 2092, 8.48)
    '2019/20' = @(24912, 29.65, 51100, 299.50, 2165, 8.57)
    '2022/23' = @(26227, 65.26, 52493, 451.91, 2212, 14.20)
    '2023/24' = @(27130, 47.28, 54145, 384.11, 2287, 12.40)
    '2024/25' = @(29218, 47.59, 58443, 300.33, 2445, 10.00)
    '2025/26' = @(30576, 64.08, 62590, 325.32, 2646, 10.50)
    '2026/27' = @(32885, 68.00, 65543, 340.00, 2760, 12.10)
}
# Bunge filings, USD millions in sales, gross profit, and SG&A order.
$history = [ordered]@{
    '2014' = @(57161, 2621, 1691)
    '2015' = @(43455, 2693, 1435)
    '2016' = @(42679, 2410, 1286)
    '2018' = @(45743, 2266, 1423)
    '2019' = @(41140, 542, 1351)
    '2020' = @(41404, 2785, 1358)
    '2021' = @(59152, 3363, 1234)
    '2022' = @(67232, 3682, 1369)
    '2023' = @(59540, 4845, 1715)
    '2024' = @(53108, 3393, 1776)
    '2025' = @(70329, 3409, 2113)
}
$olderCycle = @('2018','2019','2020')
$earliestCycle = @('2014','2015','2016')
$recentCycle = @('2022','2023','2024','2025')
$sugarChargeInOperatingLines = [decimal]1526
$admPeak = [decimal]79563
$admTrough = [decimal]61571
$greenBisonCapex = [decimal]350000000
$greenBisonDailyBushels = [decimal]150000
$chsCapex = [decimal]700000000
$chsAnnualBushels = [decimal]80000000
$runDays = [decimal]330
$capitalCharge = [decimal]0.10

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }
$values = @{}
foreach ($year in $crushData.Keys) {
    $row = $crushData[$year]
    $values[$year] = [decimal]$row[0] * [decimal]$row[1] / 100 + [decimal]$row[2] * [decimal]$row[3] / 1000
    '{0}: ${1:F2}bn oil and meal output, ${2:F2}/bu gross residual before plant cost' -f $year,
        ($values[$year] / 1000), ($values[$year] / $row[4] - [decimal]$row[5])
}
'Older output-value contraction: {0:P1}' -f ($values['2018/19'] / $values['2017/18'] - 1)
'2014 to 2016 output-value contraction: {0:P1}' -f ($values['2015/16'] / $values['2013/14'] - 1)
'Recent output-value contraction: {0:P1}' -f ($values['2024/25'] / $values['2022/23'] - 1)
'ADM recent segment sales contraction {0:P1}' -f ($admTrough / $admPeak - 1)
$margins = @{}
foreach ($year in $history.Keys) {
    $row = $history[$year]
    $margins[$year] = ([decimal]$row[1] - $row[2]) / $row[0]
    '{0} Bunge operating margin: {1:P2}' -f $year, $margins[$year]
}
foreach ($cycle in @($earliestCycle, $olderCycle, $recentCycle)) {
    $sum = [decimal]0
    foreach ($year in $cycle) { $sum += $margins[$year] }
    '{0}-{1} Bunge mean operating margin: {2:P2}' -f $cycle[0], $cycle[-1], ($sum / $cycle.Count)
}
'2019 Bunge operating margin excluding sugar charge: {0:P2}' -f ($margins['2019'] + $sugarChargeInOperatingLines / $history['2019'][0])
'Recent available-max utilization, 2022/23, 2023/24, 2024/25: {0:P1}, {1:P1}, {2:P1}' -f
    ([decimal]2212 / ([decimal]6.5 * 365)), ([decimal]2287 / ([decimal]6.8 * 366)), ([decimal]2445 / ([decimal]7.2 * 365))
'Green Bison capital charge per bushel: ${0:F2}' -f ($greenBisonCapex * $capitalCharge / ($greenBisonDailyBushels * $runDays))
'CHS Evansville capital charge per bushel at nameplate: ${0:F2}' -f ($chsCapex * $capitalCharge / $chsAnnualBushels)
