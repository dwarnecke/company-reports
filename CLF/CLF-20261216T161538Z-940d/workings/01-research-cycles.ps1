$ErrorActionPreference = 'Stop'

# Census QFR, USD millions. Source series QFR101371USNO and QFR104371USNO.
$sales = [ordered]@{
    '2014' = @(30731, 33118, 33636, 32144); '2015' = @(27963, 26665, 25503, 22229)
    '2016' = @(22315, 23767, 24411, 23192); '2017' = @(26353, 28458, 28842, 27080)
    '2018' = @(29063, 33615, 33674, 30764); '2019' = @(30891, 31639, 29786, 27222)
    '2020' = @(28707, 23093, 25623, 26589); '2021' = @(33237, 41365, 46164, 45458)
    '2022' = @(46403, 52740, 47588, 41930); '2023' = @(43805, 46542, 43265, 39426)
    '2024' = @(39812, 39670, 36504, 34739); '2025' = @(37254, 40134, 40214, 37785)
    '2026 9M' = @(41710, 46993, 49577)
}
$income = [ordered]@{
    '2014' = @(874, 1142, 2191, 1388); '2015' = @(616, 621, 871, -1367)
    '2016' = @(123, 1202, 1485, 585); '2017' = @(1413, 1863, 1306, 907)
    '2018' = @(1573, 3127, 3191, 1884); '2019' = @(1728, 1956, 1070, 215)
    '2020' = @(952, 185, 575, 997); '2021' = @(3476, 7217, 9904, 8591)
    '2022' = @(9323, 10874, 6766, 4242); '2023' = @(4986, 7206, 5173, 2660)
    '2024' = @(3701, 3971, 1473, 1080); '2025' = @(771, 2376, 2804, 1167)
    '2026 9M' = @(3097, 4915, 5469)
}
# BLS nominal sectoral output; CLF EBIT and revenue from the annual filings.
$sectoralOutput = @{ '2014'=103834.259; '2016'=74865.620; '2018'=98276.652; '2020'=69848.287; '2022'=122809.073; '2024'=92676.715 }
$company = [ordered]@{
    '2014' = @(3373.2, (885.7-755.6)); '2015' = @(2013.3, (236.5-85.2)); '2016' = @(2109.0, (389.3-148.5))
    '2018' = @(2332,673); '2019' = @(1990,429); '2020' = @(5354,-142)
    '2021' = @(20444,4012); '2022' = @(22989,1939); '2023' = @(21996,659)
    '2024' = @(19185,-763); '2025' = @(18610,-1579); 'TTM' = @(20073,-282)
}
$episodes = @(@('2014','2015','2016'), @('2018','2019','2020'), @('2022','2023','2024'))
$changes = [ordered]@{
    '2014–16 USGS shipments' = @(89.1,78.5)
    '2014–16 HRC annual low in 2015' = @(647,454)
    '2014–16 Census inventories Dec' = @(22617,16928)
    '2018–20 USGS shipments' = @(86.4,73.5)
    '2018–20 HRC annual low in 2019' = @(835,600)
    '2018–20 Census inventories Dec' = @(23118,17748)
    '2018–20 U.S. Steel Flat-Rolled capex' = @(820,484)
    '2022–24 USGS shipments' = @(81.2,78.7)
    '2022–24 USGS steel mill PPI' = @(382,291)
    '2022–24 Census inventories Dec' = @(27360,26260)
    '2022–24 U.S. Steel Flat-Rolled capex' = @(503,495)
    '2022–24 U.S. Steel total capex' = @(1769,2287)
}

function Add-DecimalValues($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}
function Get-Change($start, $end) {
    return [decimal]::Round(100 * ([decimal]$end / [decimal]$start - 1), 2)
}
if ((Get-Change 100 75) -ne -25) { throw 'Percent-change check failed.' }
$totals = @{}
foreach ($period in $sales.Keys) {
    $revenue = Add-DecimalValues $sales[$period]
    $margin = [decimal]100 * (Add-DecimalValues $income[$period]) / $revenue
    $totals[$period] = $revenue
    '{0}: QFR sales {1:N0}, operating margin {2:N2}%' -f $period,$revenue,$margin
}
foreach ($episode in $episodes) {
    $peak = $episode[0]
    $trough = $episode[-1]
    $margins = foreach ($period in $episode) { 100 * [decimal]$company[$period][1] / [decimal]$company[$period][0] }
    '{0}–{1}: QFR change {2:N2}%, BLS change {3:N2}%, CLF EBIT margins {4:N2}% to {5:N2}%, average {6:N2}%' -f $peak,$trough,(Get-Change $totals[$peak] $totals[$trough]),(Get-Change $sectoralOutput[$peak] $sectoralOutput[$trough]),$margins[0],$margins[-1],((Add-DecimalValues $margins) / $episode.Count)
}
foreach ($item in $changes.GetEnumerator()) {
    '{0}: {1:N2}%' -f $item.Key,(Get-Change $item.Value[0] $item.Value[1])
}
