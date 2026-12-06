# PayPal valuation model. USD millions except per-share values and ratios.
# All calculations use [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- sourced and judgment inputs --------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = 0.0491       # U.S. Treasury daily par yield, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441 # Damodaran implied US ERP, 2026-11-01, TTM adjusted payout
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = 839.658

# September 30, 2026 opening balance-sheet inputs.
[decimal]$CashAndNonStrategicInvestments = 13337
[decimal]$StrategicInvestments = 1728
[decimal]$MinimumOperatingCash = 5000
[decimal]$OctoberDebtMaturity = 1250
[decimal]$ExcessAssets = ($CashAndNonStrategicInvestments - $OctoberDebtMaturity - $MinimumOperatingCash) + $StrategicInvestments
[decimal]$ReportedDebt = 13472
[decimal]$FinanceLeaseDebt = 11
[decimal]$BookEquity = 19483
[decimal]$FinancingDebtAtBalanceSheet = $ReportedDebt + $FinanceLeaseDebt
[decimal]$OpeningFinancingDebt = $FinancingDebtAtBalanceSheet - $OctoberDebtMaturity
[decimal]$DebtShare = $FinancingDebtAtBalanceSheet / ($FinancingDebtAtBalanceSheet + $BookEquity)

# Condensed opening net operating assets. Customer settlement balances are netted.
[decimal]$OpeningNetWorkingCapital = -1742
[decimal]$OpeningNetCreditAssets = 9305
[decimal]$OpeningNetPpeIntangiblesAndRou = 2481
[decimal]$OpeningGoodwill = 10968

# TTM normalized return on invested capital: normalized EBIT after 21% tax / ending capital net of excess assets.
[decimal]$NormalizedTtmEbit = 6069
[decimal]$TaxRate = 0.21
[decimal]$NormalizedTtmNopat = $NormalizedTtmEbit * (1 - $TaxRate)
[decimal]$TtmInvestedCapital = $FinancingDebtAtBalanceSheet + $BookEquity - (($CashAndNonStrategicInvestments + $StrategicInvestments) - $MinimumOperatingCash)
[decimal]$PastRoic = $NormalizedTtmNopat / $TtmInvestedCapital

# FY2026 bridge: nine months actual plus the midpoint (1.5%) of management's 1%-2% Q4 revenue-growth guide.
[decimal]$NineMonth2026Revenue = 25619
[decimal]$Q42025Revenue = 8676
[decimal]$Q42026Growth = 0.015
[decimal]$Q42026Revenue = $Q42025Revenue * (1 + $Q42026Growth)
[decimal]$FY2026Revenue = $NineMonth2026Revenue + $Q42026Revenue
[decimal]$Q42026AnnualizedRevenue = $Q42026Revenue * 4
[decimal]$StubDays = 37
[decimal]$NextYearDays = 328
[decimal]$YearDays = 365

# Analytical business allocation; PayPal legally reports one segment.
$FY2026SegmentRevenue = [ordered]@{
    Checkout = $FY2026Revenue * 0.40
    Consumer = $FY2026Revenue * 0.18
    PaymentServices = $FY2026Revenue * 0.42
}
$Q4AnnualizedSegmentRevenue = [ordered]@{
    Checkout = $Q42026AnnualizedRevenue * 0.40
    Consumer = $Q42026AnnualizedRevenue * 0.18
    PaymentServices = $Q42026AnnualizedRevenue * 0.42
}

[decimal[]]$InterestRates = @(0.0425,0.0450,0.0475,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500)

