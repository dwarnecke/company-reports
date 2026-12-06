$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# ADNT stage-3 model. All monetary values are USD millions except per-share values.
# All rates are decimals, and every calculation uses [decimal]. Inputs are grouped here.

# Valuation and market inputs.
$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = 0.0491       # U.S. Treasury, nominal 10-year par yield, 2026-11-24.
[decimal]$EquityRiskPremium = 0.0441 # Damodaran, TTM adjusted-payout implied ERP, 2026-11-01.
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0200
[decimal]$DilutedShares = 76.300629

# Latest balance sheet, adjusted for the November 2026 note redemption.
[decimal]$ProFormaCash = 860
[decimal]$MinimumOperatingCash = 800
[decimal]$ExcessCash = $ProFormaCash - $MinimumOperatingCash
[decimal]$BorrowingDebtCarrying = 2327 # 2,352 carrying debt less November $25 redemption.
[decimal]$GrossInterestDebt = 2358     # Principal including other borrowings/leases after redemption.
[decimal]$PensionFinancingLiability = 98
[decimal]$RedeemableNci = 88
[decimal]$NciEquity = 293
[decimal]$CommonInvestedEquity = 1573  # 1,634 less $1 premium and $60 excess cash.
[decimal]$OperatingCurrentLiabilities = 3714 # AP + accrued compensation + other current liabilities.
[decimal]$OperatingNoncurrentLiabilities = 639
[decimal]$OpeningNetPpe = 1401
[decimal]$OpeningGoodwill = 1808
[decimal]$OpeningIntangibles = 290
[decimal]$OpeningAffiliateInvestment = 267
[decimal]$OtherNoncurrentOperatingAssets = 1006 # Other noncurrent assets plus assets held for sale.
[decimal]$OpeningOperatingNwc = 246 # $800 op cash + AR + inventory + other CA - current op liabilities.
[decimal]$OpeningOperatingAssets = 8732
[decimal]$OpeningOperatingLiabilities = 4353
[decimal]$OpeningInvestedCapital = $OpeningOperatingAssets - $OpeningOperatingLiabilities
[decimal]$DebtForL = $BorrowingDebtCarrying + $PensionFinancingLiability
[decimal]$DebtShare = $DebtForL / $OpeningInvestedCapital
[decimal]$NciCapital = $RedeemableNci + $NciEquity

# Operating baseline and first-year bridge.
[decimal]$Revenue2026 = 15168
[decimal]$AmericasRevenue2026 = 7369
[decimal]$EmeaRevenue2026 = 4742
[decimal]$AsiaRevenue2026 = 3148
[decimal]$Eliminations2026 = -91
[decimal]$Fy27RevenueGuideMidpoint = 14900
[decimal]$Fy27Americas = $AmericasRevenue2026 * 0.97
[decimal]$Fy27Emea = $EmeaRevenue2026 * 0.96
[decimal]$Fy27Asia = $AsiaRevenue2026 * 1.04
[decimal]$Fy27Eliminations = $Fy27RevenueGuideMidpoint - $Fy27Americas - $Fy27Emea - $Fy27Asia
[decimal]$Fy27Weight = [decimal]310 / [decimal]365
[decimal]$Fy28Weight = [decimal]55 / [decimal]365

# Financing and recurring below-EBIT inputs.
[decimal]$CashInterestGuideMidpoint = 182.5
[decimal]$InterestRateOnGrossDebt = $CashInterestGuideMidpoint / $GrossInterestDebt
[decimal]$FinancingFeeRatio = 0.0010
[decimal]$SbcExpenseRatio = 0.0022 # Included in operating margins; never added back.

# FY2026 segment D&A/capex facts and normalized ROIC inputs.
[decimal]$NormalizedEbitExEquity2026 = 437 # Research normalized EBIT 517 less equity income 80.
[decimal]$NormalizedEquityIncome2026 = 80
[decimal]$NormalizedOperatingTaxRate = 0.28
[decimal]$PriorYearInvestedCapital = 4509
[decimal]$AverageInvestedCapital = ($OpeningInvestedCapital + $PriorYearInvestedCapital) / 2
[decimal]$NormalizedNopat2026 = ($NormalizedEbitExEquity2026 * (1 - $NormalizedOperatingTaxRate)) + $NormalizedEquityIncome2026
[decimal]$NormalizedRoic2026 = $NormalizedNopat2026 / $AverageInvestedCapital

