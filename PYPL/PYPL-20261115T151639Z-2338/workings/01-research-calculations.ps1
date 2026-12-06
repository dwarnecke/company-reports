$ErrorActionPreference = 'Stop'

# PayPal research-stage calculations. Units are USD millions except per-share,
# per-transaction and ratio outputs. Inputs are taken from the cited filings.

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [math]::Round((D '100') * $numerator / $denominator, 3)
}
function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# Required arithmetic sanity check.
$knownAdd = (D '2') + (D '3')
$knownDivide = (D '12') / (D '4')
if (($knownAdd -ne (D '5')) -or ($knownDivide -ne (D '3'))) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output "DECIMAL CHECK: 2 + 3 = $knownAdd; 12 / 4 = $knownDivide"

# TTM bridge: FY2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$ttmInputs = [ordered]@{
    Revenue = @((D '33172'), (D '25619'), (D '24496'))
    NetIncome = @((D '5233'), (D '3290'), (D '3796'))
    DepreciationAmortization = @((D '963'), (D '735'), (D '729'))
    CapitalExpenditures = @((D '852'), (D '600'), (D '658'))
    OperatingIncome = @((D '6065'), (D '4317'), (D '4554'))
    TransactionRevenue = @((D '29798'), (D '23044'), (D '21979'))
    TransactionExpense = @((D '15987'), (D '12798'), (D '11735'))
    TransactionAndCreditLosses = @((D '1720'), (D '1161'), (D '1330'))
    TotalPaymentVolume = @((D '1793979'), (D '1437541'), (D '1318843'))
    PaymentTransactions = @((D '25355'), (D '20021'), (D '18602'))
    RestructuringAndOther = @((D '331'), (D '442'), (D '251'))
}
$ttmRows = foreach ($name in $ttmInputs.Keys) {
    $x = $ttmInputs[$name]
    [pscustomobject]@{
        Line = $name
        FY2025 = $x[0]
        YTD2026 = $x[1]
        YTD2025 = $x[2]
        TTM = Ttm $x[0] $x[1] $x[2]
    }
}
Write-Output "`nTTM BRIDGE ($ millions, except transaction counts in millions):"
$ttmRows | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

# Working-capital cash-flow bridge. The four filing lines below are cash effects;
# core owner-cash investment is the negative of their sum. The filing's separate
# "transaction loss allowance for cash losses" line is NOT included here in
# full because net income already contains transaction-loss expense. Instead,
# the change in the related allowance is added separately below.
$wc = @(
    [pscustomobject]@{Period='FY2021'; Receivables=D '-222'; OtherAssets=D '-486'; AccountsPayable=D '-31'; OtherLiabilities=D '272'; LossAllowanceInvestment=D '59'},
    [pscustomobject]@{Period='FY2022'; Receivables=D '-163'; OtherAssets=D '118'; AccountsPayable=D '-35'; OtherLiabilities=D '856'; LossAllowanceInvestment=D '77'},
    [pscustomobject]@{Period='FY2023'; Receivables=D '-114'; OtherAssets=D '203'; AccountsPayable=D '7'; OtherLiabilities=D '-222'; LossAllowanceInvestment=D '-4'},
    [pscustomobject]@{Period='FY2024'; Receivables=D '85'; OtherAssets=D '-393'; AccountsPayable=D '83'; OtherLiabilities=D '798'; LossAllowanceInvestment=D '-60'},
    [pscustomobject]@{Period='FY2025'; Receivables=D '144'; OtherAssets=D '-493'; AccountsPayable=D '4'; OtherLiabilities=D '599'; LossAllowanceInvestment=D '-2'},
    [pscustomobject]@{Period='9M2026'; Receivables=D '124'; OtherAssets=D '178'; AccountsPayable=D '-53'; OtherLiabilities=D '-37'; LossAllowanceInvestment=D '35'},
    [pscustomobject]@{Period='9M2025'; Receivables=D '11'; OtherAssets=D '-371'; AccountsPayable=D '-6'; OtherLiabilities=D '-119'; LossAllowanceInvestment=D '-77'}
)
$wcRows = foreach ($row in $wc) {
    $cashEffect = $row.Receivables + $row.OtherAssets + $row.AccountsPayable + $row.OtherLiabilities
    $coreInvestment = -$cashEffect
    [pscustomobject]@{
        Period=$row.Period
        Receivables=$row.Receivables
        OtherAssets=$row.OtherAssets
        AccountsPayable=$row.AccountsPayable
        OtherLiabilities=$row.OtherLiabilities
        CoreCashEffect=$cashEffect
        CoreInvestment=$coreInvestment
        LossAllowanceInvestment=$row.LossAllowanceInvestment
        TotalWorkingCapitalInvestment=$coreInvestment + $row.LossAllowanceInvestment
    }
}
$wcTtmInvestment = ($wcRows | Where-Object Period -eq 'FY2025').TotalWorkingCapitalInvestment +
    ($wcRows | Where-Object Period -eq '9M2026').TotalWorkingCapitalInvestment -
    ($wcRows | Where-Object Period -eq '9M2025').TotalWorkingCapitalInvestment
