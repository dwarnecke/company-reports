$ErrorActionPreference = 'Stop'
$cnyPerUsd = [decimal]6.70269

# Older financial statement inputs, CNY million. Operating profit in FY21 is the later recast.
$historical = [ordered]@{
    FY21 = @(560118, 124656, 227810, 57670, 33392, 22222, 29302, 31159, 21944, 50091, 51880, 175186)
    FY20 = @(482064, 184237, 160125, 50774, 33960, 13745, 34070, 27182, 15097, 30533, 38972, 194119)
    FY19 = @(377289, 118694, 95888, 44673, 32369, 10500, 22766, 29866, 428, 14904, 30387, 148590)
}
$workingCash = [ordered]@{
    FY21 = @(-4026, 1297, -17782, 20598, -1184, -305, 2293)
    FY20 = @(-7530, -95, 117, 13033, 2828, 886, 18184)
    FY19 = @(-6037, -394, -3953, 6445, 7022, 193, 12054)
}
$mainlandGamesCnyBillion = @(296.513, 265.884, 302.964, 350.789, 371.419)
$mainlandPlayersMillion = @(666.24, 664.07)
$usGamesOriginal = @(16.9, 14.8, 15.4)
$usGamesVolumeMillion = @(267.4, 188)
$usBoxRevenue = @(10.05, 7.08)
$gameMargin = @(([decimal]124656/560118), ([decimal]110827/554552), ([decimal]160074/609015))
$usOldMargin = @(([decimal]9838.213/19646.031), ([decimal]12253.6/28496.1), ([decimal]15479.4/43893.7))
$chinaAdRecent = @([decimal]0.882, [decimal]1.06, [decimal]1.016)
$chinaAdEarlier = @([decimal]0.884, [decimal]1.112)

if ([decimal]100 / [decimal]200 -ne [decimal]0.5) { throw 'Known ratio test failed.' }
foreach ($row in $historical.GetEnumerator()) {
    $values = foreach ($item in $row.Value) { if ($item) { '{0:N2}' -f ([decimal]$item / $cnyPerUsd / 1000) } else { 'ND' } }
    $workingCapital = [decimal]0
    foreach ($cashChange in $workingCash[$row.Key]) { $workingCapital -= [decimal]$cashChange }
    "{0}: {1}; WC investment {2:N2}" -f $row.Key, ($values -join ' | '), ($workingCapital / $cnyPerUsd / 1000)
}
$gameRevenuesUsd = $mainlandGamesCnyBillion | ForEach-Object { '{0:N2}' -f ([decimal]$_ / $cnyPerUsd) }
"China games USD bn: {0}" -f ($gameRevenuesUsd -join ', ')
"China games drawdown: {0:P2}; participation {1:P2}; spend per player {2:P2}" -f ([decimal]$mainlandGamesCnyBillion[1]/[decimal]$mainlandGamesCnyBillion[0]-1),
    ([decimal]$mainlandPlayersMillion[1]/[decimal]$mainlandPlayersMillion[0]-1),
    (([decimal]$mainlandGamesCnyBillion[1]/[decimal]$mainlandPlayersMillion[1])/([decimal]$mainlandGamesCnyBillion[0]/[decimal]$mainlandPlayersMillion[0])-1)
"US original content drawdown: {0:P2}; boxed units {1:P2}; implied boxed price/mix {2:P2}" -f ([decimal]$usGamesOriginal[1]/[decimal]$usGamesOriginal[0]-1),
    ([decimal]$usGamesVolumeMillion[1]/[decimal]$usGamesVolumeMillion[0]-1),
    (([decimal]$usBoxRevenue[1]/[decimal]$usGamesVolumeMillion[1])/([decimal]$usBoxRevenue[0]/[decimal]$usGamesVolumeMillion[0])-1)
"21-23 Tencent operating margins: {0:P2}, {1:P2}, {2:P2}; average {3:P2}" -f $gameMargin[0], $gameMargin[1], $gameMargin[2], (($gameMargin[0]+$gameMargin[1]+$gameMargin[2])/3)
"10-12 Tencent operating margins: {0:P2}, {1:P2}, {2:P2}; average {3:P2}" -f $usOldMargin[0], $usOldMargin[1], $usOldMargin[2], (($usOldMargin[0]+$usOldMargin[1]+$usOldMargin[2])/3)
"2024 CTR index vs 2021: {0:P2}; 2021 vs 2019: {1:P2}" -f ($chinaAdRecent[0]*$chinaAdRecent[1]*$chinaAdRecent[2]-1), ($chinaAdEarlier[0]*$chinaAdEarlier[1]-1)
