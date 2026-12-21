$ErrorActionPreference = 'Stop'

$cnyPerUsd = [decimal]6.7061
$revenueCnyBillion = [decimal]802.950
$domesticGamesCnyBillion = @(38.2,45.4,47.3,47.6)
$internationalGamesCnyBillion = @(21.1,18.8,18.6,18.9)
$marketingCnyBillion = [decimal]165.901
$gameMarketToday = [decimal]216.9
$chinaAdsNextYear = [decimal]305
$chinaAdsNextYearGrowthFactor = [decimal]1.08
$gameMarketPeriod10 = [decimal]340
$chinaAdsPeriod10 = [decimal]460
$scenarios = @(
    @{ ID = 'A'; Name = 'Core Compounds'; Probability = 0.40; P5 = 190; P10 = 290; Games10 = 85; Ads10 = 90 },
    @{ ID = 'B'; Name = 'Paid AI Scale'; Probability = 0.20; P5 = 230; P10 = 410; Games10 = 105; Ads10 = 115 },
    @{ ID = 'C'; Name = 'Open Checkout'; Probability = 0.10; P5 = 160; P10 = 220; Games10 = 78; Ads10 = 54 },
    @{ ID = 'D'; Name = 'Attention Migrates'; Probability = 0.05; P5 = 145; P10 = 175; Games10 = 67; Ads10 = 35 },
    @{ ID = 'E'; Name = 'Studio Divestiture'; Probability = 0.08; P5 = 175; P10 = 267; Games10 = 68; Ads10 = 92 },
    @{ ID = 'F'; Name = 'Compute Rationing'; Probability = 0.08; P5 = 165; P10 = 235; Games10 = 77; Ads10 = 70 },
    @{ ID = 'G'; Name = 'Contract Rights Break'; Probability = 0.03; P5 = 65; P10 = 85; Games10 = 44; Ads10 = 8 },
    @{ ID = 'H'; Name = 'Creditor Restructuring'; Probability = 0.01 },
    @{ ID = 'I'; Name = 'Game Spending Caps'; Probability = 0.05; P5 = 168; P10 = 238; Games10 = 59; Ads10 = 81 }
)
$historicalRevenue = @(
    @{ Label = 'FY21 to FY25'; Start = 560.118; End = 751.766; Years = 4 },
    @{ Label = 'FY22 to FY25'; Start = 554.552; End = 751.766; Years = 3 },
    @{ Label = 'FY23 to FY25'; Start = 609.015; End = 751.766; Years = 2 },
    @{ Label = 'FY24 to FY25'; Start = 660.257; End = 751.766; Years = 1 }
)

function Get-CompoundRate([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$target = $end / $start
    [decimal]$low = 0
    [decimal]$high = 2
    for ($step = 0; $step -lt 45; $step++) {
        [decimal]$middle = ($low + $high) / 2
        [decimal]$factor = 1
        for ($period = 0; $period -lt $years; $period++) { $factor *= $middle }
        if ($factor -lt $target) { $low = $middle } else { $high = $middle }
    }
    return (($low + $high) / 2) - 1
}
$knownRate = Get-CompoundRate 100 121 2
if ($knownRate -lt [decimal]0.099999999 -or $knownRate -gt [decimal]0.100000001) { throw 'CAGR check failed' }

$chinaAdsToday = $chinaAdsNextYear / $chinaAdsNextYearGrowthFactor
$marketToday = $gameMarketToday + $chinaAdsToday
$marketPeriod10 = $gameMarketPeriod10 + $chinaAdsPeriod10
[decimal]$gameRevenueCny = 0
foreach ($quarter in ($domesticGamesCnyBillion + $internationalGamesCnyBillion)) { $gameRevenueCny += [decimal]$quarter }
$gameRevenue = $gameRevenueCny / $cnyPerUsd
$adRevenue = $marketingCnyBillion / $cnyPerUsd
$start = $revenueCnyBillion / $cnyPerUsd
'Today market: {0:F2}, period 10 {1:F2}, Tencent games {2:F2}, Tencent advertising {3:F2}, total proxy share {4:P2}' -f $marketToday,$marketPeriod10,$gameRevenue,$adRevenue,(($gameRevenue+$adRevenue)/$marketToday)
foreach ($item in $historicalRevenue) {
    '{0}: {1:P2}' -f $item.Label,(Get-CompoundRate $item.Start $item.End $item.Years)
}
[decimal]$probability = 0
foreach ($s in $scenarios) {
    $probability += [decimal]$s.Probability
    if ($null -eq $s.P5) { continue }
    $relevantRevenue = [decimal]$s.Games10 + [decimal]$s.Ads10
    if ($relevantRevenue / [decimal]$s.P10 -le [decimal]0.5) { throw "Market coverage is below half for $($s.ID)" }
    '{0} {1}: P5 {2}, P10 {3}, CAGRs {4:P2} / {5:P2} / {6:P2}, share {7:P2}' -f $s.ID,$s.Name,$s.P5,$s.P10,(Get-CompoundRate $start $s.P5 5),(Get-CompoundRate $start $s.P10 10),(Get-CompoundRate $s.P5 $s.P10 5),($relevantRevenue/$marketPeriod10)
}
if ($probability -ne [decimal]1) { throw "Probabilities sum to $probability" }
"Probability sum: $probability"
