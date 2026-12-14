# Format model CSVs without revaluing the company.
$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$workspace = $PSScriptRoot

function Format-Num($value) { '{0:N0}' -f [decimal]$value }
function Format-Rate($value) { '{0:P2}' -f [decimal]$value }
function Format-Group($row,$names) { ($names | ForEach-Object { Format-Num $row.$_ }) -join ' / ' }

$document = @(
    foreach ($id in @('A','B','C','D')) {
        "### $id"
        ''
        '| P | Sales | AM / CN / ROW | Product / local other COGS / local selling | Corporate / SBC | EBIT / margin | Tax / norm. NI | D&A / capex / change WC | Other / exit | Owner cash / PV |'
        '|---:|---:|---|---|---|---|---|---|---|---|'
        foreach ($row in $rows | Where-Object Id -eq $id) {
            '| {0} | {1} | {2} | {3} | {4} | {5} / {6} | {7} | {8} | {9} | {10} |' -f $row.Year,(Format-Num $row.Sales),(Format-Group $row @('Americas','China','Rest')),(Format-Group $row @('Product','Occupancy','Selling')),(Format-Group $row @('Corporate','SBC')),(Format-Num $row.EBIT),(Format-Rate $row.Margin),(Format-Group $row @('Tax','NI')),(Format-Group $row @('DA','Capex','WCInvestment')),(Format-Group $row @('OtherCapex','TransientCash')),(Format-Group $row @('OwnerCash','PV'))
        }
        ''
    }
    '### Operating balance sheet'
    ''
    '| ID | P | Inventory / trade assets / trade liabilities | Op. cash / tax asset | Net PP&E / net other assets | ROU / lease liability | Operating assets / operating liabilities | Operating equity |'
    '|---|---:|---|---:|---|---|---|---:|'
    foreach ($row in $rows) {
        $netOther = [decimal]$row.OtherAssets - [decimal]$row.OtherLiabilities
        '| {0} | {1} | {2} | {3} | {4} / {5} | {6} | {7} | {8} |' -f $row.Id,$row.Year,(Format-Group $row @('Inventory','TradeAssets','TradeLiabilities')),(Format-Group $row @('Cash','TaxPrepaid')),(Format-Num $row.PPE),(Format-Num $netOther),(Format-Group $row @('ROU','LeaseLiability')),(Format-Group $row @('Assets','Liabilities')),(Format-Num $row.Equity)
    }
    ''
    '### Terminal'
    ''
    '| ID | Sales / EBIT / NOPAT | D&A / implied capex / change WC / other | Net investment | Owner cash | Terminal value | PV of terminal | PV of explicit cash |'
    '|---|---|---|---:|---:|---:|---:|---:|'
    foreach ($t in $terminal) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $t.Id,(Format-Group $t @('TS','TEbit','TNopat')),(Format-Group $t @('TDA','TCapex','TWC','TOtherCapex')),(Format-Num $t.TInvest),(Format-Num $t.TOwner),(Format-Num $t.TV),(Format-Num $t.PvTV),(Format-Num $t.PvCash)
    }
)
$document | Set-Content -LiteralPath (Join-Path $workspace '02-model-schedules.md') -Encoding utf8
$document
foreach ($id in @('A','B','C','D')) {
    $p = @($rows | Where-Object Id -eq $id)
    'Summary {0}: Q4 {1:N3}, FY27 {2:N1}, P1 cash tax {3:N1}, end sales {4:N1} {5:N1}, pre-fade & P10 capex {6:P2} {7:P2}, P10 D&A {8:P2}, P10 growth {9:P2}, pre-fade and P10 margins {10:P2} {11:P2}' -f $id,([decimal]$p[0].Q4Ebit),([decimal]$p[0].FY27),([decimal]$p[0].CashTax),([decimal]$p[4].Sales),([decimal]$p[9].Sales),([decimal]$p[5].Capex/[decimal]$p[5].Sales),([decimal]$p[9].Capex/[decimal]$p[9].Sales),([decimal]$p[9].DA/[decimal]$p[9].Sales),([decimal]$p[9].Growth),([decimal]$p[5].Margin),([decimal]$p[9].Margin)
}
'Maximum exact ledger residual USD million {0}' -f (($rows | ForEach-Object {[math]::Abs([decimal]$_.BalanceCheck)} | Measure-Object -Maximum).Maximum)