Write-Output "WORKING-CAPITAL BRIDGE ($ millions):"
$wcRows | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output "TTM total working-capital investment = $wcTtmInvestment (negative means a cash release)"

# Five-year filing history and ratios.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=D '25371'; OperatingIncome=D '4262'; NetIncome=D '4169'; DA=D '1265'; Capex=D '908'; WCInvestment=D '526'; SBC=D '1421'; Buybacks=D '3373'},
    [pscustomobject]@{Year=2022; Revenue=D '27518'; OperatingIncome=D '3837'; NetIncome=D '2419'; DA=D '1317'; Capex=D '706'; WCInvestment=D '-699'; SBC=D '1315'; Buybacks=D '4199'},
    [pscustomobject]@{Year=2023; Revenue=D '29771'; OperatingIncome=D '5028'; NetIncome=D '4246'; DA=D '1072'; Capex=D '623'; WCInvestment=D '122'; SBC=D '1530'; Buybacks=D '5002'},
    [pscustomobject]@{Year=2024; Revenue=D '31797'; OperatingIncome=D '5325'; NetIncome=D '4147'; DA=D '1032'; Capex=D '683'; WCInvestment=D '-633'; SBC=D '1293'; Buybacks=D '6047'},
    [pscustomobject]@{Year=2025; Revenue=D '33172'; OperatingIncome=D '6065'; NetIncome=D '5233'; DA=D '963'; Capex=D '852'; WCInvestment=D '-256'; SBC=D '1084'; Buybacks=D '6052'}
)
$historyRatios = foreach ($row in $history) {
    [pscustomobject]@{
        Year=$row.Year
        Revenue=$row.Revenue
        OperatingMarginPct=Pct $row.OperatingIncome $row.Revenue
        NetMarginPct=Pct $row.NetIncome $row.Revenue
        DAPctRevenue=Pct $row.DA $row.Revenue
        CapexPctRevenue=Pct $row.Capex $row.Revenue
        WCInvestmentPctRevenue=Pct $row.WCInvestment $row.Revenue
        SBCPctRevenue=Pct $row.SBC $row.Revenue
    }
}
Write-Output "`nFIVE-YEAR HISTORY AND RATIOS:"
$historyRatios | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
$fiveYearBuybacks = ($history | Measure-Object -Property Buybacks -Sum).Sum
Write-Output "Five-year gross common-stock repurchases = $fiveYearBuybacks million"

# Loan funding is separated from working capital as other identified reinvestment.
$loanFunding = @(
    [pscustomobject]@{Period='FY2025'; HFIOriginations=D '20190'; HFIRepaymentsSales=D '19688'; HFSOriginations=D '36730'; HFSProceeds=D '35414'},
    [pscustomobject]@{Period='9M2026'; HFIOriginations=D '12322'; HFIRepaymentsSales=D '11662'; HFSOriginations=D '36426'; HFSProceeds=D '35558'},
    [pscustomobject]@{Period='9M2025'; HFIOriginations=D '15904'; HFIRepaymentsSales=D '15945'; HFSOriginations=D '24040'; HFSProceeds=D '23160'}
)
$loanRows = foreach ($row in $loanFunding) {
    $hfiNet = $row.HFIOriginations - $row.HFIRepaymentsSales
    $hfsNet = $row.HFSOriginations - $row.HFSProceeds
    [pscustomobject]@{Period=$row.Period; HFINetFunding=$hfiNet; HFSNetFunding=$hfsNet; TotalNetFunding=$hfiNet+$hfsNet}
}
$loanTtm = ($loanRows | Where-Object Period -eq 'FY2025').TotalNetFunding +
    ($loanRows | Where-Object Period -eq '9M2026').TotalNetFunding -
    ($loanRows | Where-Object Period -eq '9M2025').TotalNetFunding