# Restructuring/liquidation recovery inputs for outcome C.
[decimal]$RecoveryCash = 860
[decimal]$RecoveryReceivables = 1975 * 0.85
[decimal]$RecoveryInventory = 690 * 0.50
[decimal]$RecoveryOtherCurrentAssets = 495 * 0.25
[decimal]$RecoveryPpe = 1401 * 0.40
[decimal]$RecoveryAffiliates = 267 * 0.50
[decimal]$RecoveryHeldForSale = 20 * 0.50
[decimal]$RecoveryOtherNoncurrentAssets = 986 * 0.20
[decimal]$RecoveryGoodwillAndIntangibles = 0
[decimal]$RecoveryOperatingClaims = 3714 + 639
[decimal]$RecoveryDebtAndPension = $GrossInterestDebt + $PensionFinancingLiability
[decimal]$RecoveryNciClaims = $NciCapital
[int]$RecoveryPeriod = 5

# Small known calculation check required by the common policy.
[decimal]$Known = ([decimal]3 / [decimal]4) * [decimal]100
if ($Known -ne [decimal]75) { throw "Decimal arithmetic check failed: $Known" }

if ($OpeningOperatingAssets -ne ($OpeningOperatingLiabilities + $DebtForL + $NciCapital + $CommonInvestedEquity)) {
    throw 'Opening operating balance sheet does not balance.'
}

