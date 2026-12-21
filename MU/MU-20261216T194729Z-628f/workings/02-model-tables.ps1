
param([ValidateSet('initial','final')][string]$Source = 'final')
$ErrorActionPreference = 'Stop'
$prefix = Join-Path $PSScriptRoot ("02-model-" + $Source)
$outcomeRows = @(Import-Csv "$prefix-schedules.csv")
$values = @(Import-Csv "$prefix-values.csv")
function Format-Number($number, [int]$places = 1) {
    return ([decimal]$number).ToString("F$places",[cultureinfo]::InvariantCulture)
}
$lines = [System.Collections.Generic.List[string]]::new()
foreach ($case in $values) {
    $rows = @($outcomeRows | Where-Object Id -eq $case.Id)
    $lines.Add("### $($case.Id) — $($case.Name)")
    $lines.Add("")
    $lines.Add('| P | Cloud / Core / Mobile / Auto | Sales | EBIT / % | NI | D&A | Gross capex / grants | WC / other | Net borrowing | Owner CF / PV |')
    $lines.Add('|---:|---|---:|---|---:|---:|---|---|---:|---|')
    foreach ($x in $rows) {
        $segments = (@($x.Cloud,$x.Core,$x.Mobile,$x.Auto) | ForEach-Object { Format-Number $_ }) -join ' / '
        $lines.Add("| $($x.P) | $segments | $(Format-Number $x.Sales) | $(Format-Number $x.Operating) / $(Format-Number (100*[decimal]$x.Margin))% | $(Format-Number $x.Net) | $(Format-Number $x.Da) | $(Format-Number $x.GrossCapex) / $(Format-Number $x.Grants) | $(Format-Number $x.Wc) / $(Format-Number $x.OtherInv) | $(Format-Number $x.NetBorrow) | $(Format-Number $x.Ocf) / $(Format-Number $x.Pv) |")
    }
    $lines.Add("")
    $lines.Add('| P | Productive assets | Trade WC | Net op assets | Debt | Refundable deposits | Taxes due | Book equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $rows) {
        $lines.Add("| $($x.P) | $(Format-Number $x.Ppe) | $(Format-Number $x.Nwc) | $(Format-Number $x.OpAssets) | $(Format-Number $x.Debt) | $(Format-Number $x.Deposits) | $(Format-Number $x.TaxDue) | $(Format-Number $x.BookEquity) |")
    }
    $lines.Add("")
}
$lines | Set-Content -Encoding utf8 "$prefix-tables.md"
$lines

