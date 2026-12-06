param([string]$Prefix = '02-model')

$ErrorActionPreference = 'Stop'
$stem = Join-Path $PSScriptRoot $Prefix
$schedules = Import-Csv -LiteralPath "$stem-schedules.csv"
$values = Import-Csv -LiteralPath "$stem-values.csv"
$terminals = Import-Csv -LiteralPath "$stem-terminal.csv"
$evidence = Import-Csv -LiteralPath "$stem-evidence.csv"

function Format-Money($Numbers) {
    $display = foreach ($number in $Numbers) { '{0:F1}' -f [decimal]$number }
    return ($display -join ' / ')
}

function Format-Percent($Number) { return ('{0:F1}%' -f ([decimal]$Number * 100)) }

$lines = foreach ($value in $values) {
    "### $($value.ID) $($value.Name)"
    ''
    $rows = @($schedules | Where-Object ID -eq $value.ID)
    if ($rows.Count -eq 0) { continue }

    '| P | Games D / I | Social / ads | FinTech / business / other | Revenue | EBIT / margin | Interest / tax / NCI | Net common |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        '| {0} | {1} | {2} | {3} | {4} | {5} / {6} | {7} | {8} |' -f $row.Period,
            (Format-Money @($row.Domestic,$row.International)), (Format-Money @($row.Social,$row.Advertising)),
            (Format-Money @($row.FinTech,$row.Business,$row.Others)), (Format-Money $row.Revenue),
            (Format-Money $row.EBIT), (Format-Percent $row.Margin), (Format-Money @($row.Interest,$row.Tax,$row.NCI)),
            (Format-Money $row.NetCommon)
    }

    ''
    '| P | D&A / capex / change in WC / other | Borrowing / owner cash | Fixed and other / net WC | Capital / debt / operating equity |'
    '|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $netWC = [decimal]$row.OrdinaryWC + [decimal]$row.ComputePrepaid + [decimal]$row.OperatingCash
        '| {0} | {1} | {2} | {3} | {4} |' -f $row.Period,
            (Format-Money @($row.DA,$row.Capex,$row.WCInvestment,$row.Other)), (Format-Money @($row.Borrow,$row.OwnerCash)),
            (Format-Money @($row.FixedOther,$netWC)), (Format-Money @($row.InvestedCapital,$row.EndingDebt,$row.OperatingEquity))
    }
    ''
}
$lines | Set-Content -Encoding utf8 -LiteralPath "$stem-schedules.md"
$lines

$values | Format-Table -AutoSize
$terminals | Format-Table -AutoSize
$evidence | Select-Object -First 5 | Format-Table -AutoSize
