$ErrorActionPreference = 'Stop'
$model = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') -Raw | ConvertFrom-Json
$pre = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -ReturnObject -BeforeEvidence
$comparisonSizes = @{A=@(42,54);B=@(34,37);C=@(50,73);D=@(29,36)}
$names = @{A='Wallet Holds';B='Checkout Commoditizes';C='Primary Wallet';D='Processor Carveout';E='Funding Failure'}
$lines = New-Object 'System.Collections.Generic.List[string]'
function Add-Line([string]$value='') { $lines.Add($value) }
function Render-Row([object[]]$values) {
    $cells = foreach ($v in $values) {
        if ($v -is [string]) { $v } else { '{0:F2}' -f $v }
    }
    Add-Line ('| ' + ($cells -join ' | ') + ' |')
}
function Add-Header([string[]]$columns) {
    Render-Row $columns
    Render-Row @(for ($i=0; $i -lt $columns.Length; $i++) { '---' })
}

Add-Line '## Outcome schedules'
Add-Line
Add-Line 'USD billions. OCF is owner cash flow. Core working capital, loans and other balances are net operating assets. Gross settlement assets and liabilities and designated credit funding are reconciled separately in the opening balance bridge.'
foreach ($outcome in $model.Cases) {
    Add-Line
    Add-Line ('### {0}. {1}' -f $outcome.Id,$names[$outcome.Id])
    Add-Line
    $before = $pre.Cases | Where-Object Id -eq $outcome.Id
    if ($outcome.Id -eq 'E') {
        Add-Line ('Distress assets {0:F3} less priority and other claims {1:F3} give a residual of {2:F3}. Unfloored present value per share {3:F2}, common recovery {4:F2}.' -f $model.Constants.DistressAssets,$model.Constants.DistressClaims,$model.Constants.DistressResidual,$outcome.Unfloored,$outcome.Value)
        continue
    }
    $p5Gap = [decimal]$outcome.P5Revenue/$comparisonSizes[$outcome.Id][0] - 1
    $p10Gap = [decimal]$outcome.P10Revenue/$comparisonSizes[$outcome.Id][1] - 1
    if ([math]::Abs($p5Gap) -gt [decimal]0.25 -or [math]::Abs($p10Gap) -gt [decimal]0.25) { throw "$($outcome.Id) falls outside the research size reconciliation band." }
    if ([math]::Abs([decimal]$outcome.P10Growth-[decimal]$model.Constants.Growth) -gt [decimal]0.02) { throw "$($outcome.Id) misses terminal growth convergence." }
    Add-Line ('Final per share {0:F2} dollars before and after floor (pre-evidence {1:F2}). PV of forecast owner cash flow {2:F2}, PV of terminal {3:F2}, opening excess {4:F2}, total equity {5:F2}. P5 revenue {6:F2} ({7:P1} versus research) and P10 revenue {8:F2} ({9:P1} versus research).' -f $outcome.Value,$before.Value,$outcome.PeriodPV,$outcome.TerminalPV,$outcome.Excess,$outcome.TotalEquity,$outcome.P5Revenue,$p5Gap,$outcome.P10Revenue,$p10Gap)
    Add-Line
    Add-Header @('P','Checkout','Consumer','PSP','Revenue','Tx cost','Fraud + credit','Cash overhead','SBC','D&A','EBIT','Margin','Op. interest','Debt interest','Tax','Net income')
    foreach ($row in $outcome.Rows) {
        Render-Row @(('P' + $row.P),$row.Checkout,$row.Consumer,$row.PSP,$row.Revenue,$row.TxCost,$row.FraudAndCredit,$row.CashOpex,$row.SBC,$row.DA,$row.EBIT,('{0:P1}' -f $row.EbitMargin),$row.RetainedLiquidityIncome,$row.Interest,$row.Tax,$row.NetIncome)
    }
    Add-Line
    Add-Header @('P','Capex','WC invest.','Credit invest.','Net invest.','Net borrow','Sale less debt retired','Owner CF','PV of CF','Core WC','Net credit','Fixed + GW','Other net','IC','Debt','Op. equity')
    foreach ($row in $outcome.Rows) {
        Render-Row @(('P' + $row.P),$row.Capex,$row.WorkingInvestment,$row.OtherInvestment,$row.Investment,$row.Borrowing,([decimal]$row.SaleProceeds-[decimal]$row.DebtRetired),$row.OwnerCF,$row.PVCF,$row.CoreWc,$row.LoansNet,([decimal]$row.FixedNet+[decimal]$row.Goodwill),$row.OtherAndLease,$row.InvestedCapital,$row.Debt,$row.OperatingEquity)
    }
    Add-Line
    Add-Line ('P11 revenue {0:F2}, EBIT {1:F2}, interest {2:F2}, NOPAT {3:F2}, net income {4:F2}, net investment {5:F2}, new borrowing {6:F2}, owner CF {7:F2}, terminal value {8:F2} and terminal PV {9:F2}.' -f $outcome.TerminalRevenue,$outcome.TerminalEbit,$outcome.TerminalInterest,$outcome.TerminalNopat,$outcome.TerminalNi,$outcome.TerminalInvestment,$outcome.TerminalBorrow,$outcome.TerminalOwner,$outcome.TerminalValue,$outcome.TerminalPV)
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-schedules.md') -Encoding UTF8
$lines
