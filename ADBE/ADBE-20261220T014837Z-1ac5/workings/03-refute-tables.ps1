$ErrorActionPreference = 'Stop'
$finding = 'F1'
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')

$scheduleTable = foreach ($case in $values | Where-Object { $_.Previous -ne $_.Final }) {
    ''
    ('### {0} · {1}' -f $case.ID,$case.Name)
    ''
    '| Period | Interest | Book tax | Net income to common | Owner cash flow | Present value |'
    '|---:|---:|---:|---:|---:|---:|'
    $schedules | Where-Object ID -eq $case.ID | ForEach-Object {
        '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} |' -f $_.Period,[double]$_.Interest,[double]$_.BookTax,[double]$_.Earnings,[double]$_.OwnerCash,[double]$_.PV
    }
}
$workings = @('| Outcome | Modeled value | Your recomputed value |', '|---|---:|---:|')
$sensitivity = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|')
$changes = @('| Finding | ID | Probability before -> after | Value before -> after |', '|---|---|---:|---:|')
$outcomes = @('| ID | Name | Probability | Per-share value |', '|---|---|---:|---:|')
$prior = [decimal]0
$weighted = [decimal]0
foreach ($row in $values) {
    $prob = [decimal]$row.Probability
    $previous = [decimal]$row.Previous
    $final = [decimal]$row.Final
    $workings += '| {0} | {1:F2} | {2:F2} |' -f $row.ID,$previous,[decimal]$row.Independent
    $sensitivity += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.ID,[decimal]$row.LowerR,[decimal]$row.HigherR,[decimal]$row.NoNewDebt,[decimal]$row.Peak
    if ($previous -ne $final) {
        $changes += '| {0} | {1} | {2:F2} -> {2:F2} | {3:F2} -> {4:F2} |' -f $finding,$row.ID,$prob,$previous,$final
    }
    $outcomes += '| {0} | {1} | {2:F2} | {3:F2} |' -f $row.ID,$row.Name,$prob,$final
    $prior += $prob*$previous
    $weighted += $prob*$final
}
$heading = '**Weighted fair value · ${0:F2} per share**' -f $weighted
$changeNote = 'Prior weighted total {0:F4}, corrected total {1:F4}, signed effect {2:F4}.' -f $prior,$weighted,($weighted-$prior)
$document = $scheduleTable + @('','## Workings','') + $workings + @('','## Sensitivities','') + $sensitivity + @('','## Change log','') + $changes + @('',$changeNote,'',$heading,'','## Outcome table','') + $outcomes
$document | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-calculated-tables.md') -Encoding UTF8
$document
