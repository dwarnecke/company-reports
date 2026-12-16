$ErrorActionPreference = 'Stop'
$fx = [decimal]6.7061
# RMB billions. Sep 2026 TTM group revenue. Ad and AI infrastructure use rounded quarterly management data.
$revenueNow = [decimal]126.947
$adsNow = [decimal]15.1 + [decimal]12.6 + [decimal]13.1 + [decimal]11.9
$cloudNow = [decimal]5.8 + [decimal]8.8 + [decimal]7.3 + [decimal]8.2
$history = @(@('2019 to TTM',107.413,7), @('2023 to TTM',134.598,3)) # approximate years
# Chinese broad advertising, digital-only advertising, cloud incl. private cloud plus legacy incremental spend.
$adsMarketNow = [decimal]1118.44
$digitalAdMarketNow = [decimal]836.26
$adsMarketGrowth = [decimal]0.04
$publishedCloud2026 = [decimal]1398.6
$incrementalLegacyNow = [decimal]250
$cloudMarket10 = [decimal]4850 # 4,600 cloud plus 250 incremental legacy
$taxiMarketRidesNow = [decimal]27.25 * 4 / 3
$taxiMarketRides10 = [decimal]50
$taxiRidesNow = [decimal]0.0032 * 4 # Q1 publicly reported driverless operational ride pace, billions
$retainedFare = [decimal]20 # RMB per completed ride equivalent, judgment
# Middle case, RMB billions. Arrays are ads, cloud infra, net other incl. iQIYI, incremental Apollo Go in E.
$outcomes = @(
    @{Id='A'; Probability=[decimal]0.20; P5=@(62,45,52,0); P10=@(78,65,57,0)}
    @{Id='B'; Probability=[decimal]0.15; P5=@(62,95,54,0); P10=@(78,190,64,0)}
    @{Id='C'; Probability=[decimal]0.30; P5=@(30,45,47,0); P10=@(24,65,50,0)}
    @{Id='D'; Probability=[decimal]0.25; P5=@(30,95,51,0); P10=@(24,190,56,0)}
    @{Id='E'; Probability=[decimal]0.05; P5=@(30,47,45,9); P10=@(24,60,46,75)}
    @{Id='F'; Probability=[decimal]0.04; P5=@(7,46,11,0); P10=@(9,82,14,0)}
    @{Id='G'; Probability=[decimal]0.01; P5=$null; P10=$null}
)

function Sum-Decimal($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

function Compound([decimal]$initial, [decimal]$growth, [int]$years) {
    [decimal]$value = $initial
    for ($year = 1; $year -le $years; $year++) { $value *= (1 + $growth) }
    return $value
}

function Get-Cagr([decimal]$initial, [decimal]$end, [int]$years) {
    [decimal]$lower = -1
    [decimal]$upper = 2
    for ($step = 0; $step -lt 70; $step++) {
        $growth = ($lower + $upper) / 2
        if ((Compound $initial $growth $years) -lt $end) { $lower = $growth }
        else { $upper = $growth }
    }
    return ($lower + $upper) / 2
}

if ((Compound 100 ([decimal]0.1) 2) -ne [decimal]121) { throw 'Compound check failed' }
if ((Sum-Decimal ($outcomes | ForEach-Object { $_.Probability })) -ne 1) { throw 'Probabilities do not sum to 1' }
$adsMarket10 = Compound $adsMarketNow $adsMarketGrowth 10
$cloudMarketNow = $publishedCloud2026 + $incrementalLegacyNow
'China advertising, USD bn today and P10: {0:N2}, {1:N2}. Today digital only USD bn: {2:N2}.' -f ($adsMarketNow/$fx), ($adsMarket10/$fx), ($digitalAdMarketNow/$fx)
'Cloud plus legacy, USD bn today and P10: {0:N2}, {1:N2}. Cloud-only today USD bn: {2:N2}.' -f ($cloudMarketNow/$fx), ($cloudMarket10/$fx), ($publishedCloud2026/$fx)
'Ad and cloud today USD bn: {0:N2}, {1:N2}; broad spend shares: {2:P2}, {3:P2}.' -f ($adsNow/$fx), ($cloudNow/$fx), ($adsNow/$adsMarketNow), ($cloudNow/$cloudMarketNow)
'Taxi trips, billions today and P10: {0:N2}, {1:N2}, Baidu operational ride share proxy today: {2:P3}.' -f $taxiMarketRidesNow, $taxiMarketRides10, ($taxiRidesNow/$taxiMarketRidesNow)
'Group P0 proxy CAGR, FY2019 and FY2023 about 7 and 3 years: {0:P2}, {1:P2}.' -f (Get-Cagr $history[0][1] $revenueNow $history[0][2]), (Get-Cagr $history[1][1] $revenueNow $history[1][2])
'| ID | P5 USD bn | P10 USD bn | P0 to P5 CAGR | P0 to P10 CAGR | P5 to P10 CAGR | P10 ad share | P10 cloud share |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) { continue }
    $p5 = Sum-Decimal $outcome.P5
    $p10 = Sum-Decimal $outcome.P10
    '| {0} | {1:N2} | {2:N2} | {3:P1} | {4:P1} | {5:P1} | {6:P2} | {7:P2} |' -f $outcome.Id, ($p5/$fx), ($p10/$fx), (Get-Cagr $revenueNow $p5 5), (Get-Cagr $revenueNow $p10 10), (Get-Cagr $p5 $p10 5), ([decimal]$outcome.P10[0]/$adsMarket10), ([decimal]$outcome.P10[1]/$cloudMarket10)
    ('  ' + $outcome.Id + ' components ads/cloud/other/incremental Apollo (USD bn, P5 then P10): ' +
        (($outcome.P5 | ForEach-Object { '{0:N2}' -f ([decimal]$_/$fx) }) -join '/') + ' -> ' +
        (($outcome.P10 | ForEach-Object { '{0:N2}' -f ([decimal]$_/$fx) }) -join '/'))
}
$apollo = $outcomes | Where-Object { $_.Id -eq 'E' }
'E P5 and P10 paid rides, billions: {0:N2}, {1:N2}. P10 domestic addressable-market share proxy: {2:P1}.' -f ([decimal]$apollo.P5[3]/$retainedFare), ([decimal]$apollo.P10[3]/$retainedFare), ([decimal]$apollo.P10[3]/$retainedFare/$taxiMarketRides10)