Write-Output "`nNET CREDIT-LOAN FUNDING ($ millions):"
$loanRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
Write-Output "TTM net credit-loan funding = $loanTtm million"

# Net borrowing. Gross loan cash funding is not substituted for "other
# reinvestment" in the owner-cash formula because net income already includes
# credit losses and held-for-sale timing is material. Later stages must use a
# normalized net-loan-asset investment measure.
$netBorrowingFY25 = (D '2637') - (D '2155')
$netBorrowing9M26 = (D '3924') - (D '2100')
$netBorrowing9M25 = (D '2237') - (D '1954')
$netBorrowingTtm = Ttm $netBorrowingFY25 $netBorrowing9M26 $netBorrowing9M25
$ttmMap = @{}
foreach ($row in $ttmRows) { $ttmMap[$row.Line] = $row.TTM }
$ownerCashMechanicalSubtotal = $ttmMap.NetIncome + $ttmMap.DepreciationAmortization -
    $ttmMap.CapitalExpenditures - $wcTtmInvestment + $netBorrowingTtm
Write-Output "`nOWNER-CASH INPUTS AVAILABLE AT RESEARCH STAGE ($ millions):"
[pscustomobject]@{
    NetIncome=$ttmMap.NetIncome
    PlusDA=$ttmMap.DepreciationAmortization
    LessCapex=-$ttmMap.CapitalExpenditures
    LessWCInvestment=-$wcTtmInvestment
    PlusNetBorrowing=$netBorrowingTtm
    MechanicalSubtotalBeforeOtherReinvestment=$ownerCashMechanicalSubtotal
    GrossLoanCashFundingTimingMeasure=$loanTtm
    OwnerCashComputed='No - normalized NI and net loan-asset reinvestment remain unresolved'
} | Format-List | Out-String | Write-Output

# TTM unit economics.
$avgPaymentDollars = (D '1000000') * $ttmMap.TotalPaymentVolume / ((D '1000000') * $ttmMap.PaymentTransactions)
$paymentSpread = $ttmMap.TransactionRevenue - $ttmMap.TransactionExpense - $ttmMap.TransactionAndCreditLosses
$perTransactionSpread = $paymentSpread / $ttmMap.PaymentTransactions
$endpointActiveAccounts = D '440'
$ttmUnit = [pscustomobject]@{
    TotalRevenueYieldPct=Pct $ttmMap.Revenue $ttmMap.TotalPaymentVolume
    TransactionRevenueYieldPct=Pct $ttmMap.TransactionRevenue $ttmMap.TotalPaymentVolume
    TransactionExpenseRatePct=Pct $ttmMap.TransactionExpense $ttmMap.TotalPaymentVolume
    TransactionAndCreditLossRatePct=Pct $ttmMap.TransactionAndCreditLosses $ttmMap.TotalPaymentVolume
    NetRevenuePerTransaction=[math]::Round($ttmMap.Revenue / $ttmMap.PaymentTransactions, 3)
    TransactionRevenuePerTransaction=[math]::Round($ttmMap.TransactionRevenue / $ttmMap.PaymentTransactions, 3)
    TransactionExpensePerTransaction=[math]::Round($ttmMap.TransactionExpense / $ttmMap.PaymentTransactions, 3)
    TransactionAndCreditLossPerTransaction=[math]::Round($ttmMap.TransactionAndCreditLosses / $ttmMap.PaymentTransactions, 3)
    PaymentSpreadMillion=$paymentSpread
    PaymentSpreadPctTPV=Pct $paymentSpread $ttmMap.TotalPaymentVolume
    PaymentSpreadPerTransaction=[math]::Round($perTransactionSpread, 3)
    AveragePaymentDollars=[math]::Round($avgPaymentDollars, 2)
    TPVPerEndpointActiveAccount=[math]::Round($ttmMap.TotalPaymentVolume / $endpointActiveAccounts, 2)
    OperatingMarginPct=Pct $ttmMap.OperatingIncome $ttmMap.Revenue
    OperatingMarginExRestructuringPct=Pct ($ttmMap.OperatingIncome + $ttmMap.RestructuringAndOther) $ttmMap.Revenue
    DAPctRevenue=Pct $ttmMap.DepreciationAmortization $ttmMap.Revenue
    CapexPctRevenue=Pct $ttmMap.CapitalExpenditures $ttmMap.Revenue
}
Write-Output "TTM UNIT ECONOMICS:"
$ttmUnit | Format-List | Out-String | Write-Output

