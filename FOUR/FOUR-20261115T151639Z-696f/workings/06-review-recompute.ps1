# Shift4 Payments (FOUR) review-stage independent recomputation
# Valuation date: 2026-11-15
# Units: USD millions except volume (USD billions), rates, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common constants, independently restated from the final model and applied findings.
[decimal]$Treasury10Y = 0.0515
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury10Y + $ERP
[decimal]$LegacyShares = 77.841368
[decimal]$PreferredOutstanding = 10.253296
[decimal]$MinConversionRate = 0.9780
[decimal]$MaxConversionRate = 1.2224
[decimal]$MidConversionRate = ($MinConversionRate + $MaxConversionRate) / 2
[decimal]$Shares = $LegacyShares + ($PreferredOutstanding * $MidConversionRate)
[decimal]$ExcessAssets = 742
[decimal]$TRAClaim = 227
[decimal]$ContingentClaim = 15
[decimal]$DebtOpening = 5539

# Opening operating balance sheet.
[decimal]$OperatingCash = 500
[decimal]$NWCOpening = 740 + 127 - 648 - 270
[decimal]$ProductiveOpening = 265 + 42 + 55 + 2764 + 109
[decimal]$GoodwillOpening = 2739
[decimal]$OtherOperatingOpening = (720 - 710) + (589 - 458) + (78 - 37) - (16 + 41)
[decimal]$ICOpening = $OperatingCash + $NWCOpening + $ProductiveOpening + $GoodwillOpening + $OtherOperatingOpening
[decimal]$L = $DebtOpening / $ICOpening

# Operating-cash interest correction, re-derived from filed quarter-end balances.
[decimal]$Cash2025YE = 964
[decimal]$Cash2026Q1 = 473
[decimal]$Cash2026Q2 = 356
[decimal]$Cash2026Q3 = 1242
[decimal]$InterestIncome9M = 20
[decimal]$AverageCash9M = (($Cash2025YE / 2) + $Cash2026Q1 + $Cash2026Q2 + ($Cash2026Q3 / 2)) / 3
[decimal]$CashYield = $InterestIncome9M / ($AverageCash9M * [decimal]0.75)
[decimal]$OperatingCashInterest = $OperatingCash * $CashYield

# Starting operating drivers.
[decimal]$StartVolume = 237
[decimal]$StartTFS = 483
[decimal]$StartSubscription = 459
[decimal]$StartPayments = 1489
[decimal]$StartGRLNF = $StartPayments + $StartTFS + $StartSubscription
[decimal]$StartGross = 4924
[decimal]$NetworkYieldBps = [decimal]2493 / ($StartVolume * 1000) * 10000

