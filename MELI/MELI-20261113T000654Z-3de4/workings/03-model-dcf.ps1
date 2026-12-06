Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# MercadoLibre model-stage DCF workbook.
# Monetary amounts are USD millions except per-share amounts. Rates are decimals.
# Inputs are stated before calculations so a later stage can change and rerun them.

function D([object]$x) { return [decimal]$x }
function A([string[]]$values) { return @($values | ForEach-Object { [decimal]$_ }) }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Discount-Factor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $factor = $factor * (1 + $rate) }
    }
    return $factor
}
function P([decimal]$x) { return ('{0:N2}%' -f ($x * 100)) }

# Required known-value arithmetic test.
[decimal]$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic check failed.' }

# Common constants and rate observations.
[datetime]$valuationDate = [datetime]'2026-11-12'
[decimal]$treasury10Y = D '0.0510'       # Treasury, 2026-11-12 observation
[decimal]$treasuryReal10Y = D '0.0286'   # Treasury real par curve, 2026-11-12 observation
[decimal]$impliedERP = D '0.0441'        # Damodaran, 2026-11-01 monthly update
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$terminalGrowth = D '0.0300'
[decimal]$marketImpliedInflation = ((1 + $treasury10Y) / (1 + $treasuryReal10Y)) - 1
[decimal]$terminalRealGrowth = $terminalGrowth - $marketImpliedInflation
[decimal]$sharesMillions = D '50.696914'
[decimal]$excessAssets = D '4626'

# September 30, 2026 opening balance sheet.
[decimal]$equity = D '8200'
[decimal]$reportedFinancialDebt = D '13190'
[decimal]$operatingLeases = D '2964'
[decimal]$totalReportedDebt = $reportedFinancialDebt + $operatingLeases
[decimal]$assetLinkedFunding = (D '4164') + (D '3119') # collateralized securities + bills/deposit certificates
[decimal]$corporateDebt = $totalReportedDebt - $assetLinkedFunding
[decimal]$investedCapital = $equity + $corporateDebt - $excessAssets
[decimal]$L = $corporateDebt / $investedCapital

# Opening operating-balance-sheet components. The residual reconciles exactly to invested capital.
[decimal]$openingFixedAssets = (D '2998') + (D '2932') + (D '172') + (D '11')
[decimal]$openingNetLoans = D '13040'
[decimal]$openingNetCreditCapital = $openingNetLoans - $assetLinkedFunding
[decimal]$openingOtherOperatingCapital = $investedCapital - $openingFixedAssets - $openingNetCreditCapital
[decimal]$openingFundingShare = $assetLinkedFunding / $openingNetLoans

# TTM September 2026 geographic revenue and latest-quarter run rates.
$baseSegmentRevenue = [ordered]@{
    Brazil = D '20942'
    Mexico = D '8838'
    Argentina = D '6967'
    Other = D '1776'
}
[decimal]$ttmRevenue = D '38523'
[decimal]$latestQuarterRevenue = D '10750'
[decimal]$latestQuarterOpMargin = D '0.063'
[decimal]$latestQuarterCapex = D '503'
[decimal]$latestQuarterDA = D '306'
[decimal]$latestQuarterTaxRate = D '0.255'

# Period 1 contains 49 days of Q4 2026, Q1-Q3 2027, and 43 days of Q4 2027.
[decimal]$q4Days2026 = D '49'
[decimal]$q4Days2027 = D '43'
[decimal]$q4Days = D '92'

# Common sustainable corporate refinancing cost. This is a judgment between the 4.9% 2033 and
# 5.85% 2036 note coupons; operating loan-funding costs remain inside operating margin.
[decimal]$corporateInterestRate = D '0.0550'

