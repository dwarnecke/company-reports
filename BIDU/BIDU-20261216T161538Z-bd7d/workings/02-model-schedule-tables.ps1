$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot '02-model-schedules.csv'
$output = Join-Path $PSScriptRoot '02-model-final-schedules.md'
$outcomes = Import-Csv -LiteralPath $source | Group-Object ID

$markdown = foreach ($case in $outcomes) {
    "### $($case.Name)"
    ''
    '| P | Sales by stream | Sales | EBIT % | NIc | D&A | Capex | WC inv. | Other inv. | Borrowed | OCF | IC | Debt |'
    '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case.Group) {
        $sales = @($row.Ads,$row.Cloud,$row.Other,$row.iQIYI,$row.Auto) | ForEach-Object { '{0:F2}' -f [decimal]$_ }
        '| {0} | {1} | {2:F2} | {3:P1} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f $row.Year,($sales -join '/'),[decimal]$row.Revenue,[decimal]$row.Margin,[decimal]$row.NetIncomeCommon,[decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WCInvestment,[decimal]$row.OtherInvestment,[decimal]$row.Borrowing,[decimal]$row.OwnerCF,[decimal]$row.InvestedCapital,[decimal]$row.Debt
    }
    ''
}

$markdown | Set-Content -LiteralPath $output -Encoding utf8

foreach ($case in $outcomes) {
    $open = $case.Group[0]
    $end = $case.Group[-1]
    if ([decimal]$end.Growth -lt [decimal]'0.01' -or [decimal]$end.Growth -gt [decimal]'0.05') { throw "Final growth outside fade range in $($case.Name)" }
    foreach ($period in $case.Group) {
        if ([math]::Abs([decimal]$period.Balance) -gt [decimal]'0.000000001') { throw "Unbalanced period in $($case.Name)" }
        $check = [decimal]$period.NetIncomeCommon + [decimal]$period.DA - [decimal]$period.Capex - [decimal]$period.WCInvestment -
            [decimal]$period.OtherInvestment + [decimal]$period.Borrowing +
            ([decimal]$period.IQNetInvestment - [decimal]$period.IQBorrowing) * [decimal]'0.549'
        if ([math]::Abs($check - [decimal]$period.OwnerCF) -gt [decimal]'0.000000001') { throw "Cash flow does not reconcile in $($case.Name)" }
    }
    foreach ($year in @(1,5,10,20)) {
        if ($year -gt $case.Count) { continue }
        $row = $case.Group[$year - 1]
        '{0}-{1}: open balance bridge: WC {2:F3}; plant {3:F3}; content {4:F3}; other {5:F3}; equity {6:F3}; interest {7:F3}; taxes {8:F3}; SBC {9:F3}; iQIYI NI {10:F3}; margin {11:P2}; net reinv {12:F3}; cash part {13:F3}' -f $case.Name,$year,[decimal]$row.Wc,[decimal]$row.Plant,[decimal]$row.Content,[decimal]$row.IntangiblesEtc,[decimal]$row.Equity,[decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.SBC,[decimal]$row.IQNetIncome,[decimal]$row.Margin,[decimal]$row.NetInvestment,[decimal]$row.CashLikeCosts
    }
}
