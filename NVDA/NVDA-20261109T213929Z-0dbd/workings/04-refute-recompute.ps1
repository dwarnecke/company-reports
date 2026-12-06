# NVIDIA stage 04 independent recomputation. USD millions except per-share values.
# This script does not invoke or import the stage-03 model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Decimals([string]$Csv) {
    $out = @()
    foreach ($item in $Csv.Split(',')) { $out += [decimal]$item }
    return ,$out
}

function Factor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $Period; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

# Required decimal known-answer test.
[decimal]$Known = [decimal]100 / [decimal]1.10
if ($Known -ne [decimal]'90.90909090909090909090909091') { throw 'Decimal test failed.' }

# Independently keyed filing inputs for the research-stage TTM calculation.
$TtmInputs = @{
    Revenue = @(215938,177837,90805)
    NetIncome = @(120067,118010,45197)
    DA = @(2843,2124,1280)
    CapexPurchases = @(6042,4434,3122)
    CapexPrincipal = @(101,92,73)
    WorkingCapital = @(15949,27164,2368)
    GrossProfit = @(153463,133299,60521)
    OperatingIncome = @(130387,117270,50078)
    EquityGains = @(8918,23707,2073)
}

$Ttm = @{}
foreach ($key in $TtmInputs.Keys) {
    [decimal[]]$x = $TtmInputs[$key]
    $Ttm[$key] = $x[0] + $x[1] - $x[2]
}
[decimal]$TtmCashCapex = $Ttm.CapexPurchases + $Ttm.CapexPrincipal
[decimal]$TtmNetBorrowing = 24896
[decimal]$TtmOtherReinvestment = 15944
[decimal]$TtmOwnerUnnormalized = $Ttm.NetIncome + $Ttm.DA - $TtmCashCapex - $Ttm.WorkingCapital + $TtmNetBorrowing - $TtmOtherReinvestment
[decimal]$TtmNormalizedLow = $TtmOwnerUnnormalized - $TtmNetBorrowing - $Ttm.EquityGains * (1 - [decimal]0.16)
[decimal]$TtmNormalizedHigh = $TtmOwnerUnnormalized - $TtmNetBorrowing - $Ttm.EquityGains * (1 - [decimal]0.18)

# Common inputs re-keyed from the primary evidence and stated stage-03 assumptions.
[decimal]$Treasury = 0.0488
[decimal]$Erp = 0.0441
[decimal]$R = $Treasury + $Erp
[decimal]$Shares = 24242
[decimal]$ExcessAssets = 133783
[decimal]$FiledNwc = 63059 + 31575 + 3409 - 15059 - 26960
[decimal]$FiledFixed = 14285 + 2998
[decimal]$FiledOther = 21125 + 5390 - 4985
[decimal]$FiledIc = $FiledNwc + $FiledFixed + $FiledOther
[decimal]$OpeningDebt = 33366
[decimal]$L = $OpeningDebt / $FiledIc
[decimal]$OpeningNwc = $FiledNwc + 8640
[decimal]$OpeningFixed = $FiledFixed + 2700 - 1296
[decimal]$OpeningOther = $FiledOther
[decimal]$OpeningIc = $OpeningNwc + $OpeningFixed + $OpeningOther

$InterestRates = Decimals '0.0441022388059701492537313433,0.045,0.046,0.047,0.048,0.049,0.049,0.049,0.049,0.049'
$Probabilities = @{ O1=[decimal]0.32; O2=[decimal]0.41; O3=[decimal]0.16; O4=[decimal]0.105; O5=[decimal]0.005 }

