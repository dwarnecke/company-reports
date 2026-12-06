# Shift4 Payments (FOUR) refute-stage independent recomputation
# Valuation date: 2026-11-15
# Units: USD millions except volume (USD billions), rates, and per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independently restated inputs from the filed data and the model-stage assumption register.
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[decimal]$LegacyShares = 77.841368
[decimal]$PreferredOutstanding = 10.253296
[decimal]$MinimumConversionRate = 0.9780
[decimal]$MaximumConversionRate = 1.2224
[decimal]$MidConversionRate = ($MinimumConversionRate + $MaximumConversionRate) / 2
[decimal]$MinimumConvertedShares = $PreferredOutstanding * $MinimumConversionRate
[decimal]$MaximumConvertedShares = $PreferredOutstanding * $MaximumConversionRate
[decimal]$CorrectedShares = $LegacyShares + ($PreferredOutstanding * $MidConversionRate)
[decimal]$MinimumTotalShares = $LegacyShares + $MinimumConvertedShares
[decimal]$MaximumTotalShares = $LegacyShares + $MaximumConvertedShares
[decimal]$ExcessAssets = 742
[decimal]$TRAClaim = 227
[decimal]$ContingentClaim = 15
[decimal]$LegacyPreferredClaim = $PreferredOutstanding * 100
[decimal]$OpeningDebt = 5539
[decimal]$OpeningOperatingCash = 500
[decimal]$OpeningNWC = 740 + 127 - 648 - 270
[decimal]$OpeningProductive = 265 + 42 + 55 + 2764 + 109
[decimal]$OpeningGoodwill = 2739
[decimal]$OpeningOtherOperating = (720 - 710) + (589 - 458) + (78 - 37) - (16 + 41)
[decimal]$OpeningIC = $OpeningOperatingCash + $OpeningNWC + $OpeningProductive + $OpeningGoodwill + $OpeningOtherOperating
[decimal]$L = $OpeningDebt / $OpeningIC

# TTM baseline: FY2025 + 9M2026 - 9M2025.
$Baseline = [ordered]@{
    GrossRevenue = [pscustomobject]@{FY=[decimal]4180; CYTD=[decimal]3735; PYTD=[decimal]2991}
    CommonNetIncome = [pscustomobject]@{FY=[decimal]79; CYTD=[decimal]28; PYTD=[decimal]54}
    DA = [pscustomobject]@{FY=[decimal]432; CYTD=[decimal]403; PYTD=[decimal]298}
    Capex = [pscustomobject]@{FY=[decimal]234; CYTD=[decimal]203; PYTD=[decimal]166}
    WorkingCapitalInvestment = [pscustomobject]@{FY=[decimal]6; CYTD=[decimal]40; PYTD=[decimal]18}
    SBC = [pscustomobject]@{FY=[decimal]82; CYTD=[decimal]66; PYTD=[decimal]57}
}

[decimal]$StartVolume = 237
[decimal]$StartTFS = 483
[decimal]$StartSubscription = 459
[decimal]$StartPayments = 1489
[decimal]$StartGRLNF = $StartPayments + $StartTFS + $StartSubscription
[decimal]$StartGross = 4924
[decimal]$NetworkYieldBps = [decimal]2493 / ($StartVolume * 1000) * 10000

function D([string]$Text) {
    return @($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = 1
    for ($i = 1; $i -le $Period; $i++) { $Factor *= (1 + $Rate) }
    return $Factor
}

function New-Case {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$P1Volume, [decimal]$P1TFS, [decimal]$P1Subscription,
        [decimal[]]$VolumeGrowth, [decimal[]]$Spread, [decimal[]]$TFSGrowth,
        [decimal[]]$SubscriptionGrowth, [decimal[]]$Margin, [decimal[]]$DA,
        [decimal[]]$Capex, [decimal[]]$Other, [decimal[]]$Interest,
        [decimal[]]$Tax, [decimal[]]$NCI, [decimal]$WC, [decimal]$Growth
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; P1Volume=$P1Volume;
        P1TFS=$P1TFS; P1Subscription=$P1Subscription; VolumeGrowth=$VolumeGrowth;
        Spread=$Spread; TFSGrowth=$TFSGrowth; SubscriptionGrowth=$SubscriptionGrowth;
        Margin=$Margin; DA=$DA; Capex=$Capex; Other=$Other; Interest=$Interest;
        Tax=$Tax; NCI=$NCI; WC=$WC; Growth=$Growth
    }
}

