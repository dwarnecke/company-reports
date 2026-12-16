$ErrorActionPreference = 'Stop'
$old = Import-Csv (Join-Path $PSScriptRoot '03-refute-baseline-check.csv')
$new = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$observed = @('Interest','Tax','NetIncome','dWC','Borrow','OwnerCF','WC','Debt','Equity')
$epsilon = [decimal]0.00000001
$lines = @('# Changed annual schedule lines', '', 'USD millions. The balances follow the close of each period.', '',
    '| ID/P | Interest | Cash tax | NI | WC investment | Net borrowing | Owner cash flow | Closing WC | Closing debt | Closing equity |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($i in 0..($new.Count - 1)) {
    $after = $new[$i]
    $before = $old[$i]
    if ($after.ID -ne $before.ID -or $after.Period -ne $before.Period) { throw 'Schedule order mismatch' }
    $changed = $observed | Where-Object { [math]::Abs([decimal]$after.$_ - [decimal]$before.$_) -gt $epsilon }
    if ($changed) {
        $values = $observed | ForEach-Object { '{0:F2}' -f [decimal]$after.$_ }
        $lines += '| {0}/{1} | {2} |' -f $after.ID,$after.Period,($values -join ' | ')
    }
}
$lines | Set-Content (Join-Path $PSScriptRoot '03-refute-changed-schedules.md')
$lines
