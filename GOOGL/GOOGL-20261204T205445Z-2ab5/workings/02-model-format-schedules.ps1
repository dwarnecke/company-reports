$ErrorActionPreference = 'Stop'
$results = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$report = [System.Collections.Generic.List[string]]::new()
foreach ($id in @('A','B','C','D','E')) {
    $result = $results | Where-Object Id -EQ $id
    $data = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $report.Add("### $id | $($result.Name)")
    $report.Add('')
    $report.Add('| P | Search/YT/Net/Plans | Cloud hosted/seats/TPU | Bets | Revenue | EBIT % | Interest/Tax/Pref | NI | D&A/Capex/WC/Other | Debt raised | Owner CF | Assets/Op liabilities/Debt/Equity |')
    $report.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $data) {
        $svc = '{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f [decimal]$row.Search,[decimal]$row.YouTube,[decimal]$row.Network,[decimal]$row.PlansDevices
        $cloud = '{0:F0}/{1:F0}/{2:F0}' -f [decimal]$row.Hosted,[decimal]$row.Seats,[decimal]$row.TPU
        $finance = '{0:F0}/{1:F0}/{2:F1}' -f [decimal]$row.Interest,[decimal]$row.Taxes,[decimal]$row.Preferred
        $investment = '{0:F0}/{1:F0}/{2:F0}/{3:F1}' -f [decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WorkingCapitalInvestment,[decimal]$row.OtherInvestment
        $bs = '{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f [decimal]$row.Assets,[decimal]$row.OperatingLiabilities,[decimal]$row.Debt,[decimal]$row.Equity
        $report.Add(('| {0} | {1} | {2} | {3:F1} | {4:F0} | {5:P1} | {6} | {7:F0} | {8} | {9:F0} | {10:F0} | {11} |' -f (
            $row.Period,$svc,$cloud,[decimal]$row.Other,[decimal]$row.Revenue,[decimal]$row.Margin,$finance,
            [decimal]$row.NetIncome,$investment,[decimal]$row.NetBorrowing,[decimal]$row.OwnerCF,$bs
        )))
    }
    $report.Add('')
}
$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$report