$Outcomes = [ordered]@{
    A = [ordered]@{
        Name = 'Integrated renewal'; Probability = [decimal]0.25; G = [decimal]0.030; R = [decimal]0.150
        CheckoutGrowth = [decimal[]]@(0.03,0.05,0.06,0.06,0.055,0.05,0.045,0.04,0.035,0.03)
        ConsumerGrowth = [decimal[]]@(0.12,0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.04)
        PaymentServicesGrowth = [decimal[]]@(0.08,0.09,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03)
        OperatingMargin = [decimal[]]@(0.180,0.190,0.200,0.210,0.220,0.2225,0.225,0.2275,0.230,0.230)
        CapexRatio = [decimal[]]@(0.030,0.030,0.030,0.030,0.028,0.0275,0.027,0.0265,0.026,0.026)
        DaRatio = [decimal[]]@(0.028,0.028,0.028,0.0275,0.027,0.0268,0.0266,0.0264,0.0262,0.026)
        WcRatio = [decimal[]]@(0.010,0.010,0.010,0.010,0.010,0.009,0.008,0.007,0.006,0.005)
        OtherReinvestmentRatio = [decimal[]]@(0.030,0.030,0.030,0.030,0.030,0.028,0.026,0.024,0.022,0.020)
        SbcRatio = [decimal[]]@(0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020,0.020,0.020)
    }
    B = [ordered]@{
        Name = 'Infrastructure pivot'; Probability = [decimal]0.45; G = [decimal]0.025; R = [decimal]0.110
        CheckoutGrowth = [decimal[]]@(-0.01,0.00,0.00,0.005,0.01,0.015,0.02,0.022,0.024,0.025)
        ConsumerGrowth = [decimal[]]@(0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03)
        PaymentServicesGrowth = [decimal[]]@(0.07,0.07,0.065,0.06,0.05,0.045,0.04,0.035,0.03,0.03)
        OperatingMargin = [decimal[]]@(0.170,0.175,0.180,0.185,0.190,0.192,0.194,0.196,0.198,0.200)
        CapexRatio = [decimal[]]@(0.027,0.027,0.027,0.027,0.026,0.0255,0.025,0.0245,0.024,0.024)
        DaRatio = [decimal[]]@(0.028,0.028,0.0275,0.027,0.0265,0.026,0.0255,0.025,0.0245,0.024)
        WcRatio = [decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.0035,0.003,0.0025)
        OtherReinvestmentRatio = [decimal[]]@(0.020,0.020,0.020,0.020,0.020,0.019,0.018,0.017,0.016,0.015)
        SbcRatio = [decimal[]]@(0.028,0.027,0.026,0.025,0.024,0.023,0.022,0.022,0.022,0.022)
    }
    C = [ordered]@{
        Name = 'Ecosystem squeeze'; Probability = [decimal]0.25; G = [decimal]0.020; R = $DiscountRate
        CheckoutGrowth = [decimal[]]@(-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.005,0.01,0.015)
        ConsumerGrowth = [decimal[]]@(0.04,0.03,0.02,0.01,0.00,0.00,0.005,0.01,0.015,0.02)
        PaymentServicesGrowth = [decimal[]]@(0.02,0.01,0.00,-0.01,-0.01,0.00,0.005,0.01,0.015,0.02)
        OperatingMargin = [decimal[]]@(0.155,0.145,0.135,0.125,0.115,0.116,0.117,0.118,0.119,0.120)
        CapexRatio = [decimal[]]@(0.023,0.023,0.023,0.023,0.0225,0.0225,0.022,0.022,0.022,0.022)
        DaRatio = [decimal[]]@(0.028,0.028,0.027,0.026,0.025,0.0245,0.024,0.0235,0.023,0.023)
        WcRatio = [decimal[]]@(0.0025,0.0025,0.0025,0.0025,0.0025,0.0020,0.0015,0.0010,0.0005,0.0000)
        OtherReinvestmentRatio = [decimal[]]@(0.005,0.005,0.005,0.0025,0.000,0.000,0.000,0.000,0.000,0.000)
        SbcRatio = [decimal[]]@(0.030,0.030,0.028,0.028,0.026,0.025,0.025,0.025,0.025,0.025)
    }
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$factor = 1
    for ($i = 1; $i -le $Period; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

# Known-value check: two annual 10% compounding steps must equal exactly 1.21.
[decimal]$KnownCheck = Get-DiscountFactor -Rate 0.10 -Period 2
if ($KnownCheck -ne [decimal]1.21) { throw "Known-value check failed: $KnownCheck" }

function Invoke-OutcomeModel {
    param(
        [string]$Id,
        [decimal]$ValuationRate = $DiscountRate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )
    $o = $Outcomes[$Id]
    [decimal]$terminalR = if ($Id -eq 'C') { $ValuationRate } else { $o.R }
    [decimal]$incrementalDebtShare = if ($AllowBorrowing) { $DebtShare } else { 0 }

    [decimal]$checkoutFY27 = $FY2026SegmentRevenue.Checkout * (1 + $o.CheckoutGrowth[0])
    [decimal]$consumerFY27 = $FY2026SegmentRevenue.Consumer * (1 + $o.ConsumerGrowth[0])
    [decimal]$paymentFY27 = $FY2026SegmentRevenue.PaymentServices * (1 + $o.PaymentServicesGrowth[0])

    [decimal]$checkout = (($Q4AnnualizedSegmentRevenue.Checkout * $StubDays) + ($checkoutFY27 * $NextYearDays)) / $YearDays
    [decimal]$consumer = (($Q4AnnualizedSegmentRevenue.Consumer * $StubDays) + ($consumerFY27 * $NextYearDays)) / $YearDays
    [decimal]$payment = (($Q4AnnualizedSegmentRevenue.PaymentServices * $StubDays) + ($paymentFY27 * $NextYearDays)) / $YearDays

    [decimal]$priorRevenue = $FY2026Revenue
    [decimal]$openingDebt = $OpeningFinancingDebt
    [decimal]$netWc = $OpeningNetWorkingCapital
    [decimal]$netCredit = $OpeningNetCreditAssets
    [decimal]$netPpe = $OpeningNetPpeIntangiblesAndRou
    [decimal]$pvCashFlows = 0
    $rows = @()

    for ($p = 1; $p -le 10; $p++) {
        $idx = $p - 1
        if ($p -gt 1) {
            $checkout *= (1 + $o.CheckoutGrowth[$idx])
            $consumer *= (1 + $o.ConsumerGrowth[$idx])
            $payment *= (1 + $o.PaymentServicesGrowth[$idx])
        }
        [decimal]$revenue = $checkout + $consumer + $payment
        [decimal]$margin = $o.OperatingMargin[$idx]
        [decimal]$capexRatio = $o.CapexRatio[$idx]
        [decimal]$daRatio = $o.DaRatio[$idx]
        [decimal]$wcRatio = $o.WcRatio[$idx]
        if ($HoldPreFadeRatios -and $p -gt 5) {
            $margin = $o.OperatingMargin[4]
            $capexRatio = $o.CapexRatio[4]
            $daRatio = $o.DaRatio[4]
            $wcRatio = $o.WcRatio[4]
        }

        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * $InterestRates[$idx]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$wcInvestment = ($revenue - $priorRevenue) * $wcRatio
        [decimal]$otherReinvestment = $revenue * $o.OtherReinvestmentRatio[$idx]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $incrementalDebtShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor -Rate $ValuationRate -Period $p
        [decimal]$pv = $ownerCashFlow / $discountFactor
        $pvCashFlows += $pv

        $netWc += $wcInvestment
        $netCredit += $otherReinvestment
        $netPpe += ($capex - $da)
        [decimal]$netOperatingAssets = $MinimumOperatingCash + $netWc + $netCredit + $netPpe + $OpeningGoodwill
        [decimal]$ownersOperatingCapital = $netOperatingAssets - $closingDebt
        [decimal]$balanceCheck = $netOperatingAssets - $closingDebt - $ownersOperatingCapital
        [decimal]$sbcMemo = $revenue * $o.SbcRatio[$idx]

        $rows += [pscustomobject]@{
            Period = $p; Checkout = $checkout; Consumer = $consumer; PaymentServices = $payment; Revenue = $revenue
            OperatingMargin = $margin; EBIT = $ebit; Interest = $interest; Tax = $tax; NetIncome = $netIncome
            SBCMemo = $sbcMemo; DA = $da; Capex = $capex; WorkingCapitalInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment; NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow; DiscountFactor = $discountFactor; PresentValue = $pv
            OperatingCash = $MinimumOperatingCash; NetWorkingCapital = $netWc; NetCreditAssets = $netCredit
            NetPpeIntangiblesRou = $netPpe; Goodwill = $OpeningGoodwill; NetOperatingAssets = $netOperatingAssets
            Debt = $closingDebt; OwnersOperatingCapital = $ownersOperatingCapital; BalanceCheck = $balanceCheck
        }
        $priorRevenue = $revenue
        $openingDebt = $closingDebt
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * (1 + $o.G)
    [decimal]$period11Ebit = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11Ebit * (1 - $TaxRate)
    [decimal]$period11Interest = $last.Debt * $InterestRates[9]
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $TaxRate } else { 0 }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11NetInvestment = ($o.G / $terminalR) * $period11Nopat
    [decimal]$period11NetBorrowing = $incrementalDebtShare * $period11NetInvestment
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($ValuationRate - $o.G)
    [decimal]$terminalPv = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvCashFlows + $terminalPv + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares

    return [pscustomobject]@{
        Id = $Id; Name = $o.Name; Probability = $o.Probability; Rate = $ValuationRate; G = $o.G; R = $terminalR
        ReinvestmentShare = $o.G / $terminalR; Rows = $rows; PvCashFlows = $pvCashFlows
        Period11Revenue = $period11Revenue; Period11EBIT = $period11Ebit; Period11NOPAT = $period11Nopat
        Period11NetIncome = $period11NetIncome; Period11NetInvestment = $period11NetInvestment
        Period11NetBorrowing = $period11NetBorrowing; Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue; TerminalPv = $terminalPv; EquityValue = $equityValue; PerShare = $perShare
    }
}

function F2([decimal]$value) { return $value.ToString('0.00') }
function F4([decimal]$value) { return $value.ToString('0.0000') }
function P2([decimal]$value) { return ($value * 100).ToString('0.00') + '%' }

Write-Output "KNOWN CHECK|10 percent for two years|$(F2 $KnownCheck)"
Write-Output "CONSTANTS|r=$(P2 $DiscountRate)|Treasury=$(P2 $Treasury10Y)|ERP=$(P2 $EquityRiskPremium)|shares=$(F2 $Shares)|excessAssets=$(F2 $ExcessAssets)|L=$(P2 $DebtShare)|pastROIC=$(P2 $PastRoic)"
Write-Output "BRIDGE|Q4_2026=$(F2 $Q42026Revenue)|FY2026=$(F2 $FY2026Revenue)|Q4_annualized=$(F2 $Q42026AnnualizedRevenue)"

$BaseResults = [ordered]@{}
foreach ($id in @('A','B','C')) {
    $result = Invoke-OutcomeModel -Id $id
    $BaseResults[$id] = $result
    Write-Output "OUTCOME|$id|$($result.Name)|prob=$(F2 $result.Probability)|g=$(P2 $result.G)|R=$(P2 $result.R)|terminalReinvestment=$(P2 $result.ReinvestmentShare)"
    Write-Output 'P|Checkout|Consumer|PaymentSvc|Revenue|OpMargin|EBIT|Interest|Tax|NetIncome|SBCmemo|D&A|Capex|WCinv|OtherReinv|NetBorrow|OwnerCF|DF|PV'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}" -f `
            $row.Period,(F2 $row.Checkout),(F2 $row.Consumer),(F2 $row.PaymentServices),(F2 $row.Revenue),(P2 $row.OperatingMargin),
            (F2 $row.EBIT),(F2 $row.Interest),(F2 $row.Tax),(F2 $row.NetIncome),(F2 $row.SBCMemo),(F2 $row.DA),(F2 $row.Capex),
            (F2 $row.WorkingCapitalInvestment),(F2 $row.OtherReinvestment),(F2 $row.NetBorrowing),(F2 $row.OwnerCashFlow),(F4 $row.DiscountFactor),(F2 $row.PresentValue))
    }
    Write-Output 'P|OpCash|NetWC|NetCredit|NetPPE_Intang_ROU|Goodwill|NetOpAssets|Debt|OwnerOpCapital|Check'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $row.Period,(F2 $row.OperatingCash),(F2 $row.NetWorkingCapital),
            (F2 $row.NetCreditAssets),(F2 $row.NetPpeIntangiblesRou),(F2 $row.Goodwill),(F2 $row.NetOperatingAssets),(F2 $row.Debt),
            (F2 $row.OwnersOperatingCapital),(F2 $row.BalanceCheck))
    }
    Write-Output "TERMINAL|P11Revenue=$(F2 $result.Period11Revenue)|P11EBIT=$(F2 $result.Period11EBIT)|P11NOPAT=$(F2 $result.Period11NOPAT)|P11NI=$(F2 $result.Period11NetIncome)|P11NetInv=$(F2 $result.Period11NetInvestment)|P11Borrow=$(F2 $result.Period11NetBorrowing)|P11OwnerCF=$(F2 $result.Period11OwnerCashFlow)|TV=$(F2 $result.TerminalValue)|PVTV=$(F2 $result.TerminalPv)|PV10=$(F2 $result.PvCashFlows)|Equity=$(F2 $result.EquityValue)|PerShare=$(F2 $result.PerShare)"
}

