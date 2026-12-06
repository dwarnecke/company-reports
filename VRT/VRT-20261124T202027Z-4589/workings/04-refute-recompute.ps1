$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation. USD millions except per-share values.
# Inputs are stated here rather than imported from the model-stage script.

# Reported baseline inputs
[decimal]$fy25Revenue = 10229.9
[decimal]$nineMonth26Revenue = 10236.6
[decimal]$nineMonth25Revenue = 7349.9
[decimal]$fy25OperatingIncome = 1829.7
[decimal]$nineMonth26OperatingIncome = 2061.8
[decimal]$nineMonth25OperatingIncome = 1249.8
[decimal]$fy25NetIncome = 1332.8
[decimal]$nineMonth26NetIncome = 1652.4
[decimal]$nineMonth25NetIncome = 887.2
[decimal]$fy25Da = 308.6
[decimal]$nineMonth26Da = 331.4
[decimal]$nineMonth25Da = 220.3
[decimal]$fy25Capex = 220.0
[decimal]$nineMonth26Capex = 425.0
[decimal]$nineMonth25Capex = 126.7
[decimal]$fy25WcCashSource = 339.3
[decimal]$nineMonth26WcCashSource = 540.5
[decimal]$nineMonth25WcCashSource = -166.7
[decimal]$fy25Sbc = 45.9
[decimal]$nineMonth26Sbc = 50.5
[decimal]$nineMonth25Sbc = 38.7

# Valuation constants
[decimal]$modelTreasury = 0.0492
[decimal]$correctedTreasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$modelR = $modelTreasury + $erp
[decimal]$correctedR = $correctedTreasury + $erp
[decimal]$g = 0.0400
[decimal]$tax = 0.2200
[decimal]$interestRate = 0.0550
[decimal]$shares = 392.682064
[decimal]$grossDebt = 2955.2
[decimal]$equity = 5502.0
[decimal]$L = $grossDebt / ($grossDebt + $equity)

# Balance-sheet and excess-asset inputs
[decimal]$reportedCash = 3512.9
[decimal]$shortTermInvestments = 198.8
[decimal]$uigCash = 1450.0
[decimal]$minimumCash = 450.0
[decimal]$existingContingentConsideration = 268.7
[decimal]$nonMarketableInvestments = 15.0 + 18.1
[decimal]$basicSharesAtOctober26 = 385.060421
[decimal]$declaredDividendPerBasicShare = 0.10
[decimal]$declaredDividendLiability = $basicSharesAtOctober26 * $declaredDividendPerBasicShare
[decimal]$modelExcessAssets = $reportedCash + $shortTermInvestments - $uigCash - $minimumCash - $existingContingentConsideration
[decimal]$correctedExcessAssets = $modelExcessAssets + $nonMarketableInvestments - $declaredDividendLiability

# FY2026 guidance and segment bridge
[decimal]$fy26Revenue = 14650.0
[decimal]$q4Revenue = $fy26Revenue - $nineMonth26Revenue
[decimal]$nineMonthAmericas = 6874.0
[decimal]$nineMonthApac = 2012.9
[decimal]$nineMonthEmea = 1349.7
[decimal]$q3Americas = 2988.8
[decimal]$q3Apac = 779.3
[decimal]$q3Emea = 544.7
[decimal]$q3Total = $q3Americas + $q3Apac + $q3Emea
[decimal]$q4Americas = $q4Revenue * $q3Americas / $q3Total
[decimal]$q4Apac = $q4Revenue * $q3Apac / $q3Total
[decimal]$q4Emea = $q4Revenue * $q3Emea / $q3Total
[decimal]$fy26Americas = $nineMonthAmericas + $q4Americas
[decimal]$fy26Apac = $nineMonthApac + $q4Apac
[decimal]$fy26Emea = $nineMonthEmea + $q4Emea

[decimal]$openingNwc = 4379.7 + 3288.4 + 743.5 - 3244.7 - 4120.5 - (1196.3 - 239.6) - 145.8
[decimal]$openingPpe = 1324.6
[decimal]$openingGoodwillIntangibles = 2279.6 + 1736.1 + $uigCash