# Base forecast arrays. Index zero is period 1, ending 2027-11-24.
$OutcomeA = [ordered]@{
    Id = 'A'; Name = 'Program renewal'; Probability = [decimal]0.60; PreFadePeriod = 3
    GrowthAmericas = @([decimal]0,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)
    GrowthEmea = @([decimal]0,-0.010,0,0.005,0.010,0.0125,0.015,0.0175,0.020,0.020)
    GrowthAsia = @([decimal]0,0.040,0.040,0.035,0.030,0.0275,0.025,0.0225,0.020,0.020)
    MarginAmericas = @([decimal]0.0574520547945205,0.060,0.062,0.061,0.060,0.059,0.058,0.0565,0.055,0.054)
    MarginEmea = @([decimal]0.0266027397260274,0.030,0.034,0.037,0.039,0.040,0.039,0.038,0.037,0.036)
    MarginAsia = @([decimal]0.123424657534247,0.123,0.120,0.117,0.114,0.111,0.109,0.107,0.1045,0.102)
    CorporateRatio = @([decimal]0.00604,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006)
    EquityIncomeRatio = @([decimal]0.00486,0.00480,0.00470,0.00465,0.00460,0.00455,0.00450,0.00450,0.00450,0.00450)
    DaAmericas = @([decimal]0.0170,0.0172,0.0173,0.0172,0.0171,0.0170,0.0169,0.0169,0.0168,0.0168)
    DaEmea = @([decimal]0.0235,0.0240,0.0240,0.0238,0.0235,0.0230,0.0225,0.0220,0.0215,0.0210)
    DaAsia = @([decimal]0.0300,0.0300,0.0295,0.0290,0.0285,0.0280,0.0275,0.0265,0.0255,0.0250)
    CapexAmericas = @([decimal]0.0200,0.0210,0.0215,0.0210,0.0205,0.0200,0.0198,0.0195,0.0192,0.0190)
    CapexEmea = @([decimal]0.0240,0.0250,0.0255,0.0250,0.0240,0.0230,0.0225,0.0220,0.0215,0.0210)
    CapexAsia = @([decimal]0.0185,0.0195,0.0200,0.0195,0.0190,0.0188,0.0186,0.0184,0.0182,0.0180)
    NwcRatio = @([decimal]0.0205,0.0180,0.0160,0.0155,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150)
    CurrentOpLiabilityRatio = @([decimal]0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245)
    TaxRate = @([decimal]0.280,0.275,0.270,0.265,0.260,0.255,0.250,0.250,0.250,0.250)
    TaxFloorRevenueRatio = @([decimal]0.00737,0.0068,0.0062,0.0058,0.0055,0.0052,0.0050,0.0050,0.0050,0.0050)
    InterestSpread = @([decimal]0,0,0,0,0,0,0,0,0,0)
    NciIncomeRatio = @([decimal]0.0053,0.0052,0.0051,0.0050,0.0049,0.0048,0.0047,0.0046,0.0045,0.0045)
    AffiliateRetentionRatio = @([decimal]0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
    RestructuringCash = @([decimal]83,55,25,15,15,15,15,15,15,15)
    Amortization = @([decimal]45,40,35,30,25,20,15,10,7,5)
}

$OutcomeB = [ordered]@{
    Id = 'B'; Name = 'Buyer squeeze'; Probability = [decimal]0.35; PreFadePeriod = 4
    GrowthAmericas = @([decimal]0,-0.030,-0.020,-0.010,0,0.005,0.010,0.015,0.020,0.020)
    GrowthEmea = @([decimal]0,-0.060,-0.050,-0.040,-0.030,-0.020,-0.010,0,0.010,0.020)
    GrowthAsia = @([decimal]0,0,-0.010,-0.010,0,0.005,0.010,0.015,0.020,0.020)
    MarginAmericas = @([decimal]0.0563972602739726,0.053,0.048,0.042,0.040,0.040,0.041,0.0425,0.044,0.045)
    MarginEmea = @([decimal]0.0243424657534247,0.015,0.005,0,0,0.0025,0.005,0.008,0.012,0.015)
    MarginAsia = @([decimal]0.120643835616438,0.105,0.090,0.075,0.065,0.065,0.067,0.070,0.0725,0.075)
    CorporateRatio = @([decimal]0.00610,0.0062,0.0063,0.0065,0.0067,0.0068,0.0068,0.0067,0.0066,0.0065)
    EquityIncomeRatio = @([decimal]0.00470,0.00430,0.00380,0.00330,0.00300,0.00300,0.00300,0.00300,0.00300,0.00300)
    DaAmericas = @([decimal]0.0172,0.0180,0.0185,0.0190,0.0188,0.0185,0.0182,0.0180,0.0178,0.0175)
    DaEmea = @([decimal]0.0240,0.0260,0.0280,0.0300,0.0290,0.0270,0.0250,0.0230,0.0210,0.0200)
    DaAsia = @([decimal]0.0300,0.0320,0.0340,0.0360,0.0350,0.0320,0.0300,0.0280,0.0260,0.0240)
    CapexAmericas = @([decimal]0.0200,0.0170,0.0150,0.0140,0.0145,0.0150,0.0155,0.0160,0.0165,0.0170)
    CapexEmea = @([decimal]0.0240,0.0180,0.0140,0.0120,0.0125,0.0130,0.0140,0.0150,0.0165,0.0180)
    CapexAsia = @([decimal]0.0185,0.0160,0.0140,0.0130,0.0140,0.0150,0.0160,0.0180,0.0200,0.0220)
    NwcRatio = @([decimal]0.0220,0.0270,0.0320,0.0350,0.0330,0.0310,0.0290,0.0270,0.0260,0.0250)
    CurrentOpLiabilityRatio = @([decimal]0.245,0.243,0.240,0.237,0.235,0.233,0.232,0.231,0.230,0.230)
    TaxRate = @([decimal]0.300,0.300,0.300,0.300,0.295,0.290,0.285,0.280,0.275,0.270)
    TaxFloorRevenueRatio = @([decimal]0.00742,0.0072,0.0070,0.0068,0.0066,0.0064,0.0062,0.0060,0.0060,0.0060)
    InterestSpread = @([decimal]0,0,0,0.0075,0.0125,0.0125,0.0125,0.0125,0.0125,0.0125)
    NciIncomeRatio = @([decimal]0.0052,0.0048,0.0043,0.0038,0.0034,0.0032,0.0030,0.0030,0.0030,0.0030)
    AffiliateRetentionRatio = @([decimal]0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35)
    RestructuringCash = @([decimal]83,80,70,60,50,45,40,35,30,30)
    Amortization = @([decimal]45,40,35,30,25,20,15,10,7,5)
}

function Get-InputValue {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][string]$Key,
        [Parameter(Mandatory)][int]$Index,
        [Parameter(Mandatory)][bool]$HoldRatios
    )
    $UseIndex = $Index
    if ($HoldRatios -and $Key -in @('MarginAmericas','MarginEmea','MarginAsia','CorporateRatio','EquityIncomeRatio','DaAmericas','DaEmea','DaAsia','CapexAmericas','CapexEmea','CapexAsia','NwcRatio')) {
        $PreFadeIndex = [int]$Outcome.PreFadePeriod - 1
        if ($Index -gt $PreFadeIndex) { $UseIndex = $PreFadeIndex }
    }
    return [decimal]$Outcome[$Key][$UseIndex]
}

function Get-DiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$Factor = 1
    for ($i = 1; $i -le $Period; $i++) {
        $Factor = $Factor / (1 + $Rate)
    }
    return $Factor
}

