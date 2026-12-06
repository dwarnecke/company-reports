$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# ADNT stage-4 independent recomputation. USD millions except per-share values.
# All valuation arithmetic is [decimal]; discount factors use repeated division.

# Core inputs.
$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$BaseRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0200
[decimal]$Shares = 76.300629
[decimal]$ExcessCash = 60
[decimal]$DebtShare = 0.5537794016898835
[decimal]$OpeningGrossBorrowing = 2358
[decimal]$OpeningCarryingBorrowing = 2327
[decimal]$PensionDebt = 98
[decimal]$NciCapital = 381
[decimal]$OpeningNetPpe = 1401
[decimal]$OpeningIntangibles = 290
[decimal]$OpeningAffiliateInvestment = 267
[decimal]$OpeningGoodwill = 1808
[decimal]$OtherNoncurrentOperatingAssets = 1006
[decimal]$OperatingNoncurrentLiabilities = 639
[decimal]$OpeningNwc = 246
[decimal]$MinimumOperatingCash = 800
[decimal]$Revenue2026 = 15168
[decimal]$OpeningOperatingAssets = 8732
[decimal]$OpeningOperatingLiabilities = 4353
[decimal]$OpeningCommonInvestedEquity = 1573
[decimal]$InterestExpenseGuideMidpoint = 182.5
[decimal]$OpeningDebtRate = $InterestExpenseGuideMidpoint / $OpeningGrossBorrowing
[decimal]$OriginalFinancingFeeRatio = 0.0010
[decimal]$SbcRatio = 0.0022

# Period-one calendar bridge: 310 days FY2027 and 55 days FY2028.
[decimal]$Fy27Weight = [decimal]310 / [decimal]365
[decimal]$Fy28Weight = [decimal]55 / [decimal]365
[decimal]$Fy27Americas = 7369 * 0.97
[decimal]$Fy27Emea = 4742 * 0.96
[decimal]$Fy27Asia = 3148 * 1.04
[decimal]$Fy27Eliminations = 14900 - $Fy27Americas - $Fy27Emea - $Fy27Asia

# FY2026 trailing normalized baseline inputs.
[decimal]$BaselineNormalizedNiCommon = 125
[decimal]$BaselineDa = 333
[decimal]$BaselineCapex = 311
[decimal]$BaselineBroadWcInvestment = -83
[decimal]$BaselineAcquisitionAndAffiliateCash = 17
[decimal]$BaselineTotalRestructuringCash = 105
[decimal]$BaselineReserveUtilizationCash = 83

# Recovery inputs.
[decimal]$RecoveryAssets = 860 + (1975 * 0.85) + (690 * 0.50) + (495 * 0.25) + (1401 * 0.40) + (267 * 0.50) + (20 * 0.50) + (986 * 0.20)
[decimal]$RecoveryClaims = 4353 + 2358 + 98 + 381
[int]$RecoveryPeriod = 5

