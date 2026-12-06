$ErrorActionPreference = 'Stop'

# PayPal model-stage DCF. All dollar figures are USD millions, TPV is USD
# millions, shares are millions, rates are decimals, and per-share values are
# dollars. Inputs are stated here so later stages can change and rerun them.

function D([string]$value) { return [decimal]$value }
function Ds([string[]]$values) { return @($values | ForEach-Object { D $_ }) }
function R2([decimal]$value) { return [math]::Round($value, 2) }
function R3([decimal]$value) { return [math]::Round($value, 3) }
function Pct([decimal]$value) { return [math]::Round((D '100') * $value, 3) }

# Required arithmetic sanity check.
$knownAdd = (D '2') + (D '3')
$knownDivide = (D '12') / (D '4')
if (($knownAdd -ne (D '5')) -or ($knownDivide -ne (D '3'))) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output "DECIMAL CHECK: 2 + 3 = $knownAdd; 12 / 4 = $knownDivide"

# Common valuation constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = D '0.0515'       # Treasury Daily Par Yield Curve, 2026-11-13
$impliedErp = D '0.0441'        # Damodaran monthly implied ERP, 2026-11-01
$hurdle = $treasury10Y + $impliedErp
$shares = D '839.658298'
$excessAssets = D '8815'

# TTM operating baseline through 2026-09-30.
$baseRevenue = D '34295'
$baseTpv = D '1912677'
$baseSbc = D '1059'
$baseRevenueYield = $baseRevenue / $baseTpv

# Opening operating balance sheet at 2026-09-30, pro forma for repayment of
# the $1.250bn note due 2026-10-01. Excess liquid and strategic assets are
# removed from operating equity and later added once to equity value.
$reportedEquity = D '19483'
$reportedBookDebt = D '13472'
$octoberMaturity = D '1250'
$openingDebt = $reportedBookDebt - $octoberMaturity
$openingOperatingEquity = $reportedEquity - $excessAssets
$openingInvestedCapital = $openingDebt + $openingOperatingEquity
$leverageShare = $openingDebt / $openingInvestedCapital

$openingPpe = D '1705'
$openingWorkingCapital = (D '716') + (D '1824') - (D '152') - (D '4281')
$openingOtherOperatingAssets = $openingInvestedCapital - $openingPpe - $openingWorkingCapital

# Only the research-stage $5bn operating-liquidity minimum earns interest in
# the forecast. Income on the $8.815bn separately valued assets is excluded.
$minimumOperatingLiquidity = D '5000'
$operatingCashYield = D '0.035'
$operatingInterestIncomeMargin = ($minimumOperatingLiquidity / $baseRevenue) * $operatingCashYield

# At 2026-09-30, $3.687bn of $9.305bn loan assets were held for sale, including
# forward-flow portfolios. Model other reinvestment is net of this asset-linked
# funding share; debt financing is handled separately through L.
$loanAssetsHeldForSale = D '3687'
$totalLoanAssets = D '9305'
$assetLinkedFundingShare = $loanAssetsHeldForSale / $totalLoanAssets

$taxRate = D '0.20'

# Latest-quarter annualized comparison for required period-1 tables. Q3 D&A
# and capex equal nine-month amounts less the six-month Q2 filing amounts.
$q3Revenue = D '8584'
$q3OperatingIncome = D '1402'
$q3OneOffRestructuring = D '178'
$q3Da = (D '735') - (D '484')
$q3Capex = (D '600') - (D '439')
$q3Pretax = D '1374'
$q3Tax = D '301'
$q3AnnualizedRevenue = $q3Revenue * (D '4')
$q3AdjustedOperatingMargin = ($q3OperatingIncome + $q3OneOffRestructuring) / $q3Revenue
$q3AnnualizedDa = $q3Da * (D '4')
$q3AnnualizedCapex = $q3Capex * (D '4')
$q3TaxRate = $q3Tax / $q3Pretax

# Period 1 is 2026-11-16 through 2027-11-15. The four pieces sum to 365 days.
$period1Components = [ordered]@{
    'Remainder Q4 2026 (Nov 16-Dec 31)' = 46
    'Q1 2027' = 90
    'Q2 2027' = 91
    'Q3 2027' = 92
    'Q4 2027 through Nov 15' = 46
}
if (($period1Components.Values | Measure-Object -Sum).Sum -ne 365) {
    throw 'Period 1 component days do not sum to 365.'
}