$S = @{}
$S.O1 = @{
    Name='Platform compounds'; G=[decimal]0.03; Q=Decimals '124000,145000,165000,182000,200000'; Mix=Decimals '0.49,0.44,0.07'
    HV=Decimals '0,0.30,0.22,0.18,0.14,0.11,0.09,0.07,0.05,0.03'; HP=Decimals '0,0.04,0.03,0.02,0.02,0.015,0.01,0.01,0.01,0.01'
    AV=Decimals '0,0.35,0.26,0.20,0.15,0.12,0.09,0.07,0.05,0.03'; AP=Decimals '0,0.04,0.03,0.02,0.02,0.015,0.01,0.01,0.01,0.01'
    EV=Decimals '0,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03,0.02'; EP=Decimals '0,0.02,0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01'
    GM=Decimals '0.725,0.730,0.735,0.740,0.740,0.735,0.730,0.725,0.720,0.715'; Opex=Decimals '0.085,0.080,0.078,0.078,0.080,0.082,0.085,0.088,0.090,0.092'
    Tax=Decimals '0.17,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20,0.20'; Capex=Decimals '0.035,0.040,0.040,0.038,0.035,0.033,0.031,0.030,0.029,0.028'
    DA=Decimals '0.013,0.015,0.018,0.020,0.021,0.021,0.021,0.020,0.020,0.020'; Nwc=Decimals '0.160,0.150,0.140,0.130,0.120,0.115,0.110,0.105,0.102,0.100'
    Other=Decimals '0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005,0.005'; SBC=Decimals '0.028,0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020,0.020'
    Loss=Decimals '0,0,0,0,0,0,0,0,0,0'; NonNv=Decimals '0,0,0,0,0,0,0,0,0,0'; Nv=Decimals '3,4,4,5,5,5,5,5,5,5'; Platform=Decimals '0.08,0.10,0.12,0.14,0.16,0.18,0.20,0.21,0.22,0.23'; CnPremium=[decimal]0.05
}
$S.O2 = @{
    Name='Contested standard'; G=[decimal]0.025; Q=Decimals '120000,130000,138000,145000,150000'; Mix=Decimals '0.50,0.43,0.07'
    HV=Decimals '0,0.20,0.14,0.10,0.08,0.06,0.04,0.03,0.02,0.015'; HP=Decimals '0,0.02,0.01,0,0,-0.01,-0.01,0,0,0'
    AV=Decimals '0,0.25,0.18,0.12,0.09,0.06,0.04,0.03,0.02,0.015'; AP=Decimals '0,0.02,0.01,0,-0.01,-0.01,-0.01,0,0,0'
    EV=Decimals '0,0.10,0.08,0.07,0.05,0.04,0.03,0.03,0.02,0.02'; EP=Decimals '0,0.01,0.01,0.01,0,0,0,0,0,0'
    GM=Decimals '0.720,0.705,0.690,0.680,0.670,0.660,0.655,0.650,0.645,0.640'; Opex=Decimals '0.090,0.095,0.100,0.105,0.110,0.115,0.120,0.120,0.125,0.130'
    Tax=Decimals '0.17,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20,0.20'; Capex=Decimals '0.035,0.038,0.038,0.036,0.034,0.032,0.030,0.029,0.028,0.028'
    DA=Decimals '0.013,0.015,0.018,0.020,0.021,0.021,0.021,0.020,0.020,0.020'; Nwc=Decimals '0.160,0.155,0.150,0.145,0.140,0.135,0.130,0.125,0.120,0.115'
    Other=Decimals '0.020,0.018,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005'; SBC=Decimals '0.028,0.028,0.027,0.026,0.025,0.024,0.023,0.023,0.022,0.022'
    Loss=Decimals '0,0,0,0,0,0,0,0,0,0'; NonNv=Decimals '1,1,2,2,2,2,2,2,2,2'; Nv=Decimals '3,3,3,3,3,3,3,3,3,3'; Platform=Decimals '0.06,0.07,0.08,0.09,0.10,0.11,0.12,0.13,0.14,0.15'; CnPremium=[decimal]0.04
}
$S.O3 = @{
    Name='Open-stack displacement'; G=[decimal]0; Q=Decimals '116000,120000,122000,120000,118000'; Mix=Decimals '0.52,0.41,0.07'
    HV=Decimals '0,0.08,-0.05,-0.10,-0.08,-0.05,-0.02,0,0.01,0.01'; HP=Decimals '0,-0.05,-0.08,-0.10,-0.08,-0.05,-0.02,0,0,0'
    AV=Decimals '0,0.10,0,-0.08,-0.10,-0.07,-0.03,0,0.01,0.01'; AP=Decimals '0,-0.05,-0.10,-0.12,-0.10,-0.06,-0.03,0,0,0'
    EV=Decimals '0,0.05,0.03,0.02,0.02,0.02,0.02,0.02,0.02,0.02'; EP=Decimals '0,0,0,-0.01,-0.01,0,0,0,0,0'
    GM=Decimals '0.700,0.650,0.600,0.550,0.520,0.500,0.490,0.480,0.480,0.480'; Opex=Decimals '0.100,0.120,0.140,0.150,0.160,0.170,0.170,0.175,0.180,0.180'
    Tax=Decimals '0.17,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20,0.20'; Capex=Decimals '0.035,0.030,0.025,0.020,0.018,0.018,0.019,0.020,0.020,0.020'
    DA=Decimals '0.013,0.017,0.021,0.023,0.023,0.022,0.021,0.020,0.020,0.020'; Nwc=Decimals '0.160,0.150,0.130,0.110,0.100,0.095,0.090,0.090,0.090,0.090'
    Other=Decimals '0.030,0.030,0.020,0.010,0.005,0.005,0.005,0.005,0.005,0.005'; SBC=Decimals '0.030,0.030,0.028,0.026,0.024,0.022,0.021,0.020,0.020,0.020'
    Loss=Decimals '0,0,0,0,0,0,0,0,0,0'; NonNv=Decimals '1,2,3,4,4,4,4,4,4,4'; Nv=Decimals '3,3,2,2,2,2,2,2,2,2'; Platform=Decimals '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05'; CnPremium=[decimal]0.03
}
$S.O4 = @{
    Name='Financed overbuild'; G=[decimal]0; Q=Decimals '118000,122000,118000,105000,90000'; Mix=Decimals '0.54,0.39,0.07'
    HV=Decimals '0,0,-0.25,-0.35,-0.20,-0.05,0.05,0.06,0.05,0.01'; HP=Decimals '0,-0.05,-0.15,-0.20,-0.10,0,0,0,0,0'
    AV=Decimals '0,0,-0.30,-0.40,-0.20,0,0.08,0.08,0.06,0.01'; AP=Decimals '0,-0.05,-0.18,-0.20,-0.10,0,0,0,0,0'
    EV=Decimals '0,0,-0.10,-0.15,-0.10,0,0.03,0.04,0.03,0.01'; EP=Decimals '0,0,-0.05,-0.05,-0.05,0,0,0,0,0'
    GM=Decimals '0.690,0.550,0.450,0.480,0.520,0.550,0.570,0.580,0.585,0.590'; Opex=Decimals '0.110,0.180,0.200,0.190,0.170,0.160,0.150,0.150,0.150,0.150'
    Tax=Decimals '0.17,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20,0.20'; Capex=Decimals '0.050,0.050,0.020,0.010,0.015,0.020,0.022,0.024,0.025,0.025'
    DA=Decimals '0.013,0.020,0.030,0.040,0.040,0.035,0.030,0.028,0.027,0.027'; Nwc=Decimals '0.160,0.180,0.220,0.200,0.160,0.130,0.120,0.110,0.105,0.100'
    Other=Decimals '0.022035,0.060,0.150,0.100,0.050,0.020,0.010,0.007,0.005,0.005'; SBC=Decimals '0.030,0.030,0.028,0.025,0.022,0.020,0.018,0.017,0.016,0.015'
    Loss=Decimals '10000,25000,40000,20000,10000,2000,1000,500,0,0'; NonNv=Decimals '1,1,2,2,2,2,2,2,2,2'; Nv=Decimals '3,3,3,3,3,3,3,3,3,3'; Platform=Decimals '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04'; CnPremium=[decimal]0.02
}

