$ErrorActionPreference = 'Stop'
# USD billions unless described otherwise. The market components and forecast are research judgments.
$revenueBaseline = [decimal]15.431
$marketComponents = [decimal[]]@(65, 55, 90, 90) # IT operations, customer service, adjacent software, incremental legacy spend
$marketGrowth = [decimal]0.08
$p5Years = 5
$p10Years = 10
$outcomes = [ordered]@{
    A = @{ P5 = [decimal]32; P10 = [decimal]55; Probability = [decimal]0.45 }
    B = @{ P5 = [decimal]42; P10 = [decimal]90; Probability = [decimal]0.25 }
    C = @{ P5 = [decimal]21; P10 = [decimal]27; Probability = [decimal]0.15 }
    D = @{ P5 = [decimal]36; P10 = [decimal]72; Probability = [decimal]0.09 }
    E = @{ P5 = [decimal]27; P10 = [decimal]47; Probability = [decimal]0.05 }
    F = @{ Probability = [decimal]0.01 }
}
$historicalRevenue = [decimal[]]@(4.519, 5.896, 8.971, 10.984, 13.278)
$priorNineMonthRevenue = [decimal]9.710
$currentNineMonthRevenue = [decimal]11.863
$salesforceHistorical = [decimal[]]@(13.282, 34.857, 41.525)
$censusRevenue = [decimal[]]@(144.248, 142.237, 150.459, 329.965, 368.736, 492.930, 525.869, 567.772)
$supportWorkers = [decimal]717190
$supportWage = [decimal]67330
$serviceWorkers = [decimal]2595750
$serviceWage = [decimal]46590
$largeCustomers = [decimal]680
$largeCustomerFloorBillions = [decimal]0.005
$trailingSubscriptionMargin = [decimal]0.7586
$annualOperating = [decimal[]]@(1493, 1824, 1364, 762)
$annualRevenue = [decimal[]]@(15431, 13278, 10984, 8971)
$otherOperatingItems = [decimal[]]@(443, 250, 50, 38)

function Get-IntegerPower([decimal]$Factor, [int]$Years) {
    $result = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $result *= $Factor }
    $result
}

function Get-CompoundGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $ratio = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]10
    for ($step = 0; $step -lt 50; $step++) {
        $midpoint = ($lower + $upper) / 2
        if ((Get-IntegerPower $midpoint $Years) -lt $ratio) { $lower = $midpoint }
        else { $upper = $midpoint }
    }
    ($lower + $upper) / 2 - 1
}

if ((Get-IntegerPower 1.1 2) -ne [decimal]1.21) { throw 'Compound multiplication check failed.' }
if ([math]::Abs((Get-CompoundGrowth 100 121 2) - [decimal]0.10) -gt [decimal]0.000001) { throw 'CAGR check failed.' }

$marketToday = [decimal]0
foreach ($component in $marketComponents) { $marketToday += $component }
$marketP10 = $marketToday * (Get-IntegerPower (1 + $marketGrowth) $p10Years)
$probabilities = [decimal]0
'Market today {0:N2}; market P10 {1:N2}; company share today {2:P2}' -f $marketToday, $marketP10, ($revenueBaseline / $marketToday)
foreach ($entry in $outcomes.GetEnumerator()) {
    $outcome = $entry.Value
    $probabilities += $outcome.Probability
    if ($outcome.ContainsKey('P5')) {
        '{0} | {1:P0} | P5 {2:N0} | P10 {3:N0} | CAGR 0-5 {4:P2} | 0-10 {5:P2} | 5-10 {6:P2} | P10 share {7:P2}' -f $entry.Key, $outcome.Probability, $outcome.P5, $outcome.P10, (Get-CompoundGrowth $revenueBaseline $outcome.P5 $p5Years), (Get-CompoundGrowth $revenueBaseline $outcome.P10 $p10Years), (Get-CompoundGrowth $outcome.P5 $outcome.P10 ($p10Years - $p5Years)), ($outcome.P10 / $marketP10)
    } else { '{0} | {1:P0} | restructuring branch' -f $entry.Key, $outcome.Probability }
}
if ($probabilities -ne [decimal]1) { throw "Probabilities sum to $probabilities." }
"Probability sum: $probabilities"
'NOW historical growth FY20-25, FY21-25, FY23-25, FY24-25, 9M26 y/y: {0:P2}, {1:P2}, {2:P2}, {3:P2}, {4:P2}' -f (Get-CompoundGrowth $historicalRevenue[0] $historicalRevenue[4] 5), (Get-CompoundGrowth $historicalRevenue[1] $historicalRevenue[4] 4), (Get-CompoundGrowth $historicalRevenue[2] $historicalRevenue[4] 2), (Get-CompoundGrowth $historicalRevenue[3] $historicalRevenue[4] 1), ($currentNineMonthRevenue / $priorNineMonthRevenue - 1)
'Salesforce historical growth FY19-24, FY24-26: {0:P2}, {1:P2}' -f (Get-CompoundGrowth $salesforceHistorical[0] $salesforceHistorical[1] 5), (Get-CompoundGrowth $salesforceHistorical[1] $salesforceHistorical[2] 2)
'Census publishing growth rates 2009, 2010, 2020, 2023, 2024: {0:P2}, {1:P2}, {2:P2}, {3:P2}, {4:P2}' -f ($censusRevenue[1]/$censusRevenue[0]-1), ($censusRevenue[2]/$censusRevenue[1]-1), ($censusRevenue[4]/$censusRevenue[3]-1), ($censusRevenue[6]/$censusRevenue[5]-1), ($censusRevenue[7]/$censusRevenue[6]-1)
'U.S. wages in computer user support and customer service, $bn: {0:N2}, {1:N2}' -f ($supportWorkers*$supportWage/1000000000), ($serviceWorkers*$serviceWage/1000000000)
'Large-account aggregate ACV floor, $bn: {0:N2}; gross profit on a $5m subscription at blended margin, $m: {1:N2}' -f ($largeCustomers*$largeCustomerFloorBillions), (5*$trailingSubscriptionMargin)
for ($period = 0; $period -lt $annualRevenue.Count; $period++) {
    $adjustedOperating = $annualOperating[$period] + $otherOperatingItems[$period]
    'Operating income excluding identified event expenses, row {0}: {1:N0}, {2:P2}' -f $period, $adjustedOperating, ($adjustedOperating/$annualRevenue[$period])
}