function D([string]$Text) { return @($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }

function DF([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($i=1; $i -le $Period; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

function PreferredDividend([int]$Period) {
    if ($Period -eq 1) { return [decimal]61 }
    if ($Period -eq 2) { return [decimal]29 }
    return [decimal]0
}

function NewCase {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,
        [decimal]$P1Volume,[decimal]$P1TFS,[decimal]$P1Subscription,
        [decimal[]]$VolumeGrowth,[decimal[]]$Spread,[decimal[]]$TFSGrowth,
        [decimal[]]$SubscriptionGrowth,[decimal[]]$Margin,[decimal[]]$DA,
        [decimal[]]$Capex,[decimal[]]$Other,[decimal[]]$Interest,
        [decimal[]]$Tax,[decimal[]]$NCI,[decimal]$WC,[decimal]$Growth
    )
    [pscustomobject]@{
        Id=$Id;Name=$Name;Probability=$Probability;P1Volume=$P1Volume;P1TFS=$P1TFS;
        P1Subscription=$P1Subscription;VolumeGrowth=$VolumeGrowth;Spread=$Spread;
        TFSGrowth=$TFSGrowth;SubscriptionGrowth=$SubscriptionGrowth;Margin=$Margin;
        DA=$DA;Capex=$Capex;Other=$Other;Interest=$Interest;Tax=$Tax;NCI=$NCI;
        WC=$WC;Growth=$Growth
    }
}

$Tax = D '0.26,0.26,0.255,0.25,0.25,0.25,0.25,0.25,0.25,0.25'
$NCI = D '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
$Interest = D '0.058,0.060,0.060,0.060,0.060,0.061,0.0625,0.0625,0.0625,0.0625'

$Cases = @(
    (NewCase 'O1' 'Integrated Flywheel' 0.23 270 530 470 `
        (D '0.11,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06') `
        (D '63.5,63.7,63.9,64.1,64.3,64.4,64.4,64.3,64.2,64.0') `
        (D '0.12,0.10,0.09,0.08,0.08,0.075,0.07,0.065,0.06') `
        (D '0.10,0.09,0.08,0.07,0.075,0.07,0.065,0.06,0.055') `
        (D '0.405,0.420,0.435,0.450,0.462,0.468,0.472,0.475,0.477,0.478') `
        (D '0.192,0.170,0.148,0.128,0.112,0.100,0.091,0.084,0.079,0.075') `
        (D '0.111,0.110,0.109,0.108,0.108,0.108,0.109,0.109,0.110,0.110') `
        (D '0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030') `
        $Interest $Tax $NCI 0.03 0.04),
    (NewCase 'O2' 'Federated Durability' 0.44 260 510 470 `
        (D '0.075,0.070,0.065,0.060,0.052,0.050,0.047,0.044,0.040') `
        (D '63.0,63.0,63.0,63.0,63.0,62.9,62.8,62.7,62.6,62.5') `
        (D '0.060,0.055,0.050,0.045,0.050,0.048,0.045,0.043,0.040') `
        (D '0.050,0.050,0.045,0.045,0.050,0.048,0.045,0.043,0.040') `
        (D '0.390,0.398,0.405,0.411,0.416,0.419,0.421,0.422,0.423,0.423') `
        (D '0.197,0.176,0.157,0.140,0.125,0.113,0.103,0.095,0.088,0.083') `
        (D '0.109,0.110,0.111,0.112,0.113,0.114,0.116,0.117,0.119,0.120') `
        (D '0.037,0.037,0.037,0.038,0.038,0.039,0.039,0.040,0.040,0.040') `
        $Interest $Tax $NCI 0.03 0.04),
    (NewCase 'O3' 'TFS Reset' 0.10 240 250 450 `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '62.0,62.0,62.0,62.0,62.0,61.9,61.8,61.7,61.6,61.5') `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '0.050,0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040') `
        (D '0.300,0.315,0.330,0.345,0.355,0.365,0.375,0.385,0.395,0.400') `
        (D '0.228,0.205,0.183,0.164,0.148,0.133,0.120,0.108,0.097,0.090') `
        (D '0.112,0.114,0.116,0.118,0.120,0.122,0.124,0.126,0.128,0.130') `
        (D '0.040,0.041,0.042,0.043,0.044,0.045,0.046,0.047,0.048,0.050') `
        $Interest $Tax $NCI 0.035 0.035),
    (NewCase 'O4' 'Core Erosion' 0.20 245 480 420 `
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

function CalculateCase([object]$Case) {
    [decimal]$Volume=$Case.P1Volume
    [decimal]$TFS=$Case.P1TFS
    [decimal]$Subscription=$Case.P1Subscription
    [decimal]$PriorGross=$StartGross
    [decimal]$Debt=$DebtOpening
    [decimal]$NWC=$NWCOpening
    [decimal]$Productive=$ProductiveOpening
    [decimal]$BasePVExplicit=0
    [decimal]$ReviewedPVExplicit=0
    $Rows=@()

    for ($p=1; $p -le 10; $p++) {
        $i=$p-1
        if ($p -gt 1) {
            $Volume *= 1 + $Case.VolumeGrowth[$p-2]
            $TFS *= 1 + $Case.TFSGrowth[$p-2]
            $Subscription *= 1 + $Case.SubscriptionGrowth[$p-2]
        }
        [decimal]$Payments=$Volume*$Case.Spread[$i]/10
        [decimal]$NetworkFees=$Volume*$NetworkYieldBps/10
        [decimal]$GRLNF=$Payments+$TFS+$Subscription
        [decimal]$Gross=$GRLNF+$NetworkFees
        [decimal]$EBITDA=$GRLNF*$Case.Margin[$i]
        [decimal]$DA=$GRLNF*$Case.DA[$i]
        [decimal]$EBIT=$EBITDA-$DA
        [decimal]$InterestExpense=$Debt*$Case.Interest[$i]
        [decimal]$BasePBT=$EBIT-$InterestExpense
        [decimal]$ReviewedPBT=$BasePBT+$OperatingCashInterest
        [decimal]$BaseTax=0
        [decimal]$ReviewedTax=0
        if ($BasePBT -gt 0) { $BaseTax=$BasePBT*$Case.Tax[$i] }
        if ($ReviewedPBT -gt 0) { $ReviewedTax=$ReviewedPBT*$Case.Tax[$i] }
        [decimal]$BaseNI=$BasePBT-$BaseTax
        [decimal]$ReviewedNI=$ReviewedPBT-$ReviewedTax
        [decimal]$BaseNCI=0
        [decimal]$ReviewedNCI=0
        if ($BaseNI -gt 0) { $BaseNCI=$BaseNI*$Case.NCI[$i] }
        if ($ReviewedNI -gt 0) { $ReviewedNCI=$ReviewedNI*$Case.NCI[$i] }
        [decimal]$Pref=PreferredDividend $p
        [decimal]$BaseCommonNI=$BaseNI-$BaseNCI-$Pref
        [decimal]$ReviewedCommonNI=$ReviewedNI-$ReviewedNCI-$Pref
        [decimal]$Capex=$GRLNF*$Case.Capex[$i]
        [decimal]$WC=($Gross-$PriorGross)*$Case.WC
        [decimal]$Other=$GRLNF*$Case.Other[$i]
        [decimal]$NetInvestment=$Capex-$DA+$WC+$Other
        [decimal]$NetBorrowing=$L*$NetInvestment
        [decimal]$BaseOwnerCash=$BaseCommonNI-$NetInvestment+$NetBorrowing
        [decimal]$ReviewedOwnerCash=$ReviewedCommonNI-$NetInvestment+$NetBorrowing
        [decimal]$Factor=DF $R $p
        [decimal]$BasePV=$BaseOwnerCash/$Factor
        [decimal]$ReviewedPV=$ReviewedOwnerCash/$Factor
        $BasePVExplicit += $BasePV
        $ReviewedPVExplicit += $ReviewedPV

        $NWC += $WC
        $Productive += $Capex+$Other-$DA
        [decimal]$IC=$OperatingCash+$NWC+$Productive+$GoodwillOpening+$OtherOperatingOpening
        $Debt += $NetBorrowing
        $Rows += [pscustomobject]@{Period=$p;EndDate=(Get-Date '2026-11-15').AddYears($p).ToString('yyyy-MM-dd');
            GRLNF=$GRLNF;Gross=$Gross;CommonNI=$ReviewedCommonNI;DA=$DA;Capex=$Capex;WC=$WC;
            Other=$Other;NetBorrowing=$NetBorrowing;OwnerCash=$ReviewedOwnerCash;PV=$ReviewedPV;Debt=$Debt;IC=$IC}
        $PriorGross=$Gross
    }

    $Y10=$Rows[9]
    [decimal]$TerminalGRLNF=$Y10.GRLNF*(1+$Case.Growth)
    [decimal]$TerminalGross=$Y10.Gross*(1+$Case.Growth)
    [decimal]$TerminalDA=$TerminalGRLNF*$Case.DA[9]
    [decimal]$TerminalEBIT=($TerminalGRLNF*$Case.Margin[9])-$TerminalDA
    [decimal]$BaseTerminalPBT=$TerminalEBIT-($Y10.Debt*$Case.Interest[9])
    [decimal]$ReviewedTerminalPBT=$BaseTerminalPBT+$OperatingCashInterest
    [decimal]$BaseTerminalTax=0
    [decimal]$ReviewedTerminalTax=0
    if ($BaseTerminalPBT -gt 0) { $BaseTerminalTax=$BaseTerminalPBT*$Case.Tax[9] }
    if ($ReviewedTerminalPBT -gt 0) { $ReviewedTerminalTax=$ReviewedTerminalPBT*$Case.Tax[9] }
    [decimal]$BaseTerminalNI=$BaseTerminalPBT-$BaseTerminalTax
    [decimal]$ReviewedTerminalNI=$ReviewedTerminalPBT-$ReviewedTerminalTax
    [decimal]$BaseTerminalNCI=0
    [decimal]$ReviewedTerminalNCI=0
    if ($BaseTerminalNI -gt 0) { $BaseTerminalNCI=$BaseTerminalNI*$Case.NCI[9] }
    if ($ReviewedTerminalNI -gt 0) { $ReviewedTerminalNCI=$ReviewedTerminalNI*$Case.NCI[9] }
    [decimal]$BaseTerminalCommon=$BaseTerminalNI-$BaseTerminalNCI
    [decimal]$ReviewedTerminalCommon=$ReviewedTerminalNI-$ReviewedTerminalNCI
    [decimal]$TerminalCapex=$TerminalGRLNF*$Case.Capex[9]
    [decimal]$TerminalWC=($TerminalGross-$Y10.Gross)*$Case.WC
    [decimal]$TerminalOther=$TerminalGRLNF*$Case.Other[9]
    [decimal]$TerminalInvestment=$TerminalCapex-$TerminalDA+$TerminalWC+$TerminalOther
    [decimal]$TerminalBorrowing=$L*$TerminalInvestment
    [decimal]$BaseTerminalOwnerCash=$BaseTerminalCommon-$TerminalInvestment+$TerminalBorrowing
    [decimal]$CashInterestCommonDelta=$ReviewedTerminalCommon-$BaseTerminalCommon
    [decimal]$DF10=DF $R 10
    [decimal]$BasePVTerminal=($BaseTerminalOwnerCash/($R-$Case.Growth))/$DF10
    # Operating cash stays fixed at $500m: its after-tax interest is a level perpetuity.
    [decimal]$CashInterestPVTerminal=($CashInterestCommonDelta/$R)/$DF10
    [decimal]$ReviewedPVTerminal=$BasePVTerminal+$CashInterestPVTerminal
    [decimal]$BasePVOperations=$BasePVExplicit+$BasePVTerminal
    [decimal]$ReviewedPVOperations=$ReviewedPVExplicit+$ReviewedPVTerminal
    [decimal]$BaseEquity=$BasePVOperations+$ExcessAssets-$TRAClaim-$ContingentClaim
    [decimal]$ReviewedEquity=$ReviewedPVOperations+$ExcessAssets-$TRAClaim-$ContingentClaim
    [decimal]$BasePerShare=$BaseEquity/$Shares
    [decimal]$ReviewedPerShare=$ReviewedEquity/$Shares
    if ($BasePerShare -lt 0) { $BasePerShare=0 }
    if ($ReviewedPerShare -lt 0) { $ReviewedPerShare=0 }

    [pscustomobject]@{Case=$Case;Rows=$Rows;BasePVExplicit=$BasePVExplicit;ReviewedPVExplicit=$ReviewedPVExplicit;
        BasePVTerminal=$BasePVTerminal;CashInterestPVTerminal=$CashInterestPVTerminal;
        ReviewedPVTerminal=$ReviewedPVTerminal;BasePVOperations=$BasePVOperations;
        ReviewedPVOperations=$ReviewedPVOperations;BaseEquity=$BaseEquity;ReviewedEquity=$ReviewedEquity;
        BasePerShare=$BasePerShare;ReviewedPerShare=$ReviewedPerShare;
        TerminalGRLNF=$TerminalGRLNF;TerminalGross=$TerminalGross;TerminalDA=$TerminalDA;
        TerminalCapex=$TerminalCapex;TerminalWC=$TerminalWC;TerminalOther=$TerminalOther;
        TerminalInvestment=$TerminalInvestment;TerminalBorrowing=$TerminalBorrowing;
        TerminalBaseOwnerCash=$BaseTerminalOwnerCash;TerminalCashInterestDelta=$CashInterestCommonDelta;
        TerminalReviewedCommon=$ReviewedTerminalCommon;DF10=$DF10}
}

function CalculateRestructuring {
    [decimal[]]$Margins=D '0.12,0.10,0.08,0.06,0.04'
    [decimal[]]$DARatios=D '0.22,0.20,0.18,0.16,0.14'
    [decimal[]]$CapexRatios=D '0.10,0.09,0.08,0.07,0.06'
    [decimal[]]$OtherRatios=D '0.04,0.04,0.035,0.03,0.025'
    [decimal[]]$Rates=D '0.065,0.070,0.080,0.090,0.100'
    [decimal]$GRLNF=$StartGRLNF*0.75
    [decimal]$Gross=$StartGross*0.75
    [decimal]$BasePV=0
    [decimal]$ReviewedPV=0
    $Rows=@()
    for ($p=1;$p -le 5;$p++) {
        $i=$p-1
        [decimal]$EBITDA=$GRLNF*$Margins[$i]
        [decimal]$DA=$GRLNF*$DARatios[$i]
        [decimal]$BaseCommonNI=$EBITDA-$DA-($DebtOpening*$Rates[$i])-(PreferredDividend $p)
        [decimal]$ReviewedCommonNI=$BaseCommonNI+$OperatingCashInterest
        [decimal]$WC=0
        if ($p -eq 1) { $WC=($Gross-$StartGross)*0.03 }
        [decimal]$BaseOwnerCash=$BaseCommonNI+$DA-($GRLNF*$CapexRatios[$i])-$WC-($GRLNF*$OtherRatios[$i])
        [decimal]$ReviewedOwnerCash=$ReviewedCommonNI+$DA-($GRLNF*$CapexRatios[$i])-$WC-($GRLNF*$OtherRatios[$i])
        [decimal]$Factor=DF $R $p
        $BasePV += $BaseOwnerCash/$Factor
        $ReviewedPV += $ReviewedOwnerCash/$Factor
        $Rows += [pscustomobject]@{Period=$p;EndDate=(Get-Date '2026-11-15').AddYears($p).ToString('yyyy-MM-dd');OwnerCash=$ReviewedOwnerCash;PV=$ReviewedOwnerCash/$Factor}
    }
    [decimal]$BaseUnfloored=$BasePV+$ExcessAssets-$TRAClaim-$ContingentClaim
    [decimal]$ReviewedUnfloored=$ReviewedPV+$ExcessAssets-$TRAClaim-$ContingentClaim
    [pscustomobject]@{Id='O5';Name='Capital Restructuring';Probability=[decimal]0.03;Rows=$Rows;
        BasePV=$BasePV;ReviewedPV=$ReviewedPV;BaseUnfloored=$BaseUnfloored;
        ReviewedUnfloored=$ReviewedUnfloored;BasePerShare=[decimal]0;ReviewedPerShare=[decimal]0}
}

if (([decimal]1.10*[decimal]1.10) -ne [decimal]1.21) { throw 'Decimal test failed' }
if ($ICOpening -ne [decimal]6548) { throw 'Opening invested capital failed' }
if ($R -ne [decimal]0.0956) { throw 'Rate failed' }
if ([math]::Abs([double]($Shares-[decimal]89.1220442592)) -gt 0.0000000001) { throw 'Share count failed' }

$Results=@{}
[decimal]$ProbabilitySum=0
[decimal]$ExactWeighted=0
foreach ($case in $Cases) {
    $result=CalculateCase $case
    $Results[$case.Id]=$result
    $ProbabilitySum += $case.Probability
    $ExactWeighted += $case.Probability*$result.ReviewedPerShare
}
$O5=CalculateRestructuring
$ProbabilitySum += $O5.Probability
$ExactWeighted += $O5.Probability*$O5.ReviewedPerShare
if ([math]::Abs([double]($ProbabilitySum-1)) -gt 0.000000001) { throw 'Probability sum failed' }

# Compare-stage exact values.
$Expected=@{O1=[decimal]'160.17557657459370827361982946';O2=[decimal]'93.93860317142988265251389018';O3=[decimal]'47.296474584318971862964498093';O4=[decimal]'21.604922299260096896252296597'}
foreach ($id in $Expected.Keys) {
    if ([math]::Abs([double]($Results[$id].ReviewedPerShare-$Expected[$id])) -gt 0.000000001) { throw "Value mismatch $id" }
}

# Final cent-rounded outcome values and JSON integrity.
[decimal]$O1FV=[math]::Round($Results['O1'].ReviewedPerShare,2,[MidpointRounding]::AwayFromZero)
[decimal]$O2FV=[math]::Round($Results['O2'].ReviewedPerShare,2,[MidpointRounding]::AwayFromZero)
[decimal]$O3FV=[math]::Round($Results['O3'].ReviewedPerShare,2,[MidpointRounding]::AwayFromZero)
[decimal]$O4FV=[math]::Round($Results['O4'].ReviewedPerShare,2,[MidpointRounding]::AwayFromZero)
[decimal]$O5FV=0
[decimal]$DisplayedWeighted=([decimal]0.23*$O1FV)+([decimal]0.44*$O2FV)+([decimal]0.10*$O3FV)+([decimal]0.20*$O4FV)+([decimal]0.03*$O5FV)
[decimal]$FinalWeighted=[math]::Round($DisplayedWeighted,2,[MidpointRounding]::AwayFromZero)

$Json=@"
[
  {"name": "Integrated Flywheel", "probability": 0.23, "fair_value": 160.18},
  {"name": "Federated Durability", "probability": 0.44, "fair_value": 93.94},
  {"name": "TFS Reset", "probability": 0.10, "fair_value": 47.30},
  {"name": "Core Erosion", "probability": 0.20, "fair_value": 21.60},
  {"name": "Capital Restructuring", "probability": 0.03, "fair_value": 0.00}
]
"@
$Parsed=$Json | ConvertFrom-Json
if ($Parsed.Count -ne 5) { throw 'JSON count failed' }
$ExpectedNames=@('Integrated Flywheel','Federated Durability','TFS Reset','Core Erosion','Capital Restructuring')
$ExpectedProb=@([decimal]0.23,[decimal]0.44,[decimal]0.10,[decimal]0.20,[decimal]0.03)
$ExpectedFV=@($O1FV,$O2FV,$O3FV,$O4FV,$O5FV)
for ($i=0;$i -lt 5;$i++) {
    $properties=@($Parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { throw "JSON properties failed at $i" }
    if ($Parsed[$i].name -ne $ExpectedNames[$i]) { throw "JSON name failed at $i" }
    if ([decimal]$Parsed[$i].probability -ne $ExpectedProb[$i]) { throw "JSON probability failed at $i" }
    if ([decimal]$Parsed[$i].fair_value -ne $ExpectedFV[$i]) { throw "JSON value failed at $i" }
}

Write-Output "DECIMAL_TEST=$([decimal]1.10*[decimal]1.10)"
Write-Output ("CONSTANTS r={0}; shares={1}; L={2}; avg_cash={3}; cash_yield={4}; operating_cash_interest={5}" -f $R,$Shares,$L,$AverageCash9M,$CashYield,$OperatingCashInterest)
foreach ($case in $Cases) {
    $x=$Results[$case.Id]
    Write-Output ("CASE {0}: base_ps={1}; reviewed_ps={2}; effect={3}; pv_explicit={4}; pv_terminal={5}; pv_ops={6}; equity={7}; terminal_core_cash={8}; terminal_cash_interest_delta={9}" -f $case.Id,$x.BasePerShare,$x.ReviewedPerShare,($x.ReviewedPerShare-$x.BasePerShare),$x.ReviewedPVExplicit,$x.ReviewedPVTerminal,$x.ReviewedPVOperations,$x.ReviewedEquity,$x.TerminalBaseOwnerCash,$x.TerminalCashInterestDelta)
    foreach ($row in $x.Rows) {
        Write-Output ("SCHEDULE {0} P{1} {2}: grlnf={3}; gross={4}; common_ni={5}; da={6}; capex={7}; wc={8}; other={9}; net_borrow={10}; owner_cash={11}; pv={12}; debt={13}; ic={14}" -f $case.Id,$row.Period,$row.EndDate,$row.GRLNF,$row.Gross,$row.CommonNI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.NetBorrowing,$row.OwnerCash,$row.PV,$row.Debt,$row.IC)
    }
    Write-Output ("TERMINAL {0}: grlnf={1}; gross={2}; common_ni={3}; da={4}; capex={5}; wc={6}; other={7}; investment={8}; net_borrow={9}; core_owner_cash={10}; cash_interest_delta={11}; cash_interest_pv={12}; total_pv={13}; df10={14}" -f $case.Id,$x.TerminalGRLNF,$x.TerminalGross,$x.TerminalReviewedCommon,$x.TerminalDA,$x.TerminalCapex,$x.TerminalWC,$x.TerminalOther,$x.TerminalInvestment,$x.TerminalBorrowing,$x.TerminalBaseOwnerCash,$x.TerminalCashInterestDelta,$x.CashInterestPVTerminal,$x.ReviewedPVTerminal,$x.DF10)
}
Write-Output ("O5: name={0}; base_pv={1}; reviewed_pv={2}; base_unfloored={3}; reviewed_unfloored={4}; value=0" -f $O5.Name,$O5.BasePV,$O5.ReviewedPV,$O5.BaseUnfloored,$O5.ReviewedUnfloored)
foreach ($row in $O5.Rows) { Write-Output ("SCHEDULE O5 P{0} {1}: owner_cash={2}; pv={3}" -f $row.Period,$row.EndDate,$row.OwnerCash,$row.PV) }
Write-Output ("CHECK probability={0}; exact_weighted={1}; displayed_weighted={2}; final_weighted={3}; prior_compare_reported=87.22" -f $ProbabilitySum,$ExactWeighted,$DisplayedWeighted,$FinalWeighted)
Write-Output 'JSON_VALID=true; objects=5; properties=name,probability,fair_value'
Write-Output $Json