$OutcomeA = [ordered]@{
    Id='A'; Name='Program renewal'; Probability=[decimal]0.60; PreFadePeriod=3
    Fy28Growth=@{ Americas=[decimal]0.01; Emea=[decimal]0; Asia=[decimal]0.04 }
    GrowthAmericas=@([decimal]0,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)
    GrowthEmea=@([decimal]0,-0.010,0,0.005,0.010,0.0125,0.015,0.0175,0.020,0.020)
    GrowthAsia=@([decimal]0,0.040,0.040,0.035,0.030,0.0275,0.025,0.0225,0.020,0.020)
    MarginAmericas=@([decimal]0.0574520547945205,0.060,0.062,0.061,0.060,0.059,0.058,0.0565,0.055,0.054)
    MarginEmea=@([decimal]0.0266027397260274,0.030,0.034,0.037,0.039,0.040,0.039,0.038,0.037,0.036)
    MarginAsia=@([decimal]0.123424657534247,0.123,0.120,0.117,0.114,0.111,0.109,0.107,0.1045,0.102)
    CorporateRatio=@([decimal]0.00604,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006)
    EquityIncomeRatio=@([decimal]0.00486,0.00480,0.00470,0.00465,0.00460,0.00455,0.00450,0.00450,0.00450,0.00450)
    DaAmericas=@([decimal]0.0170,0.0172,0.0173,0.0172,0.0171,0.0170,0.0169,0.0169,0.0168,0.0168)
    DaEmea=@([decimal]0.0235,0.0240,0.0240,0.0238,0.0235,0.0230,0.0225,0.0220,0.0215,0.0210)
    DaAsia=@([decimal]0.0300,0.0300,0.0295,0.0290,0.0285,0.0280,0.0275,0.0265,0.0255,0.0250)
    CapexAmericas=@([decimal]0.0200,0.0210,0.0215,0.0210,0.0205,0.0200,0.0198,0.0195,0.0192,0.0190)
    CapexEmea=@([decimal]0.0240,0.0250,0.0255,0.0250,0.0240,0.0230,0.0225,0.0220,0.0215,0.0210)
    CapexAsia=@([decimal]0.0185,0.0195,0.0200,0.0195,0.0190,0.0188,0.0186,0.0184,0.0182,0.0180)
    NwcRatio=@([decimal]0.0205,0.0180,0.0160,0.0155,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150)
    CurrentOpLiabilityRatio=@([decimal]0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245)
    TaxRate=@([decimal]0.280,0.275,0.270,0.265,0.260,0.255,0.250,0.250,0.250,0.250)
    TaxFloorRatio=@([decimal]0.00737,0.0068,0.0062,0.0058,0.0055,0.0052,0.0050,0.0050,0.0050,0.0050)
    NciIncomeRatio=@([decimal]0.0053,0.0052,0.0051,0.0050,0.0049,0.0048,0.0047,0.0046,0.0045,0.0045)
    AffiliateRetention=@([decimal]0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
    RestructuringCash=@([decimal]83,55,25,15,15,15,15,15,15,15)
    Amortization=@([decimal]45,40,35,30,25,20,15,10,7,5)
    InterestSpread=@([decimal]0,0,0,0,0,0,0,0,0,0)
}

$OutcomeB = [ordered]@{
    Id='B'; Name='Buyer squeeze'; Probability=[decimal]0.35; PreFadePeriod=4
    Fy28Growth=@{ Americas=[decimal]-0.03; Emea=[decimal]-0.05; Asia=[decimal]0 }
    GrowthAmericas=@([decimal]0,-0.030,-0.020,-0.010,0,0.005,0.010,0.015,0.020,0.020)
    GrowthEmea=@([decimal]0,-0.060,-0.050,-0.040,-0.030,-0.020,-0.010,0,0.010,0.020)
    GrowthAsia=@([decimal]0,0,-0.010,-0.010,0,0.005,0.010,0.015,0.020,0.020)
    MarginAmericas=@([decimal]0.0563972602739726,0.053,0.048,0.042,0.040,0.040,0.041,0.0425,0.044,0.045)
    MarginEmea=@([decimal]0.0243424657534247,0.015,0.005,0,0,0.0025,0.005,0.008,0.012,0.015)
    MarginAsia=@([decimal]0.120643835616438,0.105,0.090,0.075,0.065,0.065,0.067,0.070,0.0725,0.075)
    CorporateRatio=@([decimal]0.00610,0.0062,0.0063,0.0065,0.0067,0.0068,0.0068,0.0067,0.0066,0.0065)
    EquityIncomeRatio=@([decimal]0.00470,0.00430,0.00380,0.00330,0.00300,0.00300,0.00300,0.00300,0.00300,0.00300)
    DaAmericas=@([decimal]0.0172,0.0180,0.0185,0.0190,0.0188,0.0185,0.0182,0.0180,0.0178,0.0175)
    DaEmea=@([decimal]0.0240,0.0260,0.0280,0.0300,0.0290,0.0270,0.0250,0.0230,0.0210,0.0200)
    DaAsia=@([decimal]0.0300,0.0320,0.0340,0.0360,0.0350,0.0320,0.0300,0.0280,0.0260,0.0240)
    CapexAmericas=@([decimal]0.0200,0.0170,0.0150,0.0140,0.0145,0.0150,0.0155,0.0160,0.0165,0.0170)
    CapexEmea=@([decimal]0.0240,0.0180,0.0140,0.0120,0.0125,0.0130,0.0140,0.0150,0.0165,0.0180)
    CapexAsia=@([decimal]0.0185,0.0160,0.0140,0.0130,0.0140,0.0150,0.0160,0.0180,0.0200,0.0220)
    NwcRatio=@([decimal]0.0220,0.0270,0.0320,0.0350,0.0330,0.0310,0.0290,0.0270,0.0260,0.0250)
    CurrentOpLiabilityRatio=@([decimal]0.245,0.243,0.240,0.237,0.235,0.233,0.232,0.231,0.230,0.230)
    TaxRate=@([decimal]0.300,0.300,0.300,0.300,0.295,0.290,0.285,0.280,0.275,0.270)
    TaxFloorRatio=@([decimal]0.00742,0.0072,0.0070,0.0068,0.0066,0.0064,0.0062,0.0060,0.0060,0.0060)
    NciIncomeRatio=@([decimal]0.0052,0.0048,0.0043,0.0038,0.0034,0.0032,0.0030,0.0030,0.0030,0.0030)
    AffiliateRetention=@([decimal]0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35)
    RestructuringCash=@([decimal]83,80,70,60,50,45,40,35,30,30)
    Amortization=@([decimal]45,40,35,30,25,20,15,10,7,5)
    InterestSpread=@([decimal]0,0,0,0.0075,0.0125,0.0125,0.0125,0.0125,0.0125,0.0125)
}

[decimal]$Known = ([decimal]3 / [decimal]4) * [decimal]100
if ($Known -ne 75) { throw 'Known decimal check failed.' }
if ($OpeningOperatingAssets -ne ($OpeningOperatingLiabilities + $OpeningCarryingBorrowing + $PensionDebt + $NciCapital + $OpeningCommonInvestedEquity)) { throw 'Opening balance sheet failed.' }

function Get-Value {
    param($Outcome,[string]$Name,[int]$Index,[bool]$HoldRatios)
    [int]$UseIndex = $Index
    if ($HoldRatios -and $Name -in @('MarginAmericas','MarginEmea','MarginAsia','CorporateRatio','EquityIncomeRatio','DaAmericas','DaEmea','DaAsia','CapexAmericas','CapexEmea','CapexAsia','NwcRatio')) {
        [int]$PreFadeIndex = [int]$Outcome.PreFadePeriod - 1
        if ($Index -gt $PreFadeIndex) { $UseIndex = $PreFadeIndex }
    }
    return [decimal]$Outcome[$Name][$UseIndex]
}

function Get-DiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$Df = 1
    for ($j=1; $j -le $Period; $j++) { $Df = $Df / (1 + $Rate) }
    return $Df
}

