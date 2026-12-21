$ErrorActionPreference = 'Stop'

# USD billions. Revenue judgments in ads, non-ad Services, Cloud, and Other Bets.
$baseRevenue = [decimal]471.098
$baseAds = [decimal]323.178
$baseCloud = [decimal]93.169
$fy16Revenue = [decimal]90.272
$fy23Revenue = [decimal]307.394
$fy24Revenue = [decimal]350.018
$fy25Revenue = [decimal]402.836
$priorTtmRevenue = [decimal]289.007 + [decimal]96.469
$currentAdMarket = [decimal]1320
$finalAdMarket = [decimal]2050
$currentCloudMarket = [decimal]850
$finalCloudMarket = [decimal]2400
$cycleDecline = [decimal]0.05
$outcomes = @(
    @{ Id='A'; Probability=[decimal]0.30; Year5=445,95,235,10; Year10=580,135,430,20 }
    @{ Id='B'; Probability=[decimal]0.20; Year5=295,85,235,10; Year10=285,115,430,20 }
    @{ Id='C'; Probability=[decimal]0.10; Year5=350,90,235,10; Year10=405,125,430,20 }
    @{ Id='D'; Probability=[decimal]0.15; Year5=445,95,330,10; Year10=580,135,720,20 }
    @{ Id='E'; Probability=[decimal]0.10; Year5=445,95,175,10; Year10=580,135,285,20 }
    @{ Id='F'; Probability=[decimal]0.10; Year5=510,100,235,10; Year10=735,165,430,20 }
    @{ Id='G'; Probability=[decimal]0.04; Year5=445,95,235,26; Year10=580,135,430,115 }
    @{ Id='H'; Probability=[decimal]0.01 }
)

function Get-CompoundFactor([decimal]$factor, [int]$years) {
    $result = [decimal]1
    for ($year=0; $year -lt $years; $year++) { $result *= $factor }
    return $result
}

function Get-GrowthFactor([decimal]$beginning, [decimal]$ending, [int]$years) {
    $low = [decimal]0
    $high = [decimal]2
    while ((Get-CompoundFactor $high $years) * $beginning -lt $ending) { $high *= 2 }
    for ($i=0; $i -lt 55; $i++) {
        $middle = ($low + $high) / [decimal]2
        if ((Get-CompoundFactor $middle $years) * $beginning -lt $ending) { $low = $middle }
        else { $high = $middle }
    }
    return ($low + $high) / [decimal]2
}

function Get-AnnualGrowth([decimal]$beginning, [decimal]$ending, [int]$years) {
    return [decimal]100 * ((Get-GrowthFactor $beginning $ending $years) - 1)
}

function Get-RevenueTotal($components) {
    $total = [decimal]0
    foreach ($component in $components) { $total += [decimal]$component }
    return $total
}

$knownRate = Get-AnnualGrowth 100 121 2
if ((Get-CompoundFactor ([decimal]1.10) 2) -ne [decimal]1.21 -or
    $knownRate -lt [decimal]9.999999 -or $knownRate -gt [decimal]10.000001) {
    throw 'Known compound calculation failed.'
}

$probabilities = [decimal]0
foreach ($outcome in $outcomes) { $probabilities += $outcome.Probability }
if ($probabilities -ne [decimal]1) { throw 'Probability sum must equal 1.' }

'Historical growth FY16-to-FY25, FY23-to-FY25, FY24-to-FY25, TTM YoY (%): {0:F2} | {1:F2} | {2:F2} | {3:F2}' -f (Get-AnnualGrowth $fy16Revenue $fy25Revenue 9),(Get-AnnualGrowth $fy23Revenue $fy25Revenue 2),(Get-AnnualGrowth $fy24Revenue $fy25Revenue 1),(Get-AnnualGrowth $priorTtmRevenue $baseRevenue 1)
'Current ad and broad cloud share proxies: {0:F2}% | {1:F2}%' -f (100*$baseAds/$currentAdMarket),(100*$baseCloud/$currentCloudMarket)
'Ad and broad cloud market CAGR: {0:F2}% | {1:F2}%' -f (Get-AnnualGrowth $currentAdMarket $finalAdMarket 10),(Get-AnnualGrowth $currentCloudMarket $finalCloudMarket 10)
'Probabilities: {0:F2}' -f $probabilities

foreach ($outcome in $outcomes) {
    if (!$outcome.ContainsKey('Year5')) { continue }
    $year5 = Get-RevenueTotal $outcome.Year5
    $year10 = Get-RevenueTotal $outcome.Year10
    $adTrend = Get-GrowthFactor $baseAds $outcome.Year5[0] 5
    $year2Ads = $baseAds * (Get-CompoundFactor $adTrend 2)
    $year3Ads = $year2Ads * (1 - $cycleDecline)
    '{0}: P5 {1} ({2:F2}%); P10 {3} ({4:F2}%); P5-P10 {5:F2}%; P10 ad {6:F2}% / cloud {7:F2}%; P2 -> P3 ad {8:F1} -> {9:F1}' -f $outcome.Id,$year5,(Get-AnnualGrowth $baseRevenue $year5 5),$year10,(Get-AnnualGrowth $baseRevenue $year10 10),(Get-AnnualGrowth $year5 $year10 5),([decimal]100*$outcome.Year10[0]/$finalAdMarket),([decimal]100*$outcome.Year10[2]/$finalCloudMarket),$year2Ads,$year3Ads
}
