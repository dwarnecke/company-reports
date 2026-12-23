[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# USD billions. Company historical numbers from filed statements; remaining inputs are research judgments.
$trailingRevenue = 45.309
$latestFiscalRevenue = 41.525
$priorFiscalRevenue = 37.895
$fiscal24Revenue = 34.857
$fiscal22Revenue = 26.492
$lastInterimRevenue = 11.630
$lastInterimInformaticaRevenue = 0.470
$comparableInterimRevenue = 10.259
$fiscal26CoreProducts = @(9.028, 9.818, 5.428)
$idcSalesforceShare = 0.20
$usRepJobsMillions = 2.7
$medianHourlyWages = 21.53
$hoursInFullTimeEquivalent = 2080
# CRM applications (cloud and on-prem), adjoining workflows/data software and uncovered internal/manual spending.
$marketToday = @(130, 70, 50)
$marketTenBase = @(220, 125, 120)
$marketTenUpside = @(235, 145, 155)
# ID, midpoint period 5 and period 10 revenue, period 10 market components, decimal probability.
$outcomes = @(
    @('A', 66, 90, $marketTenBase, [decimal]0.50),
    @('B', 76, 125, $marketTenUpside, [decimal]0.25),
    @('C', 46, 52, $marketTenBase, [decimal]0.15),
    @('D', 56, 74, $marketTenBase, [decimal]0.04),
    @('E', $null, $null, $marketTenBase, [decimal]0.01),
    @('F', 64, 87, $marketTenBase, [decimal]0.05)
)

$today = ($marketToday | Measure-Object -Sum).Sum
$sum = [decimal]0
'| ID | Period-5 revenue | Period-10 revenue | Market today to period 10 | Company share today to period 10 | Revenue CAGRs years 0-5 / 5-10 / 0-10 | Market CAGR |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $sum += $outcome[4]
    $ten = ($outcome[3] | Measure-Object -Sum).Sum
    $currentShare = $trailingRevenue/$today
    $marketGrowth = [Math]::Pow($ten/$today, 0.1)-1
    if ($null -eq $outcome[1]) {
        '| {0} | n/a | n/a | ${1:N0}B to ${2:N0}B | {3:P1} to n/a | n/a | {4:P1} |' -f $outcome[0], $today, $ten, $currentShare, $marketGrowth
        continue
    }
    $earlyGrowth = [Math]::Pow($outcome[1]/$trailingRevenue, 0.2)-1
    $lateGrowth = [Math]::Pow($outcome[2]/$outcome[1], 0.2)-1
    $fullGrowth = [Math]::Pow($outcome[2]/$trailingRevenue, 0.1)-1
    '| {0} | ${1:N0}B | ${2:N0}B | ${3:N0}B to ${4:N0}B | {5:P1} to {6:P1} | {7:P1} / {8:P1} / {9:P1} | {10:P1} |' -f $outcome[0], $outcome[1], $outcome[2], $today, $ten, $currentShare, ($outcome[2]/$ten), $earlyGrowth, $lateGrowth, $fullGrowth, $marketGrowth
}
if ($sum -ne 1) { throw "Probabilities sum to $sum" }
''
'Probability sum: {0:F2}' -f $sum
'FY26 reported growth: {0:P1}; FY24-FY26 CAGR: {1:P1}; FY22-FY26 CAGR: {2:P1}' -f ($latestFiscalRevenue/$priorFiscalRevenue-1), ([Math]::Pow($latestFiscalRevenue/$fiscal24Revenue, 0.5)-1), ([Math]::Pow($latestFiscalRevenue/$fiscal22Revenue, 0.25)-1)
'Latest quarter total and ex-Informatica year-over-year growth: {0:P1}, {1:P1}' -f ($lastInterimRevenue/$comparableInterimRevenue-1), (($lastInterimRevenue-$lastInterimInformaticaRevenue)/$comparableInterimRevenue-1)
'Core revenue divided by IDC share, narrow software-market cross-check: ${0:N1}B' -f (($fiscal26CoreProducts | Measure-Object -Sum).Sum/$idcSalesforceShare)
'Illustrative US service-representative wage pool, USD B: {0:N0}' -f ($usRepJobsMillions*$medianHourlyWages*$hoursInFullTimeEquivalent/1000)
