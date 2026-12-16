$ErrorActionPreference = 'Stop'

# Caterpillar filing input columns are revenue, operating income, common net income,
# D&A, capex excluding leased assets, leased equipment, SBC and investments/acquisitions.
# Reported vintage for operating income. 2014-2015 after the 2015 accounting change.
$history = @{
    2008 = @(51324,4448,3557,1980,2320,1566,194,117)
    2009 = @(32396,577,895,2336,1504,968,132,19)
    2010 = @(42588,3963,2700,2296,1575,1011,226,1126)
    2011 = @(60138,7153,4928,2527,2515,1409,193,8184)
    2012 = @(65875,8573,5681,2813,3350,1726,245,618)
    2013 = @(55656,5628,3789,3087,2522,1924,231,195)
    2014 = @(55184,5328,2452,3163,1539,1840,254,30)
    2015 = @(47011,3256,2512,3046,1388,1873,283,400)
    2016 = @(38537,498,-67,3034,1109,1819,218,191)
    2017 = @(45462,4460,754,2877,898,1438,206,59)
    2018 = @(54722,8293,6147,2766,1276,1640,197,392)
    2019 = @(53800,8290,6093,2577,1056,1613,205,47)
    2020 = @(41748,4553,2998,2432,978,1137,202,111)
    2021 = @(50971,6878,6489,2352,1093,1379,200,490)
    2022 = @(59427,7904,6705,2219,1296,1303,193,88)
    2023 = @(67060,12966)
    2024 = @(64809,13072)
    2025 = @(67589,11151)
}
# Changes in trade receivables, inventory, payables, expense accruals, accrued wages, advances.
$workingCapital = @{
    2008 = @(-545,-833,-129,660,154,286)
    2009 = @(4014,2501,-1878,-505,-534,-646)
    2010 = @(-2320,-2667,2570,117,847,604)
    2011 = @(-1345,-2927,1555,308,619,173)
    2012 = @(-173,-1149,-1868,183,-490,241)
    2013 = @(835,2658,134,-108,-279,-301)
    2014 = @(163,101,222,-10,901,-593)
    2015 = @(764,2274,-1165,-199,-389,-501)
    2016 = @(829,1109,-200,-201,-708,-37)
    2017 = @(-1151,-1295,1478,175,1187,-8)
    2018 = @(-1619,-1579,709,101,-162,-183)
    2019 = @(171,274,-1025,172,-757,-10)
    2020 = @(1442,-34,98,-366,-544,-126)
    2021 = @(-1259,-2586,2041,196,1107,34)
    2022 = @(-220,-2589,798,317,90,768)
}

function Get-Change([decimal]$start, [decimal]$end) {
    $end / $start - 1
}

if ((Get-Change 10 9) -ne [decimal](-0.1)) { throw 'Known percentage-change check failed.' }
Write-Output 'Known percentage-change check passed (10 to 9 = -10%).'

$historicalResults = foreach ($year in 2008..2022) {
    $d = $history[$year]
    [decimal]$investment = 0
    foreach ($movement in $workingCapital[$year]) { $investment -= [decimal]$movement }
    [pscustomobject]@{
        Year = $year; Revenue = $d[0]; EBIT = $d[1]; NetIncome = $d[2]; DA = $d[3]; FixedCapex = $d[4];
        RentalCapex = $d[5]; WorkingCapital = $investment; SBC = $d[6]; Investments = $d[7]
    }
}
$historicalResults | Format-Table -AutoSize
foreach ($cycle in @(@(2008,2009,2011,168,108), @(2012,2016,2023,182,133), @(2019,2020,2022,202.7,191.5), @(2023,2024,2025,243.4,237.6))) {
    $peak = $cycle[0]; $trough = $cycle[1]; $recovery = $cycle[2]
    [decimal]$sum = 0
    foreach ($year in $peak..$recovery) { $sum += [decimal]$history[$year][1] / $history[$year][0] }
    '{0}-{1} industry {2:P2}, CAT revenue {3:P2}, margin peak {4:P2} trough {5:P2} mean through recovery {6:P2}' -f $peak,$trough,(Get-Change $cycle[3] $cycle[4]),(Get-Change $history[$peak][0] $history[$trough][0]),([decimal]$history[$peak][1] / $history[$peak][0]),([decimal]$history[$trough][1] / $history[$trough][0]),($sum / ($recovery - $peak + 1))
}
