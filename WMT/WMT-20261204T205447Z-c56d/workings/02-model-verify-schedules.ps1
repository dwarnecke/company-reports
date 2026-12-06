# Turn the calculated schedules into review tables and check their accounting identity.
$ErrorActionPreference = 'Stop'
$base = $PSScriptRoot
$rows = Import-Csv -LiteralPath (Join-Path $base '02-model-schedules.csv')
$outcomes = Import-Csv -LiteralPath (Join-Path $base '02-model-outcomes.csv')
if ($rows.Count -ne 40 -or $outcomes.Count -ne 5) { throw 'Missing forecast years or outcomes.' }

$forecastFields = @('US','Intl','Sam','Revenue','Growth','EBIT','Margin','Interest','Tax','MinorityIncome','NetIncome','DA','Capex','WCInvestment','OtherInvestment','Borrowing','OwnerCF','PV')
$balanceFields = @('Cash','AR','Inventory','Prepaid','AP','Accrual','NetPPE','OperatingROU','OperatingLease','TotalAssets','NonDebtLiabilities','DebtClosing','MinorityEquity','CommonEquity')
$terminalFields = @('P5','P10','TerminalSales','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalIncome','TerminalInvestment','TerminalBorrow','TerminalCF','TerminalValue','PVForecast','PVTerminal','Unfloored')

function Format-Value([string]$key, [decimal]$value) {
    if ($key -in @('Margin','Growth')) { return ($value * 100).ToString('0.00') + '%' }
    $value.ToString('0.00')
}
function Format-TableMarkdown($records,[string[]]$fields,[string]$first) {
    '| ' + $first + ' | ' + ($fields -join ' | ') + ' |'
    '|---|' + (':---:|' * $fields.Length)
    foreach ($record in $records) {
        $values = foreach ($key in $fields) { Format-Value $key $record.$key }
        '| ' + $record.$first + ' | ' + ($values -join ' | ') + ' |'
    }
}
foreach ($row in $rows) {
    [decimal]$balance = [decimal]$row.TotalAssets - [decimal]$row.NonDebtLiabilities - [decimal]$row.DebtClosing - [decimal]$row.MinorityEquity - [decimal]$row.CommonEquity
    [decimal]$fcfe = [decimal]$row.NetIncome + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.WCInvestment - [decimal]$row.OtherInvestment + [decimal]$row.Borrowing
    if ([math]::Abs($balance) -gt 0.00000001d -or [math]::Abs($fcfe - [decimal]$row.OwnerCF) -gt 0.00000001d) {
        throw "Reconciliation failure for $($row.ID) P$($row.P)"
    }
}
$operating = foreach ($id in @('A','B','C','D')) {
    $group = $rows | Where-Object ID -eq $id
    "### $id"
    ''
    Format-TableMarkdown $group $forecastFields 'P'
    ''
}
$operating | Set-Content -LiteralPath (Join-Path $base '02-model-annual-forecast.md') -Encoding utf8
$balances = foreach ($id in @('A','B','C','D')) {
    $group = $rows | Where-Object ID -eq $id
    "### $id balance sheet"
    ''
    Format-TableMarkdown $group $balanceFields 'P'
    ''
}
$balances | Set-Content -LiteralPath (Join-Path $base '02-model-balance-sheets.md') -Encoding utf8
$terminal = Format-TableMarkdown ($outcomes | Where-Object ID -ne E) $terminalFields 'ID'
$terminal | Set-Content -LiteralPath (Join-Path $base '02-model-terminal.md') -Encoding utf8

[decimal]$wmtFY25Funding = 3.068d+35.999d+6.723d+97.421d+.271d
[decimal]$wmtFY26Funding = 6.596d+38.166d+6.761d+105.887d+.293d
[decimal]$wmtFY26BookROIC = (29.825d*(1-.244d))/(($wmtFY25Funding+$wmtFY26Funding)/2)
[decimal]$costcoAnnualIncrement = ((11.685d-10.383d)*(1-.247d))/(35.633d-31.909d)
[decimal]$costcoTwoYearIncrement = ((11.685d-9.285d)*(1-.247d))/(35.633d-29.032d)
[decimal]$fy27Net = 753.841d-(3.704d+1.79d+2.74d+.081d)
[decimal]$p1FY28Projection = 0
foreach ($row in $rows | Where-Object ID -eq 'A' | Where-Object P -eq 1) {
    [decimal]$p1FY28Projection = .64d*(753.841d-554.523d)
    "P1 FY27 stub $p1FY28Projection and FY28 portion $([decimal]$row.Revenue-$p1FY28Projection)"
}
"FY27 net sales $fy27Net"
"FY27 implied nominal company net sales range $([math]::Round(706.413d*1.056d,3)) to $([math]::Round(706.413d*1.059d,3))"
"Walmart gross-book FY26 after-tax operating ROIC: $([math]::Round($wmtFY26BookROIC*100d,2))%"
"Costco incremental NOPAT to net PPE: $([math]::Round($costcoAnnualIncrement*100d,2))% for FY25-FY26, $([math]::Round($costcoTwoYearIncrement*100d,2))% for FY24-FY26"
"2026 model verified: $($rows.Count) annual cash-flow and balance-sheet identities."
$operating
$terminal

