$ErrorActionPreference = 'Stop'
$Folder = Join-Path $PSScriptRoot '02-model-schedules'

function Get-Number($Number) { return ([decimal]$Number).ToString('0') }
function Get-Rate($Number) { return ([decimal]$Number * 100).ToString('0.0') + '%' }

$Tables = foreach ($ID in @('A','B','C','D')) {
    $Rows = Import-Csv (Join-Path $Folder ($ID+'-annual.csv'))
    $Terminal = Import-Csv (Join-Path $Folder ($ID+'-terminal.csv'))
    '## Outcome ' + $ID
    ''
    '| P | kt LCE / USD per kg | Energy / Specialties / PCS | EBIT / margin | Interest / tax | JV NI / minority | NI common | D&A / capex | WC / other inv. | Borrowing | Discrete cash | Owner CF |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Rows) {
        '| {0} | {1} / {2:N2} | {3} / {4} / {5} | {6} / {7} | {8} / {9} | {10} / {11} | {12} | {13} / {14} | {15} / {16} | {17} | {18} | {19} |' -f $Row.P,(Get-Number $Row.Volume),([decimal]$Row.Realized),(Get-Number $Row.EnergySales),(Get-Number $Row.SpecSales),(Get-Number $Row.PCSSales),(Get-Number $Row.EBIT),(Get-Rate $Row.Margin),(Get-Number $Row.Interest),(Get-Number $Row.CashTax),(Get-Number $Row.JVNetIncome),(Get-Number $Row.NCI),(Get-Number $Row.NetIncomeToCommon),(Get-Number $Row.DA),(Get-Number $Row.Capex),(Get-Number $Row.WCInvest),(Get-Number $Row.OtherReinvest),(Get-Number $Row.NetBorrowing),(Get-Number $Row.DiscreteCash),(Get-Number $Row.CashFlow)
    }
    ''
    '| P | Operating WC | Productive assets | Operating stakes | Other op. assets net | Invested capital | Debt | Book equity funding |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Rows) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $Row.P,(Get-Number $Row.WC),(Get-Number $Row.ProductiveAssets),(Get-Number $Row.OperatingStakes),(Get-Number $Row.OtherNet),(Get-Number $Row.InvestedCapital),(Get-Number $Row.ClosingDebt),(Get-Number $Row.BookEquity)
    }
    ''
    '| P | Total sales | Energy EBIT | Specialty EBIT | PCS EBIT | Corp EBIT | Cash dividends from JVs | SBC | P growth |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Rows) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $Row.P,(Get-Number $Row.Revenue),(Get-Number $Row.EnergyEBIT),(Get-Number $Row.SpecEBIT),(Get-Number $Row.PCSEBIT),(Get-Number $Row.CorpEBIT),(Get-Number $Row.JVCash),(Get-Number $Row.SBC),(Get-Rate $Row.Growth)
    }
    ''
    'Terminal | rev {0} | EBIT {1} | NI {2} | NOPAT {3} | net investment {4} | net borrow {5} | FCFE {6} | TV {7} | PV {8} | D&A {9} | capex {10} | WC invest {11} | other invest {12}' -f (Get-Number $Terminal.Revenue),(Get-Number $Terminal.EBIT),(Get-Number $Terminal.NI),(Get-Number $Terminal.NOPAT),(Get-Number $Terminal.NetInvest),(Get-Number $Terminal.Borrowing),(Get-Number $Terminal.CashFlow),(Get-Number $Terminal.TerminalValue),(Get-Number $Terminal.PV),(Get-Number $Terminal.DA),(Get-Number $Terminal.Capex),(Get-Number $Terminal.WCInvest),(Get-Number $Terminal.OtherInvestment)
    'P10 metrics | EBIT margin {0} | annual growth {1} | capex / sales {2} | P10 net reinvestment {3} | P7 EBIT margin {4} | P7 capex / sales {5}' -f (Get-Rate $Rows[9].Margin),(Get-Rate $Rows[9].Growth),(Get-Rate ([decimal]$Rows[9].Capex/[decimal]$Rows[9].Revenue)),(Get-Number $Rows[9].NetInvest),(Get-Rate $Rows[6].Margin),(Get-Rate ([decimal]$Rows[6].Capex/[decimal]$Rows[6].Revenue))
    ''
}
$Tables | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-outcome-tables.md')
$Tables

