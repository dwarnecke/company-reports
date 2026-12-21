# Write the model's forecast and valuation tables from the calculation script.
$ErrorActionPreference = 'Stop'
$calculation = Join-Path $PSScriptRoot '02-model-owner-cash-flow.ps1'
$result = @(& $calculation -SaveTables)
$constants = $result[0] | ConvertFrom-Json
$details = @{}
foreach ($record in $result[1..6]) {
    $item = $record | ConvertFrom-Json
    $details[$item.ID] = $item
}
$sensitivities = $result[-1] | ConvertFrom-Json
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$modelNames = @{ A='Channel Reset'; B='Broadacre Adoption'; C='Generic Displacement'; D='Restricted Uses'; E='Creditor Restructuring'; F='Waste Liability' }
$moneyPattern = '0;-0;0'

function Get-Money([double]$Value) { $Value.ToString($moneyPattern, [cultureinfo]::InvariantCulture) }
function Get-Price([double]$Value) { $Value.ToString('0.00;-0.00;0.00',[cultureinfo]::InvariantCulture) }
function Get-Percent([double]$Value) { $Value.ToString('0.0%;-0.0%;0.0%',[cultureinfo]::InvariantCulture) }

$forecast = foreach ($id in @('A','B','C','D','F')) {
    $rows = @($schedule | Where-Object { $_.ID -eq $id })
    "### $id $($modelNames[$id])"
    ''
    if ($id -ne 'F') {
        '| P | Legacy | Ryn / Cy | New | Sales | Cash COGS | SG&A / R&D | D&A | EBIT (%) | Interest / cash tax / NCI | NI |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            '| {0} | {1} | {2} / {3} | {4} | {5} | {6} | {7} / {8} | {9} | {10} ({11}) | {12} / {13} / {14} | {15} |' -f
                $row.P,(Get-Money $row.Legacy),(Get-Money $row.Ryn),(Get-Money $row.Cy),(Get-Money $row.New),
                (Get-Money $row.Sales),(Get-Money $row.CashCOGS),(Get-Money $row.SGA),(Get-Money $row.RD),(Get-Money $row.DA),
                (Get-Money $row.EBIT),(Get-Percent $row.Margin),(Get-Money $row.Interest),(Get-Money $row.CashTax),
                (Get-Money $row.NCI),(Get-Money $row.NetIncome)
        }
        ''
        '| P | Capex | WC investment / other | Net investment | Net borrowing | Owner cash | Trade WC | Productive assets | Held / reserve / advance | Net assets | Debt / common equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            $reserves = [double]$row.Env + [double]$row.Pension
            '| {0} | {1} | {2} / {3} | {4} | {5} | {6} | {7} | {8} | {9} / {10} / {11} | {12} | {13} / {14} |' -f
                $row.P,(Get-Money $row.Capex),(Get-Money $row.WCInvestment),(Get-Money $row.OtherInvestment),
                (Get-Money $row.Investment),(Get-Money $row.NetBorrowing),(Get-Money $row.OwnerCash),(Get-Money $row.TradeWC),
                (Get-Money $row.Productive),(Get-Money $row.Held),(Get-Money $reserves),(Get-Money $row.Contract),
                (Get-Money $row.Capital),(Get-Money $row.Debt),(Get-Money $row.Common)
        }
    } else {
        'Income and closing balances are as in A. The separate Currenta payment reduces owner cash in period 4.'
        ''
        '| P | Currenta cash | Net investment | Owner cash |'
        '|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            '| {0} | {1} | {2} | {3} |' -f $row.P,(Get-Money $row.LegalPaid),(Get-Money $row.Investment),(Get-Money $row.OwnerCash)
        }
    }
    ''
}

$values = @(
    '### Terminal and present values'
    ''
    '| ID | Sales | EBIT | NOPAT | Interest | NI | Investment | New debt | Owner cash | Terminal value | PV terminal | PV periods | Raw/share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C','D','F')) {
        $t = $details[$id]
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |' -f
            $id,(Get-Money $t.TerminalSales),(Get-Money $t.TerminalEBIT),(Get-Money $t.NOPAT),
            (Get-Money $t.TerminalInterest),(Get-Money $t.TerminalNI),(Get-Money $t.TerminalInvestment),
            (Get-Money $t.TerminalBorrow),(Get-Money $t.TerminalOwner),(Get-Money $t.TerminalValue),
            (Get-Money $t.PVTerminal),(Get-Money $t.PVExplicit),(Get-Price $t.Unfloored)
    }
    ''
    '### Sensitivities'
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $sensitivities) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $row.ID,(Get-Price $row.LowRate),(Get-Price $row.HighRate),(Get-Price $row.NoBorrow),(Get-Price $row.Peak)
    }
    ''
    '### Outcome values'
    ''
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($row in $sensitivities) {
        '| {0} | {1} | {2} | {3} |' -f $row.ID,$row.Name,(Get-Price $row.Weight),(Get-Price $row.Base)
    }
    '| | Probability-weighted | 1.00 | {0} |' -f (Get-Price $constants.WeightedFairValue)
    ''
    '### Default recovery'
    ''
    ($details.E | ConvertTo-Json -Compress)
)
$forecast | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.md') -Encoding UTF8
$values | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-values.md') -Encoding UTF8
$constants | ConvertTo-Json -Compress
$forecast
$values
