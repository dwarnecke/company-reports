# Shift4 Payments (FOUR) outcome DCF model
# Valuation date: 2026-11-15
# Units: USD millions except volume ($bn), yields (basis points), rates, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----------------------------
# Common sourced/model inputs
# ----------------------------
[decimal]$Treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13
[decimal]$ImpliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 77.841368
[decimal]$ExcessAssets = 742
[decimal]$PreferredClaim = 1025.3296 # 10.253296m shares * $100 liquidation preference
[decimal]$TRAClaim = 227
[decimal]$ContingentClaim = 15
[decimal]$OpeningDebt = 5539

# Operating invested capital at 2026-09-30, excluding excess cash and financing claims.
[decimal]$OpeningOperatingCash = 500
[decimal]$OpeningNWC = 740 + 127 - 648 - 270
[decimal]$OpeningProductiveAssets = 265 + 42 + 55 + 2764 + 109
[decimal]$OpeningGoodwill = 2739
[decimal]$OpeningOtherNetOperatingAssets = (720 - 710) + (589 - 458) + (78 - 37) - (16 + 41)
[decimal]$OpeningInvestedCapital = $OpeningOperatingCash + $OpeningNWC + $OpeningProductiveAssets + $OpeningGoodwill + $OpeningOtherNetOperatingAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital

# TTM economic revenue inputs at 2026-09-30.
[decimal]$StartVolume = 237
[decimal]$StartPaymentsNet = 1489
[decimal]$StartTFS = 483
[decimal]$StartSubscription = 459
[decimal]$StartGRLNF = $StartPaymentsNet + $StartTFS + $StartSubscription
[decimal]$StartNetworkFees = 2493
[decimal]$StartGrossRevenue = 4924
[decimal]$StartSpreadBps = $StartPaymentsNet / ($StartVolume * 1000) * 10000
[decimal]$NetworkYieldBps = $StartNetworkFees / ($StartVolume * 1000) * 10000

# Required arithmetic check.
[decimal]$Known = [decimal]1.10 * [decimal]1.10
if ($Known -ne [decimal]1.21) { throw "Decimal arithmetic check failed." }

function Decimals([object[]]$Values) {
    return @($Values | ForEach-Object { [decimal]$_ })
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$VolumeGrowth,
        [decimal[]]$SpreadBps,
        [decimal[]]$TFSGrowth,
        [decimal[]]$SubscriptionGrowth,
        [decimal]$P1Volume,
        [decimal]$P1TFS,
        [decimal]$P1Subscription,
        [decimal[]]$EbitdaMargin,
        [decimal[]]$DARatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$OtherReinvestRatio,
        [decimal[]]$SBCratio,
        [decimal[]]$InterestRate,
        [decimal]$TerminalGrowth,
        [decimal]$WcOnGrossChange,
        [decimal[]]$TaxRate,
        [decimal[]]$NciRate
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; VolumeGrowth=$VolumeGrowth;
        SpreadBps=$SpreadBps; TFSGrowth=$TFSGrowth; SubscriptionGrowth=$SubscriptionGrowth;
        P1Volume=$P1Volume; P1TFS=$P1TFS; P1Subscription=$P1Subscription;
        EbitdaMargin=$EbitdaMargin; DARatio=$DARatio; CapexRatio=$CapexRatio;
        OtherReinvestRatio=$OtherReinvestRatio; SBCratio=$SBCratio; InterestRate=$InterestRate;
        TerminalGrowth=$TerminalGrowth; WcOnGrossChange=$WcOnGrossChange;
        TaxRate=$TaxRate; NciRate=$NciRate
    }
}

