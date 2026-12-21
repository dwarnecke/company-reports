$ErrorActionPreference = 'Stop'

# EIA annual Henry Hub and dry-production series. Tcf and $/MMBtu.
$gasCycles = @(
    @('2014-16', [decimal]25.889605, [decimal]4.37, [decimal]26.592115, [decimal]2.52),
    @('2018-20', [decimal]30.774274, [decimal]3.15, [decimal]33.811129, [decimal]2.03),
    @('2022-24', [decimal]36.254942, [decimal]6.45, [decimal]37.709911, [decimal]2.19)
)
$heatContent = [decimal]1.037
$daysPerYear = [decimal]365
$currentUSVolume = [decimal]113.21
$currentUSPrice = [decimal]3.42
$currentBKVVolume = [decimal]0.7784
$currentRevenue = [decimal]1.412917
$revenue2023 = [decimal]1.012517
$revenue2024 = [decimal]0.830321
$revenue2025 = [decimal]1.150720
$legacyOperatingIncome = @([decimal]304.564, [decimal]157.620, [decimal]-154.801)
$legacyReportedRevenue = @([decimal]1030.522, [decimal]980.230, [decimal]580.981)
$legacyDerivativeGains = @([decimal]-629.701, [decimal]238.743, [decimal]-34.152)

# USD billion at 2026 purchasing power. Columns after ID are own production,
# existing power, other and added power in each period, followed by BKV and U.S.
# dry gas Bcf/d in period 10 and the period-10 Henry Hub anchor.
$outcomes = @(
    @('A', 1.54, .35, .10, 0, 1.67, .41, .12, 0, .97, 132, 3.50, .40),
    @('B', 1.17, .33, .10, 0, 1.17, .35, .10, 0, .83, 122, 2.55, .20),
    @('C', 1.95, .35, .12, 0, 2.20, .38, .12, 0, 1.03, 135, 4.60, .15),
    @('D', 1.54, .35, .10, .55, 1.67, .41, .12, .89, .97, 132, 3.50, .15),
    @('E', .99, .35, .10, 0, 1.06, .41, .10, 0, .79, 132, 3.50, .05)
)
$defaultProbability = [decimal]0.05

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]0
    $upper = [decimal]2
    for ($iteration = 0; $iteration -lt 60; $iteration++) {
        $factor = ($lower + $upper) / 2
        $value = $start
        for ($year = 0; $year -lt $years; $year++) { $value *= $factor }
        if ($value -lt $end) { $lower = $factor } else { $upper = $factor }
    }
    ($lower + $upper) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) {
    throw 'Known compound growth check failed.'
}

foreach ($cycle in $gasCycles) {
    $peak = $cycle[1] * $cycle[2] * $heatContent
    $trough = $cycle[3] * $cycle[4] * $heatContent
    '{0}: ${1:F2}bn to ${2:F2}bn ({3:P1}), price {4:P1}, volume {5:P1}' -f $cycle[0], $peak, $trough, ($trough / $peak - 1), ($cycle[4] / $cycle[2] - 1), ($cycle[3] / $cycle[1] - 1)
}

$marginSum = [decimal]0
$exDerivativeMarginSum = [decimal]0
for ($i = 0; $i -lt 3; $i++) {
    $margin = $legacyOperatingIncome[$i] / $legacyReportedRevenue[$i]
    $adjusted = ($legacyOperatingIncome[$i] - $legacyDerivativeGains[$i]) / ($legacyReportedRevenue[$i] - $legacyDerivativeGains[$i])
    $marginSum += $margin
    $exDerivativeMarginSum += $adjusted
    '{0}: historical GAAP {1:P1}, excluding derivatives {2:P1}' -f (2022 + $i), $margin, $adjusted
}
'Mean of annual operating margins: {0:P1}; excluding derivatives: {1:P1}' -f ($marginSum / 3), ($exDerivativeMarginSum / 3)
'FY 2023-25 ex-derivative growth: {0:P1}, with years of {1:P1} and {2:P1}; TTM vs FY25: {3:P1}' -f (Get-AnnualGrowth $revenue2023 $revenue2025 2), ($revenue2024 / $revenue2023 - 1), ($revenue2025 / $revenue2024 - 1), ($currentRevenue / $revenue2025 - 1)
'Current benchmark gas market ${0:F1}bn; BKV volume share {1:P2}' -f ($currentUSVolume * $daysPerYear * $heatContent * $currentUSPrice / 1000), ($currentBKVVolume / $currentUSVolume)

$probability = $defaultProbability
foreach ($row in $outcomes) {
    $period5 = [decimal]$row[1] + [decimal]$row[2] + [decimal]$row[3] + [decimal]$row[4]
    $period10 = [decimal]$row[5] + [decimal]$row[6] + [decimal]$row[7] + [decimal]$row[8]
    $market = [decimal]$row[10] * $daysPerYear * $heatContent * [decimal]$row[11] / 1000
    $share = [decimal]$row[9] / [decimal]$row[10]
    $probability += [decimal]$row[12]
    '{0}: P5 ${1:F2}bn ({2:P1}), P10 ${3:F2}bn ({4:P1}), P5-P10 {5:P1}; P10 market ${6:F1}bn, share {7:P2}' -f $row[0], $period5, (Get-AnnualGrowth $currentRevenue $period5 5), $period10, (Get-AnnualGrowth $currentRevenue $period10 10), (Get-AnnualGrowth $period5 $period10 5), $market, $share
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
"Probability total: $probability"