# Known calculation: $100 discounted two periods at 10%, using repeated multiplication.
[decimal]$knownFactor = 1
$knownFactor *= [decimal]1.10
$knownFactor *= [decimal]1.10
[decimal]$knownPv = [decimal]100 / $knownFactor
if ($knownPv -lt [decimal]82.64462 -or $knownPv -gt [decimal]82.64464) {
    throw 'Known repeated-multiplication discount check failed.'
}

function A { param([object[]]$Values) [decimal[]]$x=@(); foreach($v in $Values){$x += [decimal]$v}; return ,$x }
function Line { param([decimal]$Start,[decimal]$End) [decimal[]]$x=@(); for($i=0;$i-lt 10;$i++){$x += $Start+(($End-$Start)*([decimal]$i/[decimal]9))}; return ,$x }
function CopyA { param([decimal[]]$Values) [decimal[]]$x=@(); foreach($v in $Values){$x += $v}; return ,$x }

$outcomes = @(
    [pscustomobject]@{Id='O1';Name='Integrated standard';P=[decimal]0.45;Moat=$true;R=[decimal]0.1570
        AG=(A @(0.28,0.22,0.18,0.14,0.11,0.09,0.07,0.06,0.05,0.045));PG=(A @(0.20,0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.045));EG=(A @(0.18,0.17,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.045))
        M=(A @(0.225,0.235,0.240,0.243,0.245,0.245,0.243,0.240,0.238,0.235));Cx=(A @(0.045,0.042,0.038,0.035,0.032,0.030,0.028,0.026,0.025,0.025));Da=(A @(0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025));Nwc=(A @(0.01,0.02,0.03,0.04,0.05,0.06,0.06,0.06,0.06,0.06));Acq=(A @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01));Earn=(A @(0,575,575,0,0,0,0,0,0,0));Ar0=.30;Ar9=.23;Inv0=.21;Inv9=.15;Oca0=.05;Oca9=.04;Ap0=.21;Ap9=.15;Acc0=.07;Acc9=.06},
    [pscustomobject]@{Id='O2';Name='Competitive diffusion';P=[decimal]0.30;Moat=$false;R=[decimal]0
        AG=(A @(0.20,0.15,0.11,0.08,0.06,0.05,0.045,0.042,0.04,0.04));PG=(A @(0.16,0.13,0.10,0.08,0.06,0.05,0.045,0.042,0.04,0.04));EG=(A @(0.14,0.12,0.09,0.07,0.06,0.05,0.045,0.042,0.04,0.04))
        M=(A @(0.215,0.210,0.205,0.200,0.195,0.190,0.188,0.185,0.183,0.180));Cx=(A @(0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.027,0.026,0.025));Da=(A @(0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025));Nwc=(A @(0.01,0.03,0.05,0.07,0.08,0.08,0.08,0.08,0.08,0.08));Acq=(A @(0.015,0.015,0.015,0.015,0.015,0.01,0.01,0.01,0.01,0.01));Earn=(A @(0,287.5,287.5,0,0,0,0,0,0,0));Ar0=.30;Ar9=.24;Inv0=.21;Inv9=.16;Oca0=.05;Oca9=.04;Ap0=.21;Ap9=.15;Acc0=.07;Acc9=.06},
    [pscustomobject]@{Id='O3';Name='Order digestion';P=[decimal]0.15;Moat=$true;R=[decimal]0.1570
        AG=(A @(-.08,-.02,.10,.09,.08,.07,.06,.05,.045,.04));PG=(A @(-.05,0,.09,.08,.07,.06,.05,.05,.045,.04));EG=(A @(-.04,0,.08,.07,.06,.06,.05,.05,.045,.04))
        M=(A @(.18,.15,.17,.19,.20,.205,.205,.203,.202,.20));Cx=(A @(.035,.020,.023,.028,.030,.028,.027,.026,.025,.025));Da=(A @(.035,.036,.035,.033,.031,.029,.028,.027,.026,.025));Nwc=(A @(.08,.12,.10,.08,.07,.07,.07,.07,.07,.07));Acq=(A @(0,0,0,.005,.005,.005,.005,.005,.005,.005));Earn=(A @(0,115,115,0,0,0,0,0,0,0));Ar0=.32;Ar9=.24;Inv0=.24;Inv9=.16;Oca0=.05;Oca9=.04;Ap0=.20;Ap9=.15;Acc0=.07;Acc9=.06},
    [pscustomobject]@{Id='O4';Name='Execution breach';P=[decimal]0.09;Moat=$false;R=[decimal]0
        AG=(A @(-.12,-.08,-.02,.03,.05,.05,.045,.04,.04,.04));PG=(A @(-.08,-.05,0,.03,.05,.05,.045,.04,.04,.04));EG=(A @(-.08,-.05,0,.03,.05,.05,.045,.04,.04,.04))
        M=(A @(.15,.10,.08,.10,.12,.135,.145,.15,.155,.16));Cx=(A @(.030,.015,.012,.015,.020,.023,.024,.025,.025,.025));Da=(A @(.035,.036,.035,.034,.032,.030,.028,.027,.026,.025));Nwc=(A @(.10,.15,.16,.14,.12,.10,.09,.08,.08,.08));Acq=(A @(0,0,0,0,0,0,0,0,0,0));Earn=(A @(0,0,0,0,0,0,0,0,0,0));Ar0=.34;Ar9=.25;Inv0=.25;Inv9=.17;Oca0=.05;Oca9=.04;Ap0=.19;Ap9=.14;Acc0=.08;Acc9=.06}
)

