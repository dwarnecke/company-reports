[CmdletBinding()]
param([hashtable]$Override = @{})

$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$data = & $model -Mode Object -Override $Override
$lines = [System.Collections.Generic.List[string]]::new()
$compact = [System.Collections.Generic.List[string]]::new()

function Write-Table($Buffer, [string[]]$Headers, [object[]]$Objects, [string[]]$Properties) {
    $Buffer.Add('')
    $Buffer.Add('| ' + ($Headers -join ' | ') + ' |')
    $Buffer.Add('| ' + (($Headers | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($entry in $Objects) {
        $cells = foreach ($key in $Properties) {
            $value = $entry.$key
            if ($value -is [decimal] -and $key -in @('Growth', 'Margin', 'DebtCost')) { '{0:P1}' -f $value }
            elseif ($value -is [decimal]) { '{0:0.00}' -f $value }
            else { [string]$value }
        }
        $Buffer.Add('| ' + ($cells -join ' | ') + ' |')
    }
}

$lines.Add('# PayPal model schedules')
$lines.Add('Amounts in USD billions except per-share values. Closing dates are December 16.')
$lines.Add('All balance checks and discount factors are calculated at full decimal precision.')
$compact.Add('# PayPal annual schedules')
foreach ($id in @('A','B','C','D')) {
    $case = $data.Cases[$id]
    $lines.Add('')
    $lines.Add('## ' + $id + ' ' + $case.Name)
    $compact.Add('')
    $compact.Add('## ' + $id + ' ' + $case.Name)
    $detail = @($case.Rows)
    Write-Table $lines @('P','Date','Checkout TPV','PSP TPV','Checkout','PSP','Consumer','Revenue','Growth','Processing costs','Losses','Support','Sales','Tech ex D&A','G&A','Change costs','D&A','SBC included','EBIT','Margin','Interest','Tax','NI') $detail `
        @('Period','End','CheckoutTpv','ProcessingTpv','CheckoutRevenue','ProcessingRevenue','ConsumerRevenue','Revenue','Growth','TransactionExpense','CreditAndFraud','Support','Sales','TechnologyExDA','Admin','ChangeExpense','DA','SBCMemo','EBIT','Margin','Interest','Tax','NetIncome')
    Write-Table $lines @('P','Opening debt','Debt cost','D&A','Capex','WC investment','Net loan investment','Acquired tools','Other investment','Total net investment','Net borrowing','Owner flow','Discount factor','PV') $detail `
        @('Period','DebtOpen','DebtCost','DA','Capex','WcInvestment','NetLoanInvestment','AcquiredTools','OtherInvestment','NetInvestment','NetBorrowing','OwnerFlow','DiscountFactor','PvOwnerFlow')
    Write-Table $lines @('P','Operating cash','Other assets','Lease assets','PPE','Intangibles','Goodwill','Retained loans','Sale inventory','Settlement assets','Operating assets','Client payables','Core liabilities','Lease liabilities','Operating liabilities','Debt','Operating book equity','Balance difference') $detail `
        @('Period','Cash','CoreAssets','LeaseAsset','PPE','IntangibleAssets','Goodwill','RetainedLoans','LoanInventory','CustomerAssets','OperatingAssets','CustomerPayable','CoreLiabs','LeaseLiab','OperatingLiabs','DebtClose','BookEquity','BalanceCheck')
    $lines.Add(('Explicit PV {0:0.0000}, terminal PV {1:0.0000}, excess {2:0.0000}, equity {3:0.0000}, USD per share {4:0.0000}.' -f $case.ExplicitPV, $case.TerminalPV, $case.ExcessAssets, $case.Equity, $case.Value))
    $simple = foreach ($row in $detail) {
        [pscustomobject]@{
            Period = $row.Period; Growth = $row.Growth; CheckoutRevenue = $row.CheckoutRevenue
            ProcessingRevenue = $row.ProcessingRevenue; ConsumerRevenue = $row.ConsumerRevenue
            Revenue = $row.Revenue; Direct = $row.TransactionExpense + $row.CreditAndFraud
            Shared = $row.Support + $row.Sales + $row.TechnologyExDA + $row.Admin + $row.ChangeExpense + $row.DA
            Margin = $row.Margin; EBIT = $row.EBIT; Interest = $row.Interest; Tax = $row.Tax; NetIncome = $row.NetIncome
            DA = $row.DA; Capex = $row.Capex; WC = $row.WcInvestment; Other = $row.OtherInvestment
            NetBorrow = $row.NetBorrowing; Owner = $row.OwnerFlow; Pv = $row.PvOwnerFlow
            Assets = $row.OperatingAssets; OpLiabs = $row.OperatingLiabs; Debt = $row.DebtClose; Equity = $row.BookEquity
        }
    }
    Write-Table $compact @('P','Checkout','Processing','Consumer','Revenue','Growth','Direct cost','Shared cost','EBIT','Margin','Interest','Tax','NI') $simple `
        @('Period','CheckoutRevenue','ProcessingRevenue','ConsumerRevenue','Revenue','Growth','Direct','Shared','EBIT','Margin','Interest','Tax','NetIncome')
    Write-Table $compact @('P','D&A','Capex','WC','Other','Net debt','Owner cash','PV','Op. assets','Op. liabs.','Debt','Op. equity') $simple `
        @('Period','DA','Capex','WC','Other','NetBorrow','Owner','Pv','Assets','OpLiabs','Debt','Equity')
}

Write-Table $lines @('Case','Terminal revenue','Terminal EBIT','Terminal tax','Terminal interest','Terminal NI','Terminal NOPAT','Terminal net investment','Terminal borrow','Terminal owner flow','Terminal value','Terminal PV','Explicit PV','Excess assets','Equity value','Raw per share','Value per share') `
    @($data.Cases.A,$data.Cases.B,$data.Cases.C,$data.Cases.D) `
    @('Id','TerminalRevenue','TerminalEbit','TerminalTax','TerminalInterest','TerminalNI','TerminalNOPAT','TerminalInvestment','TerminalBorrowing','TerminalFlow','TerminalValue','TerminalPV','ExplicitPV','ExcessAssets','Equity','RawPerShare','Value')
$lines.Add('')
$failure = $data.Cases.E
$lines.Add(('E: realizable assets {0:0.0000}, prior claims and costs {1:0.0000}, residual {2:0.0000}, raw per share {3:0.0000}, floored per share {4:0.0000}.' -f $failure.RecoveryAssets, $failure.Claims, $failure.DistributionUnfloored, $failure.RawPerShare, $failure.Value))
$lines.Add(('Weighted value per share {0:0.0000}.' -f $data.WeightedValue))
[System.IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-annual-schedules.md'), $lines)
[System.IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-compact-schedules.md'), $compact)

& $model -Override $Override