# Outcome definitions. Revenue equals driven geographic mix; Period 1 total is independently built
# from sequential quarters and geographic drivers determine its segment allocation.
$outcomes = [ordered]@{
    O1 = [ordered]@{
        Name='Ecosystem compounding'; Probability=D '0.27'
        QuarterSequential=A @('0.070','0.070','0.065','0.060','0.055')
        Volume=A @('0.260','0.180','0.150','0.130','0.110','0.090','0.080','0.070','0.050','0.025')
        Monetization=A @('0.050','0.030','0.028','0.026','0.024','0.022','0.020','0.018','0.016','0.012')
        CountryDelta=@{Brazil=D '0.020'; Mexico=D '0.000'; Argentina=D '-0.040'; Other=D '0.010'}
        OpMargin=A @('0.068','0.080','0.095','0.110','0.120','0.130','0.140','0.145','0.150','0.150')
        TaxRate=A @('0.255','0.258','0.260','0.263','0.266','0.270','0.270','0.270','0.270','0.270')
        DARatio=A @('0.030','0.030','0.029','0.028','0.027','0.026','0.026','0.025','0.025','0.025')
        CapexRatio=A @('0.045','0.043','0.040','0.038','0.036','0.034','0.033','0.032','0.031','0.030')
        WCRatio=A @('0.025','0.020','0.017','0.015','0.013','0.012','0.011','0.010','0.010','0.010')
        GrossLoanInvestmentRatio=A @('0.160','0.140','0.130','0.120','0.110','0.110','0.110','0.110','0.110','0.110')
        FundingShare=A @('0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577')
    }
    O2 = [ordered]@{
        Name='Financial franchise'; Probability=D '0.14'
        QuarterSequential=A @('0.065','0.070','0.065','0.055','0.050')
        Volume=A @('0.250','0.180','0.160','0.140','0.120','0.100','0.080','0.065','0.045','0.025')
        Monetization=A @('0.055','0.040','0.038','0.035','0.032','0.028','0.024','0.020','0.016','0.012')
        CountryDelta=@{Brazil=D '0.010'; Mexico=D '0.020'; Argentina=D '-0.020'; Other=D '0.010'}
        OpMargin=A @('0.067','0.080','0.095','0.110','0.120','0.130','0.135','0.140','0.145','0.145')
        TaxRate=A @('0.255','0.258','0.260','0.263','0.266','0.270','0.270','0.270','0.270','0.270')
        DARatio=A @('0.030','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025','0.025')
        CapexRatio=A @('0.043','0.041','0.038','0.035','0.032','0.030','0.028','0.027','0.026','0.025')
        WCRatio=A @('0.020','0.015','0.012','0.010','0.008','0.006','0.005','0.005','0.005','0.005')
        GrossLoanInvestmentRatio=A @('0.180','0.190','0.200','0.210','0.210','0.210','0.210','0.210','0.210','0.210')
        FundingShare=A @('0.5585122699386503067484662577','0.580','0.600','0.600','0.600','0.600','0.600','0.600','0.600','0.600')
    }
    O3 = [ordered]@{
        Name='Reinvestment equilibrium'; Probability=D '0.34'
        QuarterSequential=A @('0.060','0.060','0.055','0.050','0.045')
        Volume=A @('0.240','0.160','0.140','0.120','0.100','0.090','0.075','0.060','0.040','0.023')
        Monetization=A @('0.040','0.025','0.024','0.023','0.022','0.020','0.018','0.016','0.014','0.011')
        CountryDelta=@{Brazil=D '0.010'; Mexico=D '0.000'; Argentina=D '-0.020'; Other=D '0.000'}
        OpMargin=A @('0.063','0.068','0.073','0.078','0.082','0.086','0.090','0.094','0.097','0.100')
        TaxRate=A @('0.255','0.258','0.260','0.263','0.266','0.270','0.270','0.270','0.270','0.270')
        DARatio=A @('0.030','0.031','0.031','0.031','0.030','0.030','0.030','0.030','0.030','0.030')
        CapexRatio=A @('0.048','0.048','0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.040')
        WCRatio=A @('0.035','0.030','0.025','0.022','0.020','0.018','0.016','0.015','0.015','0.015')
        GrossLoanInvestmentRatio=A @('0.200','0.210','0.210','0.210','0.210','0.210','0.210','0.210','0.210','0.210')
        FundingShare=A @('0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577','0.5585122699386503067484662577')
    }
    O4 = [ordered]@{
        Name='Credit retrenchment'; Probability=D '0.12'
        QuarterSequential=A @('0.020','0.020','0.030','0.040','0.040')
        Volume=A @('0.080','0.020','0.040','0.060','0.080','0.080','0.070','0.060','0.040','0.022')
        Monetization=A @('0.030','0.010','0.015','0.020','0.020','0.020','0.018','0.015','0.012','0.010')
        CountryDelta=@{Brazil=D '0.010'; Mexico=D '0.000'; Argentina=D '-0.020'; Other=D '0.000'}
        OpMargin=A @('0.035','0.025','0.040','0.055','0.063','0.070','0.073','0.075','0.077','0.078')
        TaxRate=A @('0.255','0.255','0.260','0.263','0.266','0.270','0.270','0.270','0.270','0.270')
        DARatio=A @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
        CapexRatio=A @('0.035','0.032','0.030','0.028','0.027','0.027','0.028','0.029','0.030','0.030')
        WCRatio=A @('0.020','0.015','0.010','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        GrossLoanInvestmentRatio=A @('-0.100','-0.080','-0.040','0.000','0.010','0.020','0.030','0.040','0.050','0.050')
        FundingShare=A @('0.5585122699386503067484662577','0.450','0.350','0.250','0.250','0.250','0.250','0.250','0.250','0.250')
    }
    O5 = [ordered]@{
        Name='Ecosystem erosion'; Probability=D '0.10'
        QuarterSequential=A @('-0.030','-0.020','-0.010','0.000','0.010')
        Volume=A @('0.000','-0.020','0.000','0.010','0.020','0.020','0.020','0.020','0.015','0.010')
        Monetization=A @('0.000','0.000','0.000','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        CountryDelta=@{Brazil=D '0.000'; Mexico=D '-0.005'; Argentina=D '-0.015'; Other=D '-0.005'}
        OpMargin=A @('0.045','0.030','0.020','0.020','0.025','0.030','0.032','0.035','0.037','0.038')
        TaxRate=A @('0.255','0.255','0.260','0.263','0.266','0.270','0.270','0.270','0.270','0.270')
        DARatio=A @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
        CapexRatio=A @('0.038','0.036','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        WCRatio=A @('0.010','0.005','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000')
        GrossLoanInvestmentRatio=A @('0.000','0.000','0.010','0.015','0.020','0.022','0.024','0.026','0.026','0.026')
        FundingShare=A @('0.5585122699386503067484662577','0.500','0.450','0.400','0.400','0.400','0.400','0.400','0.400','0.400')
    }
}

function Get-Period1Revenue([System.Collections.IDictionary]$a) {
    [decimal]$q426 = $latestQuarterRevenue * (1 + $a.QuarterSequential[0])
    [decimal]$q127 = $q426 * (1 + $a.QuarterSequential[1])
    [decimal]$q227 = $q127 * (1 + $a.QuarterSequential[2])
    [decimal]$q327 = $q227 * (1 + $a.QuarterSequential[3])
    [decimal]$q427 = $q327 * (1 + $a.QuarterSequential[4])
    [decimal]$stub26 = $q426 * $q4Days2026 / $q4Days
    [decimal]$stub27 = $q427 * $q4Days2027 / $q4Days
    return [pscustomobject]@{
        Q426=$q426; Stub26=$stub26; Q127=$q127; Q227=$q227; Q327=$q327; Q427=$q427; Stub27=$stub27
        Total=$stub26+$q127+$q227+$q327+$stub27
    }
}

function Model-Outcome([string]$id, [System.Collections.IDictionary]$a, [bool]$holdPreFade) {
    $rows = @()
    [decimal]$debtOpen = $corporateDebt
    [decimal]$icOpen = $investedCapital
    [decimal]$fixedAssets = $openingFixedAssets
    [decimal]$loanBook = $openingNetLoans
    [decimal]$operatingFunding = $assetLinkedFunding
    [decimal]$otherCapital = $openingOtherOperatingCapital
    $priorSegments = [ordered]@{}
    foreach ($s in $baseSegmentRevenue.Keys) { $priorSegments[$s] = $baseSegmentRevenue[$s] }
    [decimal]$priorRevenue = $ttmRevenue
    $p1 = Get-Period1Revenue $a

    for ($i=0; $i -lt 10; $i++) {
        [int]$assumptionIndex = $i
        if ($holdPreFade -and $i -ge 5) { $assumptionIndex = 4 }

        $segments = [ordered]@{}
        if ($i -eq 0) {
            [decimal]$weightTotal = 0
            $weights = [ordered]@{}
            foreach ($s in $baseSegmentRevenue.Keys) {
                [decimal]$vol = $a.Volume[0] + $a.CountryDelta[$s]
                [decimal]$weight = $baseSegmentRevenue[$s] * (1 + $vol) * (1 + $a.Monetization[0])
                $weights[$s] = $weight
                $weightTotal += $weight
            }
            foreach ($s in $baseSegmentRevenue.Keys) { $segments[$s] = $p1.Total * $weights[$s] / $weightTotal }
        } else {
            foreach ($s in $baseSegmentRevenue.Keys) {
                [decimal]$vol = $a.Volume[$assumptionIndex] + $a.CountryDelta[$s]
                $segments[$s] = $priorSegments[$s] * (1 + $vol) * (1 + $a.Monetization[$assumptionIndex])
            }
        }
        [decimal]$revenue = 0
        foreach ($s in $segments.Keys) { $revenue += $segments[$s] }
        [decimal]$growth = ($revenue / $priorRevenue) - 1
        [decimal]$opMargin = $a.OpMargin[$assumptionIndex]
        [decimal]$opIncome = $revenue * $opMargin
        [decimal]$interest = $debtOpen * $corporateInterestRate
        [decimal]$preTax = $opIncome - $interest
        [decimal]$taxRate = $a.TaxRate[$assumptionIndex]
        [decimal]$tax = if ($preTax -gt 0) { $preTax * $taxRate } else { D 0 }
        [decimal]$netIncome = $preTax - $tax
        [decimal]$da = $revenue * $a.DARatio[$assumptionIndex]
        [decimal]$capex = $revenue * $a.CapexRatio[$assumptionIndex]
        [decimal]$wcInvestment = $revenue * $a.WCRatio[$assumptionIndex]
        [decimal]$grossLoanInvestment = $revenue * $a.GrossLoanInvestmentRatio[$assumptionIndex]
        [decimal]$fundingShare = $a.FundingShare[$assumptionIndex]
        [decimal]$targetLoanBook = $loanBook + $grossLoanInvestment
        [decimal]$targetOperatingFunding = $targetLoanBook * $fundingShare
        [decimal]$operatingFundingChange = $targetOperatingFunding - $operatingFunding
        [decimal]$otherReinvestment = $grossLoanInvestment - $operatingFundingChange
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        if (($debtOpen + $netBorrowing) -lt 0) { $netBorrowing = -$debtOpen }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashNoBorrow = $ownerCash - $netBorrowing

        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$icClose = $icOpen + $netInvestment
        $fixedAssets = $fixedAssets + $capex - $da
        $loanBook = $loanBook + $grossLoanInvestment
        $operatingFunding = $operatingFunding + $operatingFundingChange
        $otherCapital = $otherCapital + $wcInvestment
        [decimal]$reconciledIC = $fixedAssets + ($loanBook - $operatingFunding) + $otherCapital
        if ((AbsD ($reconciledIC - $icClose)) -gt (D '0.000001')) { throw "$id invested-capital rollforward failed in period $($i+1)" }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Brazil=$segments.Brazil; Mexico=$segments.Mexico; Argentina=$segments.Argentina; Other=$segments.Other
            Revenue=$revenue; Growth=$growth; OpMargin=$opMargin; OpIncome=$opIncome; Interest=$interest
            PreTax=$preTax; TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; GrossLoanInvestment=$grossLoanInvestment
            OperatingFundingChange=$operatingFundingChange; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashNoBorrow=$ownerCashNoBorrow; OpenIC=$icOpen; CloseIC=$icClose
            OpenDebt=$debtOpen; CloseDebt=$debtClose; LoanBook=$loanBook; OperatingFunding=$operatingFunding
        }
        $priorSegments = $segments
        $priorRevenue = $revenue
        $debtOpen = $debtClose
        $icOpen = $icClose
    }

    $last = $rows[-1]
    [int]$termIndex = if ($holdPreFade) { 4 } else { 9 }
    [decimal]$terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$terminalOpIncome = $terminalRevenue * $a.OpMargin[$termIndex]
    [decimal]$terminalInterest = $last.CloseDebt * $corporateInterestRate
    [decimal]$terminalPreTax = $terminalOpIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPreTax -gt 0) { $terminalPreTax * $a.TaxRate[$termIndex] } else { D 0 }
    [decimal]$terminalNI = $terminalPreTax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $a.DARatio[$termIndex]
    [decimal]$terminalCapex = $terminalRevenue * $a.CapexRatio[$termIndex]
    [decimal]$terminalWC = $terminalRevenue * $a.WCRatio[$termIndex]
    [decimal]$terminalGrossLoanInvestment = $terminalRevenue * $a.GrossLoanInvestmentRatio[$termIndex]
    [decimal]$terminalLoanBook = $last.LoanBook + $terminalGrossLoanInvestment
    [decimal]$terminalTargetFunding = $terminalLoanBook * $a.FundingShare[$termIndex]
    [decimal]$terminalFundingChange = $terminalTargetFunding - $last.OperatingFunding
    [decimal]$terminalOtherReinvestment = $terminalGrossLoanInvestment - $terminalFundingChange
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalOwnerCashNoBorrow = $terminalOwnerCash - $terminalNetBorrowing
    [decimal]$terminalIC = $last.CloseIC + $terminalNetInvestment
    [decimal]$terminalNOPAT = $terminalOpIncome - ($terminalOpIncome * $a.TaxRate[$termIndex])
    [decimal]$reinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$cashFlowRONIC = $terminalGrowth / $reinvestmentRate
    [decimal]$balanceSheetROIC = $terminalNOPAT / (($last.CloseIC + $terminalIC) / 2)

    function Get-Value([decimal]$discountRate, [bool]$zeroNetBorrowing) {
        [decimal]$pvFlows = 0
        foreach ($row in $rows) {
            [decimal]$cash = if ($zeroNetBorrowing) { $row.OwnerCashNoBorrow } else { $row.OwnerCash }
            $pvFlows += $cash / (Discount-Factor $discountRate $row.Period)
        }
        [decimal]$termCash = if ($zeroNetBorrowing) { $terminalOwnerCashNoBorrow } else { $terminalOwnerCash }
        [decimal]$terminalValue = $termCash / ($discountRate - $terminalGrowth)
        [decimal]$pvTerminal = $terminalValue / (Discount-Factor $discountRate 10)
        [decimal]$equityValueUnfloored = $pvFlows + $pvTerminal + $excessAssets
        [decimal]$equityValue = if ($equityValueUnfloored -lt 0) { D 0 } else { $equityValueUnfloored }
        return [pscustomobject]@{PVFlows=$pvFlows; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValueUnfloored=$equityValueUnfloored; EquityValue=$equityValue; PerShareUnfloored=$equityValueUnfloored/$sharesMillions; PerShare=$equityValue/$sharesMillions}
    }

    $value = Get-Value $r $false
    $valueNoBorrow = Get-Value $r $true
    $valueLowRate = Get-Value ($r - (D '0.0100')) $false
    $valueHighRate = Get-Value ($r + (D '0.0100')) $false
    return [pscustomobject]@{
        ID=$id; Name=$a.Name; Probability=$a.Probability; Rows=$rows; Period1=$p1
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; OpMargin=$a.OpMargin[$termIndex]; OpIncome=$terminalOpIncome
            TaxRate=$a.TaxRate[$termIndex]; NOPAT=$terminalNOPAT; NetIncome=$terminalNI; DA=$terminalDA
            Capex=$terminalCapex; WC=$terminalWC; GrossLoanInvestment=$terminalGrossLoanInvestment
            OperatingFundingChange=$terminalFundingChange; OtherReinvestment=$terminalOtherReinvestment
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
            OwnerCashNoBorrow=$terminalOwnerCashNoBorrow; ReinvestmentRate=$reinvestmentRate
            CashFlowRONIC=$cashFlowRONIC; BalanceSheetROIC=$balanceSheetROIC; InvestedCapital=$terminalIC
        }
        Value=$value; ValueNoBorrow=$valueNoBorrow; ValueLowRate=$valueLowRate; ValueHighRate=$valueHighRate
    }
}