function Invoke-GoingConcernModel {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][ValidateSet('Base','NoNewBorrowing')][string]$BorrowMode,
        [Parameter(Mandatory)][bool]$HoldRatios
    )

    [decimal]$Fy28Americas = 0
    [decimal]$Fy28Emea = 0
    [decimal]$Fy28Asia = 0
    if ($Outcome.Id -eq 'A') {
        $Fy28Americas = $Fy27Americas * 1.01
        $Fy28Emea = $Fy27Emea
        $Fy28Asia = $Fy27Asia * 1.04
    } else {
        $Fy28Americas = $Fy27Americas * 0.97
        $Fy28Emea = $Fy27Emea * 0.95
        $Fy28Asia = $Fy27Asia
    }
    [decimal]$Fy28Gross = $Fy28Americas + $Fy28Emea + $Fy28Asia
    [decimal]$Fy28Eliminations = -0.005 * $Fy28Gross

    [decimal]$Americas = ($Fy27Americas * $Fy27Weight) + ($Fy28Americas * $Fy28Weight)
    [decimal]$Emea = ($Fy27Emea * $Fy27Weight) + ($Fy28Emea * $Fy28Weight)
    [decimal]$Asia = ($Fy27Asia * $Fy27Weight) + ($Fy28Asia * $Fy28Weight)
    [decimal]$Eliminations = ($Fy27Eliminations * $Fy27Weight) + ($Fy28Eliminations * $Fy28Weight)

    [decimal]$PreviousNwc = $OpeningOperatingNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$Intangibles = $OpeningIntangibles
    [decimal]$AffiliateInvestment = $OpeningAffiliateInvestment
    [decimal]$CarryingBorrowings = $BorrowingDebtCarrying
    [decimal]$GrossBorrowings = $GrossInterestDebt
    [decimal]$PresentValueForecast = 0
    [decimal]$DiscountFactor = 1
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$Period = $i + 1
        if ($i -gt 0) {
            $Americas = $Americas * (1 + [decimal]$Outcome.GrowthAmericas[$i])
            $Emea = $Emea * (1 + [decimal]$Outcome.GrowthEmea[$i])
            $Asia = $Asia * (1 + [decimal]$Outcome.GrowthAsia[$i])
            [decimal]$GrossSegmentRevenue = $Americas + $Emea + $Asia
            $Eliminations = -0.005 * $GrossSegmentRevenue
        }
        [decimal]$Revenue = $Americas + $Emea + $Asia + $Eliminations

        [decimal]$MarginAmericas = Get-InputValue $Outcome 'MarginAmericas' $i $HoldRatios
        [decimal]$MarginEmea = Get-InputValue $Outcome 'MarginEmea' $i $HoldRatios
        [decimal]$MarginAsia = Get-InputValue $Outcome 'MarginAsia' $i $HoldRatios
        [decimal]$CorporateRatio = Get-InputValue $Outcome 'CorporateRatio' $i $HoldRatios
        [decimal]$EquityIncomeRatio = Get-InputValue $Outcome 'EquityIncomeRatio' $i $HoldRatios
        [decimal]$DaAmericasRatio = Get-InputValue $Outcome 'DaAmericas' $i $HoldRatios
        [decimal]$DaEmeaRatio = Get-InputValue $Outcome 'DaEmea' $i $HoldRatios
        [decimal]$DaAsiaRatio = Get-InputValue $Outcome 'DaAsia' $i $HoldRatios
        [decimal]$CapexAmericasRatio = Get-InputValue $Outcome 'CapexAmericas' $i $HoldRatios
        [decimal]$CapexEmeaRatio = Get-InputValue $Outcome 'CapexEmea' $i $HoldRatios
        [decimal]$CapexAsiaRatio = Get-InputValue $Outcome 'CapexAsia' $i $HoldRatios
        [decimal]$NwcRatio = Get-InputValue $Outcome 'NwcRatio' $i $HoldRatios

        [decimal]$EbitdaExEquity = ($Americas * $MarginAmericas) + ($Emea * $MarginEmea) + ($Asia * $MarginAsia) - ($Revenue * $CorporateRatio)
        [decimal]$EquityIncome = $Revenue * $EquityIncomeRatio
        [decimal]$Da = ($Americas * $DaAmericasRatio) + ($Emea * $DaEmeaRatio) + ($Asia * $DaAsiaRatio)
        [decimal]$Amortization = [decimal]$Outcome.Amortization[$i]
        if ($Amortization -gt $Intangibles) { $Amortization = $Intangibles }
        [decimal]$Depreciation = $Da - $Amortization
        if ($Depreciation -lt 0) { throw "Depreciation below zero in $($Outcome.Id) period $Period" }
        [decimal]$EbitExEquity = $EbitdaExEquity - $Da
        [decimal]$OperatingProfitIncludingEquity = $EbitExEquity + $EquityIncome
        [decimal]$Interest = $GrossBorrowings * ($InterestRateOnGrossDebt + [decimal]$Outcome.InterestSpread[$i])
        [decimal]$FinancingFees = $Revenue * $FinancingFeeRatio
        [decimal]$TaxableIncome = $EbitExEquity - $Interest - $FinancingFees
        [decimal]$TaxAtRate = 0
        if ($TaxableIncome -gt 0) { $TaxAtRate = $TaxableIncome * [decimal]$Outcome.TaxRate[$i] }
        [decimal]$TaxFloor = $Revenue * [decimal]$Outcome.TaxFloorRevenueRatio[$i]
        [decimal]$CashNormalizedTax = $TaxAtRate
        if ($CashNormalizedTax -lt $TaxFloor) { $CashNormalizedTax = $TaxFloor }
        [decimal]$NciIncome = $Revenue * [decimal]$Outcome.NciIncomeRatio[$i]
        [decimal]$NetIncomeCommon = $TaxableIncome + $EquityIncome - $CashNormalizedTax - $NciIncome
        [decimal]$SbcExpense = $Revenue * $SbcExpenseRatio

        [decimal]$Capex = ($Americas * $CapexAmericasRatio) + ($Emea * $CapexEmeaRatio) + ($Asia * $CapexAsiaRatio)
        [decimal]$Nwc = $Revenue * $NwcRatio
        [decimal]$WorkingCapitalInvestment = $Nwc - $PreviousNwc
        [decimal]$AffiliateRetained = $EquityIncome * [decimal]$Outcome.AffiliateRetentionRatio[$i]
        [decimal]$RestructuringCash = [decimal]$Outcome.RestructuringCash[$i]
        [decimal]$OtherReinvestment = $AffiliateRetained + $RestructuringCash
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($BorrowMode -eq 'NoNewBorrowing' -and $NetBorrowing -gt 0) { $NetBorrowing = 0 }
        [decimal]$OwnerCashFlow = $NetIncomeCommon + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        # End-of-period operating balance sheet.
        $NetPpe = $NetPpe + $Capex - $Depreciation
        $Intangibles = $Intangibles - $Amortization
        $AffiliateInvestment = $AffiliateInvestment + $AffiliateRetained
        [decimal]$CurrentOperatingLiabilities = $Revenue * [decimal]$Outcome.CurrentOpLiabilityRatio[$i]
        [decimal]$OperatingCash = $Revenue * ($MinimumOperatingCash / $Revenue2026)
        [decimal]$OtherCurrentOperatingAssets = $Nwc + $CurrentOperatingLiabilities - $OperatingCash
        [decimal]$CurrentOperatingAssets = $OperatingCash + $OtherCurrentOperatingAssets
        [decimal]$OperatingAssets = $CurrentOperatingAssets + $NetPpe + $OpeningGoodwill + $Intangibles + $AffiliateInvestment + $OtherNoncurrentOperatingAssets
        [decimal]$OperatingLiabilities = $CurrentOperatingLiabilities + $OperatingNoncurrentLiabilities
        [decimal]$NetOperatingCapital = $OperatingAssets - $OperatingLiabilities

        $CarryingBorrowings = $CarryingBorrowings + $NetBorrowing
        $GrossBorrowings = $GrossBorrowings + $NetBorrowing
        [decimal]$TotalDebt = $CarryingBorrowings + $PensionFinancingLiability
        [decimal]$CommonEquity = $NetOperatingCapital - $TotalDebt - $NciCapital
        [decimal]$LiabilitiesAndCapital = $OperatingLiabilities + $TotalDebt + $NciCapital + $CommonEquity
        [decimal]$BalanceCheck = $OperatingAssets - $LiabilitiesAndCapital
        [decimal]$AbsoluteBalanceCheck = if ($BalanceCheck -lt 0) { -$BalanceCheck } else { $BalanceCheck }
        if ($AbsoluteBalanceCheck -gt [decimal]0.000001) { throw "Balance sheet failed in $($Outcome.Id) period ${Period}: $BalanceCheck" }

        $DiscountFactor = $DiscountFactor / (1 + $Rate)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PresentValueForecast += $PresentValue
        [datetime]$PeriodEnd = $ValuationDate.AddYears($Period)

        $Rows += [pscustomobject]@{
            Period=$Period; PeriodEnd=$PeriodEnd.ToString('yyyy-MM-dd'); Americas=$Americas; Emea=$Emea; Asia=$Asia; Eliminations=$Eliminations; Revenue=$Revenue
            EbitdaExEquity=$EbitdaExEquity; EquityIncome=$EquityIncome; Da=$Da; EbitExEquity=$EbitExEquity; OperatingProfit=$OperatingProfitIncludingEquity
            Interest=$Interest; FinancingFees=$FinancingFees; Tax=$CashNormalizedTax; NciIncome=$NciIncome; NetIncomeCommon=$NetIncomeCommon; SbcExpense=$SbcExpense
            Capex=$Capex; Nwc=$Nwc; WorkingCapitalInvestment=$WorkingCapitalInvestment; AffiliateRetained=$AffiliateRetained; RestructuringCash=$RestructuringCash; OtherReinvestment=$OtherReinvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; DiscountFactor=$DiscountFactor; PresentValue=$PresentValue
            OperatingAssets=$OperatingAssets; OperatingLiabilities=$OperatingLiabilities; NetOperatingCapital=$NetOperatingCapital; TotalDebt=$TotalDebt; NciCapital=$NciCapital; CommonEquity=$CommonEquity; BalanceCheck=$BalanceCheck
            OperatingMargin=($OperatingProfitIncludingEquity/$Revenue); CapexRatio=($Capex/$Revenue); DaRatio=($Da/$Revenue); NwcRatio=$NwcRatio; GrossBorrowings=$GrossBorrowings
        }
        $PreviousNwc = $Nwc
    }

    $Last = $Rows[-1]
    [decimal]$ReturnOnNewCapital = $Rate # No moat beyond period 10 in A or B.
    [decimal]$ReinvestmentShare = $TerminalGrowth / $ReturnOnNewCapital
    [decimal]$Period11Revenue = [decimal]$Last.Revenue * (1 + $TerminalGrowth)
    [decimal]$Period11EbitExEquity = [decimal]$Last.EbitExEquity * (1 + $TerminalGrowth)
    [decimal]$Period11EquityIncome = [decimal]$Last.EquityIncome * (1 + $TerminalGrowth)
    [decimal]$Period11Nopat = ($Period11EbitExEquity * (1 - [decimal]$Outcome.TaxRate[9])) + $Period11EquityIncome
    [decimal]$Period11NetInvestment = $ReinvestmentShare * $Period11Nopat
    [decimal]$Period11Interest = [decimal]$Last.GrossBorrowings * ($InterestRateOnGrossDebt + [decimal]$Outcome.InterestSpread[9])
    [decimal]$Period11FinancingFees = $Period11Revenue * $FinancingFeeRatio
    [decimal]$Period11TaxableIncome = $Period11EbitExEquity - $Period11Interest - $Period11FinancingFees
    [decimal]$Period11TaxAtRate = 0
    if ($Period11TaxableIncome -gt 0) { $Period11TaxAtRate = $Period11TaxableIncome * [decimal]$Outcome.TaxRate[9] }
    [decimal]$Period11TaxFloor = $Period11Revenue * [decimal]$Outcome.TaxFloorRevenueRatio[9]
    [decimal]$Period11Tax = $Period11TaxAtRate
    if ($Period11Tax -lt $Period11TaxFloor) { $Period11Tax = $Period11TaxFloor }
    [decimal]$Period11NciIncome = $Period11Revenue * [decimal]$Outcome.NciIncomeRatio[9]
    [decimal]$Period11NetIncome = $Period11TaxableIncome + $Period11EquityIncome - $Period11Tax - $Period11NciIncome
    [decimal]$Period11NetBorrowing = $DebtShare * $Period11NetInvestment
    if ($BorrowMode -eq 'NoNewBorrowing' -and $Period11NetBorrowing -gt 0) { $Period11NetBorrowing = 0 }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PresentValueTerminal = $TerminalValue * [decimal]$Last.DiscountFactor
    [decimal]$UnflooredEquityValue = $PresentValueForecast + $PresentValueTerminal + $ExcessCash
    [decimal]$FlooredEquityValue = $UnflooredEquityValue
    if ($FlooredEquityValue -lt 0) { $FlooredEquityValue = 0 }
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares
    [decimal]$PerShare = $FlooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Rows=$Rows; Rate=$Rate; BorrowMode=$BorrowMode; HoldRatios=$HoldRatios
        ReturnOnNewCapital=$ReturnOnNewCapital; ReinvestmentShare=$ReinvestmentShare; Period11Nopat=$Period11Nopat; Period11NetInvestment=$Period11NetInvestment
        Period11NetIncome=$Period11NetIncome; Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue
        PresentValueForecast=$PresentValueForecast; PresentValueTerminal=$PresentValueTerminal; ExcessCash=$ExcessCash
        UnflooredEquityValue=$UnflooredEquityValue; FlooredEquityValue=$FlooredEquityValue; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

