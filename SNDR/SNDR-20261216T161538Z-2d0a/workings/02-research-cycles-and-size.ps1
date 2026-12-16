$ErrorActionPreference = 'Stop'

# Revenue in billions of dollars and mile estimates in billions of loaded miles.
$ttmRevenue = [decimal]5.9521
$revenueHistory = @(
    @{ Period='2018-2025'; Start=[decimal]4.977; End=[decimal]5.6743; Years=7 },
    @{ Period='2020-2025'; Start=[decimal]4.5528; End=[decimal]5.6743; Years=5 },
    @{ Period='2022-2025'; Start=[decimal]6.6044; End=[decimal]5.6743; Years=3 },
    @{ Period='2023-2025'; Start=[decimal]5.4989; End=[decimal]5.6743; Years=2 }
)
$segmentsTTM = [decimal[]](1.7184,0.7623,1.0714,1.3902,1.0098)
$marketNow = [decimal]936.4
$marketPeriod10 = [decimal]1500
$combinationVmt = [decimal]192.520
$industryLoadedFraction = [decimal]0.83
$marketMiles10 = [decimal]185
$currentTruckCount = [decimal]11742
$annualMilesPerTruck = [decimal]90000
$companyLoadedFraction = [decimal]0.84
$roadSegmentGrossTTM = [decimal]3.0187
$currentRailOrders = [decimal]0.441443
$railMarketNow = [decimal]14.055633
$railMarket10 = [decimal]18
$railOrdersB10 = [decimal]0.92
$cases = @(
    @{ Id='A'; Probability=[decimal]0.60; P5=[decimal[]](2.15,0.83,1.25,1.48,0.94); P10=[decimal[]](2.70,1.00,1.55,1.78,1.02); Miles10=[decimal]1.12 },
    @{ Id='B'; Probability=[decimal]0.20; P5=[decimal[]](2.15,0.79,1.75,1.65,1.01); P10=[decimal[]](2.70,0.90,2.75,2.10,1.10); Miles10=[decimal]1.06 },
    @{ Id='C'; Probability=[decimal]0.15; P5=[decimal[]](1.25,0.76,1.20,1.35,0.84); P10=[decimal[]](1.30,0.85,1.45,1.45,0.75); Miles10=[decimal]0.71 },
    @{ Id='D'; Probability=[decimal]0.04; P5=[decimal[]](2.05,0.65,1.18,1.48,0.89); P10=[decimal[]](2.50,0.45,1.22,1.60,0.93); Miles10=[decimal]0.82 }
)
$defaultProbability = [decimal]0.01

# Census QSS quarterly receipts, not seasonally adjusted. Inputs in USD millions.
$trucking = [ordered]@{
    '2014' = [decimal[]](60866,67279,70778,71348)
    '2015' = [decimal[]](63495,68674,72194,68886)
    '2016' = [decimal[]](64248,68774,70894,69168)
    '2018' = [decimal[]](72252,79887,81779,79891)
    '2019' = [decimal[]](74479,81244,83585,81509)
    '2020' = [decimal[]](79052,72798,82515,84237)
    '2021' = [decimal[]](82502,94454,97800,102147)
    '2022' = [decimal[]](104135,119450,115027,106897)
    '2023' = [decimal[]](100131,104338,102257,100631)
    '2024' = [decimal[]](94669,105208,103714,102646)
    '2025' = [decimal[]](97672,104876,107877,104309)
}
$cycleRetainedRevenue = [decimal]0.80
$majorRatePeak = [decimal]211.126
$majorRateLow = [decimal]160.349
$pandemicRatePeak = [decimal]141.0
$pandemicRateLow = [decimal]128.2
$pandemicATAPeakReceipts = [decimal]791.7
$pandemicATALowReceipts = [decimal]732.3
$majorATAPeakReceipts = [decimal]987
$majorATALowReceipts = [decimal]906

