$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

$schedules = Join-Path $PSScriptRoot '03-refute-revised-schedules.csv'
$report = Join-Path $PSScriptRoot '03-refute-schedules.md'
$rows = Import-Csv $schedules
$lines = @(
    '| ID / period | Sales | EBIT | Interest / tax | Net income | Net investment / borrowing | Owner cash flow | Ending capital / debt / equity |',
    '|---|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($row in $rows) {
    $lines += '| {0}{1} | {2:F2} | {3:F2} | {4:F2} / {5:F2} | {6:F2} | {7:F2} / {8:F2} | {9:F2} | {10:F2} / {11:F2} / {12:F2} |' -f $row.ID, $row.P, [double]$row.Revenue, [double]$row.EBIT, [double]$row.Interest, [double]$row.Tax, [double]$row.NI, [double]$row.NetInvest, [double]$row.NetBorrow, [double]$row.OCF, [double]$row.Capital, [double]$row.Debt, [double]$row.Eq
}
$lines | Set-Content $report -Encoding UTF8
$lines