function Invoke-IndependentModel {
    param(
        $Outcome,
        [decimal]$Rate,
        [bool]$ExpenseSbc,
        [decimal]$FinancingFeeRatio,
        [bool]$NoNewBorrowing,
        [bool]$HoldRatios
    )

    [decimal]$Fy28Americas = $Fy27Americas * (1 + [decimal]$Outcome.Fy28Growth.Americas)
    [decimal]$Fy28Emea = $Fy27Emea * (1 + [decimal]$Outcome.Fy28Growth.Emea)
    [decimal]$Fy28Asia = $Fy27Asia * (1 + [decimal]$Outcome.Fy28Growth.Asia)
    [decimal]$Fy28Eliminations = -0.005 * ($Fy28Americas + $Fy28Emea + $Fy28Asia)
    [decimal]$Americas = ($Fy27Americas * $Fy27Weight) + ($Fy28Americas * $Fy28Weight)
    [decimal]$Emea = ($Fy27Emea * $Fy27Weight) + ($Fy28Emea * $Fy28Weight)
    [decimal]$Asia = ($Fy27Asia * $Fy27Weight) + ($Fy28Asia * $Fy28Weight)
    [decimal]$Eliminations = ($Fy27Eliminations * $Fy27Weight) + ($Fy28Eliminations * $Fy28Weight)

    [decimal]$PreviousNwc = $OpeningNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$Intangibles = $OpeningIntangibles
    [decimal]$AffiliateInvestment = $OpeningAffiliateInvestment
    [decimal]$GrossBorrowing = $OpeningGrossBorrowing
    [decimal]$CarryingBorrowing = $OpeningCarryingBorrowing
    [decimal]$PvForecast = 0
    [decimal]$Df = 1
    $Rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $Americas *= 1 + [decimal]$Outcome.GrowthAmericas[$i]
            $Emea *= 1 + [decimal]$Outcome.GrowthEmea[$i]
            $Asia *= 1 + [decimal]$Outcome.GrowthAsia[$i]
            $Eliminations = -0.005 * ($Americas + $Emea + $Asia)
        }
        [decimal]$Revenue = $Americas + $Emea + $Asia + $Eliminations
        [decimal]$Sbc = $Revenue * $SbcRatio
        [decimal]$EbitdaExEquity = ($Americas * (Get-Value $Outcome 'MarginAmericas' $i $HoldRatios)) + ($Emea * (Get-Value $Outcome 'MarginEmea' $i $HoldRatios)) + ($Asia * (Get-Value $Outcome 'MarginAsia' $i $HoldRatios)) - ($Revenue * (Get-Value $Outcome 'CorporateRatio' $i $HoldRatios))
        [decimal]$EquityIncome = $Revenue * (Get-Value $Outcome 'EquityIncomeRatio' $i $HoldRatios)
        [decimal]$Da = ($Americas * (Get-Value $Outcome 'DaAmericas' $i $HoldRatios)) + ($Emea * (Get-Value $Outcome 'DaEmea' $i $HoldRatios)) + ($Asia * (Get-Value $Outcome 'DaAsia' $i $HoldRatios))
        [decimal]$EbitExEquity = $EbitdaExEquity - $Da
        if ($ExpenseSbc) { $EbitExEquity -= $Sbc }
        [decimal]$Interest = $GrossBorrowing * ($OpeningDebtRate + [decimal]$Outcome.InterestSpread[$i])
        [decimal]$Fees = $Revenue * $FinancingFeeRatio
        [decimal]$TaxableIncome = $EbitExEquity - $Interest - $Fees
        [decimal]$TaxAtRate = 0
        if ($TaxableIncome -gt 0) { $TaxAtRate = $TaxableIncome * [decimal]$Outcome.TaxRate[$i] }
        [decimal]$TaxFloor = $Revenue * [decimal]$Outcome.TaxFloorRatio[$i]
        [decimal]$Tax = $TaxAtRate
        if ($Tax -lt $TaxFloor) { $Tax = $TaxFloor }
        [decimal]$NciIncome = $Revenue * [decimal]$Outcome.NciIncomeRatio[$i]
        [decimal]$NiCommon = $TaxableIncome + $EquityIncome - $Tax - $NciIncome
        [decimal]$Capex = ($Americas * (Get-Value $Outcome 'CapexAmericas' $i $HoldRatios)) + ($Emea * (Get-Value $Outcome 'CapexEmea' $i $HoldRatios)) + ($Asia * (Get-Value $Outcome 'CapexAsia' $i $HoldRatios))
        [decimal]$Nwc = $Revenue * (Get-Value $Outcome 'NwcRatio' $i $HoldRatios)
        [decimal]$WcInvestment = $Nwc - $PreviousNwc
        [decimal]$AffiliateRetained = $EquityIncome * [decimal]$Outcome.AffiliateRetention[$i]
        [decimal]$OtherReinvestment = $AffiliateRetained + [decimal]$Outcome.RestructuringCash[$i]
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt 0) { $NetBorrowing = 0 }
        [decimal]$OwnerCashFlow = $NiCommon + $Da - $Capex - $WcInvestment - $OtherReinvestment + $NetBorrowing

        [decimal]$Amortization = [decimal]$Outcome.Amortization[$i]
        if ($Amortization -gt $Intangibles) { $Amortization = $Intangibles }
        [decimal]$Depreciation = $Da - $Amortization
        $NetPpe += $Capex - $Depreciation
        $Intangibles -= $Amortization
        $AffiliateInvestment += $AffiliateRetained
        [decimal]$CurrentOpLiabilities = $Revenue * [decimal]$Outcome.CurrentOpLiabilityRatio[$i]
        [decimal]$OperatingCash = $Revenue * ($MinimumOperatingCash / $Revenue2026)
        [decimal]$OtherCurrentAssets = $Nwc + $CurrentOpLiabilities - $OperatingCash
        [decimal]$OperatingAssets = $OperatingCash + $OtherCurrentAssets + $NetPpe + $OpeningGoodwill + $Intangibles + $AffiliateInvestment + $OtherNoncurrentOperatingAssets
        [decimal]$OperatingLiabilities = $CurrentOpLiabilities + $OperatingNoncurrentLiabilities
        $GrossBorrowing += $NetBorrowing
        $CarryingBorrowing += $NetBorrowing
        [decimal]$Debt = $CarryingBorrowing + $PensionDebt
        [decimal]$CommonEquity = ($OperatingAssets - $OperatingLiabilities) - $Debt - $NciCapital
        [decimal]$BalanceCheck = $OperatingAssets - ($OperatingLiabilities + $Debt + $NciCapital + $CommonEquity)
        [decimal]$AbsCheck = if ($BalanceCheck -lt 0) { -$BalanceCheck } else { $BalanceCheck }
        if ($AbsCheck -gt [decimal]0.000001) { throw "Balance check failed for $($Outcome.Id), period $($i+1)." }

        $Df = $Df / (1 + $Rate)
        [decimal]$Pv = $OwnerCashFlow * $Df
        $PvForecast += $Pv
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; EbitExEquity=$EbitExEquity; EquityIncome=$EquityIncome; EbitInclEquity=$EbitExEquity+$EquityIncome
            Sbc=$Sbc; Interest=$Interest; Fees=$Fees; Tax=$Tax; NiCommon=$NiCommon; Da=$Da; Capex=$Capex; WcInvestment=$WcInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
            Df=$Df; Pv=$Pv; BalanceCheck=$BalanceCheck; GrossBorrowing=$GrossBorrowing; OperatingMargin=(($EbitExEquity+$EquityIncome)/$Revenue)
        }
        $PreviousNwc = $Nwc
    }

    $Last = $Rows[-1]
    [decimal]$R = $Rate
    [decimal]$ReinvestmentShare = $TerminalGrowth / $R
    [decimal]$P11Revenue = [decimal]$Last.Revenue * (1 + $TerminalGrowth)
    [decimal]$P11EbitExEquity = [decimal]$Last.EbitExEquity * (1 + $TerminalGrowth)
    [decimal]$P11EquityIncome = [decimal]$Last.EquityIncome * (1 + $TerminalGrowth)
    [decimal]$P11Nopat = ($P11EbitExEquity * (1 - [decimal]$Outcome.TaxRate[9])) + $P11EquityIncome
    [decimal]$P11NetInvestment = $ReinvestmentShare * $P11Nopat
    [decimal]$P11Interest = [decimal]$Last.GrossBorrowing * ($OpeningDebtRate + [decimal]$Outcome.InterestSpread[9])
    [decimal]$P11Fees = $P11Revenue * $FinancingFeeRatio
    [decimal]$P11TaxableIncome = $P11EbitExEquity - $P11Interest - $P11Fees
    [decimal]$P11TaxAtRate = 0
    if ($P11TaxableIncome -gt 0) { $P11TaxAtRate = $P11TaxableIncome * [decimal]$Outcome.TaxRate[9] }
    [decimal]$P11TaxFloor = $P11Revenue * [decimal]$Outcome.TaxFloorRatio[9]
    [decimal]$P11Tax = $P11TaxAtRate
    if ($P11Tax -lt $P11TaxFloor) { $P11Tax = $P11TaxFloor }
    [decimal]$P11NciIncome = $P11Revenue * [decimal]$Outcome.NciIncomeRatio[9]
    [decimal]$P11NiCommon = $P11TaxableIncome + $P11EquityIncome - $P11Tax - $P11NciIncome
    [decimal]$P11NetBorrowing = $DebtShare * $P11NetInvestment
    if ($NoNewBorrowing -and $P11NetBorrowing -gt 0) { $P11NetBorrowing = 0 }
    [decimal]$P11OwnerCashFlow = $P11NiCommon - $P11NetInvestment + $P11NetBorrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * [decimal]$Last.Df
    [decimal]$UnflooredEquity = $PvForecast + $PvTerminal + $ExcessCash
    [decimal]$UnflooredPerShare = $UnflooredEquity / $Shares
    [decimal]$PerShare = $UnflooredPerShare
    if ($PerShare -lt 0) { $PerShare = 0 }

    return [pscustomobject]@{
        Id=$Outcome.Id; Rows=$Rows; Rate=$Rate; PvForecast=$PvForecast; P11Nopat=$P11Nopat; P11NetInvestment=$P11NetInvestment
        P11NiCommon=$P11NiCommon; P11OwnerCashFlow=$P11OwnerCashFlow; TerminalValue=$TerminalValue; PvTerminal=$PvTerminal
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare; P10Margin=[decimal]$Last.OperatingMargin
    }
}