function Get-Sum([decimal[]]$values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += $value }
    return $sum
}
function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $low = [decimal]0
    $high = [decimal]3
    for ($trial=0; $trial -lt 55; $trial++) {
        $factor = ($low + $high) / [decimal]2
        $test = $start
        for ($yr=0; $yr -lt $years; $yr++) { $test *= $factor }
        if ($test -gt $end) { $high = $factor } else { $low = $factor }
    }
    return ($low - 1) * 100
}
if ([decimal]::Round((Get-Cagr 100 121 2),8) -ne [decimal]10) {
    throw 'Known CAGR calculation failed.'
}
if ((Get-Sum $segmentsTTM) -ne $ttmRevenue) { throw 'TTM revenue does not reconcile.' }

$probability = $defaultProbability
$marketMilesNow = $combinationVmt * $industryLoadedFraction
$companyMilesNow = $currentTruckCount * $annualMilesPerTruck * $companyLoadedFraction / [decimal]1000000000
'Today: {0:N3}bn estimated company loaded miles / {1:N3}bn market = {2:N2}%' -f $companyMilesNow,$marketMilesNow,($companyMilesNow/$marketMilesNow*100)
'Today: enterprise revenue / ATA truck revenue scale proxy = {0:N2}%' -f ($ttmRevenue/$marketNow*100)
'Today: Truckload segment gross revenue / ATA truck revenue proxy = {0:N2}%' -f ($roadSegmentGrossTTM/$marketNow*100)
'Rail orders / AAR U.S. intermodal moves: today {0:N2}%, B P10 {1:N2}%' -f ($currentRailOrders/$railMarketNow*100),($railOrdersB10/$railMarket10*100)
foreach ($case in $cases) {
    $probability += $case.Probability
    $p5 = Get-Sum $case.P5
    $p10 = Get-Sum $case.P10
    '{0}: P5 {1:N2}, P10 {2:N2}; CAGR 0-5 {3:N2}%, 0-10 {4:N2}%, 5-10 {5:N2}%; P10 miles share {6:N2}%, revenue scale proxy {7:N2}%' -f $case.Id,$p5,$p10,(Get-Cagr $ttmRevenue $p5 5),(Get-Cagr $ttmRevenue $p10 10),(Get-Cagr $p5 $p10 5),($case.Miles10/$marketMiles10*100),($p10/$marketPeriod10*100)
}
if ($probability -ne 1) { throw 'Outcome probabilities must total 1.' }
'Total outcome probability: {0:N2}' -f $probability
foreach ($p in $revenueHistory) { '{0} Schneider revenue CAGR: {1:N2}%' -f $p.Period,(Get-Cagr $p.Start $p.End $p.Years) }
foreach ($year in $trucking.Keys) { '{0} Census NAICS 484 revenue: {1:N3}bn' -f $year,((Get-Sum $trucking[$year])/[decimal]1000) }
'2022 to 2024 Census change: {0:N2}%' -f (((Get-Sum $trucking['2024'])/(Get-Sum $trucking['2022'])-1)*100)
'2019 to 2020 Census change: {0:N2}%' -f (((Get-Sum $trucking['2020'])/(Get-Sum $trucking['2019'])-1)*100)
'2022 to 2025 Cass compounded spending, shipments and linehaul through rate trough: {0:N2}%, {1:N2}%, {2:N2}%' -f (([decimal]0.81*[decimal]0.89*[decimal]0.995-1)*100),(([decimal]0.945*[decimal]0.959*[decimal]0.939-1)*100),(([decimal]0.90*[decimal]0.966-1)*100)
'Common peak revenue index: 100. Trough: {0:N0}. Recovery from trough to prior peak requires {1:N0}%.' -f ($cycleRetainedRevenue*100),((1/$cycleRetainedRevenue-1)*100)
'Pandemic and recent PPI declines: {0:N2}%, {1:N2}%' -f (($pandemicRateLow/$pandemicRatePeak-1)*100),(($majorRateLow/$majorRatePeak-1)*100)
'Pandemic and recent ATA receipts declines: {0:N2}%, {1:N2}%' -f (($pandemicATALowReceipts/$pandemicATAPeakReceipts-1)*100),(($majorATALowReceipts/$majorATAPeakReceipts-1)*100)