function Recompute([string]$Id, [bool]$HoldP5) {
    $s = $S[$Id]
    [decimal]$p1 = ([decimal]83/[decimal]98)*$s.Q[0] + $s.Q[1] + $s.Q[2] + $s.Q[3] + ([decimal]9/[decimal]91)*$s.Q[4]
    [decimal[]]$h = @($p1*$s.Mix[0]); [decimal[]]$a = @($p1*$s.Mix[1]); [decimal[]]$e = @($p1*$s.Mix[2])
    for ($t=1; $t -lt 10; $t++) {
        $h += $h[$t-1]*(1+$s.HV[$t])*(1+$s.HP[$t])
        $a += $a[$t-1]*(1+$s.AV[$t])*(1+$s.AP[$t])
        $e += $e[$t-1]*(1+$s.EV[$t])*(1+$s.EP[$t])
    }

    [decimal]$debt=$OpeningDebt; [decimal]$nwc=$OpeningNwc; [decimal]$fixed=$OpeningFixed
    [decimal]$other=$OpeningOther; [decimal]$correctedOther=$OpeningOther; [decimal]$pv=0; [decimal]$df=1
    [decimal]$maxBalanceResidual=0; [decimal]$maxRollResidual=0; [decimal]$maxOwnerResidual=0
    [decimal]$peakDc=0; [decimal]$cumLoss=0; [decimal]$priorIc=$OpeningIc
    $rows=@()
    for ($t=0; $t -lt 10; $t++) {
        [int]$i = if ($HoldP5 -and $t -ge 5) { 4 } else { $t }
        [decimal]$revenue=$h[$t]+$a[$t]+$e[$t]; [decimal]$dc=$h[$t]+$a[$t]
        if ($dc -gt $peakDc) { $peakDc=$dc }
        [decimal]$ebit=$revenue*($s.GM[$i]-$s.Opex[$i]); [decimal]$interest=$debt*$InterestRates[$t]
        [decimal]$pbt=$ebit-$interest; [decimal]$tax=if($pbt -gt 0){$pbt*$s.Tax[$i]}else{0}; [decimal]$ni=$pbt-$tax
        [decimal]$da=$revenue*$s.DA[$i]; [decimal]$capex=$revenue*$s.Capex[$i]
        [decimal]$targetNwc=$revenue*$s.Nwc[$i]; [decimal]$wc=$targetNwc-$nwc; [decimal]$otherInv=$revenue*$s.Other[$i]
        [decimal]$netInv=$capex-$da+$wc+$otherInv; [decimal]$borrow=$L*$netInv
        if ($debt+$borrow -lt 0) { $borrow=-$debt }
        [decimal]$owner=$ni+$da-$capex-$wc-$otherInv+$borrow
        [decimal]$ownerCheck=$ni-$netInv+$borrow; [decimal]$ownerResidual=$owner-$ownerCheck
        if ($ownerResidual -lt 0) { $ownerResidual=-$ownerResidual }; if ($ownerResidual -gt $maxOwnerResidual) { $maxOwnerResidual=$ownerResidual }
        $df*=(1+$R); $pv+=$owner/$df

        $nwc=$targetNwc; $fixed+=$capex-$da; $other+=$otherInv; $correctedOther+=$otherInv-$s.Loss[$t]; $debt+=$borrow
        [decimal]$ic=$nwc+$fixed+$other; [decimal]$equity=$ic-$debt
        [decimal]$bal=$ic-$debt-$equity; if($bal -lt 0){$bal=-$bal}; if($bal -gt $maxBalanceResidual){$maxBalanceResidual=$bal}
        [decimal]$roll=$ic-$priorIc-$netInv; if($roll -lt 0){$roll=-$roll}; if($roll -gt $maxRollResidual){$maxRollResidual=$roll}; $priorIc=$ic
        $cumLoss+=$s.Loss[$t]
        [decimal]$decline=if($peakDc -gt 0){1-$dc/$peakDc}else{0}; [decimal]$cnMargin=$ebit/$revenue+$s.CnPremium
        [decimal]$platformRevenue=$revenue*$s.Platform[$t]; [decimal]$platformShare=$platformRevenue/$dc
        [decimal]$nopat=$ebit*(1-$s.Tax[$i]); [decimal]$debtNeutral=$nopat+$da-$capex-$wc-$otherInv
        [int]$o1Ungated=if($s.Nv[$t]-ge 4 -and ($platformRevenue-ge 30297 -or $platformShare-ge [decimal]0.10) -and $debtNeutral/$revenue-ge [decimal]0.35){1}else{0}
        [int]$o1Original=if(($t+1)-ge 2 -and $o1Ungated-eq 1){1}else{0}; [int]$o1Corrected=if(($t+1)-ge 3 -and $o1Ungated-eq 1){1}else{0}
        [int]$o3=if($s.NonNv[$t]-ge 3 -and ($decline-ge [decimal]0.10 -or $cnMargin-lt [decimal]0.50)){1}else{0}
        [int]$o4=if($cumLoss-ge [decimal]15148.5 -and $decline-ge [decimal]0.20){1}else{0}
        $rows += [pscustomobject]@{P=$t+1; Revenue=$revenue; EBIT=$ebit; NetIncome=$ni; DA=$da; Capex=$capex; WC=$wc; Other=$otherInv; NetBorrowing=$borrow; Owner=$owner; PV=$owner/$df; NWC=$nwc; Fixed=$fixed; OtherAsset=$other; CorrectedOtherAsset=$correctedOther; IC=$ic; Debt=$debt; Equity=$equity; CumLoss=$cumLoss; DC=$dc; Decline=$decline; CnMargin=$cnMargin; DebtNeutralMargin=$debtNeutral/$revenue; SBC=$revenue*$s.SBC[$i]; O1Original=$o1Original; O1Corrected=$o1Corrected; O3=$o3; O4=$o4 }
    }

    $last=$rows[9]; [int]$j=if($HoldP5){4}else{9}; [decimal]$tr=$last.Revenue*(1+$s.G)
    [decimal]$tebit=$tr*($s.GM[$j]-$s.Opex[$j]); [decimal]$tinterest=$last.Debt*[decimal]0.049
    [decimal]$tpbt=$tebit-$tinterest; [decimal]$ttax=if($tpbt-gt 0){$tpbt*$s.Tax[$j]}else{0}; [decimal]$tni=$tpbt-$ttax
    [decimal]$tda=$tr*$s.DA[$j]; [decimal]$tcapex=$tr*$s.Capex[$j]; [decimal]$tnwc=$tr*$s.Nwc[$j]
    [decimal]$twc=$tnwc-$last.NWC; [decimal]$tother=$tr*$s.Other[$j]; [decimal]$tnet=$tcapex-$tda+$twc+$tother
    [decimal]$tborrow=$L*$tnet; [decimal]$tocf=$tni+$tda-$tcapex-$twc-$tother+$tborrow
    [decimal]$tv=$tocf/($R-$s.G); [decimal]$tvpv=$tv/(Factor $R 10); [decimal]$equityValue=$pv+$tvpv+$ExcessAssets
    [decimal]$terminalNopat=$tebit*(1-$s.Tax[$j]); [decimal]$reinvest=$tnet/$terminalNopat
    [decimal]$ronic=if($reinvest-eq 0){0}else{$s.G/$reinvest}
    return [pscustomobject]@{Id=$Id; Rows=$rows; P1=$p1; PV=$pv; TVPV=$tvpv; PerShare=$equityValue/$Shares; TerminalRevenue=$tr; TerminalOwner=$tocf; TerminalReinvestment=$reinvest; Ronic=$ronic; MaxBalanceResidual=$maxBalanceResidual; MaxRollResidual=$maxRollResidual; MaxOwnerResidual=$maxOwnerResidual; CorrectedFinalOther=$rows[9].CorrectedOtherAsset; ReportedFinalOther=$rows[9].OtherAsset }
}

