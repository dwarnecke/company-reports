$ErrorActionPreference = 'Stop'
$cnyPerUsd = [decimal]6.70269
$baseRevenue = [decimal]802950 / $cnyPerUsd / 1000
$historicalRevenue = @(377289, 482064, 560118, 554552, 609015, 660257, 751766, 802950)
$chinaGamesToday = [decimal]371.419 / $cnyPerUsd
$chinaGamesTencentToday = [decimal]178.5 / $cnyPerUsd
$gamesToday = [decimal]213.9
$gamesTencentToday = [decimal]255.9 / $cnyPerUsd
$advertisingToday = [decimal]330
$advertisingTencentToday = [decimal]165901 / $cnyPerUsd / 1000
$advertisingRegulator2025 = [decimal]2050.21 / $cnyPerUsd
$cloudToday = [decimal]65
$cloudShareToday = [decimal]0.10

# Judgments. Revenue rows are games, social, marketing, FinTech/Business, and Others.
# Period 10 also gives domestic games, mainland cloud, and each market's denominator.
$outcomes = [ordered]@{
    A = @{ P = [decimal]0.40; Five = @(51,22,36,51,2); Ten = @(61,25,48,66,2); ChinaGames = 36; Cloud = 19; Markets = @(335,77,500,200) }
    B = @{ P = [decimal]0.20; Five = @(54,24,47,68,2); Ten = @(66,29,72,112,3); ChinaGames = 38; Cloud = 46; Markets = @(335,77,550,250) }
    C = @{ P = [decimal]0.10; Five = @(66,23,38,54,2); Ten = @(85,25,51,69,2); ChinaGames = 37; Cloud = 21; Markets = @(335,77,500,200) }
    D = @{ P = [decimal]0.10; Five = @(45,18,24,41,2); Ten = @(52,17,27,49,2); ChinaGames = 32; Cloud = 15; Markets = @(335,77,500,200) }
    E = @{ P = [decimal]0.05; Five = @(36,21,32,49,2); Ten = @(39,24,42,63,2); ChinaGames = 19; Cloud = 18; Markets = @(318,60,500,200) }
    F = @{ P = [decimal]0.04; Five = @(46,21,31,43,2); Ten = @(54,24,38,52,2); ChinaGames = 33; Cloud = 10; Markets = @(335,77,500,165) }
    G = @{ P = [decimal]0.03; Five = @(39,21,35,48,2); Ten = @(47,24,46,61,2); ChinaGames = 35; Cloud = 17; Markets = @(335,77,500,200) }
    H = @{ P = [decimal]0.05; Five = @(36,21,34,50,2); Ten = @(40,23,46,64,2); ChinaGames = 24; Cloud = 18; Markets = @(335,77,500,200) }
    I = @{ P = [decimal]0.02; Five = @(49,21,35,49,2); Ten = @(58,24,46,63,2); ChinaGames = 34; Cloud = 18; Markets = @(335,77,500,200) }
    J = @{ P = [decimal]0.01 }
}
function Add-Decimal($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}
function Measure-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $lower = [decimal]0
    $upper = [decimal]2
    for ($iteration = 0; $iteration -lt 40; $iteration++) {
        $guess = ($lower + $upper) / [decimal]2
        $accumulated = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $accumulated *= $guess }
        if ($accumulated -lt $target) { $lower = $guess } else { $upper = $guess }
    }
    (($lower + $upper) / [decimal]2) - [decimal]1
}
$knownCagr = Measure-Cagr 100 121 2
if ($knownCagr -lt [decimal]0.099999 -or $knownCagr -gt [decimal]0.100001) {
    throw 'Known CAGR test failed.'
}
$totalProbability = Add-Decimal @($outcomes.Values | ForEach-Object { $_.P })
if ($totalProbability -ne [decimal]1) { throw "Probabilities total $totalProbability" }
"Current market USD bn and revenue proxies: global games {0:N2} / {1:P1}; mainland games {2:N2} / {3:P1}; broad advertising {4:N0} / {5:P1}; mainland cloud {6:N0} / {7:P1}" -f
    $gamesToday, ($gamesTencentToday / $gamesToday), $chinaGamesToday, ($chinaGamesTencentToday / $chinaGamesToday),
    $advertisingToday, ($advertisingTencentToday / $advertisingToday), $cloudToday, $cloudShareToday
"Mainland 2025 ad-business revenue, USD bn: {0:N2}" -f $advertisingRegulator2025
"Historical revenue FY19-FY25 CAGR {0:P1}; FY22-FY25 {1:P1}; FY23-FY25 {2:P1}; TTM growth YoY {3:P1}" -f
    (Measure-Cagr $historicalRevenue[0] $historicalRevenue[6] 6), (Measure-Cagr $historicalRevenue[3] $historicalRevenue[6] 3),
    (Measure-Cagr $historicalRevenue[4] $historicalRevenue[6] 2), ([decimal]$historicalRevenue[7]/[decimal](557395 + 172446)-1)
foreach ($entry in $outcomes.GetEnumerator()) {
    $case = $entry.Value
    if ($entry.Key -eq 'J') { 'J: distress, no going-concern revenue'; continue }
    $p5 = Add-Decimal $case.Five
    $p10 = Add-Decimal $case.Ten
    "{0} | {1} | {2} | {3:P1}/{4:P1}/{5:P1} | {6:P1}/{7:P1}/{8:P1}/{9:P1} | revenue covered {10:P1}" -f
        $entry.Key, $p5, $p10, (Measure-Cagr $baseRevenue $p5 5), (Measure-Cagr $baseRevenue $p10 10), (Measure-Cagr $p5 $p10 5),
        ([decimal]$case.Ten[0]/[decimal]$case.Markets[0]), ([decimal]$case.ChinaGames/[decimal]$case.Markets[1]),
        ([decimal]$case.Ten[2]/[decimal]$case.Markets[2]), ([decimal]$case.Cloud/[decimal]$case.Markets[3]),
        (([decimal]$case.Ten[0] + [decimal]$case.Ten[2] + [decimal]$case.Cloud) / $p10)
}