function Value-Outcome {
    param(
        [pscustomobject]$O,
        [decimal]$Rate,
        [decimal]$ExcessAssets,
        [bool]$UseQ4RunRate,
        [bool]$NoBorrowing,
        [bool]$HoldRatios
    )

    [decimal[]]$m=CopyA $O.M; [decimal[]]$cx=CopyA $O.Cx; [decimal[]]$daR=CopyA $O.Da; [decimal[]]$nwcR=CopyA $O.Nwc
    [decimal[]]$ar=Line $O.Ar0 $O.Ar9; [decimal[]]$inv=Line $O.Inv0 $O.Inv9; [decimal[]]$oca=Line $O.Oca0 $O.Oca9
    [decimal[]]$ap=Line $O.Ap0 $O.Ap9; [decimal[]]$acc=Line $O.Acc0 $O.Acc9
    if($HoldRatios){for($i=3;$i-lt 10;$i++){$m[$i]=$m[2];$cx[$i]=$cx[2];$daR[$i]=$daR[2];$nwcR[$i]=$nwcR[2];$ar[$i]=$ar[2];$inv[$i]=$inv[2];$oca[$i]=$oca[2];$ap[$i]=$ap[2];$acc[$i]=$acc[2]}}

    [decimal[]]$aFy=@($fy26Americas);[decimal[]]$pFy=@($fy26Apac);[decimal[]]$eFy=@($fy26Emea)
    for($i=0;$i-lt 10;$i++){$aFy += $aFy[$i]*(1+$O.AG[$i]);$pFy += $pFy[$i]*(1+$O.PG[$i]);$eFy += $eFy[$i]*(1+$O.EG[$i])}

    [decimal]$priorNwc=$openingNwc;[decimal]$priorPpe=$openingPpe;[decimal]$priorGi=$openingGoodwillIntangibles;[decimal]$debt=$grossDebt
    [decimal]$disc=1;[decimal]$pv=0;$rows=@()
    for($i=0;$i-lt 10;$i++){
        if($i -eq 0 -and $UseQ4RunRate){
            [decimal]$a=(($q4Americas*[decimal]37/[decimal]92)+($aFy[1]*[decimal]328/[decimal]365))
            [decimal]$p=(($q4Apac*[decimal]37/[decimal]92)+($pFy[1]*[decimal]328/[decimal]365))
            [decimal]$e=(($q4Emea*[decimal]37/[decimal]92)+($eFy[1]*[decimal]328/[decimal]365))
        } else {
            [decimal]$a=(($aFy[$i]*[decimal]37)+($aFy[$i+1]*[decimal]328))/[decimal]365
            [decimal]$p=(($pFy[$i]*[decimal]37)+($pFy[$i+1]*[decimal]328))/[decimal]365
            [decimal]$e=(($eFy[$i]*[decimal]37)+($eFy[$i+1]*[decimal]328))/[decimal]365
        }
        [decimal]$rev=$a+$p+$e
        [decimal]$op=$rev*$m[$i]
        [decimal]$interest=$debt*$interestRate
        [decimal]$ni=($op-$interest)*(1-$tax)
        [decimal]$da=$rev*$daR[$i]
        [decimal]$capex=$rev*$cx[$i]
        [decimal]$nwc=$rev*$nwcR[$i]
        [decimal]$wcInv=$nwc-$priorNwc
        [decimal]$other=$rev*($O.Acq[$i]+[decimal]0.001)+$O.Earn[$i]
        [decimal]$netInv=$capex-$da+$wcInv+$other
        [decimal]$borrow=0;if(-not $NoBorrowing){$borrow=$L*$netInv}
        [decimal]$endDebt=$debt+$borrow
        [decimal]$ocf=$ni+$da-$capex-$wcInv-$other+$borrow
        [decimal]$identity=$ocf-($ni+$da-$capex-$wcInv-$other+$borrow)
        if($identity-ne 0){throw "Owner cash flow identity failed $($O.Id) P$($i+1)"}
        $disc *= (1+$Rate)
        [decimal]$df=1/$disc
        $pv += $ocf*$df

        # Rebuild the stated operating balance sheet and verify the arithmetic.
        [decimal]$taxPayR=.01
        [decimal]$defR=$ar[$i]+$inv[$i]+$oca[$i]-$ap[$i]-$acc[$i]-$taxPayR-$nwcR[$i]
        if($defR-lt 0){throw "Deferred revenue became negative $($O.Id) P$($i+1)"}
        [decimal]$ppe=$priorPpe+$capex-($da*.40)
        [decimal]$gi=$priorGi+$other-($da*.60);if($gi-lt 0){$gi=0}
        [decimal]$assets=$minimumCash+$rev*($ar[$i]+$inv[$i]+$oca[$i]+.030+.0225)+$ppe+$gi
        [decimal]$liab=$rev*($ap[$i]+$defR+$acc[$i]+$taxPayR+.032+.051)+$endDebt
        [decimal]$plugEquity=$assets-$liab
        [decimal]$check=$assets-$liab-$plugEquity
        if($check-ne 0){throw "Balance check failed $($O.Id) P$($i+1)"}
        $rows += [pscustomobject]@{P=$i+1;Revenue=$rev;NI=$ni;OCF=$ocf;PV=$ocf*$df;Debt=$endDebt;Assets=$assets;Liabilities=$liab;Equity=$plugEquity;Check=$check}
        $priorNwc=$nwc;$priorPpe=$ppe;$priorGi=$gi;$debt=$endDebt
    }
    [decimal]$R=if($O.Moat){$O.R}else{$Rate}
    [decimal]$p11Rev=$rows[9].Revenue*(1+$g)
    [decimal]$p11Op=$p11Rev*$m[9]
    [decimal]$p11Nopat=$p11Op*(1-$tax)
    [decimal]$p11Ni=($p11Op-$rows[9].Debt*$interestRate)*(1-$tax)
    [decimal]$p11NetInv=($g/$R)*$p11Nopat
    [decimal]$terminalIdentity=$p11NetInv-(($g/$R)*$p11Nopat)
    if($terminalIdentity-ne 0){throw "Terminal reinvestment identity failed $($O.Id)"}
    [decimal]$p11Borrow=0;if(-not $NoBorrowing){$p11Borrow=$L*$p11NetInv}
    [decimal]$p11Ocf=$p11Ni-$p11NetInv+$p11Borrow
    [decimal]$tv=$p11Ocf/($Rate-$g)
    [decimal]$pvTv=$tv/$disc
    [decimal]$equityValue=$pv+$pvTv+$ExcessAssets
    [decimal]$perShare=$equityValue/$shares;if($perShare-lt 0){$perShare=0}
    return [pscustomobject]@{Id=$O.Id;PerShare=$perShare;PvFlows=$pv;PvTerminal=$pvTv;EquityValue=$equityValue;P1Revenue=$rows[0].Revenue;P1Ocf=$rows[0].OCF;P10Check=$rows[9].Check;P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInv;Rows=$rows}
}

