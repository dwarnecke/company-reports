# All monetary inputs are in USD millions except Airbus history, in EUR millions.
# Revenue of Boeing and Airbus commercial segments is an industry proxy.
[decimal]$eurUsd = 1.0801
$cycleInputs = [ordered]@{
    'Aircraft deliveries, 2001 to 2003' = @(852,586)
    'Aircraft deliveries, 2007 to 2008' = @(894,858)
    'Aircraft deliveries, 2007 to 2009' = @(894,979)
    'Aircraft deliveries, 2018 to 2020' = @(1606,723)
    'Aircraft deliveries, 2019 to 2020' = @(1243,723)
    'Aircraft deliveries, 2018 to 2025' = @(1606,1393)
    'Boeing delivery, 2018 to 2020' = @(806,157)
    'Airbus delivery, 2019 to 2020' = @(863,566)
    'BCA capex proxy, Boeing total 2008 to 2009' = @(1674,1186)
    'Boeing capex, 2019 to 2020' = @(1834,1303)
    'BCA revenue, 2001 to 2003' = @(35056,22408)
}
$airbusAndBoeing = [ordered]@{
    '2001' = @(35056,20500)
    '2003' = @(22408,19000)
    '2008' = @(28263,26524)
    '2009' = @(34051,26370)
    '2010' = @(31834,27700)
    '2018' = @(57499,47970)
    '2019' = @(32255,54775)
    '2020' = @(16162,34250)
}
$legacyCashChange = [ordered]@{
    'FY2001' = @(342,-186,300,504)
    'FY2002' = @(-155,1371,-823,-898)
    'FY2003' = @(357,351,-147,341)
    'FY2007' = @(-392,-1577,-198,1126,2369)
    'FY2008' = @(564,-6168,318,554,-1120)
    'FY2009' = @(-391,-1525,1141,1327,-680)
    'FY2010' = @(8,-7387,313,668,238)
}
$scenarios = [ordered]@{
    # each row: single aisle units, price; widebody units, price; BDS, BGS, eliminations
    'A5' = @(630,60,160,135,34000,25000,400)
    'A10' = @(730,68,200,150,41000,31000,500)
    'B5' = @(500,59,120,127,32000,24000,400)
    'B10' = @(550,65,140,142,38000,28000,500)
    'C5' = @(465,56,105,124,32000,23000,400)
    'C10' = @(400,61,100,138,37000,26000,500)
}
$probability = [ordered]@{ A = [decimal]0.50; B = [decimal]0.30; C = [decimal]0.15; D = [decimal]0.05 }
$ratesBeforeNextCycle = [ordered]@{ A = 830; B = 650; C = 570 }
[decimal]$startingBoeingFleet = 11500
[decimal]$marketFleet = 42000
[decimal]$newPurchases = 2300
$fleetMovement = [ordered]@{ A = @(8000,4000); B = @(6300,4000); C = @(5100,4900) }

if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) { throw 'Decimal check failed.' }

foreach ($key in $cycleInputs.Keys) {
    $start, $end = $cycleInputs[$key]
    '{0}: {1:P1}' -f $key, ([decimal]$end / [decimal]$start - [decimal]1)
}
$combined = [ordered]@{}
foreach ($year in $airbusAndBoeing.Keys) {
    $ba, $air = $airbusAndBoeing[$year]
    $airUsd = [decimal]$air * $eurUsd
    $combined[$year] = $airUsd + [decimal]$ba
    '{0} Airbus at valuation date FX: {1:N0}. Combined: {2:N0}' -f $year,$airUsd,$combined[$year]
}
'Combined revenue 2001 to 2003: {0:P1}' -f ($combined['2003'] / $combined['2001'] - [decimal]1)
'Combined revenue 2018 to 2020: {0:P1}' -f ($combined['2020'] / $combined['2018'] - [decimal]1)
'Combined revenue 2019 to 2020: {0:P1}' -f ($combined['2020'] / $combined['2019'] - [decimal]1)
'Combined revenue 2009 to 2010: {0:P1}' -f ($combined['2010'] / $combined['2009'] - [decimal]1)
foreach ($key in $legacyCashChange.Keys) {
    [decimal]$investment = 0
    foreach ($change in $legacyCashChange[$key]) { $investment -= [decimal]$change }
    '{0} historical working-capital investment: {1:N0}' -f $key,$investment
}
foreach ($key in $scenarios.Keys) {
    $narrowUnits,$narrowPrice,$wideUnits,$widePrice,$bds,$bgs,$eliminations = $scenarios[$key]
    $bca = [decimal]$narrowUnits * [decimal]$narrowPrice + [decimal]$wideUnits * [decimal]$widePrice
    $group = $bca + [decimal]$bds + [decimal]$bgs - [decimal]$eliminations
    '{0}: BCA {1:N0}, BDS {2:N0}, BGS {3:N0}, Group {4:N0}' -f $key,$bca,$bds,$bgs,$group
}
[decimal]$totalProbability = 0
[decimal]$troughFraction = [decimal]$cycleInputs['Aircraft deliveries, 2018 to 2020'][1] / [decimal]$cycleInputs['Aircraft deliveries, 2018 to 2020'][0]
foreach ($key in $probability.Keys) {
    $totalProbability += $probability[$key]
    if ($key -eq 'D') { continue }
    $deliveries,$retirements = $fleetMovement[$key]
    $boeingFleet = $startingBoeingFleet + [decimal]$deliveries - [decimal]$retirements
    $row = $scenarios[$key + '10']
    $newBoeing = [decimal]$row[0] + [decimal]$row[2]
    $trough = [decimal]$ratesBeforeNextCycle[$key] * $troughFraction
    '{0}: Fleet {1:N0}/{2:N0} ({3:P1}), deliveries {4:N0}/{5:N0} ({6:P1}), cycle peak/trough {7:N0}/{8:N0}' -f $key,$boeingFleet,$marketFleet,($boeingFleet / $marketFleet),$newBoeing,$newPurchases,($newBoeing / $newPurchases),$ratesBeforeNextCycle[$key],$trough
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'Probability sum: {0:F2}' -f $totalProbability