$models = [ordered]@{}
$preFadeModels = [ordered]@{}
foreach ($id in $outcomes.Keys) {
    $models[$id] = Model-Outcome $id $outcomes[$id] $false
    $preFadeModels[$id] = Model-Outcome $id $outcomes[$id] $true
}

# O6 liquidation/restructuring mechanism at the end of period 2. There are no pre-event distributions.
[decimal]$o6AvailableRecovery = (D '8126') * (D '0.75')
[decimal]$o6NetCreditRecovery = $openingNetCreditCapital * (D '0.40')
[decimal]$o6OtherOperatingRecovery = ($openingFixedAssets + $openingOtherOperatingCapital) * (D '0.20')
[decimal]$o6PriorityAndAdmin = D '1200'
[decimal]$o6ResidualAtEvent = $o6AvailableRecovery + $o6NetCreditRecovery + $o6OtherOperatingRecovery - $corporateDebt - $o6PriorityAndAdmin
[decimal]$o6PVUnfloored = $o6ResidualAtEvent / (Discount-Factor $r 2)
[decimal]$o6PerShareUnfloored = $o6PVUnfloored / $sharesMillions
[decimal]$o6PerShareFloored = if ($o6PerShareUnfloored -lt 0) { D 0 } else { $o6PerShareUnfloored }

