$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$dest = Join-Path $PSScriptRoot '03-refute-changed-schedules.md'
function Format-Dollars([string[]]$items) {
    ($items | ForEach-Object { '{0:F1}' -f [decimal]$_ }) -join ' / '
}
$markdown = [System.Collections.Generic.List[string]]::new()
$markdown.Add('| ID/P | EBIT / NI / D&A | Net capex / WC | Tax accrual / payment | New debt net / debt | Owner CF / PV | Plant / net assets / Taxes / equity | Segment EBIT including unallocated |')
$markdown.Add('|---|---|---|---|---|---|---|---|')
foreach ($row in $rows) {
    if ($row.P -eq '1' -and $row.Id -ne 'A') { continue }
    $label = "$($row.Id)/$($row.P)"
    if ($row.P -eq '1') { $label = 'All/1' }
    $operating = Format-Dollars @($row.Ebit,$row.Net,$row.Da)
    $reinvest = Format-Dollars @($row.Capex,$row.Wc)
    $tax = Format-Dollars @($row.TaxAccrual,$row.TaxPay)
    $debt = Format-Dollars @($row.Borrow,$row.Debt)
    $owner = Format-Dollars @($row.Owner,$row.PV)
    $balance = Format-Dollars @($row.Plant,$row.Assets,$row.TaxDue,$row.Equity)
    $segment = Format-Dollars @($row.CloudEbit,$row.CoreEbit,$row.MobileEbit,$row.AutoEbit,$row.OtherEbit,$row.Unallocated)
    $markdown.Add("| $label | $operating | $reinvest | $tax | $debt | $owner | $balance | $segment |")
}
$markdown | Set-Content -LiteralPath $dest -Encoding utf8
