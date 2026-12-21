$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# MarketScreener projected income statement and quarterly results, retrieved 2026-12-20.
# Each pair is reported-style revenue and net income, USD billions.
$q4fy26 = @(24.769, 9.668)
$fy27 = @(107.197, 43.180)
$fy28 = @(120.200, 50.013)
$q4fy27Revenue = 29.192
$q1to3fy27NI = @(9.409, 10.404, 10.831)
$q1to3fy28Revenue = @(25.550, 28.375, 29.620)
$shares = 0.892
$q4Stub = 12.0 / 92
$valuationDirectory = $PSScriptRoot

$schedules = Import-Csv (Join-Path $valuationDirectory '03-refute-revised-schedules.csv')
$cases = Import-Csv (Join-Path $valuationDirectory '03-refute-values.csv')
$q4fy27 = @($q4fy27Revenue, ($fy27[1] - ($q1to3fy27NI | Measure-Object -Sum).Sum))
$q4fy28 = @(($fy28[0] - ($q1to3fy28Revenue | Measure-Object -Sum).Sum), ($fy28[1] * 92.0 / 366))
$annual = @($fy27, $fy28)
$quarters = @($q4fy26, $q4fy27, $q4fy28)
$lines = @('| Period | Series | Revenue | Net income | EPS |', '|---|---|---:|---:|---:|')
for ($period = 1; $period -le 2; $period++) {
    $k = $period - 1
    $base = @(0.0, 0.0)
    for ($metric = 0; $metric -le 1; $metric++) {
        $base[$metric] = $annual[$k][$metric] + $q4Stub * ($quarters[$k][$metric] - $quarters[$k+1][$metric])
    }
    $weightedRevenue = 0.0
    $weightedNI = 0.0
    $rows = @($schedules | Where-Object { [int]$_.P -eq $period })
    foreach ($row in $rows) {
        $weight = [double]($cases | Where-Object ID -eq $row.ID).Probability
        $weightedRevenue += $weight * [double]$row.Revenue
        $weightedNI += $weight * [double]$row.NI
    }
    $mode = $rows | Where-Object ID -eq 'A'
    $lines += '| {0} | Consensus rebased | {1:F2} | {2:F2} | {3:F2} |' -f $period, $base[0], $base[1], ($base[1] / $shares)
    $lines += '| {0} | Weighted model | {1:F2} | {2:F2} | {3:F2} |' -f $period, $weightedRevenue, $weightedNI, ($weightedNI / $shares)
    $lines += '| {0} | A, Managed Expansion | {1:F2} | {2:F2} | {3:F2} |' -f $period, [double]$mode.Revenue, [double]$mode.NI, ([double]$mode.NI / $shares)
}
$lines | Set-Content (Join-Path $valuationDirectory '03-refute-consensus.md') -Encoding UTF8
$lines
