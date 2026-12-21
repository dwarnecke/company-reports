$ErrorActionPreference = 'Stop'
$csv = Join-Path $PSScriptRoot '02-model-schedules.csv'
$rows = Import-Csv -LiteralPath $csv
$lines = [System.Collections.Generic.List[string]]::new()

function Show-Millions([decimal]$number) {
    return $number.ToString('0.0', [Globalization.CultureInfo]::InvariantCulture)
}

function Show-Fields($row, [string[]]$fields) {
    return (($fields | ForEach-Object { Show-Millions ([decimal]$row.$_) }) -join '/')
}

$lines.Add('# Annual schedules')
$lines.Add('')
$lines.Add('Splits use the order in each column label. All figures are USD millions except margins. Other revenue comprises continuing research co-funding and, in D, licensing receipts. Interest and fees are combined. Net cash flow is to common.')
foreach ($group in $rows | Group-Object ID | Sort-Object Name) {
    $lines.Add('')
    $lines.Add('### ' + $group.Name)
    $lines.Add('')
    $lines.Add('| P | HAE/CM/PN/other sales | Revenue | COGS/R&D/SG&A/partner/SBC memo | EBIT and margin | Interest & fees/tax/net income | D&A/capex/change WC/other investment/net borrowing | Owner CF | Assets/op. liabilities/debt/equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $group.Group) {
        $other = [decimal]$row.Collab + [decimal]$row.License + [decimal]$row.Upfront
        $product = (Show-Fields $row @('Hae','Cm','Pn')) + '/' + (Show-Millions $other)
        $costs = Show-Fields $row @('Cogs','Rd','Ga','Regeneron','SbcIncluded')
        $profit = (Show-Millions ([decimal]$row.Ebit)) + ' (' + (Show-Millions (([decimal]$row.Margin) * 100)) + '%)'
        $netIncomeBridge = (Show-Millions ([decimal]$row.Interest + [decimal]$row.Fees)) + '/' + (Show-Fields $row @('CashTax','Net'))
        $reinvestment = Show-Fields $row @('Dna','Capex','WorkingInvestment','OtherInvestment','Borrowing')
        $balance = Show-Fields $row @('OpAssets','OpLiabilities','Debt','Equity')
        $formattedRow = @($row.P,$product,(Show-Millions ([decimal]$row.Revenue)),$costs,$profit,$netIncomeBridge,$reinvestment,(Show-Millions ([decimal]$row.OwnerCf)),$balance) -join ' | '
        $lines.Add('| ' + $formattedRow + ' |')
    }
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-tables.md') -Encoding UTF8
$lines
