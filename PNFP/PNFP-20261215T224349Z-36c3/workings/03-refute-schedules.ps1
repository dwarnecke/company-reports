$ErrorActionPreference = 'Stop'
$out = @('## Revised annual schedules','',
    '| ID / year | Revenue | Operating margin | Common NI | Net investment | Net borrowing | Owner cash | PV owner cash | Assets | Operating wholesale | Parent debt | Book common |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in @('A','B','C')) {
    $rows = Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedules.csv")
    foreach ($row in $rows) {
        $figures = @('CommonIncome','NetInvestment','NetBorrow','OwnerCash','PvCash','Assets','Wholesale','Debt','CommonEquity') |
            ForEach-Object { '{0:F3}' -f [decimal]$row.$_ }
        $out += '| {0}{1} | {2:F3} | {3:P2} | {4} |' -f $id,$row.Period,([decimal]$row.Revenue),([decimal]$row.Margin),($figures -join ' | ')
    }
}
$out += @('','## Revised recurring terminal schedules','',
    '| ID | P11 revenue | P11 margin | NOPAT | Common NI | Investment | Borrowing | Owner cash | Terminal value at P10 | PV terminal | PV periods 1–10 |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in (Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv'))) {
    $figures = @('Nopat','TerminalIncome','TerminalInvestment','TerminalBorrow','TerminalCash','TerminalValue','TerminalPv','CashPv') |
        ForEach-Object { '{0:F4}' -f [decimal]$row.$_ }
    $out += '| {0} | {1:F4} | {2:P2} | {3} |' -f $row.Id,([decimal]$row.TerminalRevenue),([decimal]$row.NormalizedMargin),($figures -join ' | ')
}
$out | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding utf8
$out
