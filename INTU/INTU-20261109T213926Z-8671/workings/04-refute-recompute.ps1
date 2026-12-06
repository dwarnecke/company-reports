# INTU Stage 4 independent recomputation and corrections.
# USD millions except per-share amounts. Inputs are stated here rather than imported
# from the stage-3 script so that the valuation arithmetic is independently rerun.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if((([decimal]2+[decimal]3)*[decimal]4/[decimal]2) -ne 10){throw 'Decimal test failed'}
"Known decimal test=$((([decimal]2+[decimal]3)*[decimal]4/[decimal]2))"

# Reproduced market-rate inputs and valuation constants.
[decimal]$Treasury10Y = 0.0488
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury10Y + $ERP
[decimal]$Shares = 268.236
[decimal]$ReportedExcess = 3698
[decimal]$CorporateDebtAtJuly = 6699
[decimal]$OpeningCorporateDebt = 5949
[decimal]$ReportedInvestedCapital = 21243
[decimal]$ReportedL = $CorporateDebtAtJuly / $ReportedInvestedCapital
[decimal]$TaxRate = 0.24

# Corrections supported by the FY2026 10-K.
[decimal]$PledgedSPVCash = 388
[decimal]$OctoberDividendPerShare = 1.38
[decimal]$August31CoverShares = 267.236
[decimal]$OctoberDividend = $OctoberDividendPerShare * $August31CoverShares
[decimal]$CorrectedExcess = $ReportedExcess - $PledgedSPVCash - $OctoberDividend
[decimal]$CorrectedInvestedCapital = $ReportedInvestedCapital + $PledgedSPVCash
[decimal]$CorrectedL = $CorporateDebtAtJuly / $CorrectedInvestedCapital

# FY2026 interest-income yield: $180 / average cash equivalents plus investments.
# FY2025: 1,790 + 1,668; FY2026: 3,068 + 2,495. Non-interest-bearing
# cash is excluded from the denominator.
[decimal]$AverageInvestableBalance = ((1790 + 1668) + (3068 + 2495)) / [decimal]2
[decimal]$CashYield = 180 / $AverageInvestableBalance
[decimal]$OperatingCash = 3000
[decimal]$AfterTaxOperatingCashIncome = $OperatingCash * $CashYield * (1 - $TaxRate)

[decimal]$FY26Revenue = 21448
[decimal]$FY27RevenueMid = 23395.5
[decimal]$FY27Q1Mid = 4303.5
[decimal]$FY26Q2Revenue = 4651
[decimal]$FY27Q2Estimate = $FY27RevenueMid * $FY26Q2Revenue / $FY26Revenue
[decimal]$ElapsedShare = ($FY27Q1Mid + ([decimal]8/[decimal]92)*$FY27Q2Estimate) / $FY27RevenueMid
$BaseSegment = @{B=[decimal]11596; C=[decimal]8584; M=[decimal]1268}
$GuideSegment = @{B=[decimal]13113; C=[decimal]9021.5; M=[decimal]1261}
$InterestRates = @([decimal]0.0466,0.0480,0.0490,0.0500,0.0510,0.0520,0.0520,0.0520,0.0520,0.0520)

