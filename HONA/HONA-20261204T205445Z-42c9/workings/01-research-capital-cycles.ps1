$ErrorActionPreference = 'Stop'

# USD millions. 2025 and 2024 audited balances in final information statement,
# F-7 and Note 11. Values in operating capital construction are signed.
$capital2025 = @(2156, 4311, 1366, 2101, 3025, 2177, 1185, -2883, -1589, -1091)
$capital2024 = @(2019, 3889, 1210, 2033, 3028, 2135, 1146, -2667, -1359, -1042)
$operatingSubtotal2025 = [decimal]3716
$taxAssumption = [decimal]0.21
$segmentSalesGfc = @(12650, 10763, 10683, 11475, 12040, 11980)
$segmentProfitGfc = @(2300, 1893, 1835, 2023, 2279, 2372)
$segmentSalesCovid = @(14054, 11544, 11026, 11827, 13624, 15458)
$segmentProfitCovid = @(3607, 2904, 3051, 3247, 3760, 3988)
$airlineSalesGfc = @(570, 476)
$airlineSalesCovid = @(838, 384)

function Sum-Decimal($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

$capitalFirst = Sum-Decimal $capital2024
$capitalLast = Sum-Decimal $capital2025
$averageCapital = ($capitalFirst + $capitalLast) / 2
'Operating capital FY2024 / FY2025: {0:N0}m / {1:N0}m' -f $capitalFirst, $capitalLast
'Illustrative FY2025 after-tax operating return: {0:P1}' -f ($operatingSubtotal2025 * (1 - $taxAssumption) / $averageCapital)

function Write-Cycle($label, $sales, $profit, $airlineSales) {
    $margins = for ($i = 0; $i -lt $sales.Count; $i++) { [decimal]$profit[$i] / $sales[$i] }
    $minimumSale = [decimal]$sales[0]
    foreach ($sale in $sales) {
        if ([decimal]$sale -lt $minimumSale) { $minimumSale = [decimal]$sale }
    }
    $airlineDecline = 1 - [decimal]$airlineSales[1] / $airlineSales[0]
    $companyDecline = 1 - $minimumSale / $sales[0]
    $simpleAverage = (Sum-Decimal $margins) / $sales.Count
    $marginSeries = ($margins | ForEach-Object { '{0:P1}' -f $_ }) -join ', '
    '{0}: airline sales decline {1:P1}; predecessor sales decline {2:P1}; yearly segment margins {3}; arithmetic average {4:P1}' -f $label, $airlineDecline, $companyDecline, $marginSeries, $simpleAverage
}

Write-Cycle 'GFC, 2008 through 2013' $segmentSalesGfc $segmentProfitGfc $airlineSalesGfc
Write-Cycle 'COVID, 2019 through 2024' $segmentSalesCovid $segmentProfitCovid $airlineSalesCovid
