$ErrorActionPreference = 'Stop'
$ttmSales = [decimal]93.468
$worldCrush = [decimal]610.53
$bungeSoyProcessed = @([decimal]41.013, [decimal]34.026, [decimal]29.553)
$bungeSoftseedProcessed = @([decimal]10.751, [decimal]10.377, [decimal]7.270)
$cycleDrawdown = [decimal]0.24
$periods = [ordered]@{
    A = @{ Volume5 = 1.05; Mix5 = 1.05; Volume10 = 1.12; Mix10 = 1.13; PreTrough = 97; Crush = 675; Throughput = 66; Probability = 0.55 }
    B = @{ Volume5 = 1.10; Mix5 = 1.09; Volume10 = 1.23; Mix10 = 1.20; PreTrough = 105; Crush = 710; Throughput = 77; Probability = 0.20 }
    C = @{ Volume5 = 1.03; Mix5 = 1.00; Volume10 = 1.05; Mix10 = 1.07; PreTrough = 93; Crush = 650; Throughput = 61; Probability = 0.15 }
    D = @{ Volume5 = 0.96; Mix5 = 1.05; Volume10 = 0.99; Mix10 = 1.16; PreTrough = 91; Crush = 675; Throughput = 55; Probability = 0.09 }
}
$defaultProbability = [decimal]0.01
$historicalSales = @(@(45743, 53108, 6), @(41404, 53108, 4), @(93932, 89507, 1), @(89507, 93468, 1))

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]0
    $upper = [decimal]2
    for ($step = 0; $step -lt 60; $step++) {
        $candidate = ($lower + $upper) / 2
        $value = $start
        for ($year = 0; $year -lt $years; $year++) { $value *= $candidate }
        if ($value -gt $end) { $upper = $candidate } else { $lower = $candidate }
    }
    ($lower + $upper) / 2 - 1
}
$check = Get-AnnualGrowth 100 121 2
if ($check -lt [decimal]0.09999999 -or $check -gt [decimal]0.10000001) { throw 'Growth check failed.' }
$currentBungeCrush = $bungeSoyProcessed[0] + $bungeSoyProcessed[1] - $bungeSoyProcessed[2] +
    $bungeSoftseedProcessed[0] + $bungeSoftseedProcessed[1] - $bungeSoftseedProcessed[2]
'Current crush: {0:F3} Mt, {1:P1} of world major-oilseed crush' -f $currentBungeCrush, ($currentBungeCrush / $worldCrush)
$sum = $defaultProbability
foreach ($id in $periods.Keys) {
    $path = $periods[$id]
    $sum += [decimal]$path.Probability
    $year5 = [decimal]::Round($ttmSales * [decimal]$path.Volume5 * [decimal]$path.Mix5)
    $year10 = [decimal]::Round($ttmSales * [decimal]$path.Volume10 * [decimal]$path.Mix10)
    '{0}: period-5 ${1}bn, period-10 ${2}bn, CAGRs {3:P1}/{4:P1}/{5:P1}, period-3 sales ${6:F0}bn, period-10 crush share {7:P1}' -f
        $id, $year5, $year10, (Get-AnnualGrowth $ttmSales $year5 5), (Get-AnnualGrowth $ttmSales $year10 10),
        (Get-AnnualGrowth $year5 $year10 5), ([decimal]$path.PreTrough * (1 - $cycleDrawdown)),
        ([decimal]$path.Throughput / $path.Crush)
}
if ($sum -ne 1) { throw 'Outcome probabilities do not sum to one.' }
'Probability sum: {0:F2}' -f $sum
foreach ($period in $historicalSales) {
    '{0} to {1} over {2} year(s): {3:P1}' -f $period[0], $period[1], $period[2], (Get-AnnualGrowth $period[0] $period[1] $period[2])
}