$tax = Decimals @(0.26,0.26,0.255,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
$nci = Decimals @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
$interest = Decimals @(0.058,0.060,0.060,0.060,0.060,0.061,0.0625,0.0625,0.0625,0.0625)

# Growth arrays are P2-P10 growth; P1 levels are explicit to respect the valuation-date stub.
$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Integrated Flywheel' -Probability 0.23 `
        -P1Volume 270 -P1TFS 530 -P1Subscription 470 `
        -VolumeGrowth (Decimals @(0.11,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06)) `
        -SpreadBps (Decimals @(63.5,63.7,63.9,64.1,64.3,64.4,64.4,64.3,64.2,64.0)) `
        -TFSGrowth (Decimals @(0.12,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06)) `
        -SubscriptionGrowth (Decimals @(0.10,0.09,0.08,0.07,0.075,0.07,0.065,0.06,0.055)) `
        -EbitdaMargin (Decimals @(0.405,0.420,0.435,0.450,0.462,0.468,0.472,0.475,0.477,0.478)) `
        -DARatio (Decimals @(0.192,0.170,0.148,0.128,0.112,0.100,0.091,0.084,0.079,0.075)) `
        -CapexRatio (Decimals @(0.111,0.110,0.109,0.108,0.108,0.108,0.109,0.109,0.110,0.110)) `
        -OtherReinvestRatio (Decimals @(0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030)) `
        -SBCratio (Decimals @(0.036,0.035,0.034,0.033,0.032,0.030,0.029,0.028,0.027,0.026)) `
        -InterestRate $interest -TerminalGrowth 0.04 -WcOnGrossChange 0.03 -TaxRate $tax -NciRate $nci),
    (New-Outcome -Id 'O2' -Name 'Federated Durability' -Probability 0.44 `
        -P1Volume 260 -P1TFS 510 -P1Subscription 470 `
        -VolumeGrowth (Decimals @(0.075,0.070,0.065,0.060,0.052,0.050,0.047,0.044,0.040)) `
        -SpreadBps (Decimals @(63.0,63.0,63.0,63.0,63.0,62.9,62.8,62.7,62.6,62.5)) `
        -TFSGrowth (Decimals @(0.060,0.055,0.050,0.045,0.050,0.048,0.045,0.043,0.040)) `
        -SubscriptionGrowth (Decimals @(0.050,0.050,0.045,0.045,0.050,0.048,0.045,0.043,0.040)) `
        -EbitdaMargin (Decimals @(0.390,0.398,0.405,0.411,0.416,0.419,0.421,0.422,0.423,0.423)) `
        -DARatio (Decimals @(0.197,0.176,0.157,0.140,0.125,0.113,0.103,0.095,0.088,0.083)) `
        -CapexRatio (Decimals @(0.109,0.110,0.111,0.112,0.113,0.114,0.116,0.117,0.119,0.120)) `
        -OtherReinvestRatio (Decimals @(0.037,0.037,0.037,0.038,0.038,0.039,0.039,0.040,0.040,0.040)) `
        -SBCratio (Decimals @(0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028)) `
        -InterestRate $interest -TerminalGrowth 0.04 -WcOnGrossChange 0.03 -TaxRate $tax -NciRate $nci),
    (New-Outcome -Id 'O3' -Name 'TFS Reset' -Probability 0.10 `
        -P1Volume 240 -P1TFS 250 -P1Subscription 450 `
        -VolumeGrowth (Decimals @(0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040)) `
        -SpreadBps (Decimals @(62.0,62.0,62.0,62.0,62.0,61.9,61.8,61.7,61.6,61.5)) `
        -TFSGrowth (Decimals @(0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040)) `
        -SubscriptionGrowth (Decimals @(0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040)) `
        -EbitdaMargin (Decimals @(0.300,0.315,0.330,0.345,0.355,0.365,0.375,0.385,0.395,0.400)) `
        -DARatio (Decimals @(0.228,0.205,0.183,0.164,0.148,0.133,0.120,0.108,0.097,0.090)) `
        -CapexRatio (Decimals @(0.112,0.114,0.116,0.118,0.120,0.122,0.124,0.126,0.128,0.130)) `
        -OtherReinvestRatio (Decimals @(0.040,0.041,0.042,0.043,0.044,0.045,0.046,0.047,0.048,0.050)) `
        -SBCratio (Decimals @(0.040,0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031)) `
        -InterestRate $interest -TerminalGrowth 0.035 -WcOnGrossChange 0.035 -TaxRate $tax -NciRate $nci),
    (New-Outcome -Id 'O4' -Name 'Core Erosion' -Probability 0.20 `
        -P1Volume 245 -P1TFS 480 -P1Subscription 420 `
        -VolumeGrowth (Decimals @(0.020,0.020,0.020,0.020,0.022,0.023,0.024,0.025,0.025)) `
        -SpreadBps (Decimals @(59.5,59.0,58.5,58.0,57.5,57.2,57.0,56.8,56.6,56.5)) `
        -TFSGrowth (Decimals @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)) `
        -SubscriptionGrowth (Decimals @(-0.010,0.000,0.005,0.010,0.012,0.014,0.016,0.018,0.020)) `
        -EbitdaMargin (Decimals @(0.250,0.260,0.270,0.280,0.290,0.305,0.320,0.335,0.347,0.355)) `
        -DARatio (Decimals @(0.212,0.195,0.178,0.163,0.150,0.138,0.127,0.117,0.105,0.095)) `
        -CapexRatio (Decimals @(0.110,0.112,0.114,0.116,0.118,0.120,0.123,0.125,0.128,0.130)) `
        -OtherReinvestRatio (Decimals @(0.040,0.041,0.042,0.043,0.044,0.045,0.046,0.047,0.048,0.050)) `
        -SBCratio (Decimals @(0.040,0.040,0.039,0.039,0.038,0.037,0.036,0.035,0.034,0.033)) `
        -InterestRate $interest -TerminalGrowth 0.03 -WcOnGrossChange 0.03 -TaxRate $tax -NciRate $nci)
)

function Get-PreferredDividend([int]$Period) {
    if ($Period -eq 1) { return [decimal]61 }
    if ($Period -eq 2) { return [decimal]29 }
    return [decimal]0
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = 1
    1..$Period | ForEach-Object { $Factor = $Factor * (1 + $Rate) }
    return $Factor
}

function Calculate-DCF {
    param(
        [object]$Outcome,
        [switch]$ZeroNetBorrowing,
        [decimal]$DiscountRate = $r,
        [switch]$HoldPreFade
    )

    $Rows = @()
    [decimal]$Volume = $Outcome.P1Volume
    [decimal]$TFS = $Outcome.P1TFS
    [decimal]$Subscription = $Outcome.P1Subscription
    [decimal]$Debt = $OpeningDebt
    [decimal]$IC = $OpeningInvestedCapital
    [decimal]$NWC = $OpeningNWC
    [decimal]$Productive = $OpeningProductiveAssets
    [decimal]$PriorGross = $StartGrossRevenue
    [decimal]$PVExplicit = 0
    [decimal]$PVExplicitPreFin = 0
    [decimal]$Year5Growth = 0

    for ($i=0; $i -lt 10; $i++) {
        $Period = $i + 1
        if ($i -gt 0) {
            if ($HoldPreFade -and $Period -gt 5) {
                $Volume = $Volume * (1 + $Year5Growth)
                $TFS = $TFS * (1 + $Year5Growth)
                $Subscription = $Subscription * (1 + $Year5Growth)
            } else {
                $Volume = $Volume * (1 + $Outcome.VolumeGrowth[$i-1])
                $TFS = $TFS * (1 + $Outcome.TFSGrowth[$i-1])
                $Subscription = $Subscription * (1 + $Outcome.SubscriptionGrowth[$i-1])
            }
        }
        [decimal]$Spread = $Outcome.SpreadBps[$i]
        if ($HoldPreFade -and $Period -gt 5) { $Spread = $Outcome.SpreadBps[4] }
        [decimal]$PaymentsNet = $Volume * $Spread / 10
        [decimal]$NetworkFees = $Volume * $NetworkYieldBps / 10
        [decimal]$GRLNF = $PaymentsNet + $TFS + $Subscription
        [decimal]$GrossRevenue = $GRLNF + $NetworkFees
        if ($Period -eq 5) {
            [decimal]$PriorGRLNFForGrowth = $Rows[3].GRLNF
            $Year5Growth = $GRLNF / $PriorGRLNFForGrowth - 1
        }

        [decimal]$EbitdaMargin = $Outcome.EbitdaMargin[$i]
        [decimal]$DARatio = $Outcome.DARatio[$i]
        [decimal]$CapexRatio = $Outcome.CapexRatio[$i]
        [decimal]$OtherRatio = $Outcome.OtherReinvestRatio[$i]
        [decimal]$SBCRatio = $Outcome.SBCratio[$i]
        if ($HoldPreFade -and $Period -gt 5) {
            $EbitdaMargin = $Outcome.EbitdaMargin[4]
            $DARatio = $Outcome.DARatio[4]
            $CapexRatio = $Outcome.CapexRatio[4]
            $OtherRatio = $Outcome.OtherReinvestRatio[4]
            $SBCRatio = $Outcome.SBCratio[4]
        }

        [decimal]$EBITDA = $GRLNF * $EbitdaMargin
        [decimal]$DA = $GRLNF * $DARatio
        [decimal]$EBIT = $EBITDA - $DA
        [decimal]$Interest = $Debt * $Outcome.InterestRate[$i]
        [decimal]$PBT = $EBIT - $Interest
        [decimal]$Tax = 0
        if ($PBT -gt 0) { $Tax = $PBT * $Outcome.TaxRate[$i] }
        [decimal]$NetIncome = $PBT - $Tax
        [decimal]$NCI = 0
        if ($NetIncome -gt 0) { $NCI = $NetIncome * $Outcome.NciRate[$i] }
        [decimal]$PreferredDividend = Get-PreferredDividend $Period
        [decimal]$CommonNI = $NetIncome - $NCI - $PreferredDividend

        [decimal]$Capex = $GRLNF * $CapexRatio
        [decimal]$WCInvestment = ($GrossRevenue - $PriorGross) * $Outcome.WcOnGrossChange
        [decimal]$OtherReinvestment = $GRLNF * $OtherRatio
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = 0
        if (-not $ZeroNetBorrowing) { $NetBorrowing = $L * $NetInvestment }
        [decimal]$PreFinOwnerCash = $CommonNI + $DA - $Capex - $WCInvestment - $OtherReinvestment
        [decimal]$OwnerCash = $PreFinOwnerCash + $NetBorrowing
        [decimal]$SBC = $GRLNF * $SBCRatio

        [decimal]$OpeningIC = $IC
        [decimal]$OpeningDebtForRow = $Debt
        $NWC = $NWC + $WCInvestment
        $Productive = $Productive + $Capex + $OtherReinvestment - $DA
        $IC = $OpeningOperatingCash + $NWC + $Productive + $OpeningGoodwill + $OpeningOtherNetOperatingAssets
        $Debt = $Debt + $NetBorrowing
        [decimal]$EquityOtherFunding = $IC - $Debt

        [decimal]$DF = Get-DiscountFactor $DiscountRate $Period
        [decimal]$PV = $OwnerCash / $DF
        [decimal]$PVPreFin = $PreFinOwnerCash / $DF
        $PVExplicit += $PV
        $PVExplicitPreFin += $PVPreFin

        $Rows += [pscustomobject]@{
            Period=$Period; EndDate=(Get-Date '2026-11-15').AddYears($Period).ToString('yyyy-MM-dd');
            Volume=$Volume; SpreadBps=$Spread; PaymentsNet=$PaymentsNet; TFS=$TFS;
            Subscription=$Subscription; GRLNF=$GRLNF; NetworkFees=$NetworkFees; GrossRevenue=$GrossRevenue;
            EbitdaMargin=$EbitdaMargin; EBITDA=$EBITDA; DA=$DA; EBIT=$EBIT; OpeningDebt=$OpeningDebtForRow;
            Interest=$Interest; PBT=$PBT; Tax=$Tax; NetIncome=$NetIncome; NCI=$NCI;
            PreferredDividend=$PreferredDividend; CommonNI=$CommonNI; SBC=$SBC; Capex=$Capex;
            WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment;
            NetBorrowing=$NetBorrowing; PreFinOwnerCash=$PreFinOwnerCash; OwnerCash=$OwnerCash;
            OpeningIC=$OpeningIC; OperatingCash=$OpeningOperatingCash; NWC=$NWC; ProductiveAssets=$Productive;
            Goodwill=$OpeningGoodwill; OtherNetOperatingAssets=$OpeningOtherNetOperatingAssets;
            InvestedCapital=$IC; Debt=$Debt; EquityOtherFunding=$EquityOtherFunding; DF=$DF; PV=$PV
        }
        $PriorGross = $GrossRevenue
    }

    $Y10 = $Rows[9]
    [decimal]$g = $Outcome.TerminalGrowth
    [decimal]$TerminalGRLNF = $Y10.GRLNF * (1 + $g)
    [decimal]$TerminalGrossRevenue = $Y10.GrossRevenue * (1 + $g)
    [decimal]$TerminalEBITDAMargin = $Y10.EbitdaMargin
    [decimal]$TerminalDARatio = $Outcome.DARatio[9]
    [decimal]$TerminalCapexRatio = $Outcome.CapexRatio[9]
    [decimal]$TerminalOtherRatio = $Outcome.OtherReinvestRatio[9]
    if ($HoldPreFade) {
        $TerminalEBITDAMargin = $Outcome.EbitdaMargin[4]
        $TerminalDARatio = $Outcome.DARatio[4]
        $TerminalCapexRatio = $Outcome.CapexRatio[4]
        $TerminalOtherRatio = $Outcome.OtherReinvestRatio[4]
    }
    [decimal]$TerminalEBITDA = $TerminalGRLNF * $TerminalEBITDAMargin
    [decimal]$TerminalDA = $TerminalGRLNF * $TerminalDARatio
    [decimal]$TerminalEBIT = $TerminalEBITDA - $TerminalDA
    [decimal]$TerminalInterest = $Y10.Debt * $Outcome.InterestRate[9]
    [decimal]$TerminalPBT = $TerminalEBIT - $TerminalInterest
    [decimal]$TerminalTax = 0
    if ($TerminalPBT -gt 0) { $TerminalTax = $TerminalPBT * $Outcome.TaxRate[9] }
    [decimal]$TerminalNI = $TerminalPBT - $TerminalTax
    [decimal]$TerminalNCI = 0
    if ($TerminalNI -gt 0) { $TerminalNCI = $TerminalNI * $Outcome.NciRate[9] }
    [decimal]$TerminalCommonNI = $TerminalNI - $TerminalNCI
    [decimal]$TerminalCapex = $TerminalGRLNF * $TerminalCapexRatio
    [decimal]$TerminalWC = ($TerminalGrossRevenue - $Y10.GrossRevenue) * $Outcome.WcOnGrossChange
    [decimal]$TerminalOther = $TerminalGRLNF * $TerminalOtherRatio
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWC + $TerminalOther
    [decimal]$TerminalNetBorrowing = 0
    if (-not $ZeroNetBorrowing) { $TerminalNetBorrowing = $L * $TerminalNetInvestment }
    [decimal]$TerminalPreFinOCF = $TerminalCommonNI + $TerminalDA - $TerminalCapex - $TerminalWC - $TerminalOther
    [decimal]$TerminalOCF = $TerminalPreFinOCF + $TerminalNetBorrowing
    [decimal]$TerminalNOPAT = $TerminalEBIT * (1 - $Outcome.TaxRate[9])
    [decimal]$ReinvestmentRate = $TerminalNetInvestment / $TerminalNOPAT
    [decimal]$MarginalROC = $g / $ReinvestmentRate
    [decimal]$TerminalIC = $Y10.InvestedCapital + $TerminalNetInvestment
    [decimal]$BalanceSheetROIC = $TerminalNOPAT / (($Y10.InvestedCapital + $TerminalIC) / 2)

    [decimal]$TV = $TerminalOCF / ($DiscountRate - $g)
    [decimal]$TVPreFin = $TerminalPreFinOCF / ($DiscountRate - $g)
    [decimal]$DF10 = Get-DiscountFactor $DiscountRate 10
    [decimal]$PVTV = $TV / $DF10
    [decimal]$PVTVPreFin = $TVPreFin / $DF10
    [decimal]$PVOperations = $PVExplicit + $PVTV
    [decimal]$PVOperationsPreFin = $PVExplicitPreFin + $PVTVPreFin
    [decimal]$UnflooredEquity = $PVOperations + $ExcessAssets - $PreferredClaim - $TRAClaim - $ContingentClaim
    [decimal]$UnflooredEquityPreFin = $PVOperationsPreFin + $ExcessAssets - $PreferredClaim - $TRAClaim - $ContingentClaim
    [decimal]$PerShare = $UnflooredEquity / $Shares
    [decimal]$PerSharePreFin = $UnflooredEquityPreFin / $Shares
    if ($PerShare -lt 0) { $PerShare = 0 }
    if ($PerSharePreFin -lt 0) { $PerSharePreFin = 0 }

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$Rows; PVExplicit=$PVExplicit; PVTV=$PVTV; TV=$TV;
        PVOperations=$PVOperations; UnflooredEquity=$UnflooredEquity; PerShare=$PerShare;
        PVOperationsPreFin=$PVOperationsPreFin; UnflooredEquityPreFin=$UnflooredEquityPreFin;
        PerSharePreFin=$PerSharePreFin; TerminalGRLNF=$TerminalGRLNF;
        TerminalGrossRevenue=$TerminalGrossRevenue; TerminalEBITDAMargin=$TerminalEBITDAMargin;
        TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex; TerminalWC=$TerminalWC;
        TerminalOther=$TerminalOther; TerminalNetInvestment=$TerminalNetInvestment;
        TerminalNetBorrowing=$TerminalNetBorrowing; TerminalCommonNI=$TerminalCommonNI;
        TerminalPreFinOCF=$TerminalPreFinOCF; TerminalOCF=$TerminalOCF;
        TerminalNOPAT=$TerminalNOPAT; ReinvestmentRate=$ReinvestmentRate;
        MarginalROC=$MarginalROC; TerminalIC=$TerminalIC; BalanceSheetROIC=$BalanceSheetROIC;
        DiscountRate=$DiscountRate; TerminalGrowth=$g
    }
}

function Calculate-Restructuring {
    param([decimal]$DiscountRate = $r)
    [decimal[]]$Margins = Decimals @(0.12,0.10,0.08,0.06,0.04)
    [decimal[]]$DARatios = Decimals @(0.22,0.20,0.18,0.16,0.14)
    [decimal[]]$CapexRatios = Decimals @(0.10,0.09,0.08,0.07,0.06)
    [decimal[]]$OtherRatios = Decimals @(0.04,0.04,0.035,0.03,0.025)
    [decimal[]]$Rates = Decimals @(0.065,0.070,0.080,0.090,0.100)
    [decimal]$GRLNF = $StartGRLNF * [decimal]0.75
    [decimal]$GrossRevenue = $StartGrossRevenue * [decimal]0.75
    [decimal]$Debt = $OpeningDebt
    [decimal]$PVFunding = 0
    $Rows = @()
    for ($i=0; $i -lt 5; $i++) {
        $Period=$i+1
        [decimal]$EBITDA=$GRLNF*$Margins[$i]
        [decimal]$DA=$GRLNF*$DARatios[$i]
        [decimal]$EBIT=$EBITDA-$DA
        [decimal]$Interest=$Debt*$Rates[$i]
        [decimal]$PBT=$EBIT-$Interest
        [decimal]$CommonNI=$PBT-(Get-PreferredDividend $Period)
        [decimal]$Capex=$GRLNF*$CapexRatios[$i]
        [decimal]$WC=0
        if($i -eq 0){$WC=($GrossRevenue-$StartGrossRevenue)*[decimal]0.03}
        [decimal]$Other=$GRLNF*$OtherRatios[$i]
        [decimal]$OwnerCash=$CommonNI+$DA-$Capex-$WC-$Other
        [decimal]$DF=Get-DiscountFactor $DiscountRate $Period
        $PVFunding += $OwnerCash/$DF
        $Rows += [pscustomobject]@{Period=$Period;EndDate=(Get-Date '2026-11-15').AddYears($Period).ToString('yyyy-MM-dd');GRLNF=$GRLNF;GrossRevenue=$GrossRevenue;EBITDA=$EBITDA;DA=$DA;Interest=$Interest;CommonNI=$CommonNI;Capex=$Capex;WCInvestment=$WC;OtherReinvestment=$Other;NetBorrowing=[decimal]0;OwnerCash=$OwnerCash;PV=$OwnerCash/$DF}
    }
    [decimal]$Recovery=0
    $PostEvent=@()
    [decimal]$PostGRLNF=$GRLNF
    for($p=6;$p -le 10;$p++){
        $PostGRLNF=$PostGRLNF*[decimal]1.02
        $PostEvent += [pscustomobject]@{Period=$p;EndDate=(Get-Date '2026-11-15').AddYears($p).ToString('yyyy-MM-dd');PostEventGRLNF=$PostGRLNF;CurrentCommonShare=[decimal]0}
    }
    [decimal]$Unfloored=$PVFunding+$ExcessAssets-$PreferredClaim-$TRAClaim-$ContingentClaim+$Recovery
    [decimal]$PerShare=$Unfloored/$Shares
    if($PerShare -lt 0){$PerShare=0}
    return [pscustomobject]@{Rows=$Rows;PostEvent=$PostEvent;PVFunding=$PVFunding;Recovery=$Recovery;UnflooredEquity=$Unfloored;PerShare=$PerShare}
}

$Results = @{}
foreach($o in $Outcomes) {
    $base = Calculate-DCF -Outcome $o
    $zero = Calculate-DCF -Outcome $o -ZeroNetBorrowing
    $low = Calculate-DCF -Outcome $o -DiscountRate ($r - [decimal]0.01)
    $high = Calculate-DCF -Outcome $o -DiscountRate ($r + [decimal]0.01)
    $hold = Calculate-DCF -Outcome $o -HoldPreFade
    $Results[$o.Id] = [pscustomobject]@{Base=$base;Zero=$zero;LowRate=$low;HighRate=$high;Hold=$hold}
}
$Restructuring = Calculate-Restructuring

[decimal]$ProbabilitySum=0
[decimal]$WeightedValue=0
[decimal]$WeightedZeroNB=0
[decimal]$WeightedLowRate=0
[decimal]$WeightedHighRate=0
[decimal]$WeightedHold=0
foreach($o in $Outcomes){$ProbabilitySum+=$o.Probability;$WeightedValue+=$o.Probability*$Results[$o.Id].Base.PerShare}
$Outcomes | ForEach-Object {
    $WeightedZeroNB += $_.Probability*$Results[$_.Id].Zero.PerShare
    $WeightedLowRate += $_.Probability*$Results[$_.Id].LowRate.PerShare
    $WeightedHighRate += $_.Probability*$Results[$_.Id].HighRate.PerShare
    $WeightedHold += $_.Probability*$Results[$_.Id].Hold.PerShare
}
$ProbabilitySum += [decimal]0.03
$WeightedValue += [decimal]0.03*$Restructuring.PerShare
if([math]::Abs([double]($ProbabilitySum-1)) -gt 0.000000001){throw "Probability sum failed: $ProbabilitySum"}

Write-Output "DECIMAL TEST: 1.10 * 1.10 = $Known"
Write-Output "RATE: Treasury=$Treasury10Y ERP=$ImpliedERP r=$r"
Write-Output "OPENING: IC=$OpeningInvestedCapital Debt=$OpeningDebt L=$L Shares=$Shares Excess=$ExcessAssets"
Write-Output "START: spread_bps=$StartSpreadBps network_yield_bps=$NetworkYieldBps GRLNF=$StartGRLNF gross_revenue=$StartGrossRevenue"
foreach($o in $Outcomes){
    $res=$Results[$o.Id]
    Write-Output ""
    Write-Output ("{0} {1}: per_share={2:N4}; zero_net_borrowing={3:N4}; rate-100bp={4:N4}; rate+100bp={5:N4}; hold_prefade={6:N4}; unfloored_equity={7:N2}" -f $o.Id,$o.Name,$res.Base.PerShare,$res.Zero.PerShare,$res.LowRate.PerShare,$res.HighRate.PerShare,$res.Hold.PerShare,$res.Base.UnflooredEquity)
    Write-Output "INCOME AND OWNER CASH"
    $res.Base.Rows | Select-Object Period,EndDate,Volume,SpreadBps,PaymentsNet,TFS,Subscription,GRLNF,GrossRevenue,EbitdaMargin,EBITDA,DA,EBIT,OpeningDebt,Interest,Tax,CommonNI,SBC,Capex,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,PreFinOwnerCash,OwnerCash,PV | Format-Table -AutoSize | Out-String -Width 360 | Write-Output
    Write-Output "OPERATING BALANCE SHEET"
    $res.Base.Rows | Select-Object Period,EndDate,OperatingCash,NWC,ProductiveAssets,Goodwill,OtherNetOperatingAssets,InvestedCapital,Debt,EquityOtherFunding | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
    Write-Output ("TERMINAL: GRLNF={0:N2}; gross_revenue={1:N2}; EBITDA_margin={2:P2}; DA={3:N2}; capex={4:N2}; WC={5:N2}; other_reinvest={6:N2}; net_invest={7:N2}; net_borrow={8:N2}; common_NI={9:N2}; prefin_OCF={10:N2}; OCF={11:N2}; reinvest_rate={12:P2}; marginal_ROC={13:P2}; BS_ROIC={14:P2}; terminal_IC={15:N2}; TV={16:N2}; PV_TV={17:N2}" -f $res.Base.TerminalGRLNF,$res.Base.TerminalGrossRevenue,$res.Base.TerminalEBITDAMargin,$res.Base.TerminalDA,$res.Base.TerminalCapex,$res.Base.TerminalWC,$res.Base.TerminalOther,$res.Base.TerminalNetInvestment,$res.Base.TerminalNetBorrowing,$res.Base.TerminalCommonNI,$res.Base.TerminalPreFinOCF,$res.Base.TerminalOCF,$res.Base.ReinvestmentRate,$res.Base.MarginalROC,$res.Base.BalanceSheetROIC,$res.Base.TerminalIC,$res.Base.TV,$res.Base.PVTV)
}
Write-Output "`nO5 Capital Restructuring"
$Restructuring.Rows | Format-Table -AutoSize | Out-String -Width 280 | Write-Output
$Restructuring.PostEvent | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ("O5: PV_owner_funding={0:N2}; recovery={1:N2}; unfloored_equity={2:N2}; per_share={3:N4}" -f $Restructuring.PVFunding,$Restructuring.Recovery,$Restructuring.UnflooredEquity,$Restructuring.PerShare)
Write-Output "PROBABILITY SUM=$ProbabilitySum WEIGHTED PER SHARE=$WeightedValue WEIGHTED_ZERO_NB=$WeightedZeroNB WEIGHTED_RATE_MINUS_100=$WeightedLowRate WEIGHTED_RATE_PLUS_100=$WeightedHighRate WEIGHTED_HOLD_PREFADE=$WeightedHold"

