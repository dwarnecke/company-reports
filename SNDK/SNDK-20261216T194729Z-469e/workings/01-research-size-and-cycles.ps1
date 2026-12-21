# USD billions unless noted. Market prices use product revenue per GB.
# TrendForce CY4Q25-CY3Q26 report numerator and market share pairs.
$marketPoints = @(
    @{Revenue=[decimal]'6.6'; Share=[decimal]'.28'},
    @{Revenue=[decimal]'5.95'; Share=[decimal]'.139'},
    @{Revenue=[decimal]'10.72'; Share=[decimal]'.136'},
    @{Revenue=[decimal]'11.031'; Share=[decimal]'.11'}
)
$hddMarketApproximation = [decimal]30
$trailingRevenue = [decimal]'28.971'
$outcomes = @(
    @{Id='A'; Probability=[decimal]'.50'; Rev5=[decimal]37; Rev10=[decimal]56; NandBits=[decimal]4; NandPrice=[decimal]'.45'; HDD=[decimal]39; AddOn=[decimal]0},
    @{Id='B'; Probability=[decimal]'.20'; Rev5=[decimal]63; Rev10=[decimal]99; NandBits=[decimal]5; NandPrice=[decimal]'.56'; HDD=[decimal]44; AddOn=[decimal]0},
    @{Id='C'; Probability=[decimal]'.15'; Rev5=[decimal]24; Rev10=[decimal]31; NandBits=[decimal]'3.8'; NandPrice=[decimal]'.30'; HDD=[decimal]46; AddOn=[decimal]0},
    @{Id='D'; Probability=[decimal]'.10'; Rev5=[decimal]45; Rev10=[decimal]77; NandBits=[decimal]4; NandPrice=[decimal]'.45'; HDD=[decimal]39; AddOn=[decimal]60},
    @{Id='E'; Probability=[decimal]'.04'; Rev5=[decimal]37; Rev10=[decimal]27; NandBits=[decimal]4; NandPrice=[decimal]'.45'; HDD=[decimal]39; AddOn=[decimal]0},
    @{Id='F'; Probability=[decimal]'.01'}
)
$cyclePeakTrough = [ordered]@{
    History2019Revenue = 61.0,46.1
    History2019ASP = 0.249,0.133
    History2019Bits = 245,347
    History2023RevenueLocal = 18.12,8.63
    History2023RevenueFull = 18.80,8.63
    History2025RevenueTopFive = 16.883,12.02
    History2025RevenueTopFivePriorQuarter = 15.82,12.02
}
$olderRevenue = 9.754,6.086,6.663,7.355,20.248
$oldCycleRevenue = 9.754,6.086,6.663,7.355
$oldCycleEBIT = 1.200,-2.035,-.468,-1.377
$recentQuarterRevenue = 1883,1876,1695,1901,2308
$recentQuarterEBIT = 291,195,-1881,18,176
$historicWafers = @{Peak=[decimal]'4.54'; Trough=[decimal]'1.41'; GB=[decimal]64}
$goodwillImpairmentEarlyCycle = [decimal]2.501
$goodwillImpairmentRecentCycle = [decimal]1830

function Get-Factor([decimal]$factor, [int]$periods) {
    $result = [decimal]1
    for ($i=0; $i -lt $periods; $i++) { $result *= $factor }
    $result
}
function Get-Growth([decimal]$start, [decimal]$end, [int]$periods) {
    $low = [decimal]0
    $high = [decimal]4
    $target = $end/$start
    for ($i=0; $i -lt 60; $i++) {
        $mid = ($low+$high)/2
        if ((Get-Factor $mid $periods) -lt $target) { $low = $mid } else { $high = $mid }
    }
    ($low+$high)/2-1
}
if ((Get-Factor ([decimal]'1.10') 2) -ne [decimal]'1.21' -or
    [decimal]::Round((Get-Growth 100 121 2), 9) -ne [decimal]'.10') { throw 'Arithmetic check failed' }

$nandMarket = [decimal]0
foreach ($point in $marketPoints) { $nandMarket += $point.Revenue/$point.Share }
$roundedNand = [decimal]245
$todayMarket = $nandMarket+$hddMarketApproximation
Write-Output ("Market, NAND and combined: {0:N2}, {1:N2}; trailing share {2:P2}" -f $nandMarket,$todayMarket,($trailingRevenue/$todayMarket))
$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    if ($outcome.ContainsKey('Rev5')) {
        $market10 = $roundedNand*$outcome.NandBits*$outcome.NandPrice+$outcome.HDD+$outcome.AddOn
        Write-Output ("{0} {1:P0}: {2} / {3}; CAGR LTM to P5 {4:P2}, to P10 {5:P2}, P5 to P10 {6:P2}; market {7:N2}; share {8:P2}" -f $outcome.Id,$outcome.Probability,$outcome.Rev5,$outcome.Rev10,(Get-Growth $trailingRevenue $outcome.Rev5 5),(Get-Growth $trailingRevenue $outcome.Rev10 10),(Get-Growth $outcome.Rev5 $outcome.Rev10 5),$market10,($outcome.Rev10/$market10))
    }
}
if ($sum -ne [decimal]1) { throw 'Probabilities do not sum to 1' }
Write-Output "Probability total: $sum"
foreach ($key in $cyclePeakTrough.Keys) {
    $pair = $cyclePeakTrough[$key]
    Write-Output ("{0}: {1:P2}" -f $key,([decimal]$pair[1]/[decimal]$pair[0]-1))
}
Write-Output ("FY22-FY26 / FY23-FY26 historical growth: {0:P2} / {1:P2}" -f (Get-Growth $olderRevenue[0] $olderRevenue[4] 4),(Get-Growth $olderRevenue[1] $olderRevenue[4] 3))
foreach ($series in @(@{Revenue=$oldCycleRevenue; EBIT=$oldCycleEBIT},@{Revenue=$recentQuarterRevenue; EBIT=$recentQuarterEBIT})) {
    $totalRev = [decimal]0
    $totalEBIT = [decimal]0
    for ($i=0; $i -lt $series.Revenue.Count; $i++) {
        $totalRev += [decimal]$series.Revenue[$i]
        $totalEBIT += [decimal]$series.EBIT[$i]
        Write-Output ("Company margin year/quarter {0}: {1:P2}" -f $i,([decimal]$series.EBIT[$i]/[decimal]$series.Revenue[$i]))
    }
    Write-Output ("Revenue-weighted margin: {0:P2}" -f ($totalEBIT/$totalRev))
}


Write-Output ("Historical 512Gb TLC trough USD/GB {0:N3}; decline from 1Q22 {1:P1}" -f ($historicWafers.Trough/$historicWafers.GB),($historicWafers.Trough/$historicWafers.Peak-1))
Write-Output ("Margins after goodwill: FY22-FY25 {0:P2}; 3Q24-3Q25 {1:P2}; most recent trough {2:P2}" -f (([decimal]1.200-2.035-.468-1.377+$goodwillImpairmentEarlyCycle)/29.858),(([decimal]291+195-1881+18+176+$goodwillImpairmentRecentCycle)/9663),(([decimal]-1881+$goodwillImpairmentRecentCycle)/1695))