function Invoke-Recovery {
    param([decimal]$Rate)
    [decimal]$Residual = $RecoveryAssets - $RecoveryClaims
    [decimal]$PresentResidual = $Residual * (Get-DiscountFactor $Rate $RecoveryPeriod)
    [decimal]$Unfloored = $PresentResidual / $Shares
    [decimal]$Floored = $Unfloored
    if ($Floored -lt 0) { $Floored = 0 }
    return [pscustomobject]@{ UnflooredPerShare=$Unfloored; PerShare=$Floored }
}

# Reproduce the published model before correcting it.
$OriginalA = Invoke-IndependentModel $OutcomeA $BaseRate $false $OriginalFinancingFeeRatio $false $false
$OriginalB = Invoke-IndependentModel $OutcomeB $BaseRate $false $OriginalFinancingFeeRatio $false $false
$OriginalC = Invoke-Recovery $BaseRate

# R1: expense SBC. R2: remove duplicated fee layered on all-in interest-expense guidance.
$AfterR1A = Invoke-IndependentModel $OutcomeA $BaseRate $true $OriginalFinancingFeeRatio $false $false
$AfterR1B = Invoke-IndependentModel $OutcomeB $BaseRate $true $OriginalFinancingFeeRatio $false $false
$CorrectedA = Invoke-IndependentModel $OutcomeA $BaseRate $true 0 $false $false
$CorrectedB = Invoke-IndependentModel $OutcomeB $BaseRate $true 0 $false $false
$CorrectedC = $OriginalC

