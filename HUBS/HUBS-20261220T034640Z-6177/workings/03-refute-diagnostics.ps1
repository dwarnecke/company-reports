$ErrorActionPreference='Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture=[System.Globalization.CultureInfo]::InvariantCulture
$diluted=51.424461
$portion=12/92
$q4Weight=0.26
# MarketScreener HUBS financials, annual and quarterly Net Sales and Net Income rows.
$street=[ordered]@{
    FY27Revenue=4093.0; FY28Revenue=4529.0; Q426Revenue=947.0; Q427Revenue=1055.0
    FY27Income=343.1; FY28Income=503.5; Q426Income=51.31; Q427Income=96.96
}
$oldYtd2026=2740.301
$companyQ4Midpoint=946.0
$ttmCfo=907.037
$ttmPpe=64.545
$ttmCashDev=143.263
$ttmSbc=503.746
$burrowsBearEPS=16.31
$burrowsDiluted=47.6
$burrowsBearMultiple=9.0
$survey=@(
    [pscustomobject]@{
        Period=1; Sales=$street.FY27Revenue+$portion*($street.Q426Revenue-$street.Q427Revenue)
        NI=$street.FY27Income+$portion*($street.Q426Income-$street.Q427Income)
    },
    [pscustomobject]@{
        Period=2; Sales=$street.FY28Revenue+$portion*($street.Q427Revenue-$q4Weight*$street.FY28Revenue)
        NI=$street.FY28Income+$portion*($street.Q427Income-$q4Weight*$street.FY28Income)
    }
)
$cases=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$a=$cases | Where-Object ID -eq 'A'
$rows=foreach($period in 1,2) {
    $rp='R'+$period
    $np='NI'+$period
    $consensus=$survey[$period-1]
    $rev=($cases|ForEach-Object {[double]$_.AfterP*[double]$_.$rp}|Measure-Object -Sum).Sum
    $net=($cases|ForEach-Object {[double]$_.AfterP*[double]$_.$np}|Measure-Object -Sum).Sum
    [pscustomobject]@{Period=$period; Series='Consensus, rebased net-income series'; Revenue=$consensus.Sales; NI=$consensus.NI; EPS=$consensus.NI/$diluted}
    [pscustomobject]@{Period=$period; Series='Weighted corrected model'; Revenue=$rev; NI=$net; EPS=$net/$diluted}
    [pscustomobject]@{Period=$period; Series='Most likely outcome A'; Revenue=[double]$a.$rp; NI=[double]$a.$np; EPS=[double]$a.$np/$diluted}
}
$table=@('| Period | Series | Revenue, USD M | Net income, USD M | EPS, USD |','|---:|---|---:|---:|---:|')
foreach($row in $rows) {
    $table += '| {0} | {1} | {2:0.0} | {3:0.0} | {4:0.00} |' -f $row.Period,$row.Series,$row.Revenue,$row.NI,$row.EPS
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$table
[pscustomobject]@{
    Q4AnnualizedSales=4*$companyQ4Midpoint
    Fiscal2026Anchor=$oldYtd2026+$companyQ4Midpoint
    WeightedP1Growth=$rows[1].Revenue/($oldYtd2026+$companyQ4Midpoint)-1
    A1Growth=$rows[2].Revenue/($oldYtd2026+$companyQ4Midpoint)-1
    OutsideQuotedTtmCashBasis=$ttmCfo-$ttmPpe
    TtmCashAfterAllCashCapex=$ttmCfo-$ttmPpe-$ttmCashDev
    TtmAfterCashCapexAndExpensedSbc=$ttmCfo-$ttmPpe-$ttmCashDev-$ttmSbc
    BearSameNumeratorAndMultipleOnRunShares=$burrowsBearEPS*$burrowsDiluted/$diluted*$burrowsBearMultiple
} | Format-List
