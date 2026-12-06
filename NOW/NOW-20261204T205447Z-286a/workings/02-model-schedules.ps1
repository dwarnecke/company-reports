$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$outcomes = @('A','B','C','D')
$headers = @(
    '| P | Core | Usage | Services | Revenue | Growth | Delivery | Sales | R&D | G&A | SBC | D&A | Other | EBIT % | Interest | Book tax | Net income |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
$cashHeaders = @(
    '| P | Cash tax | Capex | Deals | Cash commissions | Change NWC | Change op cash | Net investment | New debt | Owner cash | PV flow | Op assets | Op liabilities | Debt | Op equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
$markdown = [System.Collections.Generic.List[string]]::new()
$markdown.Add('# Annual forecast schedules, USD billions')
$markdown.Add('')
$markdown.Add('Delivery is hosting and inference, support and services cost. Sales includes commission amortization. D&A excludes deferred commissions. Other is integration, severance, procurement and the remaining 2026 guidance bridge. NWC excludes deferred commissions and operating cash. Debt includes refinanced principal.')
foreach ($id in $outcomes) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $root "02-model-$id.csv"))
    $markdown.Add('')
    $markdown.Add("## Outcome $id")
    $markdown.Add('')
    foreach ($line in $headers) { $markdown.Add($line) }
    foreach ($row in $rows) {
        $delivery = [decimal]$row.HostingInference + [decimal]$row.Support + [decimal]$row.ServiceCost
        $sell = [decimal]$row.Sales + [decimal]$row.CommissionAmort
        $da = [decimal]$row.Depreciation + [decimal]$row.PurchasedAmort
        $markdown.Add(('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:P1} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:P1} | {14:N2} | {15:N2} | {16:N2} |' -f $row.Period, [decimal]$row.Core,[decimal]$row.Meter,[decimal]$row.Services,[decimal]$row.Revenue,[decimal]$row.Growth,$delivery,$sell,[decimal]$row.RD,[decimal]$row.GA,[decimal]$row.SBC,$da,[decimal]$row.Charges,[decimal]$row.Margin,[decimal]$row.Interest,[decimal]$row.BookTax,[decimal]$row.NetIncome))
    }
    $markdown.Add('')
    foreach ($line in $cashHeaders) { $markdown.Add($line) }
    foreach ($row in $rows) {
        $markdown.Add(('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} |' -f $row.Period,[decimal]$row.CashTax,[decimal]$row.Capex,[decimal]$row.Acquisitions,[decimal]$row.CommissionPaid,[decimal]$row.ChangeWC,[decimal]$row.ChangeMinCash,[decimal]$row.NetInvestment,[decimal]$row.NetBorrow,[decimal]$row.OwnerCash,[decimal]$row.PV,[decimal]$row.OperatingAssets,[decimal]$row.OperatingLiabilities,[decimal]$row.Debt,[decimal]$row.OperatingEquity))
    }
}
$markdown | Set-Content -LiteralPath (Join-Path $root '02-model-schedules.md') -Encoding UTF8
$markdown