[decimal]$GuidanceGRLNFMid=2455
[decimal]$Q3AnnualizedGRLNF=648*4
[decimal]$P1ManagementFramework=$GuidanceGRLNFMid*[decimal]1.065
Write-Output "PERIOD 1 COMPARISONS: guidance_mid=$GuidanceGRLNFMid q3_annualized=$Q3AnnualizedGRLNF management_framework=$P1ManagementFramework"
foreach($o in $Outcomes){
    $p1=$Results[$o.Id].Base.Rows[0]
    Write-Output ("{0}: GRLNF={1:N2}; vs_guidance={2:P2}; vs_runrate={3:P2}; vs_framework={4:P2}; EBITDA_margin={5:P2}; capex={6:N2}; DA={7:N2}; tax={8:N2}" -f $o.Id,$p1.GRLNF,($p1.GRLNF/$GuidanceGRLNFMid-1),($p1.GRLNF/$Q3AnnualizedGRLNF-1),($p1.GRLNF/$P1ManagementFramework-1),$p1.EbitdaMargin,$p1.Capex,$p1.DA,$p1.Tax)
}
Write-Output ("O5: GRLNF={0:N2}; vs_guidance={1:P2}; vs_runrate={2:P2}; vs_framework={3:P2}; EBITDA_margin={4:P2}; capex={5:N2}; DA={6:N2}; tax=0.00" -f $Restructuring.Rows[0].GRLNF,($Restructuring.Rows[0].GRLNF/$GuidanceGRLNFMid-1),($Restructuring.Rows[0].GRLNF/$Q3AnnualizedGRLNF-1),($Restructuring.Rows[0].GRLNF/$P1ManagementFramework-1),([decimal]0.12),$Restructuring.Rows[0].Capex,$Restructuring.Rows[0].DA)