$Tax = D '0.26,0.26,0.255,0.25,0.25,0.25,0.25,0.25,0.25,0.25'
$NCI = D '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
$Interest = D '0.058,0.060,0.060,0.060,0.060,0.061,0.0625,0.0625,0.0625,0.0625'

$Cases = @(
    (New-Case 'O1' 'Integrated Flywheel' 0.23 270 530 470 `
        (D '0.11,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06') `
        (D '63.5,63.7,63.9,64.1,64.3,64.4,64.4,64.3,64.2,64.0') `
        (D '0.12,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06') `
        (D '0.10,0.09,0.08,0.07,0.075,0.07,0.065,0.06,0.055') `
        (D '0.405,0.420,0.435,0.450,0.462,0.468,0.472,0.475,0.477,0.478') `
        (D '0.192,0.170,0.148,0.128,0.112,0.100,0.091,0.084,0.079,0.075') `
        (D '0.111,0.110,0.109,0.108,0.108,0.108,0.109,0.109,0.110,0.110') `
        (D '0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030') `
        $Interest $Tax $NCI 0.03 0.04),
    (New-Case 'O2' 'Federated Durability' 0.44 260 510 470 `
        (D '0.075,0.070,0.065,0.060,0.052,0.050,0.047,0.044,0.040') `
        (D '63.0,63.0,63.0,63.0,63.0,62.9,62.8,62.7,62.6,62.5') `
        (D '0.060,0.055,0.050,0.045,0.050,0.048,0.045,0.043,0.040') `
        (D '0.050,0.050,0.045,0.045,0.050,0.048,0.045,0.043,0.040') `
        (D '0.390,0.398,0.405,0.411,0.416,0.419,0.421,0.422,0.423,0.423') `
        (D '0.197,0.176,0.157,0.140,0.125,0.113,0.103,0.095,0.088,0.083') `
        (D '0.109,0.110,0.111,0.112,0.113,0.114,0.116,0.117,0.119,0.120') `
        (D '0.037,0.037,0.037,0.038,0.038,0.039,0.039,0.040,0.040,0.040') `
        $Interest $Tax $NCI 0.03 0.04),
    (New-Case 'O3' 'TFS Reset' 0.10 240 250 450 `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '62.0,62.0,62.0,62.0,62.0,61.9,61.8,61.7,61.6,61.5') `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '0.300,0.315,0.330,0.345,0.355,0.365,0.375,0.385,0.395,0.400') `
        (D '0.228,0.205,0.183,0.164,0.148,0.133,0.120,0.108,0.097,0.090') `
        (D '0.112,0.114,0.116,0.118,0.120,0.122,0.124,0.126,0.128,0.130') `
        (D '0.040,0.041,0.042,0.043,0.044,0.045,0.046,0.047,0.048,0.050') `
        $Interest $Tax $NCI 0.035 0.035),
    (New-Case 'O4' 'Core Erosion' 0.20 245 480 420 `
        (D '0.020,0.020,0.020,0.020,0.022,0.023,0.024,0.025,0.025') `
        (D '59.5,59.0,58.5,58.0,57.5,57.2,57.0,56.8,56.6,56.5') `
        (D '0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025') `
        (D '-0.010,0.000,0.005,0.010,0.012,0.014,0.016,0.018,0.020') `
        (D '0.250,0.260,0.270,0.280,0.290,0.305,0.320,0.335,0.347,0.355') `
        (D '0.212,0.195,0.178,0.163,0.150,0.138,0.127,0.117,0.105,0.095') `
        (D '0.110,0.112,0.114,0.116,0.118,0.120,0.123,0.125,0.128,0.130') `
        (D '0.040,0.041,0.042,0.043,0.044,0.045,0.046,0.047,0.048,0.050') `
        $Interest $Tax $NCI 0.03 0.03)
)

function Preferred-Dividend([int]$Period) {
    if ($Period -eq 1) { return [decimal]61 }
    if ($Period -eq 2) { return [decimal]29 }
    return [decimal]0
}

function Recompute-Case([object]$Case, [switch]$NoNetBorrowing, [switch]$HoldPreFade) {
    [decimal]$Volume = $Case.P1Volume
    [decimal]$TFS = $Case.P1TFS
    [decimal]$Subscription = $Case.P1Subscription
    [decimal]$PriorGross = $StartGross
    [decimal]$Debt = $OpeningDebt
    [decimal]$IC = $OpeningIC
    [decimal]$NWC = $OpeningNWC
    [decimal]$Productive = $OpeningProductive
    [decimal]$PVExplicit = 0
    [decimal]$PVExplicitPreFin = 0
    [decimal]$MaxBalanceError = 0
    [decimal]$Year5Growth = 0
    $Rows = @()

    for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        if ($p -gt 1) {
            if ($HoldPreFade -and $p -gt 5) {
                $Volume *= (1 + $Year5Growth)
                $TFS *= (1 + $Year5Growth)
                $Subscription *= (1 + $Year5Growth)
            } else {
                $Volume *= (1 + $Case.VolumeGrowth[$p - 2])
                $TFS *= (1 + $Case.TFSGrowth[$p - 2])
                $Subscription *= (1 + $Case.SubscriptionGrowth[$p - 2])
            }
        }
        [decimal]$Spread = $Case.Spread[$i]
        if ($HoldPreFade -and $p -gt 5) { $Spread = $Case.Spread[4] }
        [decimal]$Payments = $Volume * $Spread / 10
        [decimal]$NetworkFees = $Volume * $NetworkYieldBps / 10
        [decimal]$GRLNF = $Payments + $TFS + $Subscription
        [decimal]$Gross = $GRLNF + $NetworkFees
        if ($p -eq 5) { $Year5Growth = $GRLNF / $Rows[3].GRLNF - 1 }
        [int]$RatioIndex = $i
        if ($HoldPreFade -and $p -gt 5) { $RatioIndex = 4 }
        [decimal]$EBITDA = $GRLNF * $Case.Margin[$RatioIndex]
        [decimal]$DA = $GRLNF * $Case.DA[$RatioIndex]
        [decimal]$EBIT = $EBITDA - $DA
        [decimal]$InterestExpense = $Debt * $Case.Interest[$i]
        [decimal]$PBT = $EBIT - $InterestExpense
        [decimal]$TaxExpense = 0
        if ($PBT -gt 0) { $TaxExpense = $PBT * $Case.Tax[$i] }
        [decimal]$NetIncome = $PBT - $TaxExpense
        [decimal]$NCIExpense = 0
        if ($NetIncome -gt 0) { $NCIExpense = $NetIncome * $Case.NCI[$i] }
        [decimal]$CommonNI = $NetIncome - $NCIExpense - (Preferred-Dividend $p)
        [decimal]$Capex = $GRLNF * $Case.Capex[$RatioIndex]
        [decimal]$WCInvestment = ($Gross - $PriorGross) * $Case.WC
        [decimal]$Other = $GRLNF * $Case.Other[$RatioIndex]
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $Other
        [decimal]$NetBorrowing = 0
        if (-not $NoNetBorrowing) { $NetBorrowing = $L * $NetInvestment }
        [decimal]$OwnerCashPreFin = $CommonNI - $NetInvestment
        [decimal]$OwnerCash = $OwnerCashPreFin + $NetBorrowing
        [decimal]$Factor = Discount-Factor $Hurdle $p
        $PVExplicit += $OwnerCash / $Factor
        $PVExplicitPreFin += $OwnerCashPreFin / $Factor

        $NWC += $WCInvestment
        $Productive += $Capex + $Other - $DA
        $IC = $OpeningOperatingCash + $NWC + $Productive + $OpeningGoodwill + $OpeningOtherOperating
        $Debt += $NetBorrowing
        [decimal]$OtherFunding = $IC - $Debt
        [decimal]$BalanceError = [decimal][math]::Abs([double](($Debt + $OtherFunding) - $IC))
        if ($BalanceError -gt $MaxBalanceError) { $MaxBalanceError = $BalanceError }
        $Rows += [pscustomobject]@{Period=$p; GRLNF=$GRLNF; Gross=$Gross; EBITDA=$EBITDA; DA=$DA;
            EBIT=$EBIT; Interest=$InterestExpense; Tax=$TaxExpense; CommonNI=$CommonNI;
            Capex=$Capex; WC=$WCInvestment; Other=$Other; NetInvestment=$NetInvestment;
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; Debt=$Debt; IC=$IC}
        $PriorGross = $Gross
    }

    $Y10 = $Rows[9]
    [int]$TerminalRatioIndex = 9
    if ($HoldPreFade) { $TerminalRatioIndex = 4 }
    [decimal]$TerminalGRLNF = $Y10.GRLNF * (1 + $Case.Growth)
    [decimal]$TerminalGross = $Y10.Gross * (1 + $Case.Growth)
    [decimal]$TerminalDA = $TerminalGRLNF * $Case.DA[$TerminalRatioIndex]
    [decimal]$TerminalEBIT = ($TerminalGRLNF * $Case.Margin[$TerminalRatioIndex]) - $TerminalDA
    [decimal]$TerminalPBT = $TerminalEBIT - ($Y10.Debt * $Case.Interest[9])
    [decimal]$TerminalTax = 0
    if ($TerminalPBT -gt 0) { $TerminalTax = $TerminalPBT * $Case.Tax[9] }
    [decimal]$TerminalNI = $TerminalPBT - $TerminalTax
    [decimal]$TerminalNCI = 0
    if ($TerminalNI -gt 0) { $TerminalNCI = $TerminalNI * $Case.NCI[9] }
    [decimal]$TerminalCommonNI = $TerminalNI - $TerminalNCI
    [decimal]$TerminalCapex = $TerminalGRLNF * $Case.Capex[$TerminalRatioIndex]
    [decimal]$TerminalWC = ($TerminalGross - $Y10.Gross) * $Case.WC
    [decimal]$TerminalOther = $TerminalGRLNF * $Case.Other[$TerminalRatioIndex]
    [decimal]$TerminalInvestment = $TerminalCapex - $TerminalDA + $TerminalWC + $TerminalOther
    [decimal]$TerminalBorrowing = 0
    if (-not $NoNetBorrowing) { $TerminalBorrowing = $L * $TerminalInvestment }
    [decimal]$TerminalOwnerCash = $TerminalCommonNI - $TerminalInvestment + $TerminalBorrowing
    [decimal]$TerminalNOPAT = $TerminalEBIT * (1 - $Case.Tax[9])
    [decimal]$TV = $TerminalOwnerCash / ($Hurdle - $Case.Growth)
    [decimal]$DF10 = Discount-Factor $Hurdle 10
    [decimal]$PVTV = $TV / $DF10
    [decimal]$PVOperations = $PVExplicit + $PVTV

    # Legacy treatment and corrected mandatory-conversion treatment.
    [decimal]$LegacyEquity = $PVOperations + $ExcessAssets - $LegacyPreferredClaim - $TRAClaim - $ContingentClaim
    [decimal]$CorrectedEquity = $PVOperations + $ExcessAssets - $TRAClaim - $ContingentClaim
    [decimal]$LegacyPerShare = $LegacyEquity / $LegacyShares
    [decimal]$CorrectedPerShare = $CorrectedEquity / $CorrectedShares
    [decimal]$MinRatePerShare = $CorrectedEquity / $MinimumTotalShares
    [decimal]$MaxRatePerShare = $CorrectedEquity / $MaximumTotalShares
    if ($LegacyPerShare -lt 0) { $LegacyPerShare = 0 }
    if ($CorrectedPerShare -lt 0) { $CorrectedPerShare = 0 }
    if ($MinRatePerShare -lt 0) { $MinRatePerShare = 0 }
    if ($MaxRatePerShare -lt 0) { $MaxRatePerShare = 0 }

    # Stand-alone test: terminal marginal return capped at r, leaving all other model inputs unchanged.
    [decimal]$RequiredTerminalInvestment = $TerminalNOPAT * $Case.Growth / $Hurdle
    [decimal]$CappedBorrowing = 0
    if (-not $NoNetBorrowing) { $CappedBorrowing = $L * $RequiredTerminalInvestment }
    [decimal]$CappedTerminalCash = $TerminalCommonNI - $RequiredTerminalInvestment + $CappedBorrowing
    [decimal]$CappedPVOperations = $PVExplicit + (($CappedTerminalCash / ($Hurdle - $Case.Growth)) / $DF10)
    [decimal]$CappedLegacyEquity = $CappedPVOperations + $ExcessAssets - $LegacyPreferredClaim - $TRAClaim - $ContingentClaim
    [decimal]$CappedLegacyPerShare = $CappedLegacyEquity / $LegacyShares
    if ($CappedLegacyPerShare -lt 0) { $CappedLegacyPerShare = 0 }

    [pscustomobject]@{Case=$Case; Rows=$Rows; PVExplicit=$PVExplicit; PVTV=$PVTV; PVOperations=$PVOperations;
        LegacyPerShare=$LegacyPerShare; CorrectedPerShare=$CorrectedPerShare;
        MinRatePerShare=$MinRatePerShare; MaxRatePerShare=$MaxRatePerShare;
        TerminalCommonNI=$TerminalCommonNI; TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex;
        TerminalWC=$TerminalWC; TerminalOther=$TerminalOther; TerminalBorrowing=$TerminalBorrowing;
        TerminalOwnerCash=$TerminalOwnerCash; TerminalInvestment=$TerminalInvestment; TerminalNOPAT=$TerminalNOPAT;
        MarginalROC=$Case.Growth/($TerminalInvestment/$TerminalNOPAT);
        CappedLegacyPerShare=$CappedLegacyPerShare; MaxBalanceError=$MaxBalanceError}
}

function Recompute-Restructuring {
    [decimal[]]$Margins = D '0.12,0.10,0.08,0.06,0.04'
    [decimal[]]$DARatios = D '0.22,0.20,0.18,0.16,0.14'
    [decimal[]]$CapexRatios = D '0.10,0.09,0.08,0.07,0.06'
    [decimal[]]$OtherRatios = D '0.04,0.04,0.035,0.03,0.025'
    [decimal[]]$Rates = D '0.065,0.070,0.080,0.090,0.100'
    [decimal]$GRLNF = $StartGRLNF * 0.75
    [decimal]$Gross = $StartGross * 0.75
    [decimal]$PV = 0
    for ($p=1; $p -le 5; $p++) {
        $i=$p-1
        [decimal]$EBITDA=$GRLNF*$Margins[$i]
        [decimal]$DA=$GRLNF*$DARatios[$i]
        [decimal]$InterestExpense=$OpeningDebt*$Rates[$i]
        [decimal]$CommonNI=($EBITDA-$DA-$InterestExpense)-(Preferred-Dividend $p)
        [decimal]$WC=0
        if ($p -eq 1) { $WC=($Gross-$StartGross)*0.03 }
        [decimal]$OwnerCash=$CommonNI+$DA-($GRLNF*$CapexRatios[$i])-$WC-($GRLNF*$OtherRatios[$i])
        $PV += $OwnerCash/(Discount-Factor $Hurdle $p)
    }
    [decimal]$LegacyUnfloored=$PV+$ExcessAssets-$LegacyPreferredClaim-$TRAClaim-$ContingentClaim
    [decimal]$CorrectedUnfloored=$PV+$ExcessAssets-$TRAClaim-$ContingentClaim
    [pscustomobject]@{PV=$PV; LegacyUnfloored=$LegacyUnfloored; CorrectedUnfloored=$CorrectedUnfloored;
        LegacyPerShare=[decimal]0; CorrectedPerShare=[decimal]0}
}

# Assertions and report output.
if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal test failed' }
if ($Hurdle -ne [decimal]0.0956) { throw 'Hurdle sum failed' }
if ($OpeningIC -ne [decimal]6548) { throw 'Opening invested capital failed' }

Write-Output "DATE=$((Get-Date).ToString('yyyy-MM-dd'))"
Write-Output "DECIMAL_TEST=$([decimal]1.10 * [decimal]1.10)"
Write-Output "RATE=$Hurdle L=$L"
foreach ($key in $Baseline.Keys) {
    $line=$Baseline[$key]
    [decimal]$ttm=$line.FY+$line.CYTD-$line.PYTD
    Write-Output ("BASELINE {0}: FY={1}; CYTD={2}; PYTD={3}; TTM={4}" -f $key,$line.FY,$line.CYTD,$line.PYTD,$ttm)
}
Write-Output ("CONVERSION: legacy={0}; preferred={1}; min_rate={2}; max_rate={3}; midpoint={4}; min_total={5}; corrected_total={6}; max_total={7}" -f $LegacyShares,$PreferredOutstanding,$MinimumConversionRate,$MaximumConversionRate,$MidConversionRate,$MinimumTotalShares,$CorrectedShares,$MaximumTotalShares)

$Results=@{}
[decimal]$ProbabilitySum=0
[decimal]$LegacyWeighted=0
[decimal]$CorrectedWeighted=0
[decimal]$WeightedMinRate=0
[decimal]$WeightedMaxRate=0
[decimal]$WeightedCapEffect=0
foreach ($case in $Cases) {
    $result=Recompute-Case $case
    $zero=Recompute-Case $case -NoNetBorrowing
    $hold=Recompute-Case $case -HoldPreFade
    $Results[$case.Id]=[pscustomobject]@{Base=$result; Zero=$zero; Hold=$hold}
    $ProbabilitySum += $case.Probability
    $LegacyWeighted += $case.Probability*$result.LegacyPerShare
    $CorrectedWeighted += $case.Probability*$result.CorrectedPerShare
    $WeightedMinRate += $case.Probability*$result.MinRatePerShare
    $WeightedMaxRate += $case.Probability*$result.MaxRatePerShare
    $WeightedCapEffect += $case.Probability*($result.CappedLegacyPerShare-$result.LegacyPerShare)
    Write-Output ("CASE {0}: PV_explicit={1}; PV_terminal={2}; PV_ops={3}; legacy={4}; corrected={5}; min_rate_value={6}; max_rate_value={7}; zeroNB_corrected={8}; hold_prefade_legacy={9}; marginal_ROC={10}; cap_r_legacy={11}; max_balance_error={12}" -f $case.Id,$result.PVExplicit,$result.PVTV,$result.PVOperations,$result.LegacyPerShare,$result.CorrectedPerShare,$result.MinRatePerShare,$result.MaxRatePerShare,$zero.CorrectedPerShare,$hold.LegacyPerShare,$result.MarginalROC,$result.CappedLegacyPerShare,$result.MaxBalanceError)
    $p1=$result.Rows[0]
    Write-Output ("BRIDGE {0} P1: common_NI={1}; DA={2}; capex={3}; WC={4}; other={5}; net_borrow={6}; owner_cash={7}" -f $case.Id,$p1.CommonNI,$p1.DA,$p1.Capex,$p1.WC,$p1.Other,$p1.NetBorrowing,$p1.OwnerCash)
    Write-Output ("BRIDGE {0} TERMINAL: common_NI={1}; DA={2}; capex={3}; WC={4}; other={5}; net_borrow={6}; owner_cash={7}" -f $case.Id,$result.TerminalCommonNI,$result.TerminalDA,$result.TerminalCapex,$result.TerminalWC,$result.TerminalOther,$result.TerminalBorrowing,$result.TerminalOwnerCash)
}
$Restructuring=Recompute-Restructuring
$ProbabilitySum += 0.03
if ([decimal][math]::Abs([double]($ProbabilitySum-1)) -gt [decimal]0.000000001) { throw "Probability failed: $ProbabilitySum" }
Write-Output ("O5: PV={0}; legacy_unfloored={1}; corrected_unfloored={2}; legacy=0; corrected=0" -f $Restructuring.PV,$Restructuring.LegacyUnfloored,$Restructuring.CorrectedUnfloored)
Write-Output ("WEIGHTED: probability={0}; legacy={1}; corrected={2}; min_conversion_rate={3}; max_conversion_rate={4}; terminal_cap_standalone_effect={5}" -f $ProbabilitySum,$LegacyWeighted,$CorrectedWeighted,$WeightedMinRate,$WeightedMaxRate,$WeightedCapEffect)
