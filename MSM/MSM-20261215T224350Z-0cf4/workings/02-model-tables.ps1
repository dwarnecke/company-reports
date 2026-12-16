$ErrorActionPreference = 'Stop'

# Format the saved decimal forecast for the report. Run the DCF with -Save first.
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$summary = Import-Csv (Join-Path $PSScriptRoot '02-model-summary.csv')
$output = New-Object 'System.Collections.Generic.List[string]'

function Add-Table($data, $columns, $headers) {
    $output.Add('| ' + ($headers -join ' | ') + ' |')
    $output.Add('| ' + ((@('---:') * $headers.Count) -join ' | ') + ' |')
    foreach ($row in $data) {
        $values = foreach ($column in $columns) {
            if ($column -in @('ID','Period','End')) { $row.$column }
            elseif ($column -in @('Margin','Margin10','Growth10','Gap5','Gap10','R','ReinvestmentRatio')) {
                '{0:P2}' -f [decimal]$row.$column
            } elseif ($column -in @('Value','Unfloored')) { '{0:F2}' -f [decimal]$row.$column }
            else { '{0:F1}' -f [decimal]$row.$column }
        }
        $output.Add('| ' + ($values -join ' | ') + ' |')
    }
    $output.Add('')
}

foreach ($id in @('A','B','C')) {
    $caseRows = $rows | Where-Object ID -eq $id
    $output.Add("## $id")
    $output.Add('')
    Add-Table $caseRows @('Period','Core','National','Public','Sales','COGS','Payroll','Freight','OtherOpex','SBC','DA','RPAFee','EBIT','Margin','Interest','Taxes','NI') @('P','Core','National','Public','Sales','Product cost','Payroll','Freight','Other costs','SBC','D&A','RPA fee','EBIT','Margin','Interest','Tax','NI')
    Add-Table $caseRows @('Period','Capex','WCInvestment','ExtraInvestment','NetInvestment','NetBorrow','OwnerCF','PV','OperatingAssets','OperatingLiab','Debt','Equity') @('P','Capex','Trade WC and cash','Other reinvest.','Net inv.','New debt','Owner CF','PV','Op. assets','Op. liab.','End debt','End equity')
}

Add-Table ($summary | Where-Object ID -ne 'D') @('ID','PVYears','PVTerminal','Growth10','Gap5','Gap10','Margin10','TerminalSales','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalNI','TerminalInvestment','TerminalBorrow','TerminalOCF','TerminalValue','Value') @('Case','Annual PV','Terminal PV','P10 growth','P5 gap','P10 gap','P10 margin','P11 sales','EBIT','NOPAT','Interest','Net income','Net investment','Net debt','FCFE','Terminal value','Per share')

$terminalCheck = foreach ($item in $summary | Where-Object ID -ne 'D') {
    $last = $rows | Where-Object { $_.ID -eq $item.ID -and $_.Period -eq '10' }
    [decimal]$terminalGrowth = [decimal]$item.TerminalSales / [decimal]$last.Sales - 1d
    [decimal]$workingCapital = [decimal]$last.Cash + [decimal]$last.NetAR + [decimal]$last.Inventory + [decimal]$last.Prepaid - [decimal]$last.AP - [decimal]$last.Accrued
    [decimal]$ordinaryInvestment = $workingCapital * $terminalGrowth +
        ([decimal]$last.Capex - [decimal]$last.DA + [decimal]$last.ExtraInvestment) * (1d + $terminalGrowth)
    [pscustomobject]@{ ID=$item.ID; ScaledInvestment=$ordinaryInvestment; ExtraRequired=[decimal]$item.TerminalInvestment-$ordinaryInvestment }
}
Add-Table $terminalCheck @('ID','ScaledInvestment','ExtraRequired') @('Case','P11 net investment at P10 component ratios','Additional P11 investment required at R')

$output | Set-Content -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-schedules.md')

$numRows = $rows.Count
if ($numRows -ne 30) { throw "Expected 30 going-concern periods, got $numRows." }
foreach ($row in $rows) {
    $assetCheck = [decimal]$row.OperatingAssets - [decimal]$row.OperatingLiab - [decimal]$row.Debt - [decimal]$row.Equity
    $cfCheck = [decimal]$row.NI + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.WCInvestment - [decimal]$row.ExtraInvestment + [decimal]$row.NetBorrow - [decimal]$row.OwnerCF
    if ([math]::Abs($assetCheck) -gt .000000001d -or [math]::Abs($cfCheck) -gt .000000001d) {
        throw "Forecast schedule does not reconcile in $($row.ID) period $($row.Period)."
    }
}
"Verified $numRows operating balance sheets and owner cash-flow calculations."

# FY26 issuer-proxy adjusted returns, using net trade receivables as operating
# and their purchaser fees as a cost, for consistency with the valuation.
$historicalReturns = @(
    @{ FY=2024; AdjustedNOPAT=304.072d; Capital=1900.259d; RPAFee=18.438d; Tax=.253d }
    @{ FY=2025; AdjustedNOPAT=237.049d; Capital=1847.327d; RPAFee=15.767d; Tax=.249d }
    @{ FY=2026; AdjustedNOPAT=285.605d; Capital=1860.796d; RPAFee=15.311d; Tax=.247d }
)
foreach ($year in $historicalReturns) {
    'FY{0} adjusted ROIC including the operating RPA fee: {1:P2}' -f $year.FY, (($year.AdjustedNOPAT - $year.RPAFee * (1d - $year.Tax)) / $year.Capital)
}
