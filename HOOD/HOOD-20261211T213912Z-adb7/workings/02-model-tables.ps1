param([switch]$Save)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function F([object]$value) { return '{0:F2}' -f [decimal]$value }
function Percent([object]$value) { return '{0:P1}' -f [decimal]$value }

$lines = New-Object 'System.Collections.Generic.List[string]'
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-Final.csv')
$screen = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-screen-Final.csv')
$lines.Add('# Final HOOD model schedules')
$lines.Add('')
$lines.Add('Amounts in USD billions except percentages and per-share values. Balance-sheet layout is total assets / operating liabilities / gross parent debt / common book equity, plus $0.077bn of minority equity throughout.')
foreach ($value in $summary) {
    $id = $value.ID
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-' + $id + '-schedule.csv')))
    if ($rows.Count -ne 10) { throw "Expected ten forecast rows for $id" }
    $lines.Add('')
    $lines.Add("## $id")
    $lines.Add('')
    $lines.Add('| P | Securities / crypto / events | Interest / other | Revenue | Operating profit and margin | Tax / common income | D&A / capex | Working capital / other investment | Net borrowing | Owner cash | Assets / operating liabilities / debt / common equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        [decimal]$securities = [decimal]$row.Options + [decimal]$row.Equities
        [decimal]$other = [decimal]$row.OtherTrade + [decimal]$row.Gold + [decimal]$row.AdviceAdmin
        $groupTrading = @((F $securities),(F $row.Crypto),(F $row.Events)) -join ' / '
        $groupOther = @((F $row.NII),(F $other)) -join ' / '
        $groupMargin = (F $row.OpIncome) + ' (' + (Percent $row.OpMargin) + ')'
        $groupTax = @((F $row.Tax),(F $row.CommonNI)) -join ' / '
        $groupCapex = @((F $row.DA),(F $row.Capex)) -join ' / '
        $groupInvestment = @((F $row.WCInvestment),(F $row.OtherInvestment)) -join ' / '
        $groupBalance = @((F $row.TotalAssets),(F $row.OpLiab),(F $row.Debt),(F $row.CommonBookEquity)) -join ' / '
        $parts = @($row.P,$groupTrading,$groupOther,(F $row.Revenue),$groupMargin,$groupTax,$groupCapex,$groupInvestment,(F $row.Borrow),(F $row.OwnerCF),$groupBalance)
        $lines.Add('| ' + ($parts -join ' | ') + ' |')
        if ([Math]::Abs([decimal]$row.TotalAssets - [decimal]$row.OpLiab - [decimal]$row.Debt - [decimal]$row.CommonBookEquity - [decimal]$row.MinorityBook) -gt [decimal]0.00000001) { throw "Unbalanced exported row $id" }
        if ([Math]::Abs([decimal]$row.CommonNI+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCInvestment-[decimal]$row.OtherInvestment+[decimal]$row.Borrow-[decimal]$row.OwnerCF) -gt [decimal]0.00000001) { throw "Owner cash flow mismatch $id" }
    }
}
$lines.Add('')
$lines.Add('## One-at-a-time assumption screen')
$lines.Add('')
$lines.Add('| Input | Base | Low | High | Weighted at low | Weighted at high |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $screen) {
    $parts = @($row.Assumption,$row.Base,$row.Low,$row.High,(F $row.WeightedLow),(F $row.WeightedHigh))
    $lines.Add('| ' + ($parts -join ' | ') + ' |')
}
if ($Save) {
    [System.IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-schedules.md'), $lines)
}
$lines
