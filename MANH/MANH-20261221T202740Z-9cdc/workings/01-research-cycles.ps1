# Manhattan Associates historical Forms 10-K. Sourced, USD thousands.
# Series columns are fiscal year, revenue, operating income, CFO, capex.
$history = @(
    @(2006,288868,30755,44120,9641),
    @(2007,337401,43058,38274,9401),
    @(2008,337201,25963,63841,7708),
    @(2009,246667,21142,58323,2378),
    @(2010,297117,41927,49972,5871),
    @(2011,329253,61363,55824,5074),
    @(2012,376248,80073,75271,7873),
    @(2016,604557,194307,139346,6843),
    @(2017,594599,185645,164066,6199),
    @(2018,559157,133887,137349,7306),
    @(2019,617949,115924,146908,15193),
    @(2020,586372,114061,140885,2730),
    @(2021,663643,134333,185183,4016),
    @(2022,767084,152700,179630,6587)
)
# Retail capex proxy: US BEA PNFIC1, chained-dollar annualized quarterly observations.
$crisisInvestment = @(2057.975,1695.222)
$pandemicInvestment = @(2983.489,2681.079)
$jda2007 = @(371015,46217)
$jda2008 = @(381516,11492)
$jda2009 = @(390968,45493)
$license = @(65313,34686)
$professionalServicesPandemic = @(360516,303569)
$pandemicCloud = @(46831,79830)
$hardwareGross2017 = 43190
$hardwareNet2018 = 13967

$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'
$yearly = @{}
$rows = @(
    '| FY | Revenue | EBIT | EBIT margin | Operating cash flow | Capex |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($row in $history) {
        $yearly[$row[0]] = $row
        '| {0} | {1:N1} | {2:N1} | {3:P1} | {4:N1} | {5:N1} |' -f $row[0], ($row[1]/1000), ($row[2]/1000), ($row[2]/$row[1]), ($row[3]/1000), ($row[4]/1000)
    }
)
$rows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-cycle-history.md') -Encoding UTF8
$rows

function Measure-Margin($first, $last) {
    $yearMargins = foreach ($year in $first..$last) {
        $row = $yearly[$year]
        $row[2] / $row[1]
    }
    ($yearMargins | Measure-Object -Average).Average
}
$metrics = @(
    'Global financial crisis: 2007 to 2009 revenue: {0:P1}. 2007 to 2009 operating income: {1:P1}. Average 2007-12 EBIT margin: {2:P1}.' -f ($yearly[2009][1]/$yearly[2007][1]-1), ($yearly[2009][2]/$yearly[2007][2]-1), (Measure-Margin 2007 2012)
    'US crisis fixed investment: {0:P1}. MANH license revenues 2008-09: {1:P1}.' -f ($crisisInvestment[1]/$crisisInvestment[0]-1), ($license[1]/$license[0]-1)
    'Reported JDA margin 2007, 2008, 2009: {0:P1}, {1:P1}, {2:P1}.' -f ($jda2007[1]/$jda2007[0]), ($jda2008[1]/$jda2008[0]), ($jda2009[1]/$jda2009[0])
    'Cloud transition: 2016 to 2018 revenue: {0:P1}. EBIT margin average 2016-19: {1:P1}. Gross-to-net hardware reported change 2017 to 2018: ${2:N1}m.' -f ($yearly[2018][1]/$yearly[2016][1]-1), (Measure-Margin 2016 2019), (($hardwareGross2017-$hardwareNet2018)/1000)
    'Pandemic: 2019 to 2020 revenue: {0:P1}. EBIT margin average 2019-21: {1:P1}. Services {2:P1}. Cloud {3:P1}. US business fixed investment {4:P1}.' -f ($yearly[2020][1]/$yearly[2019][1]-1), (Measure-Margin 2019 2021), ($professionalServicesPandemic[1]/$professionalServicesPandemic[0]-1), ($pandemicCloud[1]/$pandemicCloud[0]-1), ($pandemicInvestment[1]/$pandemicInvestment[0]-1)
)
$metrics | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-cycle-metrics.txt') -Encoding UTF8
$metrics
