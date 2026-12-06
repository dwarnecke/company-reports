$ErrorActionPreference = 'Stop'

$rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$metrics = [ordered]@{
    Wholesale = 'Wholesale revenue'; Retail = 'Retail revenue'; Sales = 'Revenue'
    GrossProfit = 'Gross profit'; SBC = 'SBC included'; EBIT = 'EBIT'; Margin = 'EBIT margin'
    Interest = 'Interest'; Tax = 'Tax'; NetIncome = 'Normalized net income'
    CashClaims = 'Cash exit and legal costs'; DA = 'D&A'; Capex = 'Cash capex'
    WCInvestment = 'Working capital investment'; OtherInvestment = 'Other reinvestment'
    Borrowing = 'Net borrowing'; FCFE = 'Owner cash flow'
    NWC = 'Closing trade working capital'; LongAssets = 'Closing PP&E, intangibles and goodwill'
    OtherNet = 'Closing other net operating assets'; Invested = 'Closing invested capital'
    Debt = 'Closing debt'; Equity = 'Closing operating book equity'
}
$sections = @('# Annual operating schedules', '', 'USD millions except EBIT margin. Minimum operating cash is $140 million in every period.', '')
foreach ($group in $rows | Group-Object ID) {
    $sections += "## $($group.Name)"
    $sections += ''
    $sections += '| USD millions | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |'
    $sections += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($metric in $metrics.Keys) {
        $cells = foreach ($row in $group.Group) {
            $value = [decimal]$row.$metric
            if ($metric -eq 'Margin') { '{0:P1}' -f $value } else { '{0:F0}' -f $value }
        }
        $sections += '| ' + $metrics[$metric] + ' | ' + ($cells -join ' | ') + ' |'
    }
    $sections += ''
}
$sections | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$sections
