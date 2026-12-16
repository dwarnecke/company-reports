$ErrorActionPreference = 'Stop'
function Format-ReportRow($row, $keys) {
    $cells = foreach ($key in $keys) {
        if ($key -in @('ID','Period','Segment')) { $row.$key }
        elseif ($key -in @('Margin','Growth','R','ReinvestRate')) { '{0:P2}' -f [decimal]$row.$key }
        else { '{0:N2}' -f [decimal]$row.$key }
    }
    return '| ' + ($cells -join ' | ') + ' |'
}
$cash = Import-Csv (Join-Path $PSScriptRoot '02-model-cash-flow.csv')
$balance = Import-Csv (Join-Path $PSScriptRoot '02-model-balance.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$segments = Import-Csv (Join-Path $PSScriptRoot '02-model-segment.csv')
$ids = @('A','B','C','E')
$cashKeys = @('Period','Mat','Build','Intl','Revenue','EBIT','Margin','Interest','Tax','NI','DDA','Capex','WCUse','Other','Borrow','OwnerCash')
$balanceKeys = @('Period','Productive','Goodwill','WC','Debt','ComEquity','IC')
$terminalKeys = @('ID','Revenue','EBIT','NOPAT','Interest','NI','R','ReinvestRate','Invest','Borrow','OwnerCash','ExplicitPV','PV','Value')
$report = foreach ($id in $ids) {
    "### $id"
    ''
    '| P | Materials | Building | International | Revenue | EBIT | EBIT % | Interest | Tax | Common NI | D&A | Capex | WC inv. | Deal cash | Net debt raised | Owner CF |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in ($cash | Where-Object ID -eq $id)) { Format-ReportRow $row $cashKeys }
    ''
    '| P | Productive assets | Goodwill | Operating WC | Debt | Common book equity | Invested capital |'
    '|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in ($balance | Where-Object ID -eq $id)) { Format-ReportRow $row $balanceKeys }
    ''
    [decimal]$marginSum = 0
    foreach ($row in ($cash | Where-Object ID -eq $id)) { $marginSum += [decimal]$row.Margin }
    '- Arithmetic average annual EBIT margin {0:P2}.' -f ($marginSum/10)
    ''
}
$report += '| ID | Revenue | EBIT | NOPAT | Interest | Common NI | R | NOPAT reinvested | Net investment | Borrowing | Owner CF | PV explicit | PV terminal | Per share |'
$report += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$report += @(foreach ($row in $terminal) { Format-ReportRow $row $terminalKeys })
$report | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$segments | Where-Object Period -in @('1','4','7','10') | ForEach-Object {
    $row=$_
    'Segment {0} P{1} {2}: margin {3:P2}, capex {4:P2}, D&A {5:P2}, WC {6:P2}' -f $row.ID,$row.Period,$row.Segment,([decimal]$row.EBIT/[decimal]$row.Revenue),([decimal]$row.Capex/[decimal]$row.Revenue),([decimal]$row.DDA/[decimal]$row.Revenue),([decimal]$row.WorkingCapital/[decimal]$row.Revenue)
}
Get-Content (Join-Path $PSScriptRoot '02-model-schedules.md')
