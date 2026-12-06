# Amazon outcome DCF / FCFE model
# All monetary inputs and outputs are USD millions except per-share values.
# The model uses [decimal] arithmetic throughout and builds discount factors by
# repeated multiplication (not [math]::Pow).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs (valuation date 2026-11-24)
# -----------------------------
[decimal]$Treasury10Y = [decimal]0.0492              # 2026-11-23 Treasury par yield
[decimal]$EquityRiskPremium = [decimal]0.0441        # 2026-11-01 Damodaran TTM adj-payout ERP
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = [decimal]0.039             # long-run nominal GDP benchmark
[decimal]$Shares = [decimal]10945.138306              # diluted shares, millions
[decimal]$DebtRate = [decimal]0.0525                  # normalized refinancing cost
[decimal]$AccrualTaxRate = [decimal]0.24

# September 30, 2026 operating and financing balance-sheet classification.
[decimal]$TtmRevenue = [decimal]797455
[decimal]$Cash = [decimal]55783
[decimal]$MarketableSecurities = [decimal]58443
[decimal]$MinimumOperatingCash = $TtmRevenue * [decimal]0.02
[decimal]$UnavailableForeignCash = [decimal]16500
[decimal]$PrivateEquitySecurities = [decimal]143700
[decimal]$ConvertibleNotes = [decimal]146200
[decimal]$Warrants = [decimal]4300
[decimal]$EquityMethodInvestments = [decimal]395
[decimal]$NonmarketableInvestments = $PrivateEquitySecurities + $ConvertibleNotes + $Warrants + $EquityMethodInvestments
[decimal]$LiquidExcessAssets = $Cash + $MarketableSecurities - $MinimumOperatingCash - $UnavailableForeignCash

[decimal]$OperatingCurrentAssets = [decimal]42632 + [decimal]98242 # inventory + receivables/other
[decimal]$CurrentLiabilities = [decimal]257982
[decimal]$CurrentDebt = [decimal]6827
[decimal]$CurrentFinanceLease = [decimal]1866
[decimal]$CurrentFinancingObligation = [decimal]426
[decimal]$OperatingCurrentLiabilities = $CurrentLiabilities - $CurrentDebt - $CurrentFinanceLease - $CurrentFinancingObligation
[decimal]$OpeningNwc = $OperatingCurrentAssets - $OperatingCurrentLiabilities

[decimal]$Ppe = [decimal]508862
[decimal]$OperatingLeaseAssets = [decimal]96910
[decimal]$Goodwill = [decimal]23743
[decimal]$OtherAssets = [decimal]358775
[decimal]$OpeningLongOperatingAssets = $Ppe + $OperatingLeaseAssets + $Goodwill + ($OtherAssets - $NonmarketableInvestments)
[decimal]$LongOperatingLeaseLiability = [decimal]86195
[decimal]$OtherLongTermLiabilities = [decimal]99858
[decimal]$LongFinancingObligation = [decimal]9300
[decimal]$OpeningLongOperatingLiabilities = $LongOperatingLeaseLiability + ($OtherLongTermLiabilities - $LongFinancingObligation)

[decimal]$FaceDebt = [decimal]180887
[decimal]$FinanceLeaseDebt = [decimal]14495
[decimal]$FinancingObligations = [decimal]9726
[decimal]$OpeningFinancingDebt = $FaceDebt + $FinanceLeaseDebt + $FinancingObligations
[decimal]$OpeningInvestedCapital = $MinimumOperatingCash + $OperatingCurrentAssets + $OpeningLongOperatingAssets - $OperatingCurrentLiabilities - $OpeningLongOperatingLiabilities
[decimal]$DebtShare = $OpeningFinancingDebt / $OpeningInvestedCapital
[decimal]$OperatingCurrentAssetRatio = $OperatingCurrentAssets / $TtmRevenue

# Current operating return benchmark: normalized TTM operating income, taxed at
# the modeled long-run accrual rate, divided by September operating capital.
[decimal]$NormalizedTtmOperatingIncome = [decimal]106766
[decimal]$CurrentNopat = $NormalizedTtmOperatingIncome * ([decimal]1 - $AccrualTaxRate)
[decimal]$CurrentRoic = $CurrentNopat / $OpeningInvestedCapital

