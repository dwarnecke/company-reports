$ErrorActionPreference = 'Stop'
$forecast = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$sensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$tests = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-tests.csv')
function F($value) {
    if ('' -eq $value) { return '—' }
    return ([decimal]$value).ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
}
function Write-Row($Values) {
    '| ' + (($Values | ForEach-Object { "$_" }) -join ' | ') + ' |'
}
function Write-Header($Values) {
    Write-Row $Values
    Write-Row @($Values | ForEach-Object { '---' })
}
$entries = foreach ($id in @('A','B','C','D')) {
    "### $id"
    ''
    Write-Header @('P','Sales','Service','Mktg/Commerce','Slack','Apps usage','Data and platform','Services','Braze & Cresta','Revenue','EBIT %')
    foreach ($row in $forecast.Where({$_.Case -eq $id})) {
        Write-Row @($row.P,(F $row.Sales),(F $row.Service),(F $row.Marketing),(F $row.Slack),(F $row.AppUsage),
            (F $row.Data),(F $row.Consulting),(F ([decimal]$row.Braze+[decimal]$row.Cresta)),(F $row.Revenue),(F ([decimal]$row.Margin*100d)))
    }
    ''
    Write-Header @('P','EBIT','Interest','Tax','NI','D&A','Capex','WC','Other','Borrow','FCFE','Operating assets','Operating liabilities','Debt','Book equity')
    foreach ($row in $forecast.Where({$_.Case -eq $id})) {
        Write-Row @($row.P,(F $row.EBIT),(F $row.Interest),(F $row.Tax),(F $row.NI),(F $row.DA),
            (F $row.Capex),(F $row.WC),(F $row.Other),(F $row.Borrow),(F $row.Owner),(F $row.OperatingAssets),
            (F $row.OperatingLiabilities),(F $row.Debt),(F $row.BookEquity))
    }
    ''
}
$checks = @(
    '### Valuation components'
    ''
    (Write-Header @('Case','Terminal revenue','Terminal EBIT','Terminal interest','Tax','NOPAT','NI','Investment','Borrow','FCFE','TV','PV(TV)','PV(Periods)','Excess','Price'))
    foreach ($v in $values.Where({$_.Id -ne 'E'})) {
        Write-Row @($v.Id,(F $v.TerminalRevenue),(F $v.TerminalEBIT),(F $v.TerminalInterest),(F $v.TerminalTax),
            (F $v.TerminalNOPAT),(F $v.TerminalNI),(F $v.TerminalInvestment),(F $v.TerminalBorrow),(F $v.TerminalOwner),
            (F $v.TerminalValue),(F $v.TerminalPV),(F $v.ExplicitPV),(F $v.Excess),(F $v.Price))
    }
    ''
    '### Valuation sensitivities'
    ''
    (Write-Header @('ID','Base','Unfloored','Minus 100','Plus 100','No borrowing','P5 ratios'))
    foreach ($s in $sensitivity) {
        Write-Row @($s.Id,(F $s.Price),(F $s.Unfloored),(F $s.Minus100),(F $s.Plus100),(F $s.NoNewBorrowing),(F $s.FreezeP5))
    }
    ''
    '### Key assumptions'
    ''
    (Write-Header @('Assumption','Low input','High input','Low input value','High input value','Span'))
    foreach ($t in $tests | Select-Object -First 6) {
        Write-Row @($t.Assumption,(F $t.Low),(F $t.High),(F $t.LowValue),(F $t.HighValue),(F $t.Span))
    }
)
$entries + $checks | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding UTF8
$entries + $checks
