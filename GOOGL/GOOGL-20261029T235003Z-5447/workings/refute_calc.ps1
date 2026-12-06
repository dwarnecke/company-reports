param([switch]$Library)

$ErrorActionPreference = "Stop"

# Load only the raw case inputs.  The calculations below do not call Build-Schedule
# or Get-Terminal, so this is an independent implementation of the DCF identities.
. .\model_calc.ps1 -Mode Library

function F2([decimal]$x){ return ('{0:N2}' -f $x) }
function F3([decimal]$x){ return ('{0:N3}' -f $x) }
function FP([decimal]$x){ return ('{0:N2}%' -f ($x*[decimal]100)) }

function Audit-Case($c){
    $s=[decimal]250.093; $y=[decimal]43.528; $n=[decimal]29.557
    $u=[decimal]53.163; $cl=[decimal]93.169; $o=[decimal]1.588
    $fixed=$startingFixed; $nwc=$startingNwc; $factor=[decimal]1
    $pv=[decimal]0; $rows=@(); $maxBridgeResidual=[decimal]0
    $maxIcResidual=[decimal]0; $priorInvested=$fixed+$nwc+$operatingCash

    for($i=0;$i -lt 10;$i++){
        $t=$i+1
        if($c.DistressYear -gt 0 -and $t -gt $c.DistressYear){ continue }

        $s=$s*(1+$c.SV[$i])*(1+$c.SP[$i])
        $y=$y*(1+$c.YV[$i])*(1+$c.YP[$i])
        $n=$n*(1+$c.NV[$i])*(1+$c.NP[$i])
        $u=$u*(1+$c.UV[$i])*(1+$c.UP[$i])
        $cl=$cl*(1+$c.CV[$i])*(1+$c.CP[$i])
        $o=$o*(1+$c.OV[$i])*(1+$c.OP[$i])
        $services=$s+$y+$n+$u; $revenue=$services+$cl+$o
        $servicesOi=$services*$c.SM[$i]; $cloudOi=$cl*$c.CM[$i]
        $otherOi=$o*$c.OM[$i]; $corp=$revenue*$c.Corp[$i]
        $op=$servicesOi+$cloudOi+$otherOi-$corp
        $pretax=$op-$interestExpense
        if($pretax -gt 0){$tax=$pretax*$c.Tax[$i]}else{$tax=[decimal]0}
        if($t -le 2){
            $pref=[decimal]1.203125
        }elseif($t -eq 3){
            $pref=[decimal]1.203125*[decimal]198/[decimal]365
        }else{
            $pref=[decimal]0
        }
        $ni=$pretax-$tax-$pref
        $da=$revenue*$c.DA[$i]; $capex=$revenue*$c.Capex[$i]
        $wc=$revenue*$c.WC[$i]; $other=$revenue*$c.OtherReinv[$i]
        $owner=$ni+$da-$capex-$wc-$other
        $bridgeResidual=$owner-($ni+$da-$capex-$wc-$other)
        if($bridgeResidual -lt 0){$abs=-$bridgeResidual}else{$abs=$bridgeResidual}
        if($abs -gt $maxBridgeResidual){$maxBridgeResidual=$abs}

        $fixed=$fixed+$capex+$other-$da; $nwc=$nwc+$wc
        $invested=$fixed+$nwc+$operatingCash
        $deltaIc=$invested-$priorInvested
        $icResidual=$deltaIc-($capex+$other-$da+$wc)
        if($icResidual -lt 0){$absIc=-$icResidual}else{$absIc=$icResidual}
        if($absIc -gt $maxIcResidual){$maxIcResidual=$absIc}
        $priorInvested=$invested

        $factor=$factor*(1+$r); $pv+=$owner/$factor
        $inflation=[decimal]1
        for($j=0;$j -le $i;$j++){$inflation=$inflation*[decimal]1.02}
        $realSearch=$s/$inflation
        $searchOi=$servicesOi*($s/$services)-$corp*[decimal]0.40
        $platformOi=$servicesOi*(($y+$n+$u)/$services)+$cloudOi+$otherOi-$corp*[decimal]0.60
        if($searchOi -gt 0){$searchPositive=$searchOi}else{$searchPositive=[decimal]0}
        if($platformOi -gt 0){$platformPositive=$platformOi}else{$platformPositive=[decimal]0}
        if(($searchPositive+$platformPositive) -gt 0){
            $platformShare=$platformPositive/($searchPositive+$platformPositive)
        }else{$platformShare=[decimal]0}
        $rows += [pscustomobject]@{T=$t;Revenue=$revenue;Search=$s;RealSearch=$realSearch;
            ServicesMargin=$c.SM[$i];PlatformShare=$platformShare;Owner=$owner;
            Op=$op;TaxRate=$c.Tax[$i];DA=$da;Capex=$capex;WC=$wc;Other=$other;
            NI=$ni;Invested=$invested;Factor=$factor}
    }

    if($c.DistressYear -gt 0){
        return [pscustomobject]@{Id=$c.Id;PV=$pv;PVTV=[decimal]0;Unfloored=$pv;
            PerShare=[decimal]0;Joint=[decimal]0;Ronic=[decimal]0;RonicCapEffect=[decimal]0;
            SearchRetained=$false;PlatformHigh=$false;BridgeResidual=$maxBridgeResidual;
            IcResidual=$maxIcResidual;Rows=$rows}
    }

    $last=$rows[9]; $rev11=$last.Revenue*(1+$g); $opMargin=$last.Op/$last.Revenue
    $op11=$rev11*$opMargin; $pretax11=$op11-$interestExpense
    if($pretax11 -gt 0){$tax11=$pretax11*$c.Tax[9]}else{$tax11=[decimal]0}
    $ni11=$pretax11-$tax11
    $da11=$rev11*$c.DA[9]; $cap11=$rev11*$c.Capex[9]
    $wc11=$rev11*$c.WC[9]; $other11=$rev11*$c.OtherReinv[9]
    $owner11=$ni11+$da11-$cap11-$wc11-$other11
    $tv=$owner11/($r-$g); $pvTv=$tv/$factor
    $unfloored=$pv+$pvTv+$excessAssets
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    $perShare=$equity/$shares

    $nopat10=$last.Op*(1-$c.Tax[9]); $reinvest=$cap11-$da11+$wc11+$other11
    if($nopat10 -ne 0){$reinvestRate=$reinvest/$nopat10}else{$reinvestRate=[decimal]0}
    if($reinvestRate -ne 0){$ronic=$g/$reinvestRate}else{$ronic=[decimal]0}

    # Joint unapplied sensitivity: (1) cap terminal RONIC at r when it is above r;
    # (2) none for restricted assets, because Q3 actually discloses the used $75.2B.
    $requiredReinvest=$nopat10*$g/$r
    if($requiredReinvest -gt $reinvest){$extraReinvest=$requiredReinvest-$reinvest}else{$extraReinvest=[decimal]0}
    $capTv=($owner11-$extraReinvest)/($r-$g)
    $capEquity=$pv+$capTv/$factor+$excessAssets
    if($capEquity -gt 0){$capPs=$capEquity/$shares}else{$capPs=[decimal]0}
    $ronicCapEffect=$capPs-$perShare

    $avgReal=($rows[7].RealSearch+$rows[8].RealSearch+$rows[9].RealSearch)/[decimal]3
    $marginCount=0; foreach($k in 7..9){if($rows[$k].ServicesMargin -ge [decimal]0.30){$marginCount++}}
    $searchRetained=($avgReal -ge [decimal]200.0744 -and $marginCount -ge 2)
    $owner3=$rows[7].Owner+$rows[8].Owner+$rows[9].Owner
    $rev3=$rows[7].Revenue+$rows[8].Revenue+$rows[9].Revenue
    $ownerMargin3=$owner3/$rev3
    $platformShareCount=0; foreach($k in 7..9){if($rows[$k].PlatformShare -ge [decimal]0.30){$platformShareCount++}}
    $platformHigh=($platformShareCount -ge 2 -and ($ronic -gt $r -or $ownerMargin3 -ge [decimal]0.18))

    return [pscustomobject]@{Id=$c.Id;PV=$pv;PVTV=$pvTv;Unfloored=$unfloored;
        PerShare=$perShare;Joint=$capPs;Ronic=$ronic;RonicCapEffect=$ronicCapEffect;
        SearchRetained=$searchRetained;PlatformHigh=$platformHigh;AvgReal=$avgReal;
        MarginCount=$marginCount;PlatformShareCount=$platformShareCount;OwnerMargin3=$ownerMargin3;
        BridgeResidual=$maxBridgeResidual;IcResidual=$maxIcResidual;Rows=$rows}
}