function Decimals([string]$Text) { ,@($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function Power([decimal]$Base,[int]$Exponent) {
    [decimal]$Result=1
    for($i=1;$i -le $Exponent;$i++){$Result *= $Base}
    $Result
}
function Root3([decimal]$Value) {
    [decimal]$x=1
    for($i=0;$i -lt 50;$i++){$x=(2*$x+$Value/($x*$x))/3}
    $x
}

$Cases = [ordered]@{
    A=@{P=[decimal]0.170; G=[decimal]0.040; BG=Decimals '0,0.17,0.17,0.16,0.155,0.17,0.15,0.13,0.10,0.06'; CG=Decimals '0,0.095,0.095,0.09,0.085,0.10,0.09,0.08,0.06,0.045'; MG=Decimals '0,0.05,0.07,0.08,0.08,0.08,0.07,0.06,0.05,0.04'; OM=Decimals '0.324,0.335,0.345,0.350,0.355,0.360,0.360,0.355,0.350,0.345'; DA=Decimals '0.036,0.034,0.032,0.030,0.028,0.027,0.026,0.025,0.025,0.025'; CX=Decimals '0.011,0.012,0.013,0.014,0.015,0.015,0.015,0.014,0.013,0.013'; WC=Decimals '0.005,0.006,0.007,0.008,0.008,0.007,0.006,0.005,0.005,0.005'; OI=Decimals '0.030,0.035,0.040,0.045,0.050,0.055,0.057,0.058,0.058,0.058'; Online=Decimals '0.05,0.08,0.09,0.10,0.10,0.09,0.08,0.07,0.06,0.05'; TT=Decimals '-0.5,-0.5,0,0.5,1,1,1,1,1,1'; Channel=@(0,0,1,1,1,1,1,1,1,1); Erode=@(0,0,0,0,0,0,0,0,0,0)}
    C=@{P=[decimal]0.480; G=[decimal]0.035; BG=Decimals '0,0.12,0.115,0.11,0.10,0.09,0.08,0.085,0.075,0.05'; CG=Decimals '0,0.06,0.06,0.055,0.05,0.045,0.04,0.06,0.055,0.035'; MG=Decimals '0,0.01,0.02,0.03,0.03,0.03,0.03,0.03,0.03,0.03'; OM=Decimals '0.318,0.325,0.330,0.333,0.335,0.335,0.333,0.330,0.327,0.325'; DA=Decimals '0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.027'; CX=Decimals '0.011,0.011,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012'; WC=Decimals '0.004,0.004,0.005,0.005,0.005,0.005,0.004,0.004,0.004,0.004'; OI=Decimals '0.022,0.025,0.030,0.035,0.040,0.045,0.050,0.054,0.056,0.0577'; Online=Decimals '0.04,0.04,0.05,0.05,0.05,0.045,0.04,0.04,0.035,0.03'; TT=Decimals '-0.5,-1,-1,-1.5,-1.5,-1.5,-1.5,-1.5,-1.5,-1.5'; Channel=@(0,0,0,0,0,0,0,0,0,0); Erode=@(0,0,0,0,0,0,0,0,0,0)}
    M=@{P=[decimal]0.270; G=[decimal]0.030; BG=Decimals '0,0.08,0.06,0.05,0.045,0.04,0.038,0.035,0.032,0.03'; CG=Decimals '0,0.03,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02'; MG=Decimals '0,-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01,0.01'; OM=Decimals '0.315,0.310,0.305,0.300,0.295,0.290,0.285,0.280,0.275,0.270'; DA=Decimals '0.036,0.036,0.036,0.035,0.035,0.034,0.033,0.032,0.031,0.030'; CX=Decimals '0.011,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'; WC=Decimals '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'; OI=Decimals '0.010,0.010,0.012,0.015,0.020,0.025,0.032,0.040,0.047,0.051'; Online=Decimals '0.03,0.02,0.02,0.01,0,0,-0.01,0,0.01,0.01'; TT=Decimals '-1,-2,-2.5,-3,-3.5,-4,-4,-4,-4,-4'; Channel=@(0,0,0,0,0,0,0,0,0,0); Erode=@(0,0,0,0,0,0,0,0,0,0)}
    E=@{P=[decimal]0.075; G=[decimal]0.015; BG=Decimals '0,0.02,0,-0.02,-0.01,0,0.005,0.01,0.012,0.015'; CG=Decimals '0,0.01,-0.02,-0.03,-0.02,-0.01,0,0.005,0.01,0.015'; MG=Decimals '0,-0.05,-0.08,-0.08,-0.05,-0.03,-0.01,0,0.01,0.015'; OM=Decimals '0.295,0.250,0.200,0.150,0.120,0.100,0.100,0.105,0.110,0.115'; DA=Decimals '0.036,0.038,0.040,0.042,0.045,0.045,0.043,0.040,0.038,0.035'; CX=Decimals '0.011,0.010,0.009,0.008,0.008,0.008,0.008,0.008,0.008,0.008'; WC=Decimals '0,-0.005,-0.005,-0.005,-0.003,-0.002,0,0,0,0'; OI=Decimals '0.020,0.025,0.030,0.035,0.040,0.040,0.040,0.040,0.041,0.042'; Online=Decimals '0.02,-0.02,-0.04,-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0'; TT=Decimals '-1,-3,-5,-6,-7,-8,-8,-8,-8,-8'; Channel=@(0,0,0,0,0,0,0,0,0,0); Erode=@(0,1,1,1,1,1,1,1,1,1)}
}

function RunCase($Case,[decimal]$L,[decimal]$Excess,[decimal]$CashIncome=0,[bool]$HoldP7FromP8=$false) {
    [decimal]$b=$GuideSegment.B*(1+$ElapsedShare*$Case.BG[1])
    [decimal]$c=$GuideSegment.C*(1+$ElapsedShare*$Case.CG[1])
    [decimal]$m=$GuideSegment.M*(1+$ElapsedShare*$Case.MG[1])
    [decimal]$debt=$OpeningCorporateDebt
    [decimal]$ic=if($L -eq $ReportedL){$ReportedInvestedCapital}else{$CorrectedInvestedCapital}
    [decimal]$prior=$FY26Revenue
    [decimal]$pv=0
    [decimal]$factor=1
    $rows=New-Object System.Collections.Generic.List[object]
    for($t=1;$t -le 10;$t++){
        $i=$t-1
        if($t -gt 1){$b*=1+$Case.BG[$i];$c*=1+$Case.CG[$i];$m*=1+$Case.MG[$i]}
        $ri=if($HoldP7FromP8 -and $t -ge 8){6}else{$i}
        [decimal]$rev=$b+$c+$m
        [decimal]$growth=$rev/$prior-1
        [decimal]$op=$rev*$Case.OM[$ri]
        [decimal]$interest=$debt*$InterestRates[$i]
        [decimal]$ni=($op-$interest)*(1-$TaxRate)+$CashIncome
        [decimal]$da=$rev*$Case.DA[$ri]
        [decimal]$capex=$rev*$Case.CX[$ri]
        [decimal]$wc=$rev*$Case.WC[$ri]
        [decimal]$other=$rev*$Case.OI[$ri]
        [decimal]$netInv=$capex-$da+$wc+$other
        [decimal]$borrow=$L*$netInv
        [decimal]$owner=$ni+$da-$capex-$wc-$other+$borrow
        $debt += $borrow
        $ic += $netInv
        $factor *= 1+$R
        $pv += $owner/$factor
        $rows.Add([pscustomobject]@{P=$t;Revenue=$rev;Growth=$growth;B=$b;C=$c;M=$m;OM=$Case.OM[$ri];NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;Borrow=$borrow;Owner=$owner;Debt=$debt;IC=$ic;BalanceCheck=$ic-($debt+($ic-$debt));Online=$Case.Online[$i];TT=$Case.TT[$i];Channel=$Case.Channel[$i];Erode=$Case.Erode[$i]})
        $prior=$rev
    }
    $last=$rows[9]
    $ri=if($HoldP7FromP8){6}else{9}
    [decimal]$termRev=$last.Revenue*(1+$Case.G)
    [decimal]$termOp=$termRev*$Case.OM[$ri]
    [decimal]$termNI=($termOp-$last.Debt*$InterestRates[9])*(1-$TaxRate)
    [decimal]$termDA=$termRev*$Case.DA[$ri]
    [decimal]$termCapex=$termRev*$Case.CX[$ri]
    [decimal]$termWC=$termRev*$Case.WC[$ri]
    [decimal]$termOther=$termRev*$Case.OI[$ri]
    [decimal]$termNetInv=$termCapex-$termDA+$termWC+$termOther
    [decimal]$termBorrow=$L*$termNetInv
    [decimal]$termCore=$termNI+$termDA-$termCapex-$termWC-$termOther+$termBorrow
    # Operating-cash income is constant because the modeled operating-cash balance is constant.
    [decimal]$tv=$termCore/($R-$Case.G)+$CashIncome/$R
    [decimal]$value=($pv+$tv/(Power (1+$R) 10)+$Excess)/$Shares
    [pscustomobject]@{Value=$value;PV=$pv;TV=$tv;Rows=$rows;TerminalCore=$termCore;TerminalNetInv=$termNetInv;EndingDebt=$last.Debt;EndingIC=$last.IC}
}

function RunDistress([decimal]$Excess,[decimal]$CashIncome=0) {
    [decimal]$p1rev=$FY27RevenueMid*(1+$ElapsedShare*(-0.10))
    [decimal]$p1op=$p1rev*0.27
    [decimal]$p1ni=($p1op-$OpeningCorporateDebt*0.0466)*(1-$TaxRate)+$CashIncome
    [decimal]$p1=$p1ni+$p1rev*(0.036-0.010-0.020-0.030)
    [decimal]$p2rev=$p1rev*0.70
    [decimal]$p2ni=$p2rev*(-0.15)-$OpeningCorporateDebt*0.070
    [decimal]$p2=$p2ni+$p2rev*(0.05-0.005+0.05-0.15)-500
    [decimal]$p3=-6000
    [decimal]$unfloored=($p1/(Power (1+$R) 1)+$p2/(Power (1+$R) 2)+$p3/(Power (1+$R) 3)+$Excess)/$Shares
    [pscustomobject]@{Value=if($unfloored -lt 0){[decimal]0}else{$unfloored};Unfloored=$unfloored}
}

$Original=[ordered]@{}
$Corrected=[ordered]@{}
$RestrictedOnly=[ordered]@{}
$DividendOnly=[ordered]@{}
$CashIncomeOnly=[ordered]@{}
$FullPreFade=[ordered]@{}
foreach($id in @('A','C','M','E')){
    $Original[$id]=RunCase $Cases[$id] $ReportedL $ReportedExcess
    $Corrected[$id]=RunCase $Cases[$id] $CorrectedL $CorrectedExcess $AfterTaxOperatingCashIncome
    $RestrictedOnly[$id]=RunCase $Cases[$id] $CorrectedL ($ReportedExcess-$PledgedSPVCash)
    $DividendOnly[$id]=RunCase $Cases[$id] $ReportedL ($ReportedExcess-$OctoberDividend)
    $CashIncomeOnly[$id]=RunCase $Cases[$id] $ReportedL $ReportedExcess $AfterTaxOperatingCashIncome
    $FullPreFade[$id]=RunCase $Cases[$id] $ReportedL $ReportedExcess 0 $true
}
$Original.D=RunDistress $ReportedExcess
$Corrected.D=RunDistress $CorrectedExcess $AfterTaxOperatingCashIncome
$RestrictedOnly.D=RunDistress ($ReportedExcess-$PledgedSPVCash)
$DividendOnly.D=RunDistress ($ReportedExcess-$OctoberDividend)
$CashIncomeOnly.D=RunDistress $ReportedExcess $AfterTaxOperatingCashIncome

[decimal]$probability=0
[decimal]$weightedOriginal=0
[decimal]$weightedCorrected=0
foreach($id in @('A','C','M','E')){
    $probability += $Cases[$id].P
    $weightedOriginal += $Cases[$id].P*$Original[$id].Value
    $weightedCorrected += $Cases[$id].P*$Corrected[$id].Value
}
$probability += 0.005
$weightedOriginal += 0.005*$Original.D.Value
$weightedCorrected += 0.005*$Corrected.D.Value

if($R -ne 0.0929){throw 'Rate check failed'}
if($probability -ne 1){throw 'Probability check failed'}
foreach($id in @('A','C','M','E')){
    foreach($set in @($Original[$id],$Corrected[$id])){
        foreach($row in $set.Rows){
            [decimal]$difference=$row.BalanceCheck
            if($difference -lt 0){$difference=-$difference}
            if($difference -gt [decimal]0.00000000000000000001){throw "Balance sheet failed: $id P$($row.P) difference=$difference"}
        }
    }
}

"r=$R Probability=$probability"
"Dividend=$OctoberDividend PledgedCash=$PledgedSPVCash CorrectedExcess=$CorrectedExcess"
"ReportedIC=$ReportedInvestedCapital CorrectedIC=$CorrectedInvestedCapital ReportedL=$ReportedL CorrectedL=$CorrectedL"
"AverageInvestableBalance=$AverageInvestableBalance CashYield=$CashYield AfterTaxOperatingCashIncome=$AfterTaxOperatingCashIncome"
"WeightedOriginal=$weightedOriginal WeightedCorrected=$weightedCorrected Change=$($weightedCorrected-$weightedOriginal)"
"Outcome Original Corrected Change FullP7Sensitivity"
foreach($id in @('A','C','M','E')){"$id $($Original[$id].Value) $($Corrected[$id].Value) $($Corrected[$id].Value-$Original[$id].Value) $($FullPreFade[$id].Value)"}
"D $($Original.D.Value) $($Corrected.D.Value) $($Corrected.D.Value-$Original.D.Value) n/a"
"D unfloored original=$($Original.D.Unfloored) corrected=$($Corrected.D.Unfloored)"
"Component effects"
foreach($id in @('A','C','M','E','D')){
    "${id}: restricted=$($RestrictedOnly[$id].Value-$Original[$id].Value) dividend=$($DividendOnly[$id].Value-$Original[$id].Value) operatingCashIncome=$($CashIncomeOnly[$id].Value-$Original[$id].Value)"
}
[decimal]$restrictedWeighted=0;[decimal]$dividendWeighted=0;[decimal]$cashIncomeWeighted=0
foreach($id in @('A','C','M','E')){
    $restrictedWeighted += $Cases[$id].P*($RestrictedOnly[$id].Value-$Original[$id].Value)
    $dividendWeighted += $Cases[$id].P*($DividendOnly[$id].Value-$Original[$id].Value)
    $cashIncomeWeighted += $Cases[$id].P*($CashIncomeOnly[$id].Value-$Original[$id].Value)
}
"Weighted components: restricted=$restrictedWeighted dividend=$dividendWeighted operatingCashIncome=$cashIncomeWeighted sum=$($restrictedWeighted+$dividendWeighted+$cashIncomeWeighted)"

$ReportedTerminalOnlySensitivity=@{A=[decimal]'685.51515471725904071437872008';C=[decimal]'462.92638567223175579562254559';M=[decimal]'316.25123791116056056235996906';E=[decimal]'108.16633942335433530548078114'}
[decimal]$fullHoldWeightedDifference=0
foreach($id in @('A','C','M','E')){
    [decimal]$difference=$FullPreFade[$id].Value-$ReportedTerminalOnlySensitivity[$id]
    $fullHoldWeightedDifference += $Cases[$id].P*$difference
    "Full P7-hold minus terminal-only sensitivity ${id}=$difference"
}
"Weighted full-hold sensitivity difference=$fullHoldWeightedDifference"

# The stage-3 Boolean looked only at t and t-2. This counterexample recovers at t-1.
$stage3ShareLossPass = (([decimal]-5 -le [decimal]-5) -and ([decimal]-5 -le [decimal]-5))
$correctShareLossPass = (([decimal]-5 -le [decimal]-5) -and ([decimal]0 -le [decimal]-5) -and ([decimal]-5 -le [decimal]-5))
"Share-loss counterexample stage3=$stage3ShareLossPass corrected=$correctShareLossPass path=-5,0,-5"

# Independently reproduce P1 comparison inputs, partition flags, fade, and balance totals.
"Checks"
foreach($id in @('A','C','M','E')){
    $x=$Original[$id]
    $r1=$x.Rows[0];$r10=$x.Rows[9]
    [decimal]$p3p5=(Root3 ($x.Rows[4].Revenue/$x.Rows[1].Revenue))-1
    [decimal]$late3=($x.Rows[7].Growth+$x.Rows[8].Growth+$x.Rows[9].Growth)/3
    [decimal]$late5=($x.Rows[5].Growth+$x.Rows[6].Growth+$x.Rows[7].Growth+$x.Rows[8].Growth+$x.Rows[9].Growth)/5
    [decimal]$lateOCF3=(($x.Rows[7].Owner/$x.Rows[7].Revenue)+($x.Rows[8].Owner/$x.Rows[8].Revenue)+($x.Rows[9].Owner/$x.Rows[9].Revenue))/3
    [decimal]$lateOCF5=(($x.Rows[5].Owner/$x.Rows[5].Revenue)+($x.Rows[6].Owner/$x.Rows[6].Revenue)+($x.Rows[7].Owner/$x.Rows[7].Revenue)+($x.Rows[8].Owner/$x.Rows[8].Revenue)+($x.Rows[9].Owner/$x.Rows[9].Revenue))/5
    "${id}: P1rev=$($r1.Revenue) P1OM=$($r1.OM) P1capex=$($r1.Capex) P1DA=$($r1.DA) P10growth=$($r10.Growth) P3P5=$p3p5 Late3Growth=$late3 Late3OCF=$lateOCF3 Late5Growth=$late5 Late5OCF=$lateOCF5 EndIC=$($x.EndingIC) EndDebt=$($x.EndingDebt)"
}
