$ErrorActionPreference = 'Stop'
$usdPerCad = [decimal]1.0704 / [decimal]1.5461
$ttm = ([decimal]3481933 + 2278201 - 2281003) * $usdPerCad / 1000
$worldToday = [decimal]179
$todayDelivered = [decimal]30
$todayTermPrice = [decimal]98.5
# Judgment inputs. Probability, P5 lbs / price / fuel and other / attributable WEC,
# P10 same four inputs, P10 world lbs / equilibrium price. USD and pounds in millions where relevant.
$outcomes = [ordered]@{
    A = @([decimal]0.35,32,78,480,2900,34,82,580,3350,215,85)
    B = @([decimal]0.20,30,58,400,2900,29,60,450,3350,205,60)
    C = @([decimal]0.15,34,98,590,2900,37,112,680,3350,250,115)
    D = @([decimal]0.10,32,78,480,3650,34,82,580,4900,215,85)
    E = @([decimal]0.02,28,78,480,2900,26,82,580,3350,215,85)
    F = @([decimal]0.02,32,78,480,2700,34,82,580,2650,215,85)
    G = @([decimal]0.02,32,78,480,0,34,82,580,0,215,85)
    H = @([decimal]0.01)
    I = @([decimal]0.05,32,78,480,2900,34,82,580,3350,215,85)
    J = @([decimal]0.05,32,78,480,2900,34,82,900,3350,215,85)
    K = @([decimal]0.01,32,78,270,2900,34,82,420,3350,215,85)
    L = @([decimal]0.02,31,78,480,2900,33,82,580,3350,215,85)
}
function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $low = [decimal]-1
    $high = [decimal]1
    for ($i = 0; $i -lt 90; $i++) {
        $mid = ($low + $high) / 2
        $value = $start
        for ($year = 0; $year -lt $years; $year++) { $value *= (1 + $mid) }
        if ($value -lt $end) { $low = $mid } else { $high = $mid }
    }
    ($low + $high) / 2
}
if ((Get-AnnualGrowth 100 121 2).ToString('F6') -ne '0.100000') { throw 'Known growth calculation failed' }
$probability = [decimal]0
foreach ($v in $outcomes.Values) { $probability += $v[0] }
if ($probability -ne 1) { throw 'Probabilities must sum to 1' }
$sizeTable = @(
    '| ID | P5 consolidated, USDm | P10 consolidated, USDm | 5Y, 10Y CAGR | P5, P10 WEC share revenue, USDm | P10 world market, USDm | P10 merchant volume share |'
    '|---|---:|---:|---|---|---:|---:|'
    foreach ($entry in $outcomes.GetEnumerator()) {
        $v = $entry.Value
        if ($v.Count -eq 1) { '| H | n/a | n/a | n/a | n/a | n/a | n/a |'; continue }
        $p5 = [decimal]$v[1] * $v[2] + $v[3]
        $p10 = [decimal]$v[5] * $v[6] + $v[7]
        $growth5 = Get-AnnualGrowth $ttm $p5 5
        $growth10 = Get-AnnualGrowth $ttm $p10 10
        '| {0} | {1} | {2} | {3:P1}, {4:P1} | {5}, {6} | {7} | {8:P1} |' -f $entry.Key,$p5,$p10,$growth5,$growth10,$v[4],$v[8],($v[9]*$v[10]),([decimal]$v[5]/$v[9])
    }
)
$sizeTable | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '01-research-size.md')
Write-Output $sizeTable
'Current market {0}m USD and volume share {1:P1}' -f ($worldToday * $todayTermPrice), ($todayDelivered / $worldToday)
'FY23-FY25 nominal revenue CAGR {0:P1}' -f (Get-AnnualGrowth 2587758 3481933 2)
'FY15-TTM nominal revenue CAGR {0:P1}' -f (Get-AnnualGrowth 2754378 (3481933+2278201-2281003) 11)