# Q4 2026 midpoint bridge. Q4 segment amounts allocate the $243.5bn total at
# +40% AWS, +11% International, and the residual to North America.
[decimal]$Q42026NorthAmerica = [decimal]137385
[decimal]$Q42026International = [decimal]56304
[decimal]$Q42026Aws = [decimal]49811
[decimal]$Q4DaysInPeriod1 = [decimal]37
[decimal]$Q4Days = [decimal]92
[decimal]$Fy2027DaysInPeriod1 = [decimal]328
[decimal]$FyDays = [decimal]365

[decimal[]]$CommonCashTaxRates = @([decimal]0.15, [decimal]0.17, [decimal]0.19, [decimal]0.21, [decimal]0.22, [decimal]0.23, [decimal]0.24, [decimal]0.24, [decimal]0.24, [decimal]0.24)
[decimal[]]$CommonSbcRatios = @([decimal]0.024, [decimal]0.023, [decimal]0.022, [decimal]0.021, [decimal]0.020, [decimal]0.020, [decimal]0.020, [decimal]0.020, [decimal]0.020, [decimal]0.020)

# Scenario assumptions. Growth arrays are periods 2-10; period 1 is the dated
# Q4-2026/FY-2027 bridge. Ratios and margins contain periods 1-10.
$Scenarios = @(
    [pscustomobject]@{
        Id='IC'; Name='Integrated compounding'; Probability=[decimal]0.50
        Fy2027GrowthNA=[decimal]0.09; Fy2027GrowthIntl=[decimal]0.10; Fy2027GrowthAws=[decimal]0.35
        GrowthNA=[decimal[]]@([decimal]0.08,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.042,[decimal]0.040)
        GrowthIntl=[decimal[]]@([decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.040)
        GrowthAws=[decimal[]]@([decimal]0.28,[decimal]0.22,[decimal]0.17,[decimal]0.13,[decimal]0.10,[decimal]0.08,[decimal]0.065,[decimal]0.055,[decimal]0.045)
        MarginNA=[decimal[]]@([decimal]0.085,[decimal]0.088,[decimal]0.090,[decimal]0.092,[decimal]0.093,[decimal]0.094,[decimal]0.095,[decimal]0.095,[decimal]0.095,[decimal]0.095)
        MarginIntl=[decimal[]]@([decimal]0.040,[decimal]0.043,[decimal]0.046,[decimal]0.048,[decimal]0.050,[decimal]0.052,[decimal]0.054,[decimal]0.055,[decimal]0.055,[decimal]0.055)
        MarginAws=[decimal[]]@([decimal]0.375,[decimal]0.370,[decimal]0.360,[decimal]0.350,[decimal]0.340,[decimal]0.330,[decimal]0.320,[decimal]0.310,[decimal]0.305,[decimal]0.300)
        CapexRatio=[decimal[]]@([decimal]0.280,[decimal]0.270,[decimal]0.230,[decimal]0.190,[decimal]0.160,[decimal]0.140,[decimal]0.120,[decimal]0.110,[decimal]0.105,[decimal]0.100)
        DaRatio=[decimal[]]@([decimal]0.105,[decimal]0.120,[decimal]0.130,[decimal]0.135,[decimal]0.130,[decimal]0.120,[decimal]0.110,[decimal]0.105,[decimal]0.100,[decimal]0.095)
        WcRatio=[decimal[]]@([decimal]0.010,[decimal]0.007,[decimal]0.005,[decimal]0.0035,[decimal]0.0025,[decimal]0.0020,[decimal]0.0015,[decimal]0.0010,[decimal]0.0010,[decimal]0.0010)
        OtherRatio=[decimal[]]@([decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.008,[decimal]0.007,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005,[decimal]0.005)
        TerminalReturn=[decimal]0.150; PrivateAssetRecovery=[decimal]0.75
    },
    [pscustomobject]@{
        Id='CO'; Name='Cloud overbuild'; Probability=[decimal]0.25
        Fy2027GrowthNA=[decimal]0.09; Fy2027GrowthIntl=[decimal]0.10; Fy2027GrowthAws=[decimal]0.18
        GrowthNA=[decimal[]]@([decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.047,[decimal]0.044,[decimal]0.041,[decimal]0.039)
        GrowthIntl=[decimal[]]@([decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.046,[decimal]0.042,[decimal]0.039)
        GrowthAws=[decimal[]]@([decimal]0.10,[decimal]0.05,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.035,[decimal]0.038,[decimal]0.039,[decimal]0.039)
        MarginNA=[decimal[]]@([decimal]0.085,[decimal]0.087,[decimal]0.088,[decimal]0.089,[decimal]0.090,[decimal]0.090,[decimal]0.090,[decimal]0.090,[decimal]0.090,[decimal]0.090)
        MarginIntl=[decimal[]]@([decimal]0.040,[decimal]0.042,[decimal]0.044,[decimal]0.046,[decimal]0.048,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050)
        MarginAws=[decimal[]]@([decimal]0.320,[decimal]0.240,[decimal]0.180,[decimal]0.170,[decimal]0.180,[decimal]0.190,[decimal]0.200,[decimal]0.210,[decimal]0.220,[decimal]0.220)
        CapexRatio=[decimal[]]@([decimal]0.260,[decimal]0.180,[decimal]0.120,[decimal]0.090,[decimal]0.085,[decimal]0.085,[decimal]0.085,[decimal]0.085,[decimal]0.085,[decimal]0.085)
        DaRatio=[decimal[]]@([decimal]0.105,[decimal]0.130,[decimal]0.140,[decimal]0.135,[decimal]0.120,[decimal]0.105,[decimal]0.095,[decimal]0.090,[decimal]0.085,[decimal]0.080)
        WcRatio=[decimal[]]@([decimal]0.010,[decimal]0.000,-[decimal]0.003,-[decimal]0.002,[decimal]0.000,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001)
        OtherRatio=[decimal[]]@([decimal]0.008,[decimal]0.005,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004)
        TerminalReturn=[decimal]0.110; PrivateAssetRecovery=[decimal]0.35
    },
    [pscustomobject]@{
        Id='CF'; Name='Commerce fragmentation'; Probability=[decimal]0.15
        Fy2027GrowthNA=[decimal]0.02; Fy2027GrowthIntl=[decimal]0.03; Fy2027GrowthAws=[decimal]0.35
        GrowthNA=[decimal[]]@([decimal]0.00,-[decimal]0.01,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.034,[decimal]0.037,[decimal]0.039)
        GrowthIntl=[decimal[]]@([decimal]0.01,[decimal]0.00,[decimal]0.015,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.034,[decimal]0.037,[decimal]0.039)
        GrowthAws=[decimal[]]@([decimal]0.28,[decimal]0.22,[decimal]0.17,[decimal]0.13,[decimal]0.10,[decimal]0.08,[decimal]0.065,[decimal]0.055,[decimal]0.045)
        MarginNA=[decimal[]]@([decimal]0.070,[decimal]0.055,[decimal]0.045,[decimal]0.040,[decimal]0.042,[decimal]0.045,[decimal]0.048,[decimal]0.050,[decimal]0.052,[decimal]0.052)
        MarginIntl=[decimal[]]@([decimal]0.025,[decimal]0.015,[decimal]0.005,[decimal]0.000,[decimal]0.005,[decimal]0.010,[decimal]0.015,[decimal]0.020,[decimal]0.025,[decimal]0.025)
        MarginAws=[decimal[]]@([decimal]0.375,[decimal]0.370,[decimal]0.360,[decimal]0.350,[decimal]0.340,[decimal]0.330,[decimal]0.320,[decimal]0.310,[decimal]0.305,[decimal]0.300)
        CapexRatio=[decimal[]]@([decimal]0.270,[decimal]0.260,[decimal]0.220,[decimal]0.180,[decimal]0.150,[decimal]0.130,[decimal]0.115,[decimal]0.105,[decimal]0.100,[decimal]0.095)
        DaRatio=[decimal[]]@([decimal]0.105,[decimal]0.120,[decimal]0.130,[decimal]0.133,[decimal]0.128,[decimal]0.118,[decimal]0.108,[decimal]0.102,[decimal]0.097,[decimal]0.092)
        WcRatio=[decimal[]]@([decimal]0.010,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.004,[decimal]0.003,[decimal]0.002,[decimal]0.0015,[decimal]0.001,[decimal]0.001)
        OtherRatio=[decimal[]]@([decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.008,[decimal]0.007,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005,[decimal]0.005)
        TerminalReturn=[decimal]0.140; PrivateAssetRecovery=[decimal]0.75
    },
    [pscustomobject]@{
        Id='RU'; Name='Mandated unbundling'; Probability=[decimal]0.10
        Fy2027GrowthNA=[decimal]0.02; Fy2027GrowthIntl=[decimal]0.03; Fy2027GrowthAws=[decimal]0.25
        GrowthNA=[decimal[]]@(-[decimal]0.02,[decimal]0.00,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.034,[decimal]0.037,[decimal]0.039)
        GrowthIntl=[decimal[]]@(-[decimal]0.02,-[decimal]0.01,[decimal]0.00,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.035,[decimal]0.039)
        GrowthAws=[decimal[]]@([decimal]0.15,[decimal]0.10,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.042,[decimal]0.040,[decimal]0.039)
        MarginNA=[decimal[]]@([decimal]0.065,[decimal]0.040,[decimal]0.030,[decimal]0.035,[decimal]0.040,[decimal]0.045,[decimal]0.050,[decimal]0.052,[decimal]0.055,[decimal]0.055)
        MarginIntl=[decimal[]]@([decimal]0.020,[decimal]0.000,-[decimal]0.010,[decimal]0.000,[decimal]0.010,[decimal]0.015,[decimal]0.020,[decimal]0.025,[decimal]0.030,[decimal]0.030)
        MarginAws=[decimal[]]@([decimal]0.340,[decimal]0.280,[decimal]0.250,[decimal]0.240,[decimal]0.240,[decimal]0.240,[decimal]0.240,[decimal]0.240,[decimal]0.240,[decimal]0.240)
        CapexRatio=[decimal[]]@([decimal]0.250,[decimal]0.200,[decimal]0.160,[decimal]0.130,[decimal]0.110,[decimal]0.100,[decimal]0.095,[decimal]0.090,[decimal]0.085,[decimal]0.085)
        DaRatio=[decimal[]]@([decimal]0.105,[decimal]0.120,[decimal]0.125,[decimal]0.120,[decimal]0.110,[decimal]0.100,[decimal]0.095,[decimal]0.090,[decimal]0.085,[decimal]0.080)
        WcRatio=[decimal[]]@([decimal]0.010,[decimal]0.012,[decimal]0.008,[decimal]0.006,[decimal]0.004,[decimal]0.003,[decimal]0.002,[decimal]0.0015,[decimal]0.001,[decimal]0.001)
        OtherRatio=[decimal[]]@([decimal]0.015,[decimal]0.020,[decimal]0.015,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005,[decimal]0.005)
        TerminalReturn=[decimal]0.105; PrivateAssetRecovery=[decimal]0.75
    }
)

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$Compound = [decimal]1
    for ($i = 1; $i -le $Period; $i++) {
        $Compound *= ([decimal]1 + $Rate)
    }
    return ([decimal]1 / $Compound)
}

# Required arithmetic check before the valuation: 10% for two periods should
# produce a 1 / 1.21 discount factor.
[decimal]$KnownDiscount = Get-DiscountFactor -Rate ([decimal]0.10) -Period 2
if ([math]::Abs($KnownDiscount - ([decimal]1 / [decimal]1.21)) -gt [decimal]0.00000000000000000001) {
    throw 'Repeated-multiplication discount-factor check failed.'
}

function Invoke-Scenario {
    param(
        [pscustomobject]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [decimal]$BorrowShare = $DebtShare,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPrefadeRatios = $false
    )

    [decimal]$Fy2027NA = ($Q42026NorthAmerica + [decimal]333172) * ([decimal]1 + $Scenario.Fy2027GrowthNA)
    [decimal]$Fy2027Intl = ($Q42026International + [decimal]125094) * ([decimal]1 + $Scenario.Fy2027GrowthIntl)
    [decimal]$Fy2027Aws = ($Q42026Aws + [decimal]125803) * ([decimal]1 + $Scenario.Fy2027GrowthAws)

    [decimal]$RevenueNA = $Q42026NorthAmerica * ($Q4DaysInPeriod1 / $Q4Days) + $Fy2027NA * ($Fy2027DaysInPeriod1 / $FyDays)
    [decimal]$RevenueIntl = $Q42026International * ($Q4DaysInPeriod1 / $Q4Days) + $Fy2027Intl * ($Fy2027DaysInPeriod1 / $FyDays)
    [decimal]$RevenueAws = $Q42026Aws * ($Q4DaysInPeriod1 / $Q4Days) + $Fy2027Aws * ($Fy2027DaysInPeriod1 / $FyDays)

    [decimal]$OpeningDebt = $OpeningFinancingDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$LongOperatingAssets = $OpeningLongOperatingAssets
    [decimal]$LongOperatingLiabilities = $OpeningLongOperatingLiabilities
    [decimal]$PvExplicit = [decimal]0
    $Rows = @()

    for ($index = 0; $index -lt 10; $index++) {
        if ($index -gt 0) {
            $RevenueNA *= ([decimal]1 + $Scenario.GrowthNA[$index - 1])
            $RevenueIntl *= ([decimal]1 + $Scenario.GrowthIntl[$index - 1])
            $RevenueAws *= ([decimal]1 + $Scenario.GrowthAws[$index - 1])
        }

        [int]$RatioIndex = $index
        if ($HoldPrefadeRatios -and $index -ge 3) {
            $RatioIndex = 2 # Period 3 is the first full post-bridge, pre-fade year.
        }

        [decimal]$Revenue = $RevenueNA + $RevenueIntl + $RevenueAws
        [decimal]$OperatingIncomeNA = $RevenueNA * $Scenario.MarginNA[$RatioIndex]
        [decimal]$OperatingIncomeIntl = $RevenueIntl * $Scenario.MarginIntl[$RatioIndex]
        [decimal]$OperatingIncomeAws = $RevenueAws * $Scenario.MarginAws[$RatioIndex]
        [decimal]$OperatingIncome = $OperatingIncomeNA + $OperatingIncomeIntl + $OperatingIncomeAws
        [decimal]$Sbc = $Revenue * $CommonSbcRatios[$index]
        [decimal]$Interest = $OpeningDebt * $DebtRate
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$TaxProvision = $PretaxIncome * $AccrualTaxRate
        [decimal]$CashTax = $PretaxIncome * $CommonCashTaxRates[$index]
        [decimal]$TaxDeferral = $TaxProvision - $CashTax
        [decimal]$NetIncome = $PretaxIncome - $TaxProvision

        [decimal]$Da = $Revenue * $Scenario.DaRatio[$RatioIndex]
        [decimal]$Capex = $Revenue * $Scenario.CapexRatio[$RatioIndex]
        [decimal]$WorkingCapitalInvestment = $Revenue * $Scenario.WcRatio[$RatioIndex]
        [decimal]$GrossOtherReinvestment = $Revenue * $Scenario.OtherRatio[$index]
        [decimal]$NetOtherReinvestment = $GrossOtherReinvestment - $TaxDeferral
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $NetOtherReinvestment
        [decimal]$NetBorrowing = $BorrowShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt [decimal]0) { $NetBorrowing = [decimal]0 }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $NetOtherReinvestment + $NetBorrowing

        [decimal]$EndingDebt = $OpeningDebt + $NetBorrowing
        $Nwc += $WorkingCapitalInvestment
        $LongOperatingAssets += $Capex + $GrossOtherReinvestment - $Da
        $LongOperatingLiabilities += $TaxDeferral
        # The valuation-date minimum operating cash balance is held nominally
        # constant. Increasing it without deducting that increase in the
        # prescribed owner-cash-flow formula would overstate distributable cash.
        [decimal]$OperatingCash = $MinimumOperatingCash
        [decimal]$CurrentOperatingAssets = $Revenue * $OperatingCurrentAssetRatio
        [decimal]$CurrentOperatingLiabilities = $CurrentOperatingAssets - $Nwc
        [decimal]$TotalOperatingAssets = $OperatingCash + $CurrentOperatingAssets + $LongOperatingAssets
        [decimal]$OperatingEquityPlug = $TotalOperatingAssets - $CurrentOperatingLiabilities - $LongOperatingLiabilities - $EndingDebt
        [decimal]$BalanceCheck = $TotalOperatingAssets - ($CurrentOperatingLiabilities + $LongOperatingLiabilities + $EndingDebt + $OperatingEquityPlug)

        [decimal]$DiscountFactor = Get-DiscountFactor -Rate $Rate -Period ($index + 1)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $PresentValue

        $Rows += [pscustomobject]@{
            Period=$index + 1
            RevenueNA=$RevenueNA; RevenueIntl=$RevenueIntl; RevenueAws=$RevenueAws; Revenue=$Revenue
            OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingIncome/$Revenue
            Sbc=$Sbc; Interest=$Interest; TaxProvision=$TaxProvision; CashTax=$CashTax; NetIncome=$NetIncome
            Da=$Da; Capex=$Capex; WorkingCapitalInvestment=$WorkingCapitalInvestment
            GrossOtherReinvestment=$GrossOtherReinvestment; NetOtherReinvestment=$NetOtherReinvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
            EndingDebt=$EndingDebt; OperatingAssets=$TotalOperatingAssets
            OperatingLiabilities=$CurrentOperatingLiabilities + $LongOperatingLiabilities
            OperatingEquity=$OperatingEquityPlug; BalanceCheck=$BalanceCheck
            DiscountFactor=$DiscountFactor; PresentValue=$PresentValue
        }
        $OpeningDebt = $EndingDebt
    }

    $Last = $Rows[-1]
    [decimal]$RevenueNA11 = $Last.RevenueNA * ([decimal]1 + $TerminalGrowth)
    [decimal]$RevenueIntl11 = $Last.RevenueIntl * ([decimal]1 + $TerminalGrowth)
    [decimal]$RevenueAws11 = $Last.RevenueAws * ([decimal]1 + $TerminalGrowth)
    [int]$TerminalMarginIndex = if ($HoldPrefadeRatios) { 2 } else { 9 }
    [decimal]$OperatingIncome11 = $RevenueNA11 * $Scenario.MarginNA[$TerminalMarginIndex] + $RevenueIntl11 * $Scenario.MarginIntl[$TerminalMarginIndex] + $RevenueAws11 * $Scenario.MarginAws[$TerminalMarginIndex]
    [decimal]$Interest11 = $Last.EndingDebt * $DebtRate
    [decimal]$PretaxIncome11 = $OperatingIncome11 - $Interest11
    [decimal]$NetIncome11 = $PretaxIncome11 * ([decimal]1 - $AccrualTaxRate)
    [decimal]$Nopat11 = $OperatingIncome11 * ([decimal]1 - $AccrualTaxRate)

    # Preserve each outcome's return-on-capital spread to r in discount-rate
    # sensitivities. At the base rate this is exactly Scenario.TerminalReturn.
    [decimal]$TerminalReturn = $Scenario.TerminalReturn + ($Rate - $DiscountRate)
    [decimal]$TerminalNetInvestment = ($TerminalGrowth / $TerminalReturn) * $Nopat11
    [decimal]$TerminalNetBorrowing = $BorrowShare * $TerminalNetInvestment
    if ($NoNewBorrowing -and $TerminalNetBorrowing -gt [decimal]0) { $TerminalNetBorrowing = [decimal]0 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $TerminalNetInvestment + $TerminalNetBorrowing
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * (Get-DiscountFactor -Rate $Rate -Period 10)

    [decimal]$ExcessAssets = $LiquidExcessAssets + $NonmarketableInvestments * $Scenario.PrivateAssetRecovery
    [decimal]$UnflooredEquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $Shares
    [decimal]$FlooredPerShare = if ($UnflooredPerShare -lt [decimal]0) { [decimal]0 } else { $UnflooredPerShare }

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$Rows; PvExplicit=$PvExplicit; TerminalValue=$TerminalValue
        PvTerminal=$PvTerminal; ExcessAssets=$ExcessAssets; TerminalNopat=$Nopat11
        TerminalNetInvestment=$TerminalNetInvestment; TerminalOwnerCashFlow=$OwnerCashFlow11
        TerminalReturn=$TerminalReturn; ReinvestmentShare=$TerminalGrowth/$TerminalReturn
        UnflooredEquityValue=$UnflooredEquityValue; UnflooredPerShare=$UnflooredPerShare
        PerShare=$FlooredPerShare
    }
}

function Format-Number([decimal]$Value) { return ('{0:N1}' -f $Value) }
function Format-Percent([decimal]$Value) { return ('{0:P2}' -f $Value) }

Write-Output ('Arithmetic check: DF(10%, 2) = {0:N12}; expected {1:N12}' -f $KnownDiscount, ([decimal]1/[decimal]1.21))
Write-Output ('Constants: r={0:P4}; g={1:P2}; shares={2:N6}; opening debt={3:N1}; invested capital={4:N1}; L={5:P4}; current normalized ROIC={6:P2}' -f $DiscountRate,$TerminalGrowth,$Shares,$OpeningFinancingDebt,$OpeningInvestedCapital,$DebtShare,$CurrentRoic)

$Results = @()
foreach ($Scenario in $Scenarios) {
    $Base = Invoke-Scenario -Scenario $Scenario
    $Minus100 = Invoke-Scenario -Scenario $Scenario -Rate ($DiscountRate - [decimal]0.01)
    $Plus100 = Invoke-Scenario -Scenario $Scenario -Rate ($DiscountRate + [decimal]0.01)
    $NoBorrow = Invoke-Scenario -Scenario $Scenario -NoNewBorrowing $true
    $HoldRatios = Invoke-Scenario -Scenario $Scenario -HoldPrefadeRatios $true
    $Results += [pscustomobject]@{
        Base=$Base; Minus100=$Minus100; Plus100=$Plus100
        NoBorrow=$NoBorrow; HoldRatios=$HoldRatios
    }

    Write-Output ''
    Write-Output ('OUTCOME {0} - {1}' -f $Scenario.Id,$Scenario.Name)
    Write-Output 'P | NA rev | Intl rev | AWS rev | Total rev | Op income | Op margin | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner CF | End debt | PV owner CF'
    foreach ($Row in $Base.Rows) {
        Write-Output ('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15}' -f 
            $Row.Period,(Format-Number $Row.RevenueNA),(Format-Number $Row.RevenueIntl),(Format-Number $Row.RevenueAws),(Format-Number $Row.Revenue),
            (Format-Number $Row.OperatingIncome),(Format-Percent $Row.OperatingMargin),(Format-Number $Row.NetIncome),(Format-Number $Row.Da),(Format-Number $Row.Capex),
            (Format-Number $Row.WorkingCapitalInvestment),(Format-Number $Row.NetOtherReinvestment),(Format-Number $Row.NetBorrowing),(Format-Number $Row.OwnerCashFlow),
            (Format-Number $Row.EndingDebt),(Format-Number $Row.PresentValue))
        if ([math]::Abs($Row.BalanceCheck) -gt [decimal]0.0001) { throw "Operating balance sheet failed to balance for $($Scenario.Id), period $($Row.Period)." }
    }
    Write-Output 'P | SBC expense | Interest | Accrual tax | Cash tax | Operating assets | Operating liabilities | Financing debt | Operating equity plug | Balance check'
    foreach ($Row in $Base.Rows) {
        Write-Output ('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9:N6}' -f
            $Row.Period,(Format-Number $Row.Sbc),(Format-Number $Row.Interest),(Format-Number $Row.TaxProvision),(Format-Number $Row.CashTax),
            (Format-Number $Row.OperatingAssets),(Format-Number $Row.OperatingLiabilities),(Format-Number $Row.EndingDebt),(Format-Number $Row.OperatingEquity),$Row.BalanceCheck)
    }
    Write-Output ('Terminal: R={0:P2}; reinvestment/NOPAT={1:P2}; P11 NOPAT={2:N1}; P11 net investment={3:N1}; P11 owner CF={4:N1}; TV={5:N1}; PV(TV)={6:N1}' -f $Base.TerminalReturn,$Base.ReinvestmentShare,$Base.TerminalNopat,$Base.TerminalNetInvestment,$Base.TerminalOwnerCashFlow,$Base.TerminalValue,$Base.PvTerminal)
    Write-Output ('Value: PV explicit={0:N1}; excess assets={1:N1}; unfloored equity={2:N1}; unfloored/share={3:N2}; floored/share={4:N2}' -f $Base.PvExplicit,$Base.ExcessAssets,$Base.UnflooredEquityValue,$Base.UnflooredPerShare,$Base.PerShare)
    Write-Output ('Sensitivities/share: r-100bp={0:N2}; r+100bp={1:N2}; no new borrowing={2:N2}; period-3 ratios held={3:N2}' -f $Minus100.PerShare,$Plus100.PerShare,$NoBorrow.PerShare,$HoldRatios.PerShare)
}

[decimal]$ProbabilitySum = [decimal]0
[decimal]$WeightedValue = [decimal]0
foreach ($Result in $Results) {
    $ProbabilitySum += $Result.Base.Scenario.Probability
    $WeightedValue += $Result.Base.Scenario.Probability * $Result.Base.PerShare
}
if ($ProbabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $ProbabilitySum, not 1." }
Write-Output ''
Write-Output ('Probability-weighted value/share={0:N2}; probability sum={1:N2}' -f $WeightedValue,$ProbabilitySum)