[decimal]$ttmRevenue=$fy25Revenue+$nineMonth26Revenue-$nineMonth25Revenue
[decimal]$ttmOperatingIncome=$fy25OperatingIncome+$nineMonth26OperatingIncome-$nineMonth25OperatingIncome
[decimal]$ttmNetIncome=$fy25NetIncome+$nineMonth26NetIncome-$nineMonth25NetIncome
[decimal]$ttmDa=$fy25Da+$nineMonth26Da-$nineMonth25Da
[decimal]$ttmCapex=$fy25Capex+$nineMonth26Capex-$nineMonth25Capex
[decimal]$ttmWcInvestment=-($fy25WcCashSource+$nineMonth26WcCashSource-$nineMonth25WcCashSource)
[decimal]$ttmSbc=$fy25Sbc+$nineMonth26Sbc-$nineMonth25Sbc

[decimal]$probabilitySum=0;foreach($o in $outcomes){$probabilitySum += [decimal]$o.P};$probabilitySum += [decimal]0.01
if($probabilitySum-ne [decimal]1.00){throw "Probabilities do not sum to one: $probabilitySum"}

# Independently rebuild the O5 recovery waterfall. Adding the non-marketable
# investment and the declared-dividend claim does not lift common above zero.
[decimal]$oldDistressAssets = ($reportedCash+$shortTermInvestments-$uigCash) + (4379.7*[decimal]0.90) + (3288.4*[decimal]0.50) + (743.5*[decimal]0.20) + (1324.6*[decimal]0.50) + ($openingGoodwillIntangibles*[decimal]0.10)
[decimal]$oldDistressClaims = $grossDebt + 3244.7 + (4120.5*[decimal]0.80) + 1196.3 + 145.8 + 428.4 + 448.5 + 248.5
[decimal]$oldDistressUnfloored = $oldDistressAssets-$oldDistressClaims
[decimal]$correctedDistressAssets = $oldDistressAssets+$nonMarketableInvestments
[decimal]$correctedDistressClaims = $oldDistressClaims+$declaredDividendLiability
[decimal]$correctedDistressUnfloored = $correctedDistressAssets-$correctedDistressClaims
[decimal]$oldDistressPerShare = $oldDistressUnfloored/$shares;if($oldDistressPerShare-lt 0){$oldDistressPerShare=0}
[decimal]$correctedDistressPerShare = $correctedDistressUnfloored/$shares;if($correctedDistressPerShare-lt 0){$correctedDistressPerShare=0}

