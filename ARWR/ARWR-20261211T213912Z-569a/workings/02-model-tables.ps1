$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Read-Number([string]$Text) { [decimal]::Parse($Text, $invariant) }
function Format-Number([string]$Text) {
    (Read-Number $Text).ToString('0.0', $invariant)
}
function Format-Cells([string[]]$Cells) {
    ($Cells | ForEach-Object { Format-Number $_ }) -join ' / '
}

$totalAssetsCheck = 0d
$table = [Collections.Generic.List[string]]::new()
$fields = @('ID', 'Period', 'US / FCS / International / Rare / Dimer / Partnership','Revenue',
    'COGS / R&D / SG&A / Legal','EBIT margin %','Interest / Tax','Net income to common','D&A / Capex / WC investment',
    'Net borrowing','Owner cash flow','Present value','Operating assets / operating liabilities / debt / common book equity')
# Original research midpoint checks in USD millions.
$targets = @{ A = @(1020d,1650d); B = @(500d,650d); C = @(1050d,3600d); R = @(245d,355d); L = @(330d,640d) }
foreach ($id in @('A','B','C','R','L')) {
    $items = Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $table.Add("### $id")
    $table.Add('')
    $table.Add('| ' + ($fields -join ' | ') + ' |')
    $table.Add('| ' + ((@('---') * $fields.Count) -join ' | ') + ' |')
    foreach ($row in $items) {
        $assetError = [Math]::Abs((Read-Number $row.Assets) - (Read-Number $row.OpLiab) - (Read-Number $row.Debt) - (Read-Number $row.NCI) - (Read-Number $row.Equity))
        $totalAssetsCheck = [Math]::Max($assetError, $totalAssetsCheck)
        $pct = (Read-Number $row.Margin) * 100d
        $cells = @(
            $id, $row.Period, (Format-Cells @($row.US,$row.FCS,$row.Intl,$row.Rare,$row.Dimer,$row.Collab)), (Format-Number $row.Revenue),
            (Format-Cells @($row.COGS,$row.RD,$row.SGA,$row.Legal)), $pct.ToString('0.0', $invariant),
            (Format-Cells @($row.Interest,$row.CashTax)), (Format-Number $row.NetIncome),
            (Format-Cells @($row.DA,$row.Capex,$row.WCInvestment)), (Format-Number $row.Borrow), (Format-Number $row.OwnerCF),
            (Format-Number $row.PV), (Format-Cells @($row.Assets,$row.OpLiab,$row.Debt,$row.Equity))
        )
        $table.Add('| ' + ($cells -join ' | ') + ' |')
    }
    $table.Add('')
    $p5Difference = (Read-Number $items[4].Revenue) / $targets[$id][0] - 1d
    $p10Difference = (Read-Number $items[9].Revenue) / $targets[$id][1] - 1d
    if ([Math]::Abs($p5Difference) -gt 0.25d -or [Math]::Abs($p10Difference) -gt 0.25d) {
        throw "Midpoint comparator fails in $id."
    }
    '{0}: P5 {1:N2} vs {2:N0} ({3:P2}); P10 {4:N2} vs {5:N0} ({6:P2})' -f $id, (Read-Number $items[4].Revenue), $targets[$id][0], $p5Difference, (Read-Number $items[9].Revenue), $targets[$id][1], $p10Difference
}
if ($totalAssetsCheck -gt 0.00001d) { throw "Balance sheet residual $totalAssetsCheck" }
$table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
'Maximum operating balance-sheet difference in USD millions = {0:N10}.' -f $totalAssetsCheck
