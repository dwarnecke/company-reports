$ErrorActionPreference = 'Stop'
# USD millions, in chronological order. Statements in LKQ FY2009, FY2010 and FY2021 reports.
$early = @(
    @(2007,1112.351,119.051,65.901,18.018,38.401,3.039,868.022,@(-11.026,-35.134,0.261,6.877,0.121,0.979)),
    @(2008,1908.532,193.280,99.899,33.421,66.908,5.498,74.208,@(-15.026,4.232,1.241,-4.785,-6.175,-0.113)),
    @(2009,2047.942,231.448,127.521,38.062,55.870,7.283,65.171,@(-0.384,-20.428,-5.358,-18.067,9.107,1.386)),
    @(2010,2469.881,297.877,169.071,41.428,61.438,9.974,143.578,@(-12.309,-67.795,-5.240,10.156,8.257,-0.201))
)
$late = @(
    @(2019,12506.109,896.643,545.034,314.406,265.730,27.695,27.296,@(26.419,15.460,3.712,26.574)),
    @(2020,11628.830,985.577,640.414,299.497,172.695,29.078,7.363,@(93.588,433.072,-64.032,-0.856)),
    @(2021,13088.504,1474.372,1092.124,284.003,293.466,33.736,123.898,@(-16.234,-234.514,283.185,29.895))
)
# Official BEA services spend; Auto Care vintage light-duty sales; SEMA old survey; Census inventories.
$peakTrough = [ordered]@{
    'BEA 2007-09' = @(143.366,133.849)
    'BEA 2019-20' = @(186.802,178.384)
    'BEA real 2007-09' = @(180.601,154.493)
    'BEA real 2019-20' = @(177.217,163.755)
    'BLS retail parts CPI Dec 07 - Dec 09' = @(123.928,134.781)
    'BLS retail parts CPI Dec 19 - Dec 20' = @(147.757,148.363)
    'Light duty 2019-20' = @(308.5,292.1)
    'SEMA 2007-09 rounded' = @(38,28)
    'Census inventories Dec 08 - Aug 09' = @(47459,36160)
    'Census inventories Jul 19 - Jun 20' = @(69208,59501)
    'Census parts-store sales Feb - Apr 20' = @(7699,6539)
    'FHWA VMT Feb - Apr 20' = @(284040,167174)
    'LKQ capex 2008-09' = @(66.908,55.870)
    'LKQ capex 2019-20' = @(265.730,172.695)
    'LKQ revenue 2019-20' = @(12506.109,11628.830)
}
if (([decimal]80 / [decimal]100 - 1) -ne [decimal](-0.2)) { throw 'Percent change check failed.' }
'Year | Revenue | EBIT | Net income | D&A | Capex | SBC | Acquisition cash | WC investment | EBIT margin'
foreach ($v in ($early + $late)) {
    $workingCapital = [decimal]0
    foreach ($inputAmount in $v[8]) { $workingCapital -= [decimal]$inputAmount }
    '{0} | {1} | {2} | {3:P2}' -f $v[0],($v[1..7] -join ' | '),$workingCapital,([decimal]$v[2] / [decimal]$v[1])
}
foreach ($cycle in @($early, $late)) {
    $marginSum = [decimal]0
    foreach ($v in $cycle) { $marginSum += [decimal]$v[2] / [decimal]$v[1] }
    'Four-year or three-year window average EBIT margin: {0:P2}' -f ($marginSum / $cycle.Count)
}
foreach ($series in $peakTrough.Keys) {
    $pair = $peakTrough[$series]
    '{0}: {1:P2}' -f $series,([decimal]$pair[1] / [decimal]$pair[0] - 1)
}


