$ErrorActionPreference = 'Stop'
$culture = [cultureinfo]::InvariantCulture
$historyEnd = 74.183445d
$markets = @{ A=3300d; B=3550d; C=2850d; E=3300d }
$lastResearchP5 = @{ A=91d; B=110d; C=68d; E=77d }
$lastResearchP10 = @{ A=118d; B=163d; C=78d; E=97d }
$actualMarkets = 2049.67d
$first = [datetime]'2026-12-15'
$detail = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$balances = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-balance-sheets.csv')

function F([decimal]$value) { $value.ToString('F2',$culture) }
function P([decimal]$value) { (F (100d * $value)) + '%' }
function Write-Row([object[]]$cells) { '| ' + ($cells -join ' | ') + ' |' }
function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$low = .5d
    [decimal]$high = 2d
    for ($i=0; $i -lt 90; $i++) {
        $middle = ($low + $high) / 2d
        $total = 1d
        for ($j=0; $j -lt $years; $j++) { $total *= $middle }
        if ($total * $start -gt $end) { $high = $middle } else { $low = $middle }
    }
    return ($high + $low) / 2d - 1d
}

if ([math]::Abs((Get-Cagr 100d 121d 2) - .10d) -gt .0000000001d) { throw 'CAGR check failed' }
$annualTables = foreach ($id in @('A','B','C','E')) {
    $rows = $detail | Where-Object ID -eq $id
    "### $id"
    ''
    '| P | Americas C/M/EBIT | EMEA C/M/EBIT | APAC C/M/EBIT | Sales | Payroll | SBC in payroll | Other costs | Rebalance | D&A | EBIT | EBIT % | Interest | Tax | NCI | Net common |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in $rows) {
        $geo = @($segments | Where-Object { $_.ID -eq $id -and $_.Period -eq $row.Period } | ForEach-Object {
            (F $_.Consulting) + '/' + (F $_.Managed) + '/' + (F $_.EBIT)
        })
        Write-Row (@($row.Period) + $geo + @((F $row.Revenue),(F $row.Payroll),(F $row.SBC),(F $row.OtherCosts),(F $row.Rebalance),
            (F $row.DA),(F $row.EBIT),(P $row.Margin),(F $row.Interest),(F $row.Tax),(F $row.NCI),(F $row.NetCommon)))
    }
    ''
    '| P | Capex | Δ working cap. | Transition | Deals | Net reinvest. | Borrowing | Owner cash | PV | Operating assets | Operating liabilities | Debt | NCI capital | Common capital |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in $rows) {
        Write-Row @($row.Period,(F $row.Capex),(F $row.WCInvestment),(F $row.TransitionInvestment),(F $row.Acquisitions),
            (F $row.NetInvestment),(F $row.NetBorrowing),(F $row.OwnerCash),(F $row.PV),(F $row.GrossAssets),
            (F $row.OperatingLiab),(F $row.Debt),(F $row.MinorityCapital),(F $row.CommonCapital))
    }
    ''
}
$annualTables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')

$valuationTables = @(
    '| ID | P5 vs research | P10 vs research | Growth to P5/P10 | P10 market share | P10 growth |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C','E')) {
        $row = $values | Where-Object ID -eq $id
        $ve = [decimal]$row.P5
        $vl = [decimal]$row.P10
        $growth = (P (Get-Cagr $historyEnd $ve 5)) + '/' + (P (Get-Cagr $historyEnd $vl 10))
        $p5 = (F $ve) + ' / ' + (F $lastResearchP5[$id]) + ' (' + (P ($ve / $lastResearchP5[$id] - 1d)) + ')'
        $p10 = (F $vl) + ' / ' + (F $lastResearchP10[$id]) + ' (' + (P ($vl / $lastResearchP10[$id] - 1d)) + ')'
        Write-Row @($id,$p5,$p10,$growth,(P ($vl/$markets[$id])),(P $row.LastGrowth))
    }
    ''
    '| ID | P11 sales | EBIT | NOPAT | Net common | Net reinvest. | Borrowing | Owner cash | Terminal value |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $terminal) {
        Write-Row @($row.ID,(F $row.TerminalRevenue),(F $row.TerminalEBIT),(F $row.TerminalNOPAT),(F $row.TerminalNet),
            (F $row.TerminalInvestment),(F $row.TerminalBorrow),(F $row.TerminalCash),(F $row.TerminalValue))
    }
    ''
    '| ID | Interest | Tax | Capex | D&A | Δ working cap. | Implied other investment |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $terminal) {
        Write-Row @($row.ID,(F $row.TerminalInterest),(F $row.TerminalTax),(F $row.TerminalCapex),(F $row.TerminalDA),
            (F $row.TerminalWC),(F $row.TerminalOther))
    }
    ''
    '| ID | PV explicit | PV terminal | Excess | Unfloored/share | Floored/share |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($row in $values) {
        $pvCells = @((F $row.PVForecast),(F $row.PVTerminal),(F $row.Excess))
        if ($row.ID -eq 'D') { $pvCells=@('—','—','—') }
        Write-Row (@($row.ID) + $pvCells + @((F $row.Raw),(F $row.Value)))
    }
    ''
    '| ID | −100 bp | +100 bp | No new borrowing | Hold P7 ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $values) {
        Write-Row @($row.ID,(F $row.Less100),(F $row.More100),(F $row.NoBorrow),(F $row.Freeze))
    }
    ''
    '| ID | Probability | Per share |'
    '|---|---:|---:|'
    foreach ($row in $values) {
        Write-Row @($row.ID,(F $row.Weight),(F $row.Value))
    }
)
$valuationTables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation-tables.md')
$largestBalanceResidual = 0d
foreach ($row in $balances) {
    $residual = [math]::Abs([decimal]$row.GrossAssets - [decimal]$row.OperatingLiab - [decimal]$row.Debt -
        [decimal]$row.MinorityCapital - [decimal]$row.CommonCapital)
    $largestBalanceResidual = [math]::Max($largestBalanceResidual,$residual)
}
if ($detail.Count -ne 40 -or $segments.Count -ne 120 -or $largestBalanceResidual -gt .00000001d) { throw 'Export check failed' }
"CAGR, 40 annual rows, 120 regional rows and reported operating balance reconciliation passed. Max residual: $largestBalanceResidual"
"Initial market share: $(P ($historyEnd/$actualMarkets))"
