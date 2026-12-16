$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$file = Join-Path $PSScriptRoot '02-model-schedules.md'
$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$priorEBIT = [decimal]3.201
$priorEquity = [decimal]6.748
$priorDebt = [decimal]9.193
$priorTied = [decimal]5.134
$priorAvailable = [decimal]6.710
$priorEffective = [decimal]0.297
$trailingEBIT = [decimal]2.859
$cashTaxes = [decimal[]]@(0.651,1.052,1.013)
$pretaxHistory = [decimal[]]@(1.553,2.432,2.842)
$nuExpectedLoss = [decimal]4.2049
$nuCreditInterest = [decimal]4.5978 + [decimal]4.7843
$nuCard = [decimal[]]@(14.619312,21.751226)
$nuOther = [decimal[]]@(6.116455,10.915453)
$priorIC = $priorEquity + $priorDebt - $priorTied - ($priorAvailable - $OperatingCashFloor - $CashAccessReserve)
$trailingEffective = ([decimal]0.845 + [decimal]0.455 - [decimal]0.620) / ([decimal]2.842 + [decimal]1.786 - [decimal]2.058)
$t = [decimal]0.0001
if ([Math]::Abs(([decimal]110 / [decimal]100 - 1) - [decimal]0.1) -gt $t) { throw 'Known return check failed.' }
"FY25 / TTM effective ROIC on end invested capital: {0:P2} / {1:P2}" -f ($priorEBIT*(1-$priorEffective)/$priorIC),($trailingEBIT*(1-$trailingEffective)/$SeptemberInvested)
"FY25 / TTM normalized ROIC on end invested capital at 32.5% tax: {0:P2} / {1:P2}" -f ($priorEBIT*(1-.325)/$priorIC),($trailingEBIT*(1-.325)/$SeptemberInvested)
"FY23-25 cash-tax / pretax: {0:P1} / {1:P1} / {2:P1}" -f ($cashTaxes[0]/$pretaxHistory[0]),($cashTaxes[1]/$pretaxHistory[1]),($cashTaxes[2]/$pretaxHistory[2])
"Nu expected loss divided by two-date gross average: {0:P2}" -f ($nuExpectedLoss/(($nuCard[0]+$nuCard[1]+$nuOther[0]+$nuOther[1])/2))
"Nu card and loan interest over two-date gross average: {0:P2}" -f ($nuCreditInterest/(($nuCard[0]+$nuCard[1]+$nuOther[0]+$nuOther[1])/2))
"FY26 projected Q4 / FY: {0:N2} / {1:N2}; projected Q4 YoY: {2:P1}" -f ([decimal]11.850),([decimal]41.614),([decimal]11.85/[decimal]8.759-1)
"Opening December gross loans: {0:N3}" -f ($SeptemberGrossCredit+($DecemberCreditFY26-$SeptemberGrossCredit)*$QuarterBridgeFraction)

$markdown = foreach ($case in $Cases) {
    "### $($case.ID) $($case.Name)"
    ''
    '| P | Commerce / Payments / Credit | Revenue | EBIT (margin) | Interest / tax | Net income | D&A / capex | WC / other | New debt | Owner cash | Assets / operating liabilities / financing debt / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $rows = @($annual | Where-Object ID -eq $case.ID)
    foreach ($row in $rows) {
        '| {0} | {1:F1} / {2:F1} / {3:F1} | {4:F1} | {5:F2} ({6:P1}) | {7:F2} / {8:F2} | {9:F2} | {10:F2} / {11:F2} | {12:F2} / {13:F2} | {14:F2} | {15:F2} | {16:F1} / {17:F1} / {18:F1} / {19:F1} |' -f $row.Year,([decimal]$row.Commerce),([decimal]$row.Payments),([decimal]$row.Credit),([decimal]$row.Revenue),([decimal]$row.EBIT),([decimal]$row.Margin),([decimal]$row.Interest),([decimal]$row.Tax),([decimal]$row.NI),([decimal]$row.DandA),([decimal]$row.Capex),([decimal]$row.WC),([decimal]$row.Other),([decimal]$row.Borrow),([decimal]$row.OwnerCash),([decimal]$row.Assets),([decimal]$row.OpLiab),([decimal]$row.Debt),([decimal]$row.Equity)
    }
    ''
}
$markdown | Set-Content -LiteralPath $file -Encoding UTF8

'ID / year | BZ / MX / AR / Other | GMV / TPV / gross loan | merchandise / parcel / direct / promos / levy / payments / credit funding / credit loss / credit service / central / DA | NIMAL'
foreach ($row in $annual) {
    if ([int]$row.Year -in @(1,5,10,20)) {
        '{0} {1} | {2:F1} / {3:F1} / {4:F1} / {5:F1} | {6:F1} / {7:F1} / {8:F1} | {9:F2} / {10:F2} / {11:F2} / {12:F2} / {13:F2} / {14:F2} / {15:F2} / {16:F2} / {17:F2} / {18:F2} / {19:F2} | {20:P1}' -f $row.ID,$row.Year,([decimal]$row.Brazil),([decimal]$row.Mexico),([decimal]$row.Argentina),([decimal]$row.OtherGeo),([decimal]$row.GMV),([decimal]$row.TPV),([decimal]$row.GrossLoans),([decimal]$row.Merchandise),([decimal]$row.Parcel),([decimal]$row.Direct),([decimal]$row.Promos),([decimal]$row.CIDE),([decimal]$row.PaymentCost),([decimal]$row.CreditFunding),([decimal]$row.CreditLoss),([decimal]$row.CreditService),([decimal]$row.Central),([decimal]$row.DandA),([decimal]$row.NIMAL)
    }
}
'ID | Terminal year revenue | EBIT | interest | tax | NI | NOPAT | reinvestment | new debt | OCF | TV'
foreach ($row in $terminal) {
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2}' -f $row.ID,([decimal]$row.TerminalRevenue),([decimal]$row.TerminalEBIT),([decimal]$row.TerminalInterest),([decimal]$row.TerminalTax),([decimal]$row.TerminalNI),([decimal]$row.NOPAT),([decimal]$row.TerminalInvestment),([decimal]$row.TerminalNewDebt),([decimal]$row.TerminalCash),([decimal]$row.TerminalValue)
}
