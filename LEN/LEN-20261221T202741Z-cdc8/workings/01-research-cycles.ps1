$ErrorActionPreference = 'Stop'

# Lennar fiscal year revenue, Homebuilding revenue, Homebuilding operating
# earnings and attributable income, in USD millions. Historical reporting
# definitions vary slightly across filings. Use one vintage within each series.
$crisis = @(
    @(2005,13866.971,13304.599,2277.091), @(2006,16266.662,15623.040,986.153),
    @(2007,10186.781,9730.252,-2912.072), @(2008,4575.417,4263.038,-404.883),
    @(2009,3119.387,2834.285,-676.293), @(2010,3074.022,2705.639,100.060),
    @(2011,3095.385,2675.124,109.044), @(2012,4104.706,3581.232,253.101),
    @(2013,5935.095,5354.947,733.075), @(2014,7779.812,7025.130,1033.721),
    @(2015,9474.008,8466.945,1271.641), @(2016,10949.999,9741.337,1344.932),
    @(2017,12646.365,11200.242,1269.039), @(2018,20571.631,19077.597,2254.487)
)
$current = @(
    @(2022,33671.010,31951.335,6777.317), @(2023,34233.366,32660.987,5527.707),
    @(2024,35441.452,33906.426,5342.252), @(2025,34186.934,32266.680,3015.252),
    @(2026,30251.613,29049.550,1541.768)
)
# Homebuilding revenue and earnings in the fiscal quarters containing the
# onset, low sales month and rebound. Q1 revenue is first-half less Q2.
$pandemicHomebuilding = @(@(4172.116,460.398), @(4949.484,631.361), @(5505.120,813.744))
$prePandemicHomebuilding = @(@(19077.597,2254.487), @(20793.216,2502.905))
$crisisNewSales = @(1283,306)
$prePandemicNewSales = @(679,546,718)
$pandemicNewSales = @(707,576,901)
$tighteningNewSales = @(822,641)
$pandemicStarts = @(1034,688)
$currentStarts = @(1094,786)
$crisisStarts = @(1823,353)
$tighteningNewMedian = @(460300,391300)

foreach ($cycle in @('crisis','current')) {
    $series = Get-Variable -Name $cycle -ValueOnly
    $margins = foreach ($record in $series) {
        $margin = $record[3] / $record[2]
        "FY{0} revenue {1:N3}bn; Homebuilding margin {2:P2}" -f $record[0], ($record[1] / 1000), $margin | Write-Host
        $margin
    }
    "{0} mean Homebuilding margin: {1:P2}" -f $cycle, (($margins | Measure-Object -Average).Average)
}
$quarterlyMargins = foreach ($quarter in $pandemicHomebuilding) { $quarter[1] / $quarter[0] }
"Pandemic Q1 / Q2 / Q3 margins and mean: {0:P2}, {1:P2}, {2:P2}; {3:P2}" -f $quarterlyMargins[0], $quarterlyMargins[1], $quarterlyMargins[2], (($quarterlyMargins | Measure-Object -Average).Average)
$prePandemicMargins = foreach ($year in $prePandemicHomebuilding) { $year[1] / $year[0] }
"FY18 / FY19 margins and mean: {0:P2}, {1:P2}; {2:P2}" -f $prePandemicMargins[0], $prePandemicMargins[1], (($prePandemicMargins | Measure-Object -Average).Average)

foreach ($name in @('crisisNewSales','prePandemicNewSales','pandemicNewSales','tighteningNewSales','pandemicStarts','currentStarts','crisisStarts','tighteningNewMedian')) {
    $series = Get-Variable -Name $name -ValueOnly
    "{0} peak-to-trough change: {1:P1}" -f $name, ($series[1] / $series[0] - 1)
}
"Current-cycle Homebuilding margin change: {0:N1} percentage points" -f (100 * ($current[-1][3] / $current[-1][2] - $current[0][3] / $current[0][2]))