function Invoke-RecoveryModel {
    param([decimal]$Rate)
    [decimal]$GrossRecovery = $RecoveryCash + $RecoveryReceivables + $RecoveryInventory + $RecoveryOtherCurrentAssets + $RecoveryPpe + $RecoveryAffiliates + $RecoveryHeldForSale + $RecoveryOtherNoncurrentAssets + $RecoveryGoodwillAndIntangibles
    [decimal]$Claims = $RecoveryOperatingClaims + $RecoveryDebtAndPension + $RecoveryNciClaims
    [decimal]$UnflooredResidual = $GrossRecovery - $Claims
    [decimal]$DiscountFactor = Get-DiscountFactor $Rate $RecoveryPeriod
    [decimal]$PresentUnflooredResidual = $UnflooredResidual * $DiscountFactor
    [decimal]$FlooredResidual = $PresentUnflooredResidual
    if ($FlooredResidual -lt 0) { $FlooredResidual = 0 }
    return [pscustomobject]@{
        Id='C'; Name='Financial restructuring'; GrossRecovery=$GrossRecovery; Claims=$Claims; UnflooredResidual=$UnflooredResidual
        RecoveryPeriod=$RecoveryPeriod; DiscountFactor=$DiscountFactor; PresentUnflooredResidual=$PresentUnflooredResidual
        UnflooredPerShare=($PresentUnflooredResidual/$DilutedShares); PerShare=($FlooredResidual/$DilutedShares)
    }
}

