# Compact tables printed from the decimal annual schedules.
$ids = 'A','B','C'
$check = ([decimal]0.1 + [decimal]0.2) * [decimal]10
if ($check -ne [decimal]3) { throw 'Decimal check failed' }
foreach ($id in $ids) {
    "### ${id} annual schedule"
    '| P | Cloud / self | Revenue | Growth | EBIT margin | SBC | EBIT | Tax | NI | D&A / capex | WC / other | Owner CF | Assets / liabilities / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $rows = Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    foreach ($x in $rows) {
        $other = [decimal]$x.CommissionInv + [decimal]$x.Technology
        $balanceError = [math]::Abs([decimal]$x.Assets-[decimal]$x.Liabilities-[decimal]$x.Equity)
        $flowError = [math]::Abs([decimal]$x.NI+[decimal]$x.DA-[decimal]$x.Capex-[decimal]$x.WC-$other+[decimal]$x.NetBorrow-[decimal]$x.OCF)
        if ($balanceError -gt [decimal]0.00000001 -or $flowError -gt [decimal]0.00000001) { throw "Schedule mismatch in $id period $($x.Period)" }
        '| {0} | {1:F0} / {2:F0} | {3:F0} | {4:P1} | {5:P1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} / {11:F1} | {12:F1} / {13:F1} | {14:F1} | {15:F0} / {16:F0} / {17:F0} |' -f
            $x.Period,[decimal]$x.Cloud,[decimal]$x.Self,[decimal]$x.Revenue,[decimal]$x.Growth,[decimal]$x.Margin,[decimal]$x.SBC,[decimal]$x.EBIT,[decimal]$x.Taxes,[decimal]$x.NI,
            [decimal]$x.DA,[decimal]$x.Capex,[decimal]$x.WC,$other,[decimal]$x.OCF,[decimal]$x.Assets,[decimal]$x.Liabilities,[decimal]$x.Equity
    }
    ''
}
