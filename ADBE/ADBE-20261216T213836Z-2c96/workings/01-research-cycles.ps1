$cycles = @(
    @{ Name = '2018-20'; Industry = @(34271, 31161); Revenue = @(9030,11171,12868,15785); EBIT = @(2840,3268,4237,5802); CapacityProxy = @(829.403,878.387); PPI = @(99.6,107.7) },
    @{ Name = '2007-09'; Industry = @(12949,11383); Revenue = @(3157.881,3579.889,2945.853,3800); EBIT = @(857.585,1028.271,690.513,993.074); CapacityProxy = @(530.125,501.656); PPI = @(97.2,96.7) },
    @{ Name = '2001-03'; Industry = @(13490,12303); Revenue = @(1266.378,1229.720,1164.788,1294.749); EBIT = @(408.083,378.457,287.027,379.447); CapacityProxy = @(423.583,389.257); PPI = @(100.9,94.5) }
)
$cashChanges = [ordered]@{
    FY2018 = @(-2,-77,55,44,479,444)
    FY2019 = @(-188,-551,23,172,4,497)
    FY2020 = @(106,-288,96,86,-72,258)
    FY2021 = @(-430,-475,-20,162,2,1053)
    FY2022 = @(-198,-94,66,7,19,536)
    FY2007 = @(46.332,6.418,3.518,83.281,-13.796,61.448,43.137)
    FY2008 = @(-153.386,-5.584,14.078,-13.904,24.330,-57.656,65.879)
    FY2009 = @(172.287,21.814,-13.601,-52.179,-8.446,109.620,-45.142)
    FY2010 = @(-134.276,-39.963,-10.092,127.814,-26.811,-48.656,109.348)
    FY2000 = @(-88.487,-5.407,4.588,46.760,-8.003,31.730,2.020)
    FY2001 = @(16.273,-3.552,-9.389,-61.083,9.573,60.175,4.005)
    FY2002 = @(5.910,1.856,-2.277,-8.312,-15.435,30.157,7.124)
    FY2003 = @(-29.148,-2.055,-0.328,32.929,-9.300,20.173,14.415)
}

foreach ($cycle in $cycles) {
    $cycle.Name
    'Industry peak-to-trough: {0:P2}, investment proxy: {1:P2}, PPI endpoints: {2:P2}' -f ([decimal]$cycle.Industry[1] / [decimal]$cycle.Industry[0] - 1), ([decimal]$cycle.CapacityProxy[1] / [decimal]$cycle.CapacityProxy[0] - 1), ([decimal]$cycle.PPI[1] / [decimal]$cycle.PPI[0] - 1)
    [decimal]$sum = 0
    for ($i = 0; $i -lt $cycle.Revenue.Count; $i++) {
        $margin = [decimal]$cycle.EBIT[$i] / [decimal]$cycle.Revenue[$i]
        '{0:P2}' -f $margin
        $sum += $margin
    }
    'Simple cycle average: {0:P2}' -f ($sum / [decimal]$cycle.Revenue.Count)
}

foreach ($year in $cashChanges.Keys) {
    [decimal]$investment = 0
    foreach ($cashChange in $cashChanges[$year]) { $investment -= [decimal]$cashChange }
    '{0}: {1:F3}' -f $year, $investment
}