# Period 1 timing bridge. FY2026 midpoint less 9M actual gives Q4 guide; 46/92 remains after valuation.
[decimal]$Q4Guide=2455-1821
[decimal]$Q4Remaining=$Q4Guide*[decimal]46/[decimal]92
[decimal]$Q1Weight=[decimal]549/[decimal]2455
[decimal]$Q2Weight=[decimal]624/[decimal]2455
[decimal]$Q3Weight=[decimal]648/[decimal]2455
[decimal]$Q4StubWeight=([decimal]634/[decimal]2455)*[decimal]46/[decimal]92
[decimal]$IncludedFY27Weight=$Q1Weight+$Q2Weight+$Q3Weight+$Q4StubWeight
Write-Output "PERIOD 1 TIMING BRIDGE: Q4_2026_remaining=$Q4Remaining included_FY27_weight=$IncludedFY27Weight"
foreach($id in @('O1','O2','O3','O4')){
    [decimal]$P1=$Results[$id].Base.Rows[0].GRLNF
    [decimal]$FY27=($P1-$Q4Remaining)/$IncludedFY27Weight
    Write-Output ("{0}: rest_Q4_2026={1:N2}; Q1_2027={2:N2}; Q2_2027={3:N2}; Q3_2027={4:N2}; first_46d_Q4_2027={5:N2}; total={6:N2}; implied_FY27={7:N2}" -f $id,$Q4Remaining,($FY27*$Q1Weight),($FY27*$Q2Weight),($FY27*$Q3Weight),($FY27*$Q4StubWeight),$P1,$FY27)
}
[decimal]$O5P1=$Restructuring.Rows[0].GRLNF
[decimal]$O5FY27=($O5P1-$Q4Remaining)/$IncludedFY27Weight
Write-Output ("O5: rest_Q4_2026={0:N2}; Q1_2027={1:N2}; Q2_2027={2:N2}; Q3_2027={3:N2}; first_46d_Q4_2027={4:N2}; total={5:N2}; implied_FY27={6:N2}" -f $Q4Remaining,($O5FY27*$Q1Weight),($O5FY27*$Q2Weight),($O5FY27*$Q3Weight),($O5FY27*$Q4StubWeight),$O5P1,$O5FY27)
