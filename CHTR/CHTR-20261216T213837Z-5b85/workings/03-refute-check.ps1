$ErrorActionPreference = 'Stop'
$historical = @{
    2023 = @{ Debt=[decimal]'97.777'; Equity=[decimal]'14.718'; Cash=[decimal]'.709' }
    2024 = @{ Debt=[decimal]'93.933'; Equity=[decimal]'19.707'; Cash=[decimal]'.459'; EBIT=[decimal]'13.118' }
    2025 = @{ Debt=[decimal]'94.756'; Equity=[decimal]'20.519'; Cash=[decimal]'.477'; EBIT=[decimal]'12.908' }
}
foreach ($year in 2023..2025) {
    $h=$historical[$year]
    $h.Capital=$h.Debt+$h.Equity-$h.Cash
}
foreach ($year in 2024..2025) {
    $h=$historical[$year]
    $proxy=$h.EBIT*[decimal]'.75'/(($h.Capital+$historical[$year-1].Capital)/2)
    'FY{0} capital {1:F3} FY return {2:P4}' -f $year,$h.Capital,$proxy
}
$size = @{A=@([decimal]'71.24',[decimal]'82.37');B=@([decimal]'63.47',[decimal]'65.10');C=@([decimal]'53.15',[decimal]'46.58')}
$print = @(
    '| ID and P | Interest | NI to common | Net borrowing | Owner cash flow | PV of cash flow | Closing financing debt | Closing common book |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($id in 'A','B','C') {
    $rows=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-rechecked.csv"))
    if ($rows.Count -ne 10) { throw "Wrong schedule length in $id." }
    $maxCheck=[decimal]0
    foreach ($row in $rows) {
        $recreated=[decimal]$row.CommonIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.Working-[decimal]$row.OtherInvest+[decimal]$row.Borrowing
        $direct=[decimal]$row.TotalCapital-[decimal]$row.EndingDebt-[decimal]$row.CommonBook-[decimal]'6.159'
        $maxCheck=[math]::Max($maxCheck,[math]::Abs($direct))
        if ([math]::Abs($recreated-[decimal]$row.OwnerCash) -gt [decimal]'1e-17' -or $maxCheck -gt [decimal]'1e-17') { throw "Cash flow or balance mismatch in $id period $($row.Period)." }
        $print += '| {0}{1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} |' -f $id,$row.Period,[decimal]$row.Interest,[decimal]$row.CommonIncome,[decimal]$row.Borrowing,[decimal]$row.OwnerCash,[decimal]$row.PV,[decimal]$row.EndingDebt,[decimal]$row.CommonBook
    }
    $first=$rows[0]
    $fifth=$rows[4]
    $last=$rows[-1]
    $incremental=([decimal]$last.EBIT-[decimal]$first.EBIT)/([decimal]$last.Revenue-[decimal]$first.Revenue)
    '{0}: P1 sales, capex {1:F4}, {2:F4}; P5 {3:F4} ({4:P3} relative to size) P10 {5:F4} ({6:P3}), P10 margin {7:P3}; P1-P10 incremental EBIT/revenue {8:P3}; max balance error {9}' -f $id,[decimal]$first.Revenue,[decimal]$first.Capex,[decimal]$fifth.Revenue,([decimal]$fifth.Revenue/$size[$id][0]-1),[decimal]$last.Revenue,([decimal]$last.Revenue/$size[$id][1]-1),[decimal]$last.OperatingMargin,$incremental,$maxCheck
}
$print | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Encoding UTF8
$print