$BaseA = Invoke-GoingConcernModel $OutcomeA $DiscountRate 'Base' $false
$BaseB = Invoke-GoingConcernModel $OutcomeB $DiscountRate 'Base' $false
$BaseC = Invoke-RecoveryModel $DiscountRate

$SensitivityA = [ordered]@{
    Minus100bp = Invoke-GoingConcernModel $OutcomeA ($DiscountRate - 0.01) 'Base' $false
    Plus100bp = Invoke-GoingConcernModel $OutcomeA ($DiscountRate + 0.01) 'Base' $false
    NoNewBorrowing = Invoke-GoingConcernModel $OutcomeA $DiscountRate 'NoNewBorrowing' $false
    HoldPreFadeRatios = Invoke-GoingConcernModel $OutcomeA $DiscountRate 'Base' $true
}
$SensitivityB = [ordered]@{
    Minus100bp = Invoke-GoingConcernModel $OutcomeB ($DiscountRate - 0.01) 'Base' $false
    Plus100bp = Invoke-GoingConcernModel $OutcomeB ($DiscountRate + 0.01) 'Base' $false
    NoNewBorrowing = Invoke-GoingConcernModel $OutcomeB $DiscountRate 'NoNewBorrowing' $false
    HoldPreFadeRatios = Invoke-GoingConcernModel $OutcomeB $DiscountRate 'Base' $true
}
$SensitivityC = [ordered]@{
    Minus100bp = Invoke-RecoveryModel ($DiscountRate - 0.01)
    Plus100bp = Invoke-RecoveryModel ($DiscountRate + 0.01)
}