if(-not $Library){
Write-Output "KNOWN TEST"
Write-Output ("2+2={0}" -f ([decimal]2+[decimal]2))
Write-Output "TTM BASELINE (USD billions)"
$ttmRevenue=[decimal]402.836+[decimal]357.269-[decimal]289.007
$ttmCommonNi=[decimal]132.170+[decimal]200.855-[decimal]97.715
$ttmDep=[decimal]21.136+[decimal]21.955-[decimal]15.096
$ttmCapex=[decimal]91.447+[decimal]131.953-[decimal]63.596
$ttmSbc=[decimal]24.953+[decimal]23.338-[decimal]17.882
$ttmOther=[decimal]1.592+[decimal]34.103-[decimal]1.425
$fyWcSource=[decimal]3.844; $ytd26WcSource=[decimal]-35.132; $ytd25WcSource=[decimal]-0.797
$ttmWc=-($fyWcSource+$ytd26WcSource-$ytd25WcSource)
$ttmOwner=$ttmCommonNi+$ttmDep-$ttmCapex-$ttmWc-$ttmOther
Write-Output ("Revenue=402.836+357.269-289.007={0}" -f (F3 $ttmRevenue))
Write-Output ("CommonNI=132.170+200.855-97.715={0}" -f (F3 $ttmCommonNi))
Write-Output ("DepreciationFloor=21.136+21.955-15.096={0}" -f (F3 $ttmDep))
Write-Output ("Capex=91.447+131.953-63.596={0}" -f (F3 $ttmCapex))
Write-Output ("SBC=24.953+23.338-17.882={0}" -f (F3 $ttmSbc))
Write-Output ("WCinvestment=-(3.844-35.132-(-0.797))={0}" -f (F3 $ttmWc))
Write-Output ("OtherReinvestment=1.592+34.103-1.425={0}" -f (F3 $ttmOther))
Write-Output ("RawOwnerCash=235.310+27.995-159.804-30.491-34.270={0}" -f (F3 $ttmOwner))

$prob=[decimal]0; $weighted=[decimal]0; $jointWeighted=[decimal]0
Write-Output "INDEPENDENT DCF"
Write-Output "ID|ModelPS|AuditPS|Unfloored|PVflows|PVTV|RONIC|JointPS|JointEffect|Partition|BridgeResidual|ICResidual"
foreach($id in @('O1','O2','O3','O4','O5')){
    $c=$cases[$id]; $audit=Audit-Case $c
    $modelRows=Build-Schedule $c; $model=Get-Terminal $c $modelRows $r $false
    $prob+=$c.Probability; $weighted+=$c.Probability*$audit.PerShare
    $jointWeighted+=$c.Probability*$audit.Joint
    if($id -eq 'O5'){$partition='O5'}
    elseif($audit.SearchRetained -and $audit.PlatformHigh){$partition='O1'}
    elseif($audit.SearchRetained -and -not $audit.PlatformHigh){$partition='O2'}
    elseif(-not $audit.SearchRetained -and $audit.PlatformHigh){$partition='O3'}
    else{$partition='O4'}
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $id,(F2 $model.PerShare),(F2 $audit.PerShare),(F2 $audit.Unfloored),(F2 $audit.PV),(F2 $audit.PVTV),(FP $audit.Ronic),(F2 $audit.Joint),(F2 $audit.RonicCapEffect),$partition,(F3 $audit.BridgeResidual),(F3 $audit.IcResidual))
}
Write-Output ("ProbabilitySum={0}; CorrectedWeighted={1}; JointWeighted={2}; JointEffect={3}" -f (F2 $prob),(F2 $weighted),(F2 $jointWeighted),(F2 ($jointWeighted-$weighted)))

Write-Output "PERIOD1 VERSUS Q3 RUN RATE"
$runRevenue=[decimal]127.577*[decimal]4; $runMargin=[decimal]40.576/[decimal]127.577
$runCapex=[decimal]51.355*[decimal]4; $runDa=[decimal]8.369*[decimal]4
foreach($id in @('O1','O2','O3','O4','O5')){
    $a=Audit-Case $cases[$id]; $p1=$a.Rows[0]; $m=$p1.Op/$p1.Revenue
    Write-Output ("{0}|Revenue={1}|RevenueVsRun={2}|Margin={3}|MarginVsRun={4}|Capex={5}|CapexVsRun={6}|DA={7}|DAVsRun={8}" -f $id,(F2 $p1.Revenue),(FP ($p1.Revenue/$runRevenue-1)),(FP $m),(FP ($m/$runMargin-1)),(F2 $p1.Capex),(FP ($p1.Capex/$runCapex-1)),(F2 $p1.DA),(FP ($p1.DA/$runDa-1)))
}
}
