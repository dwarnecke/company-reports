$ErrorActionPreference = 'Stop'
$usSoy = [ordered]@{
    '2013/14' = [decimal[]](40684, 489.94, 20130, 38.23, 13.00)
    '2014/15' = [decimal[]](45062, 368.49, 21399, 31.60, 10.10)
    '2015/16' = [decimal[]](44672, 324.56, 21950, 29.86, 8.95)
    '2017/18' = [decimal[]](49226, 345.02, 23772, 30.04, 9.33)
    '2018/19' = [decimal[]](48814, 308.28, 24197, 28.26, 8.48)
    '2019/20' = [decimal[]](51100, 299.50, 24912, 29.65, 8.57)
    '2022/23' = [decimal[]](52493, 451.91, 26227, 65.26, 14.20)
    '2023/24' = [decimal[]](54179, 384.11, 27115, 47.28, 12.40)
    '2024/25' = [decimal[]](58443, 300.33, 29218, 47.59, 10.00)
    '2025/26' = [decimal[]](62590, 325.32, 30576, 64.08, 10.50)
    '2026/27' = [decimal[]](65543, 340.00, 32885, 68.00, 12.10)
}
$census = [decimal[]](60.052658, 58.958680, 53.946535)
$censusInventory = [decimal[]](3.161680, 3.638863, 2.351607)
$companyYears = @{
    2013 = [decimal[]](61347,2760,1559)
    2014 = [decimal[]](57161,2621,1691)
    2015 = [decimal[]](43455,2693,1435)
    2016 = [decimal[]](42679,2410,1286)
    2017 = [decimal[]](45794,1765,1437)
    2018 = [decimal[]](45743,2266,1423)
    2019 = [decimal[]](41140,542,1351)
    2020 = [decimal[]](41404,2785,1358)
    2021 = [decimal[]](59152,3363,1234)
    2022 = [decimal[]](67232,3682,1369)
    2023 = [decimal[]](59540,4845,1715)
    2024 = [decimal[]](53108,3393,1776)
    2025 = [decimal[]](70329,3409,2113)
}
$sales = [decimal]93.468
$soy = [decimal]41.013 + 34.026 - 29.553
$soft = [decimal]10.751 + 10.377 - 7.270
$globalCrush = [decimal]610.53
$globalCompleted = [decimal]594.61
$processed = $soy + $soft
$oilseedSegmentSales = [decimal](36313+11252+4633+33065+12301+3782-25268-6707-3442)/1000
$cycleDrawdown = [decimal]0.24
$recentUSCapacity = [decimal]3.2
$newUSCapacity = [decimal]0.120
$recentUSCrush = [decimal]2.646
$forwardUSCrush = [decimal]2.760
$scenarios = [ordered]@{
    A = [decimal[]](0.55,108,128,65,71,695)
    B = [decimal[]](0.15,96,104,60,62,695)
    C = [decimal[]](0.15,116,146,69,80,725)
    D = [decimal[]](0.10,100,114,63,66,665)
    E = [decimal[]](0.05)
}

function Get-Compound([decimal]$Factor, [int]$Years) {
    [decimal]$result = 1
    for ($year = 0; $year -lt $Years; $year++) { $result *= $Factor }
    $result
}
function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$lower = 0
    [decimal]$upper = 2
    [decimal]$multiple = $End / $Start
    while ((Get-Compound $upper $Years) -lt $multiple) { $upper *= 2 }
    for ($iteration = 0; $iteration -lt 55; $iteration++) {
        $mid = ($lower + $upper) / 2
        if ((Get-Compound $mid $Years) -gt $multiple) { $upper = $mid }
        else { $lower = $mid }
    }
    ($lower + $upper) / 2 - 1
}
if ((Get-Compound 1.1 2) -ne [decimal]1.21 -or
    [decimal]::Round((Get-AnnualGrowth 100 121 2), 9) -ne [decimal]0.1) { throw 'Known growth calculation failed.' }

$outputValue = @{}
foreach ($year in $usSoy.Keys) {
    $u = $usSoy[$year]
    $outputValue[$year] = $u[0]*$u[1]/1000000 + $u[2]*$u[3]/100000
    $unitSpread = [decimal]0.022*$u[1]+[decimal]0.11*$u[3]-$u[4]
    '{0} output value USD bn = {1:N2}, indicative gross crush USD/bu = {2:N2}' -f $year, $outputValue[$year], $unitSpread
}
foreach ($pair in @(@('2013/14','2015/16'), @('2017/18','2018/19'), @('2017/18','2019/20'), @('2022/23','2024/25'))) {
    'Industry output value change {0} to {1} = {2:P1}' -f $pair[0], $pair[1], ($outputValue[$pair[1]]/$outputValue[$pair[0]]-1)
}
'Census shipments and inventory change: {0:P1} / {1:P1}' -f ($census[2]/$census[0]-1), ($censusInventory[2]/$censusInventory[0]-1)
foreach ($interval in @(@(2013,2016), @(2018,2019), @(2022,2024))) {
    [decimal]$sum = 0
    for ($year = $interval[0]; $year -le $interval[1]; $year++) {
        $data = $companyYears[$year]
        $margin = ($data[1]-$data[2])/$data[0]
        $sum += $margin
        '{0} operating margin = {1:P2}' -f $year, $margin
    }
    'Average {0}–{1} operating margin = {2:P2}' -f $interval[0],$interval[1],($sum / ($interval[1]-$interval[0]+1))
}
'Bunge soybean/softseed throughput {0:N3}/{1:N3} Mt, share of 2026/27 world {2:P2}, last completed 2025/26 {3:P2}' -f $soy, $soft, ($processed/$globalCrush), ($processed/$globalCompleted)
'Bunge three oilseeds segments TTM sales USD {0:N3}bn = {1:P1} of total' -f $oilseedSegmentSales, ($oilseedSegmentSales/$sales)
'2013-22 sales growth {0:P2}; 2016-22 {1:P2}; 2013-24 {2:P2}' -f (Get-AnnualGrowth 61347 67232 9), (Get-AnnualGrowth 42679 67232 6), (Get-AnnualGrowth 61347 53108 11)
'U.S. utilization proxy for 2025/26 and 2026/27: {0:P1}/{1:P1}' -f ($recentUSCrush/$recentUSCapacity), ($forwardUSCrush/($recentUSCapacity+$newUSCapacity))
'Cycle trough factor relative to the pre-downturn level = {0:P0}' -f (1-$cycleDrawdown)
[decimal]$probability = 0
foreach ($id in $scenarios.Keys) {
    $row = $scenarios[$id]
    $probability += $row[0]
    if ($row.Length -eq 1) { continue }
    '{0}: P5/P10 sales CAGR {1:P2}/{2:P2}; years 6–10 {3:P2}; P10 physical share {4:P2}' -f $id, (Get-AnnualGrowth $sales $row[1] 5), (Get-AnnualGrowth $sales $row[2] 10), (Get-AnnualGrowth $row[1] $row[2] 5), ($row[4]/$row[5])
    '{0}: P5/P10 total revenue per throughput factor vs base {1:N3}/{2:N3}' -f $id, ($row[1]/$sales/($row[3]/$processed)), ($row[2]/$sales/($row[4]/$processed))
}
if ($probability -ne 1) { throw 'Probabilities do not sum to 1.' }
'Probability sum = {0:N2}' -f $probability

