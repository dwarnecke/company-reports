# Independent Stage 4 rebuild of the SNDK model from the stated driver arrays.
# USD millions except per-share amounts. Decimal arithmetic only.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------
[decimal]$Treasury = 0.0491
[decimal]$ERP = 0.0441
[decimal]$r = $Treasury + $ERP
[decimal]$g = ([decimal]1.02 * [decimal]1.02) - [decimal]1.0
[decimal]$shares = 1208.0
[decimal]$excessAssets = 5495.0
[decimal]$openingNOWC = 6918.0
[decimal]$openingPPE = 705.0
[decimal]$openingFV = 827.0
[decimal]$goodwill = 4995.0
[decimal]$otherNCA = 1370.0
[decimal]$otherLTL = 381.0
[decimal]$minimumCash = 2000.0
[decimal]$L = 0.0
[decimal]$moatR = 0.1200
[decimal]$o1Spread = $moatR - $r

$tax = [decimal[]](0.143,0.16,0.18,0.20,0.21,0.21,0.21,0.21,0.21,0.21)

# Baseline inputs directly from filed annual and quarterly periods.
$Baseline = [ordered]@{
    FY26Revenue=[decimal]20248; Q1FY27Revenue=[decimal]11031; Q1FY26Revenue=[decimal]2308
    FY26OperatingIncome=[decimal]12389; Q1FY27OperatingIncome=[decimal]8780; Q1FY26OperatingIncome=[decimal]176
    FY26NetIncome=[decimal]11433; Q1FY27NetIncome=[decimal]8101; Q1FY26NetIncome=[decimal]112
    FY26DA=[decimal]149; Q1FY27DA=[decimal]43; Q1FY26DA=[decimal]36
    FY26Capex=[decimal]177; Q1FY27Capex=[decimal]54; Q1FY26Capex=[decimal]50
    FY26SBC=[decimal]232; Q1FY27SBC=[decimal]91; Q1FY26SBC=[decimal]53
}

