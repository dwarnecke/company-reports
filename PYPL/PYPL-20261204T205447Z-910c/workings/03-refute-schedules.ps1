$ErrorActionPreference='Stop'
$ids='A','B','C','D'
$columns='Sales','EBIT','Interest','NI','DA','CashCapex','CapSbc','DeltaWC','OtherInv','Borrow','Owner','PV','Assets','Debt','Equity'
$head='Revenue','EBIT','Interest','NI','D&A','Cash capex','Capitalized SBC','ΔWC','Other reinvestment','Net borrow','Owner cash','PV','Net assets','Debt','Equity'
$lines=foreach ($id in $ids) {
    $rows=Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")
    "#### $id"
    ''
    '| P | '+($head -join ' | ')+' |'
    '|---|'+ ('---:|' * $head.Count)
    foreach ($row in $rows) {
        $printed=foreach ($col in $columns) { '{0:F2}' -f [decimal]$row.$col }
        '| '+$row.P+' | '+($printed -join ' | ')+' |'
    }
    ''
}
$lines | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$lines
'--- Metrics ---'
foreach ($id in $ids) {
    $rows=Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")
    $p1=$rows[0]
    $p9=$rows[8]
    $p10=$rows[9]
    $minCoverage=($rows | ForEach-Object { [decimal]$_.EBIT/[decimal]$_.Interest } | Measure-Object -Minimum).Minimum
    $peakDebtToEbitda=($rows | ForEach-Object { [decimal]$_.Debt/([decimal]$_.EBIT+[decimal]$_.DA) } | Measure-Object -Maximum).Maximum
    $overhead=[decimal]$p10.Tmd-[decimal]$p10.EBIT
    $incremental=([decimal]$p10.EBIT-[decimal]$p9.EBIT)/([decimal]$p10.Sales-[decimal]$p9.Sales)
    '{0} P10 inv {1:F4} P1 margin {2:P2} P10 overhead {3:P2} P10 incremental margin {4:P2} minimum interest coverage {5:F2} max simple debt/EBITDA {6:F2} net borrowing P1 {7:F4} P10 {8:F4} P10 branded % of sales {9:P2} min FCFE {10:F4}' -f $id,[decimal]$p10.Invest,[decimal]$p1.Margin,($overhead/[decimal]$p10.Sales),$incremental,$minCoverage,$peakDebtToEbitda,[decimal]$p1.Borrow,[decimal]$p10.Borrow,([decimal]$p10.Branded/[decimal]$p10.Sales),($rows | ForEach-Object { [decimal]$_.Owner } | Measure-Object -Minimum).Minimum
}