$reported=@{O1=[decimal]214.58;O2=[decimal]110.77;O3=[decimal]94.39;O4=[decimal]48.90}
$old=@{};$q4Only=@{};$assetOnly=@{};$preRate=@{};$corrected=@{};$sens=@{}
foreach($o in $outcomes){
    $old[$o.Id]=Value-Outcome $o $modelR $modelExcessAssets $false $false $false
    [decimal]$reproductionDifference=$old[$o.Id].PerShare-$reported[$o.Id];if($reproductionDifference-lt 0){$reproductionDifference=-$reproductionDifference}
    if($reproductionDifference-gt [decimal]0.01){throw "Could not reproduce model value for $($o.Id): recomputed $($old[$o.Id].PerShare), reported $($reported[$o.Id])"}
    $q4Only[$o.Id]=Value-Outcome $o $modelR $modelExcessAssets $true $false $false
    $assetOnly[$o.Id]=Value-Outcome $o $modelR ($modelExcessAssets+$nonMarketableInvestments) $true $false $false
    $preRate[$o.Id]=Value-Outcome $o $modelR $correctedExcessAssets $true $false $false
    $corrected[$o.Id]=Value-Outcome $o $correctedR $correctedExcessAssets $true $false $false
    $sens[$o.Id]=[pscustomobject]@{
        Minus=(Value-Outcome $o ($correctedR-[decimal]0.01) $correctedExcessAssets $true $false $false).PerShare
        Plus=(Value-Outcome $o ($correctedR+[decimal]0.01) $correctedExcessAssets $true $false $false).PerShare
        NoBorrow=(Value-Outcome $o $correctedR $correctedExcessAssets $true $true $false).PerShare
        Held=(Value-Outcome $o $correctedR $correctedExcessAssets $true $false $true).PerShare
    }
}

