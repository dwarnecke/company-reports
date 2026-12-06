$ErrorActionPreference = 'Stop'
$outcomes = @('A','B','C')
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('# Deere valuation schedules')
$report.Add('')
$report.Add('USD billions. Margin and growth are percentages. Finance is Financial Services. Totals use full precision.')

function Add-Row($line, $columns) {
    $formatted = foreach ($column in $columns) {
        $value = [decimal]$line.($column)
        if ($column -eq 'Year') { 'P{0}' -f $value }
        elseif ($column -in @('Margin','Growth')) { '{0:P1}' -f $value }
        else { '{0:F2}' -f $value }
    }
    $report.Add('| '+($formatted -join ' | ')+' |')
}

foreach ($id in $outcomes) {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $report.Add('')
    $report.Add("## $id")
    $report.Add('')
    $report.Add('| P | PPA | SAT | CF | Finance | Other revenue | Total | Growth | EBIT | Margin | Cash tax | NI to common |')
    $report.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) { Add-Row $row @('Year','Ppa','Sat','Cf','Finance','OtherRevenue','Revenue','Growth','Ebit','Margin','CashTaxes','Income') }
    $report.Add('')
    $report.Add('| P | D&A | Capex incl. net fleet additions | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | PV |')
    $report.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) { Add-Row $row @('Year','TotalDA','TotalCapex','WorkingCapitalInvestment','OtherInvestment','NetInvestment','NetBorrowing','OwnerCash','PV') }
    $report.Add('')
    $report.Add('| P | Operating WC | Plant, software and other productive assets | Captive net operating equity | Net operating assets | Industrial financing debt | Operating equity | Captive portfolio | Captive matched debt |')
    $report.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) { Add-Row $row @('Year','OperatingWC','ProductiveAssets','CaptiveEquity','NetOperatingAssets','Debt','Equity','Portfolio','CaptiveFunding') }
    $report.Add('')
    $report.Add('| P | PPA EBIT | SAT EBIT | CF EBIT | Finance operating profit | Corporate costs | Industrial interest | Materials, labor and freight | Factory overhead | Warranty | Dealer/selling | SBC | Engineering | Incremental tech cost |')
    $report.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) { Add-Row $row @('Year','PpaProfit','SatProfit','CfProfit','FinanceProfit','Corporate','IndustrialInterest','Direct','Factory','Warranty','Selling','SBC','Engineering','TechCost') }
    $report.Add('')
    $report.Add('| P | PPA unit index | SAT unit index | CF unit index | PPA net ASP index | SAT net ASP index | CF net ASP index | Total machine revenue | Total parts | Incremental technology |')
    $report.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) { Add-Row $row @('Year','PpaUnits','SatUnits','CfUnits','PpaPrice','SatPrice','CfPrice','MachineSales','PartsSales','TechSales') }
}
$report | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$report