$SensitivityA = [ordered]@{
    Minus100 = Invoke-IndependentModel $OutcomeA ($BaseRate - 0.01) $true 0 $false $false
    Plus100 = Invoke-IndependentModel $OutcomeA ($BaseRate + 0.01) $true 0 $false $false
    NoBorrow = Invoke-IndependentModel $OutcomeA $BaseRate $true 0 $true $false
    HoldRatios = Invoke-IndependentModel $OutcomeA $BaseRate $true 0 $false $true
}
$SensitivityB = [ordered]@{
    Minus100 = Invoke-IndependentModel $OutcomeB ($BaseRate - 0.01) $true 0 $false $false
    Plus100 = Invoke-IndependentModel $OutcomeB ($BaseRate + 0.01) $true 0 $false $false
    NoBorrow = Invoke-IndependentModel $OutcomeB $BaseRate $true 0 $true $false
    HoldRatios = Invoke-IndependentModel $OutcomeB $BaseRate $true 0 $false $true
}
$SensitivityC = [ordered]@{
    Minus100 = Invoke-Recovery ($BaseRate - 0.01)
    Plus100 = Invoke-Recovery ($BaseRate + 0.01)
}

[decimal]$BaselineOtherReinvestmentCorrected = $BaselineAcquisitionAndAffiliateCash + $BaselineTotalRestructuringCash
[decimal]$BaselineNetInvestment = $BaselineCapex - $BaselineDa + $BaselineBroadWcInvestment + $BaselineOtherReinvestmentCorrected
[decimal]$BaselineNetBorrowing = $DebtShare * $BaselineNetInvestment
[decimal]$BaselineOwnerCashFlow = $BaselineNormalizedNiCommon + $BaselineDa - $BaselineCapex - $BaselineBroadWcInvestment - $BaselineOtherReinvestmentCorrected + $BaselineNetBorrowing