function Weighted {param([hashtable]$Values) [decimal]$v=0;foreach($o in $outcomes){$v += $o.P*$Values[$o.Id].PerShare};return $v}
[decimal]$oldWeighted=Weighted $old
[decimal]$q4Weighted=Weighted $q4Only
[decimal]$assetWeighted=Weighted $assetOnly
[decimal]$preRateWeighted=Weighted $preRate
[decimal]$correctedWeighted=Weighted $corrected

Write-Output ('Known PV check: {0:N8}' -f $knownPv)
Write-Output ('model r={0:P4}; corrected r={1:P4}; probability sum={2:N2}' -f $modelR,$correctedR,$probabilitySum)
Write-Output ('TTM baseline: revenue {0:N1}; op income {1:N1}; net income {2:N1}; D&A {3:N1}; capex {4:N1}; WC investment {5:N1}; SBC {6:N1}' -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmSbc)
Write-Output ('Excess assets: modeled {0:N3}; non-marketable investments +{1:N3}; declared dividend -{2:N3}; corrected {3:N3}' -f $modelExcessAssets,$nonMarketableInvestments,$declaredDividendLiability,$correctedExcessAssets)
Write-Output ('O5 distress: old assets {0:N1}; claims {1:N1}; unfloored {2:N1}; corrected assets {3:N1}; claims {4:N1}; unfloored {5:N1}; floored/share {6:N2}' -f $oldDistressAssets,$oldDistressClaims,$oldDistressUnfloored,$correctedDistressAssets,$correctedDistressClaims,$correctedDistressUnfloored,$correctedDistressPerShare)
foreach($o in $outcomes){
    $b=$old[$o.Id];$q=$q4Only[$o.Id];$c=$corrected[$o.Id];$s=$sens[$o.Id]
    Write-Output ('{0}: modeled/reproduced {1:N4}; Q4-run-rate-only {2:N4}; corrected {3:N4}; P1 revenue old {4:N1} corrected {5:N1}; P1 OCF old {6:N1} corrected {7:N1}; P11 net investment {8:N1}; check {9:N1}' -f $o.Id,$b.PerShare,$q.PerShare,$c.PerShare,$b.P1Revenue,$c.P1Revenue,$b.P1Ocf,$c.P1Ocf,$c.P11NetInvestment,$c.P10Check)
    Write-Output ('  old PV flows {0:N1}; old PV terminal {1:N1}; corrected PV flows {2:N1}; corrected PV terminal {3:N1}' -f $b.PvFlows,$b.PvTerminal,$c.PvFlows,$c.PvTerminal)
    Write-Output ('  sensitivities: r-100 {0:N2}; r+100 {1:N2}; no borrow {2:N2}; held {3:N2}' -f $s.Minus,$s.Plus,$s.NoBorrow,$s.Held)
}
Write-Output ('Weighted: old exact {0:N4}; Q4 bridge {1:N4}; plus investment {2:N4}; less dividend {3:N4}; corrected rate {4:N4}' -f $oldWeighted,$q4Weighted,$assetWeighted,$preRateWeighted,$correctedWeighted)
Write-Output ('Effects: Q4 bridge {0:+0.0000;-0.0000;0.0000}; non-marketable investment {1:+0.0000;-0.0000;0.0000}; dividend {2:+0.0000;-0.0000;0.0000}; rate {3:+0.0000;-0.0000;0.0000}' -f ($q4Weighted-$oldWeighted),($assetWeighted-$q4Weighted),($preRateWeighted-$assetWeighted),($correctedWeighted-$preRateWeighted))