# Revenue concentration derivation from FY2025 geography disclosure.
$usRevenueFY25 = D '18868'
$usRevenueShareFY25 = Pct $usRevenueFY25 (D '33172')
Write-Output "FY2025 U.S. revenue share: $usRevenueFY25 / 33172 = $usRevenueShareFY25%"

# Share count at the valuation date: latest cover-page outstanding plus the
# latest quarter's treasury-stock-method incremental dilution.
$coverShares = D '830.658298'
$incrementalDilution = D '9'
$dilutedShareCount = $coverShares + $incrementalDilution
Write-Output "SHARE COUNT (millions): cover shares $coverShares + incremental dilution $incrementalDilution = $dilutedShareCount"

# Balance sheet and a valuation-date pro-forma for the 2026-10-01 maturity.
$cashAndShortLongInvestments = D '13337'
$strategicInvestments = D '1728'
$minimumOperatingLiquidity = D '5000'
$bookDebtSep30 = D '13472'
$principalDebtSep30 = D '13553'
$octoberNoteMaturity = D '1250'
$proFormaLiquidity = $cashAndShortLongInvestments - $octoberNoteMaturity
$proFormaBookDebt = $bookDebtSep30 - $octoberNoteMaturity
$proFormaPrincipalDebt = $principalDebtSep30 - $octoberNoteMaturity
$liquidExcessSep30 = $cashAndShortLongInvestments - $minimumOperatingLiquidity
$liquidExcessProForma = $proFormaLiquidity - $minimumOperatingLiquidity
$totalPotentialExcessProForma = $liquidExcessProForma + $strategicInvestments
Write-Output "`nBALANCE-SHEET DERIVATIONS ($ millions):"
[pscustomobject]@{
    ProprietaryLiquiditySep30=$cashAndShortLongInvestments
    MinimumOperatingLiquidityJudgment=$minimumOperatingLiquidity
    LiquidExcessSep30=$liquidExcessSep30
    StrategicInvestments=$strategicInvestments
    BookDebtSep30=$bookDebtSep30
    PrincipalDebtSep30=$principalDebtSep30
    OctoberNoteMaturity=$octoberNoteMaturity
    ProFormaProprietaryLiquidity=$proFormaLiquidity
    ProFormaBookDebt=$proFormaBookDebt
    ProFormaPrincipalDebt=$proFormaPrincipalDebt
    ProFormaLiquidExcess=$liquidExcessProForma
    ProFormaTotalPotentialExcess=$totalPotentialExcessProForma
} | Format-List | Out-String | Write-Output

# Identified one-off bridge within the TTM restructuring-and-other line.
$ttmRestructuringActions = Ttm (D '138') (D '235') (D '132')
$ttmHfsLoanLosses = Ttm (D '193') (D '206') (D '122')
$ttmRestructuringResidual = $ttmMap.RestructuringAndOther - $ttmRestructuringActions - $ttmHfsLoanLosses
$ttmStrategicInvestmentPnl = (D '162') + (D '-181') - (D '69')
Write-Output "IDENTIFIED TTM ONE-OFFS ($ millions; expense positive except investment P&L gain positive):"
[pscustomobject]@{
    RestructuringActions=$ttmRestructuringActions
    HFSLoanLosses=$ttmHfsLoanLosses
    ResidualRestructuringAndOther=$ttmRestructuringResidual
    TotalRestructuringAndOther=$ttmMap.RestructuringAndOther
    StrategicInvestmentPnl=$ttmStrategicInvestmentPnl
} | Format-List | Out-String | Write-Output
