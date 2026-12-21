$ErrorActionPreference = 'Stop'

# USD billions except EPS. MarketScreener, Adobe projected income statement,
# annual and quarterly net income and sales, retrieved 2026-12-19.
$fiscalRevenue = @{ 2027 = 28.037; 2028 = 29.441 }
$fiscalIncome = @{ 2027 = 7.929; 2028 = 8.413 }
$quarterRevenue = @{ 2027 = 7.323; 2028 = 7.179 }
$quarterIncome = @{ 2027 = 2.188; 2028 = 2.066 }
$dilutedShares = 0.385
$extraWeekRevenue = 0.520
$regularDaysInQuarter = 91
$elapsedRegularDays = @{ 2027 = 22; 2028 = 16; 2029 = 18 }

$quarterRevenue[2029] = $quarterRevenue[2028] * $fiscalRevenue[2028] / $fiscalRevenue[2027]
$quarterIncome[2029] = $quarterIncome[2028] * $fiscalIncome[2028] / $fiscalIncome[2027]
$quarterIncome[2027] -= $extraWeekRevenue * $quarterIncome[2027] / $quarterRevenue[2027]
$quarterRevenue[2027] -= $extraWeekRevenue
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-comparison.csv')

$rows = foreach ($period in 1..2) {
    $year = 2026 + $period
    $nextYear = $year + 1
    $exclude = $elapsedRegularDays[$year] / $regularDaysInQuarter
    $include = $elapsedRegularDays[$nextYear] / $regularDaysInQuarter
    $revenue = $fiscalRevenue[$year] - $exclude * $quarterRevenue[$year] + $include * $quarterRevenue[$nextYear]
    $income = $fiscalIncome[$year] - $exclude * $quarterIncome[$year] + $include * $quarterIncome[$nextYear]
    [pscustomobject]@{ P = $period; Series = 'Consensus calendar bridge'; Revenue = $revenue; NetIncome = $income; EPS = $income / $dilutedShares }
    $model | Where-Object { [int]$_.P -eq $period }
}
$table = @('| Period | Series | Revenue | Net income | EPS |', '|---|---|---:|---:|---:|')
$table += $rows | ForEach-Object {
    '| {0} | {1} | {2:F3} | {3:F3} | {4:F2} |' -f $_.P, $_.Series, [double]$_.Revenue, [double]$_.NetIncome, [double]$_.EPS
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$table
