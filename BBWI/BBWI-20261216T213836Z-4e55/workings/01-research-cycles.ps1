$ErrorActionPreference = 'Stop'

# BLS Industry Productivity, NAICS 446120 sectoral output in USD millions
# (FRED IPUHN446120T300000000) and percent real changes (IPUHN446120T011000000).
$industryRevenue = @{
    2008 = [decimal]12183
    2009 = [decimal]12107
    2010 = [decimal]13247
    2018 = [decimal]25700
    2019 = [decimal]25466
    2020 = [decimal]22562
    2021 = [decimal]26946
}
$industryRealGrowth = @{
    2009 = [decimal]-0.032
    2019 = [decimal]0.007
    2020 = [decimal]-0.100
}
# Segment data from the FY2009 and FY2011 Limited Brands 10-Ks.
# Later inputs from the FY2021 BBWI 10-K.
$historicWindows = @(
    @{ Label = 'GFC FY2007-FY2010'; Revenue = [decimal[]](2494,2374,2383,2515); Ebit = [decimal[]](302,215,358,464) }
    @{ Label = 'Pandemic FY2019-FY2021'; Revenue = [decimal[]](5405,6434,7882); Ebit = [decimal[]](1040,1604,2009) }
)
$intervals = @(@{ Peak = 2008; Trough = 2009 }, @{ Peak = 2018; Trough = 2020 }, @{ Peak = 2019; Trough = 2020 })
$testBefore = [decimal]100
$testAfter = [decimal]90
if ($testAfter / $testBefore - 1 -ne [decimal]-0.10) { throw 'Peak-to-trough test failed.' }

foreach ($window in $intervals) {
    $nominal = $industryRevenue[$window.Trough] / $industryRevenue[$window.Peak]
    $real = [decimal]1
    for ($year = $window.Peak + 1; $year -le $window.Trough; $year++) {
        $real *= 1 + $industryRealGrowth[$year]
    }
    $priceMix = $nominal / $real - 1
    '{0} to {1}: nominal {2:P2}, real {3:P2}, price/mix deflator {4:P2}' -f $window.Peak, $window.Trough, ($nominal - 1), ($real - 1), $priceMix
}
foreach ($window in $historicWindows) {
    $marginTotal = [decimal]0
    $margins = for ($period = 0; $period -lt $window.Revenue.Length; $period++) {
        $margin = $window.Ebit[$period] / $window.Revenue[$period]
        $marginTotal += $margin
        '{0:P2}' -f $margin
    }
    '{0}: {1}; average {2:P2}' -f $window.Label, ($margins -join ', '), ($marginTotal / $window.Revenue.Length)
}
