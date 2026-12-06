$ErrorActionPreference = 'Stop'
$ids = @('A','B','C','D')
$r = [decimal]0.097
$selected = @(1,2,3,4,5,6,7,8,10)
if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Discount check failed' }
$rows = @{}
foreach ($id in $ids) {
    $rows[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv")
    $factor = [decimal]1
    foreach ($row in $rows[$id]) {
        $factor *= (1+$r)
        $taxCredit = [decimal]$row.OpeningCreditUse
        $flowFromAccounts = [decimal]$row.NetIncome + $taxCredit - [decimal]$row.BasisTax -
            [decimal]$row.NetInvestment*(1-[decimal]0.639/[decimal]13.735)
        if ([Math]::Abs($flowFromAccounts-[decimal]$row.Owner) -gt [decimal]0.000000001 -or
            [Math]::Abs($flowFromAccounts/$factor-[decimal]$row.PV) -gt [decimal]0.000000001 -or
            [Math]::Abs([decimal]$row.Assets-[decimal]$row.OperatingLiabs-[decimal]$row.Debt-[decimal]$row.Equity) -gt [decimal]0.000000001) {
            throw "Cash flow, accounting or PV discrepancy in $id P$($row.P)"
        }
    }
}
$taxAdjust = [decimal]0
$display = @(
    '| Period | Legacy cash tax addition | Cumulative tax balance adjustment | Owner cash flow A / B / C / D |'
    '|---:|---:|---:|---:|'
    foreach ($t in $selected) {
        $current = $rows.A[$t-1]
        $taxAdjust += [decimal]$current.BasisTax
        $owners = foreach ($id in $ids) { '{0:F3}' -f [decimal]$rows[$id][$t-1].Owner }
        '| {0} | {1:F4} | {2:F4} | {3} |' -f $t,[decimal]$current.BasisTax,$taxAdjust,($owners -join ' / ')
    }
)
$display | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.md') -Encoding UTF8
$display
foreach ($i in @(2,4,5,7,10)) {
    "P$i interest: " + (($ids | ForEach-Object { '{0:F6}' -f [decimal]$rows[$_][$i-1].Interest }) -join ', ')
}