$Results=@{}; $PreFade=@{}
foreach($id in @('O1','O2','O3','O4')) { $Results[$id]=Recompute $id $false; $PreFade[$id]=Recompute $id $true }
[decimal]$O5Unfloored=-20000/(Factor $R 2); [decimal]$O5=0
[decimal]$ProbabilityTotal=0; foreach($p in $Probabilities.Values){$ProbabilityTotal+=$p}
[decimal]$Weighted=0; foreach($id in @('O1','O2','O3','O4')){$Weighted+=$Probabilities[$id]*$Results[$id].PerShare}; $Weighted+=$Probabilities.O5*$O5

$Modeled=@{O1=[decimal]'483.84367583974779840475052681';O2=[decimal]'205.40315710326152546259858235';O3=[decimal]'50.175266619331272194277798993';O4=[decimal]'31.28657878711237454954175021';O5=[decimal]0}

"KNOWN|100/1.10=$Known"
foreach($key in @('Revenue','NetIncome','DA','CapexPurchases','CapexPrincipal','WorkingCapital','GrossProfit','OperatingIncome','EquityGains')){"TTM|$key|FY=$($TtmInputs[$key][0])|CYTD=$($TtmInputs[$key][1])|PYTD=$($TtmInputs[$key][2])|TTM=$($Ttm[$key])"}
"TTM_OCF|CashCapex=$TtmCashCapex|UnnormalizedAfterOtherAndDebt=$TtmOwnerUnnormalized|DebtNeutralNormalizedLow=$TtmNormalizedLow|DebtNeutralNormalizedHigh=$TtmNormalizedHigh|MarginLow=$($TtmNormalizedLow/$Ttm.Revenue)|MarginHigh=$($TtmNormalizedHigh/$Ttm.Revenue)"
"RATE|Treasury=$Treasury|ERP=$Erp|r=$R|ProbabilityTotal=$ProbabilityTotal|L=$L|OpeningIC=$OpeningIc"
foreach($id in @('O1','O2','O3','O4')){
    $res=$Results[$id]; $modeledValue=$Modeled[$id]
    "VALUE|$id|Modeled=$modeledValue|Recomputed=$($res.PerShare)|Difference=$($res.PerShare-$modeledValue)|PV10=$($res.PV)|TVPV=$($res.TVPV)|PreFade=$($PreFade[$id].PerShare)"
    "CHECK|$id|OwnerResidual=$($res.MaxOwnerResidual)|BalanceResidual=$($res.MaxBalanceResidual)|RollResidual=$($res.MaxRollResidual)|P1Revenue=$($res.P1)|P1DebtNeutralMargin=$($res.Rows[0].DebtNeutralMargin)|P10DebtNeutralMargin=$($res.Rows[9].DebtNeutralMargin)|TerminalRevenue=$($res.TerminalRevenue)|TerminalOwner=$($res.TerminalOwner)|TerminalReinvest=$($res.TerminalReinvestment)|RONIC=$($res.Ronic)"
    "P1|$id|Revenue=$($res.Rows[0].Revenue)|RevenueVsAnnualizedGuidance=$(($res.Rows[0].Revenue/432000)-1)|RevenueVsRunRate=$(($res.Rows[0].Revenue/384884)-1)|GM=$($S[$id].GM[0])|Capex=$($res.Rows[0].Capex)|DA=$($res.Rows[0].DA)|Tax=$($S[$id].Tax[0])|SBC=$($res.Rows[0].SBC)"
}
"PARTITION|O1|OriginalFlags=$((($Results.O1.Rows|ForEach-Object{$_.O1Original})-join ','))|CorrectedFlags=$((($Results.O1.Rows|ForEach-Object{$_.O1Corrected})-join ','))|OriginalResolution=P3|CorrectedResolution=P4"
"PARTITION|O3|Flags=$((($Results.O3.Rows|ForEach-Object{$_.O3})-join ','))|Resolution=P4"
"PARTITION|O4|Flags=$((($Results.O4.Rows|ForEach-Object{$_.O4})-join ','))|Resolution=P3"
"O4_BALANCE_CORRECTION|ReportedOtherFinal=$($Results.O4.ReportedFinalOther)|CorrectedOtherFinal=$($Results.O4.CorrectedFinalOther)|CumulativeLoss=$($Results.O4.Rows[9].CumLoss)|ValuationEffect=0"
"VALUE|O5|Modeled=0|Recomputed=$O5|Unfloored=$O5Unfloored|Difference=0"
"WEIGHTED|Recomputed=$Weighted"
[decimal]$DisplayO3Effect=$Results.O3.PerShare-[decimal]50.1793
[decimal]$DisplayO4Effect=$Results.O4.PerShare-[decimal]31.2858
[decimal]$DisplayWeightedEffect=$Probabilities.O3*$DisplayO3Effect+$Probabilities.O4*$DisplayO4Effect
"DISPLAY_TRANSCRIPTION|O3Effect=$DisplayO3Effect|O4Effect=$DisplayO4Effect|WeightedEffect=$DisplayWeightedEffect"
[decimal]$PerBillionExcessAssetEffect=[decimal]1000/$Shares
[decimal]$PerBillionWeightedEffect=$PerBillionExcessAssetEffect*($Probabilities.O1+$Probabilities.O2+$Probabilities.O3+$Probabilities.O4)
"UNPUBLISHED_STUB_SENSITIVITY|Per1bnOperatingOutcome=$PerBillionExcessAssetEffect|Per1bnWeighted=$PerBillionWeightedEffect"
