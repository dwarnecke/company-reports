$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

function Add-Table([System.Collections.Generic.List[string]]$Text, $Rows, [string[]]$Columns) {
    $Text.Add('| ' + ($Columns -join ' | ') + ' |')
    $Text.Add('| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($item in $Rows) {
        $cells = foreach ($column in $Columns) {
            $v = $item.$column
            if ($null -eq $v -or $v -eq '') { '-' }
            elseif ($column -in @('ID','Name','Assumption','Period')) { $v }
            elseif ($column -in @('EBITMargin','Growth','Return','ReinvestmentRate','Prob')) {
                '{0:0.00}%' -f ([decimal]$v*100)
            } else { '{0:0.00}' -f [decimal]$v }
        }
        $Text.Add('| ' + ($cells -join ' | ') + ' |')
    }
    $Text.Add('')
}

$report = [System.Collections.Generic.List[string]]::new()
foreach ($caseID in @('A','B','C')) {
    $rows = Import-Csv "02-model-schedule-$caseID.csv"
    if ($rows.Count -ne 10) { throw "Incomplete schedule for $caseID" }
    foreach ($line in $rows) {
        if ([Math]::Abs([decimal]$line.BalanceCheck) -gt [decimal]0.00000001) { throw "Balance error in $caseID" }
        $cashFlow = [decimal]$line.NI + [decimal]$line.DA - [decimal]$line.Capex -
            [decimal]$line.WCInvestment - [decimal]$line.OtherInvestment + [decimal]$line.DebtAdded
        if ([Math]::Abs($cashFlow-[decimal]$line.OwnerCF) -gt [decimal]0.00000001) { throw "Cash flow error in $caseID" }
    }
    $report.Add("### $caseID")
    $report.Add('')
    Add-Table $report $rows @('Period','Roof','Insulation','Lumber','Revenue','EBITMargin','EBIT','Interest','CashTax','PrefDiv','SBC','NI')
    Add-Table $report $rows @('Period','DA','Capex','WCInvestment','OtherInvestment','DebtAdded','OwnerCF','PV','Cash','WC','PPE','DealCapital','IC','Debt','CommonCapital')
}
$valuations = Import-Csv '02-model-valuation.csv'
Add-Table $report $valuations @('ID','Prob','Raw','Unit','OwnerPV','TVPV','ClaimAdjustment','TerminalSales','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalTax','TerminalNI','TerminalReinvestment','TerminalNetBorrow','TerminalFCFE','TerminalValue','Return','ReinvestmentRate')
Add-Table $report (Import-Csv '02-model-sensitivities.csv') @('ID','Minus100','Plus100','NoBorrow','HoldP8')
Add-Table $report (Import-Csv '02-model-ranges.csv') @('Assumption','Low','High','AtLow','AtHigh','Swing')
$totalP = [decimal]0
$weighted = [decimal]0
foreach ($item in $valuations) {
    $totalP += [decimal]$item.Prob
    $weighted += [decimal]$item.Prob*[decimal]$item.Unit
}
if ($totalP -ne 1) { throw 'Probabilities must total 1' }
$report.Add(('Verified weighted value per share {0:0.000000}' -f $weighted))
$report | Set-Content -LiteralPath './02-model-schedules.md' -Encoding UTF8
$report