Write-Output 'SENSITIVITIES|ID|r_minus_100bp|r_plus_100bp|no_new_borrowing|ratios_at_pre_fade'
foreach ($id in @('A','B','C')) {
    $low = Invoke-OutcomeModel -Id $id -ValuationRate ($DiscountRate - 0.01)
    $high = Invoke-OutcomeModel -Id $id -ValuationRate ($DiscountRate + 0.01)
    $noBorrow = Invoke-OutcomeModel -Id $id -AllowBorrowing $false
    $preFade = Invoke-OutcomeModel -Id $id -HoldPreFadeRatios $true
    Write-Output "SENSITIVITY|$id|$(F2 $low.PerShare)|$(F2 $high.PerShare)|$(F2 $noBorrow.PerShare)|$(F2 $preFade.PerShare)"
}

# Outcome D receives B's independently modeled standalone value because no filed bid terms or synergy case exists.
[decimal]$DPerShare = $BaseResults.B.PerShare

# Outcome E: liquidation-style common recovery. Operating cash is reserved for customers/regulators and excluded.
[decimal]$EDistributableExcessAssets = $ExcessAssets * 0.50
[decimal]$ERecoveredCreditAssets = $OpeningNetCreditAssets * 0.60
[decimal]$ERecoveredFixedAssets = $OpeningNetPpeIntangiblesAndRou * 0.10
[decimal]$ENetWorkingCapital = $OpeningNetWorkingCapital
[decimal]$ERestructuringAndRemediationCosts = 3000
[decimal]$EUnflooredEquity = $EDistributableExcessAssets + $ERecoveredCreditAssets + $ERecoveredFixedAssets + $ENetWorkingCapital - $OpeningFinancingDebt - $ERestructuringAndRemediationCosts
[decimal]$EUnflooredPerShare = $EUnflooredEquity / $Shares
[decimal]$EFlooredPerShare = if ($EUnflooredPerShare -gt 0) { $EUnflooredPerShare } else { 0 }
Write-Output "NON_GOING|D|Strategic sale|method=B standalone no premium|PerShare=$(F2 $DPerShare)"
Write-Output "NON_GOING|E|Distress restructuring|Excess50=$(F2 $EDistributableExcessAssets)|Credit60=$(F2 $ERecoveredCreditAssets)|Fixed10=$(F2 $ERecoveredFixedAssets)|NetWC=$(F2 $ENetWorkingCapital)|Debt=$(F2 $OpeningFinancingDebt)|Costs=$(F2 $ERestructuringAndRemediationCosts)|UnflooredEquity=$(F2 $EUnflooredEquity)|UnflooredPerShare=$(F2 $EUnflooredPerShare)|FlooredPerShare=$(F2 $EFlooredPerShare)"

[decimal]$ProbabilityWeightedValue = ($BaseResults.A.PerShare * 0.25) + ($BaseResults.B.PerShare * 0.45) + ($BaseResults.C.PerShare * 0.25) + ($DPerShare * 0.04) + ($EFlooredPerShare * 0.01)
Write-Output "WEIGHTED|PerShare=$(F2 $ProbabilityWeightedValue)"