[decimal]$ProbabilityTotal = [decimal]$OutcomeA.Probability + [decimal]$OutcomeB.Probability + [decimal]0.05
if ($ProbabilityTotal -ne 1) { throw "Probabilities do not sum to 1: $ProbabilityTotal" }
[decimal]$ProbabilityWeightedPerShare = ([decimal]$OutcomeA.Probability * $BaseA.PerShare) + ([decimal]$OutcomeB.Probability * $BaseB.PerShare) + ([decimal]0.05 * $BaseC.PerShare)

Write-Output ("Known decimal check: {0:N2}" -f $Known)
Write-Output ("Constants: r={0:P4}; Treasury={1:P2}; ERP={2:P2}; g={3:P2}; shares={4:N6}; excess cash={5:N2}; L={6:P4}; normalized FY2026 ROIC={7:P2}" -f $DiscountRate,$Treasury10Y,$EquityRiskPremium,$TerminalGrowth,$DilutedShares,$ExcessCash,$DebtShare,$NormalizedRoic2026)

foreach ($Result in @($BaseA,$BaseB)) {
    Write-Output ""
    Write-Output ("OUTCOME {0}: {1}" -f $Result.Id,$Result.Name)
    Write-Output 'Period|End|Americas|EMEA|Asia|Elim|Revenue|EBIT ex equity|Equity income|Operating profit|Interest|Fees|Tax|NCI income|NI common|SBC exp|D&A|Capex|WC invest|Other reinvest|Net borrow|Owner CF|DF|PV'
    foreach ($Row in $Result.Rows) {
        Write-Output ("{0}|{1}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N2}|{8:N2}|{9:N2}|{10:N2}|{11:N2}|{12:N2}|{13:N2}|{14:N2}|{15:N2}|{16:N2}|{17:N2}|{18:N2}|{19:N2}|{20:N2}|{21:N2}|{22:N6}|{23:N2}" -f $Row.Period,$Row.PeriodEnd,$Row.Americas,$Row.Emea,$Row.Asia,$Row.Eliminations,$Row.Revenue,$Row.EbitExEquity,$Row.EquityIncome,$Row.OperatingProfit,$Row.Interest,$Row.FinancingFees,$Row.Tax,$Row.NciIncome,$Row.NetIncomeCommon,$Row.SbcExpense,$Row.Da,$Row.Capex,$Row.WorkingCapitalInvestment,$Row.OtherReinvestment,$Row.NetBorrowing,$Row.OwnerCashFlow,$Row.DiscountFactor,$Row.PresentValue)
    }
    Write-Output 'Period|Operating assets|Operating liabilities|Net operating capital|Debt incl pension|NCI capital|Common invested equity|Balance check|Operating margin'
    foreach ($Row in $Result.Rows) {
        Write-Output ("{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N6}|{8:P2}" -f $Row.Period,$Row.OperatingAssets,$Row.OperatingLiabilities,$Row.NetOperatingCapital,$Row.TotalDebt,$Row.NciCapital,$Row.CommonEquity,$Row.BalanceCheck,$Row.OperatingMargin)
    }
    Write-Output ("Terminal: R={0:P4}; reinvestment share={1:P4}; P11 NOPAT={2:N2}; P11 net investment={3:N2}; P11 NI common={4:N2}; P11 owner CF={5:N2}; TV={6:N2}; PV forecast={7:N2}; PV TV={8:N2}; excess cash={9:N2}; unfloored/share={10:N2}; floored/share={11:N2}" -f $Result.ReturnOnNewCapital,$Result.ReinvestmentShare,$Result.Period11Nopat,$Result.Period11NetInvestment,$Result.Period11NetIncome,$Result.Period11OwnerCashFlow,$Result.TerminalValue,$Result.PresentValueForecast,$Result.PresentValueTerminal,$Result.ExcessCash,$Result.UnflooredPerShare,$Result.PerShare)
}