[decimal]$ProbabilityTotal = [decimal]$OutcomeA.Probability + [decimal]$OutcomeB.Probability + [decimal]0.05
if ($ProbabilityTotal -ne 1) { throw 'Probabilities do not sum to one.' }
[decimal]$OriginalWeighted = ([decimal]$OutcomeA.Probability * $OriginalA.PerShare) + ([decimal]$OutcomeB.Probability * $OriginalB.PerShare) + ([decimal]0.05 * $OriginalC.PerShare)
[decimal]$AfterR1Weighted = ([decimal]$OutcomeA.Probability * $AfterR1A.PerShare) + ([decimal]$OutcomeB.Probability * $AfterR1B.PerShare) + ([decimal]0.05 * $OriginalC.PerShare)
[decimal]$CorrectedWeighted = ([decimal]$OutcomeA.Probability * $CorrectedA.PerShare) + ([decimal]$OutcomeB.Probability * $CorrectedB.PerShare) + ([decimal]0.05 * $CorrectedC.PerShare)

function Assert-Close {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label failed: actual $Actual, expected $Expected." }
}

# Cross-check the independent implementation against the published model and
# independently re-sum the discounted annual cash flows and terminal formulas.
Assert-Close $OriginalA.PerShare ([decimal]41.1725018098244) ([decimal]0.0000001) 'Original A reproduction'
Assert-Close $OriginalB.UnflooredPerShare ([decimal]-12.0405524820023) ([decimal]0.0000001) 'Original B reproduction'
Assert-Close $OriginalC.UnflooredPerShare ([decimal]-27.5444) ([decimal]0.0001) 'Original C reproduction'
Assert-Close $OriginalWeighted ([decimal]24.7035010858946) ([decimal]0.0000001) 'Original weighted reproduction'
foreach ($Model in @($OriginalA,$OriginalB,$CorrectedA,$CorrectedB)) {
    [decimal]$ResummedPv = 0
    foreach ($Row in $Model.Rows) { $ResummedPv += [decimal]$Row.Pv }
    Assert-Close $Model.PvForecast $ResummedPv ([decimal]0.000001) "$($Model.Id) forecast PV sum"
    [decimal]$RecomputedTerminalInvestment = ($TerminalGrowth / $Model.Rate) * $Model.P11Nopat
    Assert-Close $Model.P11NetInvestment $RecomputedTerminalInvestment ([decimal]0.000001) "$($Model.Id) terminal investment"
    [decimal]$RecomputedTerminalValue = $Model.P11OwnerCashFlow / ($Model.Rate - $TerminalGrowth)
    Assert-Close $Model.TerminalValue $RecomputedTerminalValue ([decimal]0.000001) "$($Model.Id) terminal value"
}