[decimal]$probabilitySum = D 0
[decimal]$weightedValue = D 0
foreach ($id in $outcomes.Keys) {
    $probabilitySum += $outcomes[$id].Probability
    $weightedValue += $outcomes[$id].Probability * $models[$id].Value.PerShare
}
$probabilitySum += D '0.03'
$weightedValue += (D '0.03') * $o6PerShareFloored
if ((AbsD ($probabilitySum - 1)) -gt (D '0.000000001')) { throw 'Outcome probabilities do not sum to one.' }

Write-Output "Decimal arithmetic check: 100 + 25 - 10 = $known (PASS)"
Write-Output ("r = {0} + {1} = {2}; L = {3} / {4} = {5}" -f (P $treasury10Y),(P $impliedERP),(P $r),$corporateDebt,$investedCapital,(P $L))
Write-Output ("Terminal g={0}; nominal/real Treasury-implied inflation={1}; residual real growth={2}" -f (P $terminalGrowth),(P $marketImpliedInflation),(P $terminalRealGrowth))
Write-Output ("Opening IC: fixed={0:N3}; net credit={1:N3}; other={2:N3}; total={3:N3}; asset-funding share={4}" -f $openingFixedAssets,$openingNetCreditCapital,$openingOtherOperatingCapital,$investedCapital,(P $openingFundingShare))

