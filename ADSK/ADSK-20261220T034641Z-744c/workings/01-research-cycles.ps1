$ErrorActionPreference = 'Stop'

# Sources are indexed in 01-research-company.md. Values are USD millions unless indexed.
# Each record contains fiscal year, revenue and GAAP operating income.
$dotCom = @(@(2002,947.491,98.174), @(2003,824.9,20.4), @(2004,951.6,101.2))
$financialCrisis = @(@(2009,2315.2,244.5), @(2010,1713.7,65.6), @(2011,1951.8,271.4), @(2012,2215.6,355.6), @(2013,2312.2,305.9), @(2014,2273.9,284.8), @(2015,2512.2,120.7))
$subscriptionTransition = @(@(2015,2512.2,120.7), @(2016,2504.1,1.3), @(2017,2031,(-499.6)), @(2018,2056.6,(-509.1)), @(2019,2569.8,(-25.0)), @(2020,3274.3,343.0))
$pandemic = @(@(2020,3274.3,343.0), @(2021,3790.4,629.1))

# QFR uses unadjusted actual quarters, with year-ago Q2 as the peak reference.
$manufacturing = @(
    @{ Name = 'Global financial crisis'; SalesBefore = 1724172; SalesTrough = 1196693; EbitBefore = 108861; EbitAtSalesTrough = 50888; LowMarginSales = 1401261; LowMarginEbit = 44133 },
    @{ Name = 'Pandemic'; SalesBefore = 1747455; SalesTrough = 1321976; EbitBefore = 147472; EbitAtSalesTrough = 77132; LowMarginSales = 1321976; LowMarginEbit = 77132 }
)
$marketObservations = [ordered]@{
    'U.S. construction CY06 to CY11' = @(1167222,788014)
    'U.S. construction CY02 to CY03' = @(847874,891497)
    'Manufacturing output July 2007 to June 2009' = @(107.7870,85.9878)
    'Manufacturing output February to April 2020' = @(100.7294,81.3393)
    'Manufacturing output September 2000 to November 2001' = @(95.5015,89.8668)
    'Manufacturing PPI July 2008 to March 2009' = @(185.6,162.9)
    'Manufacturing PPI February to April 2020' = @(195.1,186.1)
    'Manufacturing inventories August 2008 to September 2009' = @(580335,498099)
    'Manufacturing inventories December 2019 to April 2020' = @(717140,704034)
    'Real U.S. equipment investment CY07 to CY09' = @(839.875,630.217)
    'Real U.S. equipment investment CY00 to CY02' = @(650.598,589.582)
}

function Write-CompanyCycle($name, $years, $troughIndex) {
    $margins = foreach ($year in $years) { $year[2] / $year[1] }
    $averageMargin = ($margins | Measure-Object -Average).Average
    $salesChange = $years[$troughIndex][1] / $years[0][1] - 1
    '{0}: revenue change to selected comparison {1:P1}; operating margin {2:P1} to {3:P1}; average {4:P1}' -f $name, $salesChange, $margins[0], $margins[$troughIndex], $averageMargin
}

Write-CompanyCycle 'Dot-com shock' $dotCom 1
Write-CompanyCycle 'Global financial crisis' $financialCrisis 1
Write-CompanyCycle 'Subscription transition' $subscriptionTransition 3
Write-CompanyCycle 'Pandemic' $pandemic 1
foreach ($cycle in $manufacturing) {
    '{0}: sales {1:P1}; quarterly operating margin {2:P1} to {3:P1} at sales trough / {4:P1} at margin trough' -f $cycle.Name, ($cycle.SalesTrough / $cycle.SalesBefore - 1), ($cycle.EbitBefore / $cycle.SalesBefore), ($cycle.EbitAtSalesTrough / $cycle.SalesTrough), ($cycle.LowMarginEbit / $cycle.LowMarginSales)
}
foreach ($market in $marketObservations.GetEnumerator()) {
    '{0}: {1:P1}' -f $market.Key, ($market.Value[1] / $market.Value[0] - 1)
}
