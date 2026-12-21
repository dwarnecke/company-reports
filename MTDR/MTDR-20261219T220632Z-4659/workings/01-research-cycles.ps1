$ErrorActionPreference = 'Stop'

# EIA annual WTI ($/bbl), Henry Hub ($/MMBtu), U.S. crude production (kb/d),
# marketed gas production (million cubic feet). Rounded gas heat conversion 1 MMBtu/Mcf.
$marketInputs = @(
    @(2014,93.17,4.37,8781,27497754), @(2015,48.66,2.62,9433,28772044),
    @(2016,43.29,2.52,8859,28400049), @(2017,50.80,2.99,9374,29237825),
    @(2018,65.23,3.15,10972,33008867), @(2019,56.99,2.56,12335,36446918),
    @(2020,39.16,2.03,11349,36520826), @(2021,68.13,3.89,11324,37337860),
    @(2022,94.90,6.45,12026,39329457), @(2023,77.58,2.53,12972,41037735),
    @(2024,76.63,2.19,13267,41347917), @(2025,65.39,3.52,13662,43434963)
)
# Matador 2016, 2020, 2022, 2023 and 2025 10-K statements of operations ($000).
$cycleInputs = @(
    @{ Cycle='2014-16'; Years=@(2014,2015,2016); Sales=@(432249,318033,264422); EBIT=@(180331,-806662,-177167); Ceiling=@(0,801166,158633) },
    @{ Cycle='2019-20'; Years=@(2019,2020); Sales=@(983670,862126); EBIT=@(235480,-521499); Ceiling=@(0,684743) },
    @{ Cycle='2022-24'; Years=@(2022,2023,2024); Sales=@(3058025,2806785,3504981); EBIT=@(1759270,1209322,1434698); Ceiling=@(0,0,0) }
)
$peerMargins = @(
    @{ Name='EOG 2014-16'; Revenue=@(18035340,7650632); Ebit=@(5241823,-1225281); Impairment=@(0,0) },
    @{ Name='Diamondback 2019-20'; Revenue=@(3964,2813); Ebit=@(695,-5476); Impairment=@(790,6021) },
    @{ Name='Diamondback 2022-24'; Revenue=@(9643,11066); Ebit=@(6508,4396); Impairment=@(0,0) }
)

function Get-CombustionOutputValue([decimal]$oilPrice, [decimal]$gasPrice, [decimal]$oilKbD, [decimal]$gasMMcf, [int]$days) {
    return ($oilPrice * $oilKbD * $days + $gasPrice * $gasMMcf) / 1000000
}
if ((Get-CombustionOutputValue 10 2 100 500 365) -ne [decimal]0.366) { throw 'Output value check failed.' }

$output = @{}
foreach ($record in $marketInputs) {
    $year = [int]$record[0]
    $days = if ([datetime]::IsLeapYear($year)) { 366 } else { 365 }
    $output[$year] = Get-CombustionOutputValue $record[1] $record[2] $record[3] $record[4] $days
    '{0}: upstream commodity value ${1:N1}bn' -f $year,$output[$year]
}
foreach ($cycle in $cycleInputs) {
    $first = $cycle.Years[0]
    $last = $cycle.Years[-1]
    $reported = for ($yearIndex = 0; $yearIndex -lt $cycle.Years.Count; $yearIndex++) {
        100 * [decimal]$cycle.EBIT[$yearIndex] / [decimal]$cycle.Sales[$yearIndex]
    }
    $adjusted = for ($yearIndex = 0; $yearIndex -lt $cycle.Years.Count; $yearIndex++) {
        100 * ([decimal]$cycle.EBIT[$yearIndex] + [decimal]$cycle.Ceiling[$yearIndex]) / [decimal]$cycle.Sales[$yearIndex]
    }
    [decimal]$reportedSum = 0
    [decimal]$adjustedSum = 0
    foreach ($value in $reported) { $reportedSum += $value }
    foreach ($value in $adjusted) { $adjustedSum += $value }
    $troughChange = 100 * ($output[$last] / $output[$first] - 1)
    '{0}: upstream change {1:N1}%; MTDR peak/trough/average {2:N1}/{3:N1}/{4:N1}%; ceiling-adjusted {5:N1}/{6:N1}/{7:N1}%' -f
        $cycle.Cycle, $troughChange, $reported[0], $reported[-1], ($reportedSum / $reported.Count),
        $adjusted[0], $adjusted[-1], ($adjustedSum / $adjusted.Count)
}
foreach ($peer in $peerMargins) {
    $peak = 100 * [decimal]$peer.Ebit[0] / [decimal]$peer.Revenue[0]
    $trough = 100 * [decimal]$peer.Ebit[1] / [decimal]$peer.Revenue[1]
    '{0}: reported peer margin {1:N1}% to {2:N1}%' -f $peer.Name, $peak, $trough
    if ($peer.Impairment[1] -gt 0) {
        $peakAdjusted = 100 * ([decimal]$peer.Ebit[0] + $peer.Impairment[0]) / [decimal]$peer.Revenue[0]
        $troughAdjusted = 100 * ([decimal]$peer.Ebit[1] + $peer.Impairment[1]) / [decimal]$peer.Revenue[1]
        '{0}: margin excluding property impairment {1:N1}% to {2:N1}%' -f $peer.Name, $peakAdjusted, $troughAdjusted
    }
}