foreach ($id in $models.Keys) {
    $m = $models[$id]
    Write-Output ''
    Write-Output ("{0} {1}: probability={2}; value/share={3:N2}; no-net-borrow/share={4:N2}; r-100bp={5:N2}; r+100bp={6:N2}; pre-fade-held={7:N2}" -f $id,$m.Name,(P $m.Probability),$m.Value.PerShare,$m.ValueNoBorrow.PerShare,$m.ValueLowRate.PerShare,$m.ValueHighRate.PerShare,$preFadeModels[$id].Value.PerShare)
    Write-Output ("P1 timing revenue: Q4'26 stub={0:N1}; Q1'27={1:N1}; Q2'27={2:N1}; Q3'27={3:N1}; Q4'27 stub={4:N1}; total={5:N1}" -f $m.Period1.Stub26,$m.Period1.Q127,$m.Period1.Q227,$m.Period1.Q327,$m.Period1.Stub27,$m.Period1.Total)
    Write-Output 'P End        BR      MX      AR   Other     Revenue Growth  OpMgn  NetInc   D&A  Capex    WC GrossLoan OtherReinv NetInv NetBorrow OwnerCash  ICclose DebtClose'
    foreach ($x in $m.Rows) {
        Write-Output ("{0,1} {1} {2,7:N0} {3,7:N0} {4,7:N0} {5,7:N0} {6,9:N0} {7,6} {8,6} {9,7:N0} {10,6:N0} {11,6:N0} {12,6:N0} {13,9:N0} {14,10:N0} {15,6:N0} {16,9:N0} {17,9:N0} {18,8:N0} {19,9:N0}" -f $x.Period,$x.EndDate,$x.Brazil,$x.Mexico,$x.Argentina,$x.Other,$x.Revenue,(P $x.Growth),(P $x.OpMargin),$x.NetIncome,$x.DA,$x.Capex,$x.WCInvestment,$x.GrossLoanInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,$x.OwnerCash,$x.CloseIC,$x.CloseDebt)
    }
    $t = $m.Terminal
    Write-Output ("Terminal P11: revenue={0:N1}; op margin={1}; NI={2:N1}; D&A={3:N1}; capex={4:N1}; WC={5:N1}; gross loan inv={6:N1}; other reinv={7:N1}; net inv={8:N1}; net borrow={9:N1}; OCF={10:N1}; reinvest rate={11}; RONIC={12}; BS ROIC={13}" -f $t.Revenue,(P $t.OpMargin),$t.NetIncome,$t.DA,$t.Capex,$t.WC,$t.GrossLoanInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,(P $t.ReinvestmentRate),(P $t.CashFlowRONIC),(P $t.BalanceSheetROIC))
    Write-Output ("DCF: PV explicit={0:N1}; terminal={1:N1}; PV terminal={2:N1}; excess={3:N1}; equity={4:N1}; per share={5:N2}" -f $m.Value.PVFlows,$m.Value.TerminalValue,$m.Value.PVTerminal,$excessAssets,$m.Value.EquityValue,$m.Value.PerShare)
}

Write-Output ''
Write-Output ("O6 Funding rupture: recovery available={0:N1}; net credit={1:N1}; other operating={2:N1}; corporate debt={3:N1}; priority/admin={4:N1}; event residual={5:N1}; PV residual={6:N1}; unfloored/share={7:N2}; floored/share={8:N2}" -f $o6AvailableRecovery,$o6NetCreditRecovery,$o6OtherOperatingRecovery,$corporateDebt,$o6PriorityAndAdmin,$o6ResidualAtEvent,$o6PVUnfloored,$o6PerShareUnfloored,$o6PerShareFloored)
Write-Output ("Probability sum={0}; probability-weighted scenario value/share={1:N2}" -f $probabilitySum,$weightedValue)