function D([string]$s) { return [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function DA([string]$s) {
    $parts = $s.Split(',')
    [decimal[]]$a = New-Object decimal[] $parts.Count
    for ($i=0;$i -lt $parts.Count;$i++) { $a[$i] = D $parts[$i] }
    return ,$a
}

function New-Case {
    param(
        [string]$ID,[string]$Name,[decimal]$Probability,[decimal]$TerminalR,[bool]$HasMoat,[int]$PreFade,
        [string]$P1,[string]$DCGrowth,[string]$EdgeGrowth,[string]$ConsumerGrowth,
        [string]$GM,[string]$RD,[string]$SGA,[string]$DSO,[string]$DIO,[string]$DPO,[string]$OCL,
        [string]$Capex,[string]$Depreciation,[string]$Other
    )
    [decimal[]]$p1a = DA $P1
    return [ordered]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalR=$TerminalR; HasMoat=$HasMoat; PreFade=$PreFade
        P1DC=$p1a[0]; P1Edge=$p1a[1]; P1Consumer=$p1a[2]
        DCG=(DA $DCGrowth); EG=(DA $EdgeGrowth); CG=(DA $ConsumerGrowth)
        GM=(DA $GM); RD=(DA $RD); SGA=(DA $SGA); DSO=(DA $DSO); DIO=(DA $DIO); DPO=(DA $DPO); OCL=(DA $OCL)
        Capex=(DA $Capex); Dep=(DA $Depreciation); Other=(DA $Other)
    }
}

$Cases = @(
    (New-Case 'O1' 'Contracted Durability' (D '0.30') $moatR $true 4 `
        '27500,24000,1800' '0.18,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.045' '0.08,0.07,0.06,0.05,0.04,0.04,0.04,0.04,0.04' '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
        '0.83,0.80,0.75,0.68,0.62,0.58,0.55,0.53,0.52,0.51' '0.035,0.038,0.042,0.047,0.052,0.057,0.060,0.063,0.066,0.070' '0.020,0.021,0.022,0.024,0.025,0.026,0.027,0.028,0.029,0.030' `
        '54,54,54,55,55,56,56,57,58,60' '150,150,150,150,145,145,145,140,140,140' '70,70,70,70,68,68,68,65,65,65' '0.090,0.085,0.080,0.070,0.060,0.055,0.050,0.047,0.045,0.045' `
        '0.007,0.008,0.009,0.009,0.008,0.008,0.007,0.007,0.007,0.007' '0.005,0.0055,0.006,0.0065,0.007,0.007,0.007,0.007,0.007,0.007' '0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.009,0.008,0.008'),
    (New-Case 'O2' 'Managed Reversion' (D '0.45') $r $false 5 `
        '22500,19500,1700' '-0.12,-0.05,0.08,0.07,0.06,0.055,0.05,0.045,0.043' '-0.20,-0.10,0.06,0.05,0.05,0.045,0.04,0.04,0.04' '-0.10,-0.05,0.03,0.03,0.03,0.03,0.03,0.03,0.03' `
        '0.80,0.55,0.40,0.35,0.33,0.32,0.31,0.305,0.30,0.30' '0.040,0.060,0.080,0.085,0.090,0.095,0.095,0.100,0.100,0.100' '0.022,0.030,0.040,0.043,0.045,0.047,0.048,0.049,0.050,0.050' `
        '54,55,55,56,56,57,57,58,59,60' '160,190,180,170,160,155,150,150,150,150' '65,55,55,58,60,60,60,60,60,60' '0.090,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040,0.040' `
        '0.007,0.008,0.009,0.009,0.008,0.007,0.007,0.007,0.007,0.007' '0.005,0.006,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007' '0.015,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005'),
    (New-Case 'O3' 'Contract Fracture' (D '0.15') $r $false 5 `
        '16000,14000,1400' '-0.30,-0.10,0.10,0.08,0.07,0.06,0.055,0.05,0.045' '-0.35,-0.10,0.08,0.06,0.05,0.05,0.045,0.04,0.04' '-0.20,-0.05,0.04,0.03,0.03,0.03,0.03,0.03,0.03' `
        '0.68,0.05,0.12,0.25,0.30,0.31,0.30,0.29,0.28,0.28' '0.050,0.120,0.130,0.120,0.110,0.110,0.110,0.115,0.120,0.120' '0.030,0.080,0.070,0.060,0.055,0.055,0.055,0.057,0.060,0.060' `
        '58,70,65,62,60,60,60,60,60,60' '180,250,220,180,160,155,150,150,150,150' '55,40,45,50,55,55,58,60,60,60' '0.080,0.030,0.030,0.035,0.040,0.040,0.040,0.040,0.040,0.040' `
        '0.006,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007' '0.005,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007' '0.020,0.030,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005'),
    (New-Case 'O4' 'Technology Displacement' (D '0.08') $r $false 6 `
        '20000,18000,1600' '-0.25,-0.10,0.05,0.06,0.06,0.055,0.05,0.045,0.04' '-0.10,-0.05,0.04,0.05,0.05,0.045,0.04,0.04,0.04' '-0.10,0.00,0.03,0.03,0.03,0.03,0.03,0.03,0.03' `
        '0.74,0.30,0.22,0.25,0.28,0.29,0.29,0.28,0.27,0.27' '0.050,0.120,0.150,0.150,0.140,0.140,0.140,0.140,0.140,0.140' '0.025,0.060,0.070,0.070,0.065,0.065,0.065,0.065,0.060,0.060' `
        '55,60,60,58,58,58,58,58,60,60' '170,220,250,230,200,180,170,160,155,150' '60,45,40,45,50,52,55,55,55,55' '0.090,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040,0.040' `
        '0.008,0.012,0.015,0.015,0.012,0.010,0.009,0.008,0.008,0.008' '0.005,0.006,0.008,0.010,0.010,0.010,0.009,0.008,0.008,0.008' '0.020,0.040,0.050,0.040,0.030,0.025,0.020,0.015,0.010,0.008')
)

function CopyA([decimal[]]$a) { [decimal[]]$b=New-Object decimal[] $a.Count; for($i=0;$i-lt$a.Count;$i++){$b[$i]=$a[$i]}; return ,$b }
function Get-DF([decimal]$rate,[int]$n) {
    [decimal[]]$a=New-Object decimal[] $n; [decimal]$step=1/(1+$rate); [decimal]$run=1
    for($i=0;$i-lt$n;$i++){$run*=$step;$a[$i]=$run}; return ,$a
}

[decimal[]]$pvCheck=Get-DF (D '0.10') 1
if([math]::Abs(($pvCheck[0]*100)-(D '90.90909090909090909090909091')) -gt (D '0.000000000000000000000001')){throw 'PV check failed'}

function Value-Case {
    param($c,[decimal]$rate,[bool]$Hold=$false,[bool]$ForceNoMoat=$false)
    [decimal[]]$gm=CopyA $c.GM; [decimal[]]$rd=CopyA $c.RD; [decimal[]]$sga=CopyA $c.SGA
    [decimal[]]$dso=CopyA $c.DSO; [decimal[]]$dio=CopyA $c.DIO; [decimal[]]$dpo=CopyA $c.DPO; [decimal[]]$ocl=CopyA $c.OCL
    [decimal[]]$cx=CopyA $c.Capex; [decimal[]]$dep=CopyA $c.Dep; [decimal[]]$other=CopyA $c.Other
    if($Hold){$k=[int]$c.PreFade-1;for($i=$k+1;$i-lt10;$i++){$gm[$i]=$gm[$k];$rd[$i]=$rd[$k];$sga[$i]=$sga[$k];$dso[$i]=$dso[$k];$dio[$i]=$dio[$k];$dpo[$i]=$dpo[$k];$ocl[$i]=$ocl[$k];$cx[$i]=$cx[$k];$dep[$i]=$dep[$k]}}
    [decimal]$terminalR=if($c.HasMoat -and -not $ForceNoMoat){$rate+$o1Spread}else{$rate}
    [decimal[]]$df=Get-DF $rate 10
    [decimal]$dc=$c.P1DC;[decimal]$edge=$c.P1Edge;[decimal]$consumer=$c.P1Consumer
    [decimal]$priorNOWC=$openingNOWC;[decimal]$ppe=$openingPPE;[decimal]$fv=$openingFV;[decimal]$nol=0;[decimal]$pv=0
    [decimal]$lastRevenue=0;[decimal]$lastEbit=0;[decimal]$maxBalanceError=0
    for($i=0;$i-lt10;$i++){
        if($i-gt0){$dc*=1+$c.DCG[$i-1];$edge*=1+$c.EG[$i-1];$consumer*=1+$c.CG[$i-1]}
        [decimal]$sales=$dc+$edge+$consumer;[decimal]$gross=$sales*$gm[$i];[decimal]$ebit=$gross-($sales*$rd[$i])-($sales*$sga[$i])
        [decimal]$taxable=0;[decimal]$cashTax=0
        if($ebit-gt0){[decimal]$use=[math]::Min($nol,$ebit);$nol-=$use;$taxable=$ebit-$use;$cashTax=$taxable*$tax[$i]}else{$nol+=-$ebit}
        [decimal]$ni=$ebit-$cashTax;[decimal]$cogs=$sales-$gross
        [decimal]$opCash=[math]::Max($minimumCash,$sales*(D '0.04'))
        [decimal]$ar=$sales*$dso[$i]/365;[decimal]$inv=$cogs*$dio[$i]/365;[decimal]$oca=$sales*(D '0.013')
        [decimal]$ap=$cogs*$dpo[$i]/365;[decimal]$otherCL=$sales*$ocl[$i]
        [decimal]$nowc=$opCash+$ar+$inv+$oca-$ap-$otherCL;[decimal]$deltaWC=$nowc-$priorNOWC
        [decimal]$da=$sales*$dep[$i];[decimal]$capex=$sales*$cx[$i];[decimal]$otherReinv=$sales*$other[$i]
        [decimal]$ocf=$ni+$da-$capex-$deltaWC-$otherReinv
        $pv+=$ocf*$df[$i]
        $ppe+=$capex-$da;$fv+=$otherReinv
        [decimal]$oa=$opCash+$ar+$inv+$oca+$ppe+$fv+$goodwill+$otherNCA
        [decimal]$ol=$ap+$otherCL+$otherLTL;[decimal]$ic=$oa-$ol
        [decimal]$err=$oa-$ol-$ic;if([math]::Abs($err)-gt$maxBalanceError){$maxBalanceError=[math]::Abs($err)}
        $priorNOWC=$nowc;$lastRevenue=$sales;$lastEbit=$ebit
    }
    [decimal]$p11Nopat=$lastEbit*(1+$g)*(1-(D '0.21'))
    [decimal]$p11Investment=($g/$terminalR)*$p11Nopat
    [decimal]$p11OCF=$p11Nopat-$p11Investment
    [decimal]$tv=$p11OCF/($rate-$g);[decimal]$pvTV=$tv*$df[9]
    [decimal]$equity=$pv+$pvTV+$excessAssets
    return [pscustomobject]@{PerShare=$equity/$shares;PVExplicit=$pv;P11NOPAT=$p11Nopat;P11Investment=$p11Investment;TV=$tv;PVTV=$pvTV;MaxBalanceError=$maxBalanceError;R=$terminalR}
}

$expected=@{O1=(D '315.17');O2=(D '72.22');O3=(D '24.61');O4=(D '26.93')}
$probabilityTotal=(D '0.02')
$weighted=0
Write-Output ("CHECK PV100={0:N12}; r={1:P4}; g={2:P4}" -f ($pvCheck[0]*100),$r,$g)
Write-Output ("BASELINE TTM revenue={0}; op_income={1}; net_income={2}; DA={3}; capex={4}; SBC={5}" -f `
    ($Baseline.FY26Revenue+$Baseline.Q1FY27Revenue-$Baseline.Q1FY26Revenue), `
    ($Baseline.FY26OperatingIncome+$Baseline.Q1FY27OperatingIncome-$Baseline.Q1FY26OperatingIncome), `
    ($Baseline.FY26NetIncome+$Baseline.Q1FY27NetIncome-$Baseline.Q1FY26NetIncome), `
    ($Baseline.FY26DA+$Baseline.Q1FY27DA-$Baseline.Q1FY26DA), `
    ($Baseline.FY26Capex+$Baseline.Q1FY27Capex-$Baseline.Q1FY26Capex), `
    ($Baseline.FY26SBC+$Baseline.Q1FY27SBC-$Baseline.Q1FY26SBC))
[decimal]$ttmReportedNI=$Baseline.FY26NetIncome+$Baseline.Q1FY27NetIncome-$Baseline.Q1FY26NetIncome
[decimal]$ttmNormalizedNI=$ttmReportedNI-((D '1321')*(1-(D '0.13')))+((D '63')*(1-(D '0.13')))
[decimal]$ttmReportedOwnerCF=$ttmReportedNI+(D '156')-(D '181')-(D '3198')-(D '1403')
[decimal]$ttmNormalizedOwnerCF=$ttmNormalizedNI+(D '156')-(D '181')-(D '3198')-(D '1403')
Write-Output ("BASELINE owner_cf reported_NI_basis={0:N3}; normalized_NI={1:N3}; normalized_owner_cf_including_Nanya={2:N3}; normalized_operating_owner_cf_excluding_Nanya_purchase={3:N3}" -f $ttmReportedOwnerCF,$ttmNormalizedNI,$ttmNormalizedOwnerCF,($ttmNormalizedOwnerCF+(D '970')))

foreach($c in $Cases){
    $base=Value-Case $c $r $false $false;$minus=Value-Case $c ($r-(D '0.01')) $false $false;$plus=Value-Case $c ($r+(D '0.01')) $false $false;$held=Value-Case $c $r $true $false
    $probabilityTotal+=$c.Probability;$weighted+=$c.Probability*$base.PerShare
    Write-Output ("{0} model={1:N2} recomputed={2:N6} difference={3:N6}; P11_NOPAT={4:N3}; P11_investment={5:N3}; TV={6:N3}; balance_error={7}; sens={8:N2}/{9:N2}/{10:N2}/{11:N2}" -f $c.ID,$expected[$c.ID],$base.PerShare,($base.PerShare-$expected[$c.ID]),$base.P11NOPAT,$base.P11Investment,$base.TV,$base.MaxBalanceError,$minus.PerShare,$plus.PerShare,$base.PerShare,$held.PerShare)
}
Write-Output ("probability_total={0:N2}; original_weighted={1:N6}" -f $probabilityTotal,$weighted)

# Corrective state: O1 operating path without post-period-10 captivity; R therefore equals r.
$o1=$Cases[0]
$o6Base=Value-Case $o1 $r $false $true
$o6Minus=Value-Case $o1 ($r-(D '0.01')) $false $true
$o6Plus=Value-Case $o1 ($r+(D '0.01')) $false $true
$o6Held=Value-Case $o1 $r $true $true
[decimal]$revisedWeighted=(D '0.15')*(Value-Case $o1 $r $false $false).PerShare + (D '0.15')*$o6Base.PerShare
foreach($c in $Cases|Where-Object{$_.ID-ne'O1'}){$revisedWeighted+=$c.Probability*(Value-Case $c $r $false $false).PerShare}
Write-Output ("O6 no_moat value={0:N6}; P11_NOPAT={1:N3}; P11_investment={2:N3}; TV={3:N3}; sens={4:N2}/{5:N2}/{6:N2}/{7:N2}" -f $o6Base.PerShare,$o6Base.P11NOPAT,$o6Base.P11Investment,$o6Base.TV,$o6Minus.PerShare,$o6Plus.PerShare,$o6Base.PerShare,$o6Held.PerShare)
Write-Output ("revised_weighted={0:N6}; signed_effect={1:N6}" -f $revisedWeighted,($revisedWeighted-$weighted))

# The stated O3 path peaks in P6 (14.5% operating margin) and only fades in P7;
# recompute the held-ratio sensitivity from that actual pre-fade year.
$o3=$Cases[2]
$o3.PreFade=6
$o3HeldCorrected=Value-Case $o3 $r $true $false
Write-Output ("O3 corrected_held_prefade_P6={0:N6}; prior_reported_P5={1:N2}; change={2:N6}" -f $o3HeldCorrected.PerShare,(D '27.92'),($o3HeldCorrected.PerShare-(D '27.92')))

# O4's operating-margin plateau runs through P7 and fades in P8.
$o4=$Cases[3]
$o4.PreFade=7
$o4HeldCorrected=Value-Case $o4 $r $true $false
Write-Output ("O4 corrected_held_prefade_P7={0:N6}; prior_reported_P6={1:N2}; change={2:N6}" -f $o4HeldCorrected.PerShare,(D '28.36'),($o4HeldCorrected.PerShare-(D '28.36')))

# Rebuild O5 recovery from filed balance-sheet amounts and the model's stated
# recovery/claim haircuts. The common-equity floor is applied only after the
# unfloored recovery is computed.
[decimal]$o5Recoverable = `
    (D '5206') + `                       # cash and short investments, 100%
    ((D '2289') * (D '0.80')) + `        # Nanya
    ((D '6585') * (D '0.70')) + `        # receivables
    ((D '3016') * (D '0.25')) + `        # inventory
    ((D '705') * (D '0.20')) + `         # PP&E
    ((D '827') * (D '0.50')) + `         # Flash Ventures notes/investments
    ((D '2170') * (D '0.10'))            # other assets
[decimal]$o5Claims = (D '7659') + (D '838') + ((D '13066') * (D '0.50'))
[decimal]$o5Unfloored = ($o5Recoverable - $o5Claims) / $shares
[decimal]$o5Floored = [math]::Max((D '0'),$o5Unfloored)
Write-Output ("O5 recoverable={0:N3}; claims={1:N3}; unfloored={2:N6}; floored={3:N2}" -f $o5Recoverable,$o5Claims,$o5Unfloored,$o5Floored)