# Operating outcomes. Revenue growth and year-five net-income/owner-cash
# anchors retain the Weigh mechanisms. Years 6-10 fade toward terminal growth.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Checkout Recovery'; Probability=D '0.15'; TerminalGrowth=D '0.03'
        RevenueGrowth=Ds @('0.04','0.07','0.07','0.07','0.07','0.045','0.045','0.040','0.035','0.032')
        TpvGrowth=Ds @('0.065','0.080','0.080','0.080','0.080','0.060','0.055','0.050','0.045','0.040')
        NetMargin=Ds @('0.147','0.154','0.160','0.165','0.170','0.170','0.168','0.166','0.164','0.162')
        DaMargin=Ds @('0.028','0.027','0.026','0.0255','0.025','0.0245','0.024','0.0235','0.023','0.023')
        CapexMargin=Ds @('0.020','0.0215','0.023','0.023','0.023','0.023','0.023','0.023','0.023','0.023')
        WcMargin=Ds @('0.002','0.003','0.004','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        OtherMargin=Ds @('0.003','0.004','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        SbcMargin=Ds @('0.027','0.026','0.025','0.024','0.023','0.023','0.0225','0.0225','0.022','0.022')
        DebtRate=Ds @('0.0425','0.044','0.0455','0.0475','0.050','0.050','0.050','0.050','0.050','0.050')
    },
    [pscustomobject]@{
        ID='O2'; Name='Finance Flywheel'; Probability=D '0.20'; TerminalGrowth=D '0.03'
        RevenueGrowth=Ds @('0.05','0.065','0.065','0.065','0.065','0.040','0.040','0.038','0.034','0.030')
        TpvGrowth=Ds @('0.070','0.080','0.080','0.080','0.080','0.065','0.060','0.055','0.050','0.045')
        NetMargin=Ds @('0.150','0.154','0.158','0.162','0.165','0.165','0.162','0.160','0.158','0.156')
        DaMargin=Ds @('0.028','0.027','0.026','0.0255','0.025','0.025','0.025','0.025','0.025','0.025')
        CapexMargin=Ds @('0.0205','0.023','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        WcMargin=Ds @('0.003','0.004','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        OtherMargin=Ds @('0.012','0.013','0.014','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        SbcMargin=Ds @('0.027','0.026','0.025','0.024','0.023','0.023','0.0225','0.0225','0.022','0.022')
        DebtRate=Ds @('0.0425','0.044','0.0455','0.0475','0.050','0.050','0.050','0.050','0.050','0.050')
    },
    [pscustomobject]@{
        ID='O3'; Name='Managed Rebalance'; Probability=D '0.45'; TerminalGrowth=D '0.025'
        RevenueGrowth=Ds @('0.035','0.040','0.040','0.040','0.040','0.025','0.025','0.025','0.025','0.025')
        TpvGrowth=Ds @('0.065','0.065','0.065','0.060','0.060','0.050','0.050','0.045','0.045','0.040')
        NetMargin=Ds @('0.137','0.138','0.139','0.140','0.140','0.140','0.139','0.138','0.137','0.136')
        DaMargin=Ds @('0.028','0.027','0.026','0.0255','0.025','0.025','0.025','0.025','0.025','0.025')
        CapexMargin=Ds @('0.020','0.022','0.024','0.024','0.024','0.024','0.024','0.024','0.024','0.024')
        WcMargin=Ds @('0.002','0.0025','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003')
        OtherMargin=Ds @('0.006','0.007','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008')
        SbcMargin=Ds @('0.027','0.027','0.0265','0.026','0.0255','0.0255','0.025','0.025','0.0245','0.024')
        DebtRate=Ds @('0.0425','0.044','0.0455','0.0475','0.050','0.050','0.050','0.050','0.050','0.050')
    },
    [pscustomobject]@{
        ID='O4'; Name='Margin Erosion'; Probability=D '0.19'; TerminalGrowth=D '0.015'
        RevenueGrowth=Ds @('-0.01','0.005','0.005','0.005','0.005','0.015','0.015','0.015','0.015','0.015')
        TpvGrowth=Ds @('0.045','0.045','0.045','0.045','0.045','0.040','0.040','0.040','0.040','0.040')
        NetMargin=Ds @('0.118','0.112','0.106','0.100','0.095','0.092','0.090','0.088','0.087','0.085')
        DaMargin=Ds @('0.028','0.027','0.026','0.0255','0.025','0.025','0.025','0.025','0.025','0.025')
        CapexMargin=Ds @('0.020','0.021','0.022','0.022','0.022','0.022','0.022','0.022','0.022','0.022')
        WcMargin=Ds @('0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        OtherMargin=Ds @('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008')
        SbcMargin=Ds @('0.027','0.027','0.027','0.0265','0.026','0.026','0.0255','0.0255','0.025','0.025')
        DebtRate=Ds @('0.0425','0.044','0.0455','0.0475','0.050','0.050','0.050','0.050','0.050','0.050')
    }
)

function Get-ValueAtRate {
    param(
        [object[]]$Rows,
        [decimal]$TerminalOwnerCash,
        [decimal]$TerminalGrowth,
        [decimal]$Rate,
        [decimal]$SeparateAssets
    )
    if ($Rate -le $TerminalGrowth) { throw 'Discount rate must exceed terminal growth.' }
    $factor = D '1'
    $pvFlows = D '0'
    foreach ($row in $Rows) {
        $factor = $factor * ((D '1') + $Rate)
        $pvFlows += $row.OwnerCash / $factor
    }
    $terminalValue = $TerminalOwnerCash / ($Rate - $TerminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvFlows + $pvTerminal + $SeparateAssets
    return [pscustomobject]@{
        Rate=$Rate; PvFlows=$pvFlows; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; EquityValue=$equityValue
        PerShare=$equityValue / $shares
    }
}

function Build-OperatingOutcome {
    param(
        [pscustomobject]$Outcome,
        [string]$FinancingMode = 'Base',
        [decimal[]]$OperatingMarginOverride = $null,
        [decimal]$DiscountRate = $hurdle,
        [decimal]$SeparateAssets = $excessAssets
    )

    $revenue = $baseRevenue
    $tpv = $baseTpv
    $debt = $openingDebt
    $operatingEquity = $openingOperatingEquity
    $ppe = $openingPpe
    $workingCapital = $openingWorkingCapital
    $otherOperatingAssets = $openingOtherOperatingAssets
    $rows = @()
    $operatingMargins = @()

    for ($i = 0; $i -lt 10; $i++) {
        $revenue = $revenue * ((D '1') + $Outcome.RevenueGrowth[$i])
        $tpv = $tpv * ((D '1') + $Outcome.TpvGrowth[$i])
        $openingDebtForPeriod = $debt
        $interestIncome = $revenue * $operatingInterestIncomeMargin
        $interestExpense = $openingDebtForPeriod * $Outcome.DebtRate[$i]

        if ($null -eq $OperatingMarginOverride) {
            $netIncome = $revenue * $Outcome.NetMargin[$i]
            $pretaxIncome = $netIncome / ((D '1') - $taxRate)
            $tax = $pretaxIncome - $netIncome
            $operatingIncome = $pretaxIncome - $interestIncome + $interestExpense
            $operatingMargin = $operatingIncome / $revenue
        } else {
            $operatingMargin = $OperatingMarginOverride[$i]
            $operatingIncome = $revenue * $operatingMargin
            $pretaxIncome = $operatingIncome + $interestIncome - $interestExpense
            $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { D '0' }
            $netIncome = $pretaxIncome - $tax
        }
        $operatingMargins += $operatingMargin

        $da = $revenue * $Outcome.DaMargin[$i]
        $capex = $revenue * $Outcome.CapexMargin[$i]
        $wcInvestment = $revenue * $Outcome.WcMargin[$i]
        $otherReinvestment = $revenue * $Outcome.OtherMargin[$i]
        $grossOtherInvestment = $otherReinvestment / ((D '1') - $assetLinkedFundingShare)
        $assetLinkedFunding = $grossOtherInvestment - $otherReinvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($FinancingMode -eq 'Base') { $leverageShare * $netInvestment } else { D '0' }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $ppe += $capex - $da
        $workingCapital += $wcInvestment
        $otherOperatingAssets += $otherReinvestment
        $debt += $netBorrowing
        $investedCapital = $ppe + $workingCapital + $otherOperatingAssets
        $operatingEquity = $investedCapital - $debt

        $rows += [pscustomobject]@{
            Period=$i+1
            EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Tpv=$tpv
            RevenueYield=$revenue/$tpv
            Revenue=$revenue
            OperatingMargin=$operatingMargin
            OperatingIncome=$operatingIncome
            OperatingInterestIncome=$interestIncome
            InterestExpense=$interestExpense
            Tax=$tax
            NetIncome=$netIncome
            Sbc=$revenue*$Outcome.SbcMargin[$i]
            DA=$da
            Capex=$capex
            WorkingCapitalInvestment=$wcInvestment
            GrossOtherInvestment=$grossOtherInvestment
            AssetLinkedFunding=$assetLinkedFunding
            OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash
            NetPpe=$ppe
            WorkingCapital=$workingCapital
            OtherOperatingAssets=$otherOperatingAssets
            Debt=$debt
            OperatingEquity=$operatingEquity
            InvestedCapital=$investedCapital
        }
    }

    # Explicit period 11 cash flow used in the terminal value. Period-10
    # ratios and operating margin are held constant; revenue grows at g.
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    $terminalInterestIncome = $terminalRevenue * $operatingInterestIncomeMargin
    $terminalInterestExpense = $last.Debt * $Outcome.DebtRate[-1]
    $terminalOperatingIncome = $terminalRevenue * $operatingMargins[-1]
    $terminalPretax = $terminalOperatingIncome + $terminalInterestIncome - $terminalInterestExpense
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { D '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $Outcome.DaMargin[-1]
    $terminalCapex = $terminalRevenue * $Outcome.CapexMargin[-1]
    $terminalWc = $terminalRevenue * $Outcome.WcMargin[-1]
    $terminalOther = $terminalRevenue * $Outcome.OtherMargin[-1]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = if ($FinancingMode -eq 'Base') { $leverageShare * $terminalNetInvestment } else { D '0' }
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $value = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -TerminalGrowth $Outcome.TerminalGrowth -Rate $DiscountRate -SeparateAssets $SeparateAssets

    # Equity reinvestment and return checks in period 10.
    $equityReinvestment = $last.NetInvestment - $last.NetBorrowing
    $reinvestmentRate = $equityReinvestment / $last.NetIncome
    $impliedReturn = $Outcome.TerminalGrowth / $reinvestmentRate
    $terminalOwnerInvestment = $terminalNetInvestment - $terminalNetBorrowing
    $balanceSheetIncrementalReturn = ($terminalNetIncome - $last.NetIncome) / $terminalOwnerInvestment

    return [pscustomobject]@{
        Outcome=$Outcome; FinancingMode=$FinancingMode; Rows=$rows
        OperatingMargins=$operatingMargins
        TerminalRevenue=$terminalRevenue
        TerminalOperatingMargin=$operatingMargins[-1]
        TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex
        TerminalWC=$terminalWc; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash
        ReinvestmentRate=$reinvestmentRate
        ImpliedReturn=$impliedReturn
        BalanceSheetIncrementalReturn=$balanceSheetIncrementalReturn
        Value=$value
    }
}

function Copy-PreFadeOutcome([pscustomobject]$Outcome) {
    $copy = [pscustomobject]@{}
    foreach ($property in $Outcome.PSObject.Properties) {
        $copy | Add-Member -NotePropertyName $property.Name -NotePropertyValue $property.Value
    }
    foreach ($name in @('RevenueGrowth','TpvGrowth','NetMargin','DaMargin','CapexMargin','WcMargin','OtherMargin','SbcMargin')) {
        $array = @($Outcome.$name)
        for ($i=5; $i -lt 10; $i++) { $array[$i] = $array[4] }
        $copy.$name = $array
    }
    return $copy
}

# Build operating outcomes and their requested sensitivities.
$models = @()
foreach ($outcome in $outcomes) {
    $baseModel = Build-OperatingOutcome -Outcome $outcome
    $noBorrowModel = Build-OperatingOutcome -Outcome $outcome -FinancingMode 'Zero' -OperatingMarginOverride $baseModel.OperatingMargins
    $preFadeOutcome = Copy-PreFadeOutcome $outcome
    $preFadeModel = Build-OperatingOutcome -Outcome $preFadeOutcome
    $lowRate = Get-ValueAtRate -Rows $baseModel.Rows -TerminalOwnerCash $baseModel.TerminalOwnerCash -TerminalGrowth $outcome.TerminalGrowth -Rate ($hurdle-(D '0.01')) -SeparateAssets $excessAssets
    $highRate = Get-ValueAtRate -Rows $baseModel.Rows -TerminalOwnerCash $baseModel.TerminalOwnerCash -TerminalGrowth $outcome.TerminalGrowth -Rate ($hurdle+(D '0.01')) -SeparateAssets $excessAssets
    $models += [pscustomobject]@{
        ID=$outcome.ID; Name=$outcome.Name; Probability=$outcome.Probability
        Base=$baseModel; NoBorrow=$noBorrowModel; PreFade=$preFadeModel
        LowRate=$lowRate; HighRate=$highRate
    }
}

# O5 is a two-year pre-restructuring path followed by zero common recovery.
# Excess assets are consumed by operating shortfalls and creditor/customer
# claims in this mechanism and are therefore not separately distributed.
$failureRevenueGrowth = Ds @('-0.15','-0.05')
$failureNetMargin = Ds @('-0.10','-0.12')
$failureDaMargin = Ds @('0.028','0.025')
$failureCapexMargin = Ds @('0.015','0.010')
$failureWcMargin = Ds @('0.020','0.020')
$failureOtherMargin = Ds @('0.020','0.020')
$failureDebtRate = Ds @('0.050','0.060')
$failureRevenue = $baseRevenue
$failureDebt = $openingDebt
$failurePpe = $openingPpe
$failureWc = $openingWorkingCapital
$failureOtherAssets = $openingOtherOperatingAssets
$failureRows = @()
for ($i=0; $i -lt 2; $i++) {
    $failureRevenue *= ((D '1') + $failureRevenueGrowth[$i])
    $ni = $failureRevenue * $failureNetMargin[$i]
    $interestIncome = $failureRevenue * $operatingInterestIncomeMargin
    $interestExpense = $failureDebt * $failureDebtRate[$i]
    $operatingIncome = $ni - $interestIncome + $interestExpense # no tax benefit
    $da = $failureRevenue * $failureDaMargin[$i]
    $capex = $failureRevenue * $failureCapexMargin[$i]
    $wcInv = $failureRevenue * $failureWcMargin[$i]
    $otherInv = $failureRevenue * $failureOtherMargin[$i]
    $netInv = $capex - $da + $wcInv + $otherInv
    $netBorrowing = -(D '0.01') * $failureRevenue
    $ownerCash = $ni + $da - $capex - $wcInv - $otherInv + $netBorrowing
    $failurePpe += $capex - $da
    $failureWc += $wcInv
    $failureOtherAssets += $otherInv
    $failureDebt += $netBorrowing
    $failureIc = $failurePpe + $failureWc + $failureOtherAssets
    $failureRows += [pscustomobject]@{
        Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
        Revenue=$failureRevenue; OperatingMargin=$operatingIncome/$failureRevenue
        OperatingIncome=$operatingIncome; OperatingInterestIncome=$interestIncome
        InterestExpense=$interestExpense; Tax=D '0'; NetIncome=$ni
        DA=$da; Capex=$capex; WorkingCapitalInvestment=$wcInv
        OtherReinvestment=$otherInv; NetInvestment=$netInv
        NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
        NetPpe=$failurePpe; WorkingCapital=$failureWc
        OtherOperatingAssets=$failureOtherAssets; Debt=$failureDebt
        OperatingEquity=$failureIc-$failureDebt; InvestedCapital=$failureIc
    }
}
$failureFactor = D '1'
$failurePv = D '0'
foreach ($row in $failureRows) {
    $failureFactor *= ((D '1') + $hurdle)
    $failurePv += $row.OwnerCash / $failureFactor
}
$failureNoBorrowPv = D '0'
$failureFactor = D '1'
foreach ($row in $failureRows) {
    $failureFactor *= ((D '1') + $hurdle)
    $failureNoBorrowPv += ($row.OwnerCash - $row.NetBorrowing) / $failureFactor
}
$failureUnflooredPerShare = $failurePv / $shares
$failureNoBorrowUnflooredPerShare = $failureNoBorrowPv / $shares
$failurePerShare = if ($failureUnflooredPerShare -gt 0) { $failureUnflooredPerShare } else { D '0' }
$failureNoBorrowPerShare = if ($failureNoBorrowUnflooredPerShare -gt 0) { $failureNoBorrowUnflooredPerShare } else { D '0' }
function Get-FailurePerShareAtRate([decimal]$Rate) {
    $factor = D '1'
    $pv = D '0'
    foreach ($row in $failureRows) {
        $factor *= ((D '1') + $Rate)
        $pv += $row.OwnerCash / $factor
    }
    $unfloored = $pv / $shares
    return [pscustomobject]@{
        Unfloored=$unfloored
        Floored=if ($unfloored -gt 0) { $unfloored } else { D '0' }
    }
}
$failureLowRate = Get-FailurePerShareAtRate ($hurdle-(D '0.01'))
$failureHighRate = Get-FailurePerShareAtRate ($hurdle+(D '0.01'))

$probabilitySum = (($outcomes | Measure-Object -Property Probability -Sum).Sum + (D '0.01'))
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Probabilities sum to $probabilitySum, not 1."
}

Write-Output "`nCOMMON CONSTANTS"
[pscustomobject]@{
    Treasury10Y=$treasury10Y; ImpliedERP=$impliedErp; Hurdle=$hurdle
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Shares=$shares
    ExcessAssets=$excessAssets; OpeningDebt=$openingDebt
    OpeningOperatingEquity=$openingOperatingEquity
    OpeningInvestedCapital=$openingInvestedCapital; L=$leverageShare
    OpeningPPE=$openingPpe; OpeningWorkingCapital=$openingWorkingCapital
    OpeningOtherOperatingAssets=$openingOtherOperatingAssets
    AssetLinkedFundingShare=$assetLinkedFundingShare
} | Format-List | Out-String | Write-Output

Write-Output "PERIOD 1 COMPONENT DAY WEIGHTS"
$period1Components.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{Component=$_.Key; Days=$_.Value; Weight=(D ([string]$_.Value))/(D '365')}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output "LATEST-QUARTER ANNUALIZED PERIOD-1 COMPARISON"
[pscustomobject]@{
    Revenue=$q3AnnualizedRevenue
    AdjustedOperatingMarginPct=Pct $q3AdjustedOperatingMargin
    DA=$q3AnnualizedDa; DAMarginPct=Pct ($q3AnnualizedDa/$q3AnnualizedRevenue)
    Capex=$q3AnnualizedCapex; CapexMarginPct=Pct ($q3AnnualizedCapex/$q3AnnualizedRevenue)
    TaxRatePct=Pct $q3TaxRate
    FY2026GuidedGaapEPS=D '5.07'; Q42026GuidedGaapEPS=D '1.37'
} | Format-List | Out-String | Write-Output

foreach ($model in $models) {
    Write-Output "`n$($model.ID) $($model.Name) - TEN-YEAR SCHEDULE ($ millions except yield/margins)"
    Write-Output "PERIOD-1 REVENUE COMPONENTS"
    $period1Components.GetEnumerator() | ForEach-Object {
        [pscustomobject]@{
            Component=$_.Key; Days=$_.Value
            Revenue=R2 ($model.Base.Rows[0].Revenue*(D ([string]$_.Value))/(D '365'))
        }
    } | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
    Write-Output "DRIVERS AND INCOME"
    $model.Base.Rows | ForEach-Object {
        [pscustomobject]@{
            Period=$_.Period; End=$_.EndDate; TPV=R2 $_.Tpv
            RevYieldPct=Pct $_.RevenueYield; Revenue=R2 $_.Revenue
            OpMarginPct=Pct $_.OperatingMargin; OpIncome=R2 $_.OperatingIncome
            NetInterest=R2 ($_.OperatingInterestIncome-$_.InterestExpense)
            Tax=R2 $_.Tax; NetIncome=R2 $_.NetIncome; SBC=R2 $_.Sbc
        }
    } | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output "OWNER CASH AND OPERATING BALANCE SHEET"
    $model.Base.Rows | ForEach-Object {
        [pscustomobject]@{
            Period=$_.Period; End=$_.EndDate; DA=R2 $_.DA; Capex=R2 $_.Capex
            WCInv=R2 $_.WorkingCapitalInvestment; OtherReinv=R2 $_.OtherReinvestment
            NetBorrow=R2 $_.NetBorrowing; OwnerCash=R2 $_.OwnerCash
            NetPPE=R2 $_.NetPpe; WC=R2 $_.WorkingCapital
            OtherOpAssets=R2 $_.OtherOperatingAssets; Debt=R2 $_.Debt
            OpEquity=R2 $_.OperatingEquity; InvestedCapital=R2 $_.InvestedCapital
        }
    } | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output "TERMINAL AND VALUE"
    [pscustomobject]@{
        TerminalRevenue=R2 $model.Base.TerminalRevenue
        TerminalOpMarginPct=Pct $model.Base.TerminalOperatingMargin
        TerminalNetIncome=R2 $model.Base.TerminalNetIncome
        TerminalDA=R2 $model.Base.TerminalDA
        TerminalCapex=R2 $model.Base.TerminalCapex
        TerminalWC=R2 $model.Base.TerminalWC
        TerminalOther=R2 $model.Base.TerminalOther
        TerminalNetInvestment=R2 $model.Base.TerminalNetInvestment
        TerminalNetBorrowing=R2 $model.Base.TerminalNetBorrowing
        TerminalOwnerCash=R2 $model.Base.TerminalOwnerCash
        EquityReinvestmentRatePct=Pct $model.Base.ReinvestmentRate
        ImpliedReturnPct=Pct $model.Base.ImpliedReturn
        BalanceSheetIncrementalReturnPct=Pct $model.Base.BalanceSheetIncrementalReturn
        PvExplicit=R2 $model.Base.Value.PvFlows
        PvTerminal=R2 $model.Base.Value.PvTerminal
        ExcessAssets=$excessAssets
        PerShare=R2 $model.Base.Value.PerShare
        PerShareNoBorrow=R2 $model.NoBorrow.Value.PerShare
        PerSharePreFadeRatios=R2 $model.PreFade.Value.PerShare
        PerShareRateMinus100bp=R2 $model.LowRate.PerShare
        PerShareRatePlus100bp=R2 $model.HighRate.PerShare
    } | Format-List | Out-String | Write-Output
}

Write-Output "`nO5 Funding Failure - PRE-RESTRUCTURING SCHEDULE ($ millions)"
$failureRows | Select-Object Period,EndDate,Revenue,OperatingMargin,OperatingIncome,InterestExpense,Tax,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCash,Debt,OperatingEquity,InvestedCapital |
    Format-Table -AutoSize | Out-String -Width 260 | Write-Output
[pscustomobject]@{
    CommonRecovery='0 (judgment)'; ExcessAssetsTreatment='Consumed in failure; not separately distributed'
    UnflooredPerShare=R2 $failureUnflooredPerShare; ReportedPerShare=R2 $failurePerShare
    UnflooredPerShareNoBorrow=R2 $failureNoBorrowUnflooredPerShare
    ReportedPerShareNoBorrow=R2 $failureNoBorrowPerShare
    PerShareRateMinus100bp=R2 $failureLowRate.Floored
    PerShareRatePlus100bp=R2 $failureHighRate.Floored
} | Format-List | Out-String | Write-Output

$weightedValue = D '0'
$weightedLowRate = D '0'
$weightedHighRate = D '0'
$summary = @()
foreach ($model in $models) {
    $weightedValue += $model.Probability * $model.Base.Value.PerShare
    $weightedLowRate += $model.Probability * $model.LowRate.PerShare
    $weightedHighRate += $model.Probability * $model.HighRate.PerShare
    $summary += [pscustomobject]@{
        ID=$model.ID; Name=$model.Name; Probability=$model.Probability
        PerShare=R2 $model.Base.Value.PerShare
        WeightedContribution=R2 ($model.Probability*$model.Base.Value.PerShare)
    }
}
$weightedValue += (D '0.01') * $failurePerShare
$weightedLowRate += (D '0.01') * $failureLowRate.Floored
$weightedHighRate += (D '0.01') * $failureHighRate.Floored
$summary += [pscustomobject]@{
    ID='O5'; Name='Funding Failure'; Probability=D '0.01'; PerShare=R2 $failurePerShare
    WeightedContribution=R2 ((D '0.01')*$failurePerShare)
}
Write-Output "`nOUTCOME SUMMARY"
$summary | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
Write-Output "Probability sum = $probabilitySum"
Write-Output "Probability-weighted scenario value per share = $(R2 $weightedValue)"
Write-Output "Probability-weighted value at r - 100bp = $(R2 $weightedLowRate)"
Write-Output "Probability-weighted value at r + 100bp = $(R2 $weightedHighRate)"