Write-Output ""
Write-Output 'OUTCOME C: Financial restructuring recovery waterfall'
Write-Output ("Gross recovery={0:N2}; claims={1:N2}; unfloored residual at event={2:N2}; period={3}; DF={4:N6}; present unfloored residual={5:N2}; unfloored/share={6:N2}; floored/share={7:N2}" -f $BaseC.GrossRecovery,$BaseC.Claims,$BaseC.UnflooredResidual,$BaseC.RecoveryPeriod,$BaseC.DiscountFactor,$BaseC.PresentUnflooredResidual,$BaseC.UnflooredPerShare,$BaseC.PerShare)

Write-Output ""
Write-Output ("SENSITIVITY A: minus100bp={0:N2}; plus100bp={1:N2}; no-new-borrowing={2:N2}; hold-pre-fade-ratios={3:N2}" -f $SensitivityA.Minus100bp.PerShare,$SensitivityA.Plus100bp.PerShare,$SensitivityA.NoNewBorrowing.PerShare,$SensitivityA.HoldPreFadeRatios.PerShare)
Write-Output ("SENSITIVITY B: minus100bp={0:N2}; plus100bp={1:N2}; no-new-borrowing={2:N2}; hold-pre-fade-ratios={3:N2}" -f $SensitivityB.Minus100bp.PerShare,$SensitivityB.Plus100bp.PerShare,$SensitivityB.NoNewBorrowing.PerShare,$SensitivityB.HoldPreFadeRatios.PerShare)
Write-Output ("SENSITIVITY C: minus100bp={0:N2} (unfloored {1:N2}); plus100bp={2:N2} (unfloored {3:N2}); borrowing and operating-ratio cases not applicable" -f $SensitivityC.Minus100bp.PerShare,$SensitivityC.Minus100bp.UnflooredPerShare,$SensitivityC.Plus100bp.PerShare,$SensitivityC.Plus100bp.UnflooredPerShare)
Write-Output ("OUTCOME VALUES: A={0:N2}; B={1:N2}; C={2:N2}; probability-weighted={3:N2}; probability total={4:N2}" -f $BaseA.PerShare,$BaseB.PerShare,$BaseC.PerShare,$ProbabilityWeightedPerShare,$ProbabilityTotal)