Write-Output ("Known decimal check={0:N2}; r={1:P4}; probability total={2:N2}" -f $Known,$BaseRate,$ProbabilityTotal)
Write-Output ("Trailing normalized baseline: NI common={0:N2}; D&A={1:N2}; capex={2:N2}; WC investment={3:N2}; other reinvestment={4:N2}; net borrowing={5:N2}; owner CF={6:N2}" -f $BaselineNormalizedNiCommon,$BaselineDa,$BaselineCapex,$BaselineBroadWcInvestment,$BaselineOtherReinvestmentCorrected,$BaselineNetBorrowing,$BaselineOwnerCashFlow)
Write-Output ("Original independent recomputation: A={0:N4} (unfloored {1:N4}); B={2:N4} (unfloored {3:N4}); C={4:N4} (unfloored {5:N4}); weighted={6:N4}" -f $OriginalA.PerShare,$OriginalA.UnflooredPerShare,$OriginalB.PerShare,$OriginalB.UnflooredPerShare,$OriginalC.PerShare,$OriginalC.UnflooredPerShare,$OriginalWeighted)
Write-Output ("After R1 SBC: A={0:N4}; B={1:N4}; weighted={2:N4}; weighted effect={3:N4}" -f $AfterR1A.PerShare,$AfterR1B.PerShare,$AfterR1Weighted,($AfterR1Weighted-$OriginalWeighted))
Write-Output ("After R2 all-in interest: A={0:N4}; B={1:N4}; weighted={2:N4}; weighted effect={3:N4}" -f $CorrectedA.PerShare,$CorrectedB.PerShare,$CorrectedWeighted,($CorrectedWeighted-$AfterR1Weighted))
Write-Output ("Corrected A: P1 revenue={0:N2}; P1 adj EBITDA={1:N2}; P1 interest+fees={2:N2}; P1 tax={3:N2}; P1 capex={4:N2}; P10 margin={5:P2}; P11 NOPAT={6:N2}; P11 investment={7:N2}; TV={8:N2}" -f $CorrectedA.Rows[0].Revenue,($CorrectedA.Rows[0].EbitExEquity+$CorrectedA.Rows[0].Da+$CorrectedA.Rows[0].Sbc+$CorrectedA.Rows[0].EquityIncome),($CorrectedA.Rows[0].Interest+$CorrectedA.Rows[0].Fees),$CorrectedA.Rows[0].Tax,$CorrectedA.Rows[0].Capex,$CorrectedA.P10Margin,$CorrectedA.P11Nopat,$CorrectedA.P11NetInvestment,$CorrectedA.TerminalValue)
Write-Output ("Corrected B: P1 revenue={0:N2}; P1 adj EBITDA={1:N2}; P1 interest+fees={2:N2}; P1 tax={3:N2}; P1 capex={4:N2}; P10 margin={5:P2}; P11 NOPAT={6:N2}; P11 investment={7:N2}; TV={8:N2}; unfloored/share={9:N2}" -f $CorrectedB.Rows[0].Revenue,($CorrectedB.Rows[0].EbitExEquity+$CorrectedB.Rows[0].Da+$CorrectedB.Rows[0].Sbc+$CorrectedB.Rows[0].EquityIncome),($CorrectedB.Rows[0].Interest+$CorrectedB.Rows[0].Fees),$CorrectedB.Rows[0].Tax,$CorrectedB.Rows[0].Capex,$CorrectedB.P10Margin,$CorrectedB.P11Nopat,$CorrectedB.P11NetInvestment,$CorrectedB.TerminalValue,$CorrectedB.UnflooredPerShare)
Write-Output ("Sens A: -100={0:N2}; +100={1:N2}; no borrow={2:N2}; hold={3:N2}" -f $SensitivityA.Minus100.PerShare,$SensitivityA.Plus100.PerShare,$SensitivityA.NoBorrow.PerShare,$SensitivityA.HoldRatios.PerShare)
Write-Output ("Sens B floor/unfloored: -100={0:N2}/{1:N2}; +100={2:N2}/{3:N2}; no borrow={4:N2}/{5:N2}; hold={6:N2}/{7:N2}" -f $SensitivityB.Minus100.PerShare,$SensitivityB.Minus100.UnflooredPerShare,$SensitivityB.Plus100.PerShare,$SensitivityB.Plus100.UnflooredPerShare,$SensitivityB.NoBorrow.PerShare,$SensitivityB.NoBorrow.UnflooredPerShare,$SensitivityB.HoldRatios.PerShare,$SensitivityB.HoldRatios.UnflooredPerShare)
Write-Output ("Sens C floor/unfloored: -100={0:N2}/{1:N2}; +100={2:N2}/{3:N2}" -f $SensitivityC.Minus100.PerShare,$SensitivityC.Minus100.UnflooredPerShare,$SensitivityC.Plus100.PerShare,$SensitivityC.Plus100.UnflooredPerShare)
