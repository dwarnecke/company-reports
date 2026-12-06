$ErrorActionPreference = 'Stop'

# Independent reconstruction from the stated filing inputs and assumption register.
# USD millions except per-share data. Decimal arithmetic only; no Math.Pow.
$r = [decimal]0.0499 + [decimal]0.0420
$shares = [decimal]461.774889
$excess = [decimal]3462
$tax = [decimal]0.23
$fixedInterest = [decimal]529
$salesInterest = [decimal]0.007
$baseRevenue = [decimal]74729
$guide2026 = [decimal]67589 * [decimal]1.17
$days2026 = [decimal]65
$days2027 = [decimal]300
$daysYear = [decimal]365
$baseSeg = @([decimal]11787,[decimal]17416,[decimal]28896,[decimal]13088,[decimal]3542)
$openingNwc = [decimal]10752
$openingPpe = [decimal]15628
$openingFin = [decimal]25208
$minimumCash = [decimal]4000
$debt = [decimal]45146

function D([string]$x) {
    $a = @()
    foreach ($v in ($x -split ',')) { $a += [decimal]$v }
    return $a
}

function Case(
    [string]$id,[string]$name,[decimal]$p,[decimal]$g,
    [string]$pg,[string]$ope,[string]$ci,[string]$ri,[string]$fo,
    [string]$opm,[string]$da,[string]$capex,[string]$wc,[string]$other
) {
    return @{
        id=$id;name=$name;p=$p;terminalG=$g;
        growth=@((D $pg),(D $ope),(D $ci),(D $ri),(D $fo));
        opm=(D $opm);da=(D $da);capex=(D $capex);wc=(D $wc);other=(D $other)
    }
}

$cases = @()
$cases += Case 'O1' 'Power platform' 0.30 0.025 `
 '0.35,0.22,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.03' `
 '0.12,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025,0.025' `
 '0.07,0.035,0.03,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.06,0.04,0.035,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.03,0.04,0.04,0.035,0.035,0.03,0.03,0.0275,0.025,0.025' `
 '0.19,0.195,0.20,0.205,0.21,0.215,0.215,0.2125,0.2075,0.2075' `
 '0.032,0.032,0.032,0.032,0.0315,0.031,0.0305,0.03,0.03,0.03' `
 '0.070,0.068,0.070,0.077,0.053,0.049,0.049,0.0475,0.0445,0.045' `
 '0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15' `
 '0.022,0.022,0.021,0.020,0.019,0.018,0.017,0.0165,0.016,0.0155'

$cases += Case 'O2' 'Core persists' 0.39 0.025 `
 '0.20,0.10,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025' `
 '0.05,0.03,0.03,0.0275,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.025,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.02,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.03,0.03,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.185,0.18,0.175,0.18,0.185,0.185,0.1825,0.175,0.175,0.175' `
 '0.032,0.032,0.032,0.0315,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.055,0.052,0.050,0.048,0.046,0.045,0.045,0.045,0.045,0.045' `
 '0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.020,0.020,0.019,0.018,0.017,0.016,0.0155,0.015,0.015,0.015'

$cases += Case 'O3' 'Cycle resets' 0.19 0.025 `
 '0.15,-0.05,0.05,0.10,0.08,0.06,0.04,0.03,0.025,0.025' `
 '-0.03,-0.10,0.03,0.06,0.05,0.04,0.03,0.025,0.025,0.025' `
 '-0.15,-0.20,0.08,0.12,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.12,-0.18,0.08,0.10,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.03,-0.10,0.02,0.04,0.04,0.03,0.025,0.025,0.025,0.025' `
 '0.13,0.06,0.11,0.15,0.17,0.18,0.18,0.175,0.175,0.175' `
 '0.033,0.034,0.034,0.033,0.032,0.031,0.03,0.03,0.03,0.03' `
 '0.055,0.050,0.042,0.043,0.045,0.045,0.045,0.045,0.045,0.045' `
 '0.15,0.15,0.15,0.15,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.015,0.010,0.010,0.012,0.014,0.015,0.015,0.015,0.015,0.015'

$cases += Case 'O4' 'Power overbuild' 0.07 0.015 `
 '0.30,0.20,-0.25,-0.30,-0.10,0.00,0.05,0.04,0.03,0.025' `
 '0.10,0.08,-0.10,-0.12,-0.04,0.00,0.02,0.02,0.02,0.02' `
 '0.05,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.04,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.03,0.03,-0.02,-0.03,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.19,0.17,0.10,0.06,0.08,0.10,0.12,0.145,0.145,0.145' `
 '0.032,0.034,0.036,0.036,0.035,0.034,0.033,0.032,0.031,0.03' `
 '0.070,0.070,0.060,0.050,0.040,0.035,0.035,0.035,0.035,0.035' `
 '0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12' `
 '0.020,0.020,0.012,0.008,0.008,0.010,0.012,0.013,0.014,0.015'

$cases += Case 'O5' 'Ecosystem erosion' 0.04 0.015 `
 '0.20,0.05,0.02,0.00,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.05,0.01,-0.01,-0.02,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.03,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.02,0.00,-0.01,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.18,0.17,0.16,0.15,0.14,0.12,0.115,0.11,0.11,0.11' `
 '0.032,0.032,0.032,0.032,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.050,0.048,0.046,0.044,0.042,0.040,0.038,0.036,0.035,0.035' `
 '0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13' `
 '0.020,0.020,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015'

$cases += Case 'O6' 'Solvency break' 0.01 0 `
 '0.10,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.08,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.07,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '0.05,-0.08,0,0,0,0,0,0,0,0' `
 '0.032,0.030,0,0,0,0,0,0,0,0' `
 '0.045,0.025,0,0,0,0,0,0,0,0' `
 '0.05,0.05,0,0,0,0,0,0,0,0' `
 '0.010,0.005,0,0,0,0,0,0,0,0'

function BuildRows($s,[bool]$timedP1,[bool]$fixedDebtInterest) {
    $rows=@()
    $seg=@($baseSeg[0],$baseSeg[1],$baseSeg[2],$baseSeg[3],$baseSeg[4])
    $priorRevenue=$baseRevenue
    if($timedP1){$priorRevenue=$guide2026}
    $nwc=$openingNwc;$ppe=$openingPpe;$fin=$openingFin
    $openingAssets=$openingNwc+$openingPpe+$openingFin+$minimumCash
    $equity=$openingAssets-$debt
    $maxBalanceError=[decimal]0
    for($i=0;$i -lt 10;$i++){
        if($i -eq 0 -and $timedP1){
            for($j=0;$j -lt 5;$j++){
                $guideSeg=$baseSeg[$j]*$guide2026/$baseRevenue
                $seg[$j]=$guideSeg*$days2026/$daysYear + $guideSeg*([decimal]1+$s.growth[$j][0])*$days2027/$daysYear
            }
        } else {
            for($j=0;$j -lt 5;$j++){$seg[$j]=$seg[$j]*([decimal]1+$s.growth[$j][$i])}
        }
        $revenue=[decimal]0;foreach($x in $seg){$revenue+=$x}
        $op=$revenue*$s.opm[$i]
        $interest=$revenue*$salesInterest;if($fixedDebtInterest){$interest=$fixedInterest}
        if($s.id -eq 'O6' -and $i -ge 2){$interest=[decimal]0}
        $pretax=$op-$interest
        $ni=$pretax*([decimal]1-$tax)
        $nopat=$op*([decimal]1-$tax)
        $da=$revenue*$s.da[$i]
        $capex=$revenue*$s.capex[$i]
        $wc=($revenue-$priorRevenue)*$s.wc[$i]
        $other=$revenue*$s.other[$i]
        $ocf=$ni+$da-$capex-$wc-$other
        $nwc+=$wc;$ppe+=($capex-$da);$fin+=$other
        $ic=$nwc+$ppe+$fin
        $equity=$equity+$ni-$ocf
        $assets=$ic+$minimumCash
        $balanceError=$assets-$debt-$equity
        if($balanceError -lt 0){$abs=-$balanceError}else{$abs=$balanceError}
        if($abs -gt $maxBalanceError){$maxBalanceError=$abs}
        $rows+=@{revenue=$revenue;seg=@($seg[0],$seg[1],$seg[2],$seg[3],$seg[4]);op=$op;interest=$interest;ni=$ni;nopat=$nopat;da=$da;capex=$capex;wc=$wc;other=$other;ocf=$ocf;ic=$ic;equity=$equity;balanceError=$balanceError}
        $priorRevenue=$revenue
    }
    return @{rows=$rows;maxBalanceError=$maxBalanceError}
}

function Value($s,$built,[bool]$explicitTerminal,[decimal]$rate=$r) {
    $rows=$built.rows
    $df=[decimal]1;$pv=[decimal]0
    $limit=10;if($s.id -eq 'O6'){$limit=2}
    for($i=0;$i -lt $limit;$i++){$df*=([decimal]1+$rate);$pv+=$rows[$i].ocf/$df}
    if($s.id -ne 'O6'){
        if($explicitTerminal){
            $rw=$rows[9];$rev11=$rw.revenue*([decimal]1+$s.terminalG)
            $op11=$rev11*$s.opm[9]
            if($rw.interest -eq $fixedInterest){$interest11=$fixedInterest}else{$interest11=$rev11*$salesInterest}
            $ni11=($op11-$interest11)*([decimal]1-$tax)
            $da11=$rev11*$s.da[9];$capex11=$rev11*$s.capex[9]
            $wc11=($rev11-$rw.revenue)*$s.wc[9];$other11=$rev11*$s.other[9]
            $ocf11=$ni11+$da11-$capex11-$wc11-$other11
            $tv=$ocf11/($rate-$s.terminalG)
        }else{
            $tv=$rows[9].ocf*([decimal]1+$s.terminalG)/($rate-$s.terminalG)
        }
        $pv+=$tv/$df+$excess
    }
    if($pv -lt 0){$pv=[decimal]0}
    return $pv/$shares
}

function NoFadeCase($s){
    $g=@()
    for($j=0;$j -lt 5;$j++){
        $a=@();for($i=0;$i -lt 10;$i++){$v=$s.growth[$j][$i];if($i -ge 6){$v=$s.growth[$j][5]};$a+=[decimal]$v};$g+=,$a
    }
    $opm=@();$da=@();$capex=@();$wc=@();$other=@()
    for($i=0;$i -lt 10;$i++){
        $k=$i;if($i -ge 6){$k=5}
        $opm+=[decimal]$s.opm[$k];$da+=[decimal]$s.da[$k];$capex+=[decimal]$s.capex[$k];$wc+=[decimal]$s.wc[$k];$other+=[decimal]$s.other[$k]
    }
    return @{id=$s.id;name=$s.name;p=$s.p;terminalG=$s.terminalG;growth=$g;opm=$opm;da=$da;capex=$capex;wc=$wc;other=$other}
}

function PartitionAdjustedCase($s){
    if($s.id -ne 'O3'){return $s}
    $g=@()
    for($j=0;$j -lt 5;$j++){$a=@();for($i=0;$i -lt 10;$i++){$a+=[decimal]$s.growth[$j][$i]};$g+=,$a}
    # P2 multi-segment contraction: PG -6%, other P&E -12%, CI -22%, RI -20%, FP/other -12%.
    # This remains less severe than the sourced 22.4% 2020 consolidated decline.
    $g[0][1]=[decimal]-0.06;$g[1][1]=[decimal]-0.12;$g[2][1]=[decimal]-0.22;$g[3][1]=[decimal]-0.20;$g[4][1]=[decimal]-0.12
    return @{id=$s.id;name=$s.name;p=$s.p;terminalG=$s.terminalG;growth=$g;opm=$s.opm;da=$s.da;capex=$s.capex;wc=$s.wc;other=$s.other}
}

function EconomicAdjustedCase($s){
    $opm=@();for($i=0;$i -lt 10;$i++){$opm+=[decimal]$s.opm[$i]}
    $copy=@{id=$s.id;name=$s.name;p=$s.p;terminalG=$s.terminalG;growth=$s.growth;opm=$opm;da=$s.da;capex=$s.capex;wc=$s.wc;other=$s.other}
    $b=BuildRows $copy $true $true
    for($i=0;$i -lt 10;$i++){
        $cap=[decimal]-1
        if($s.id -eq 'O1'){if($i -le 3){$cap=[decimal]0.08}else{$cap=[decimal]0.12}}
        if($s.id -eq 'O2'){$cap=[decimal]0.09}
        if($s.id -eq 'O3'){if($i -eq 1){$cap=[decimal]0.04};if($i -ge 3){$cap=[decimal]0.08}}
        if($s.id -eq 'O4' -and $i -ge 4){$cap=[decimal]0.06}
        if($s.id -eq 'O5' -and $i -ge 5){$cap=[decimal]0.06}
        if($cap -ge 0 -and $b.rows[$i].revenue -ne 0){
            $m=$b.rows[$i].ocf/$b.rows[$i].revenue
            if($m -gt $cap){$opm[$i]=$opm[$i]-($m-$cap)/([decimal]1-$tax)}
        }
    }
    return @{id=$s.id;name=$s.name;p=$s.p;terminalG=$s.terminalG;growth=$s.growth;opm=$opm;da=$s.da;capex=$s.capex;wc=$s.wc;other=$s.other}
}

function TerminalChecks($s,$built){
    if($s.id -eq 'O6'){return @{cashRonic=0;bsRonic=0;nopat10=0;reinvest11=0;moatCapPer=0}}
    $rows=$built.rows;$rw=$rows[9]
    $rev11=$rw.revenue*([decimal]1+$s.terminalG)
    $op11=$rev11*$s.opm[9];$nopat11=$op11*([decimal]1-$tax)
    $da11=$rev11*$s.da[9];$capex11=$rev11*$s.capex[9]
    $wc11=($rev11-$rw.revenue)*$s.wc[9];$other11=$rev11*$s.other[9]
    $reinvest11=$capex11-$da11+$wc11+$other11
    $reinvestRate=$reinvest11/$nopat11
    $cashRonic=[decimal]0;if($reinvestRate -ne 0){$cashRonic=$s.terminalG/$reinvestRate}
    $nopat10=$rw.nopat
    $bsRonic=[decimal]0;if($reinvest11 -ne 0){$bsRonic=($nopat11-$nopat10)/$reinvest11}
    $required=$nopat11*$s.terminalG/$r
    $extra=$required-$reinvest11
    if($extra -lt 0){$extra=[decimal]0}
    $df=[decimal]1;1..10|ForEach-Object{$df*=([decimal]1+$r)}
    $moatCapPer=-($extra/($r-$s.terminalG)/$df)/$shares
    return @{cashRonic=$cashRonic;bsRonic=$bsRonic;nopat10=$nopat10;reinvest11=$reinvest11;moatCapPer=$moatCapPer}
}

# Known arithmetic, baseline, hurdle and probability checks.
$known=[decimal]2+[decimal]3
$ttmRevenue=[decimal]67589+[decimal]37958-[decimal]30818
$ttmNi=[decimal]8884+[decimal]6142-[decimal]4182
$ttmDa=[decimal]2262+[decimal]1211-[decimal]1094
$ttmCapex=[decimal]4286+[decimal]2162-[decimal]1873
$ttmWc=[decimal](-122)+[decimal]1850-[decimal]526
$ttmFin=[decimal]1743+[decimal]546-[decimal]647
$ttmOcf=$ttmNi+$ttmDa-$ttmCapex-$ttmWc-$ttmFin
$prob=[decimal]0;foreach($s in $cases){$prob+=$s.p}
Write-Output "KNOWN=$known"
Write-Output "BASELINE|Revenue=$ttmRevenue|NI=$ttmNi|DA=$ttmDa|Capex=$ttmCapex|WC=$ttmWc|FinanceReinvest=$ttmFin|OCF=$ttmOcf"
Write-Output "RATE|Treasury=0.0499|ERP=0.0420|r=$r|Probability=$prob"

$output=@();$weightedOriginal=[decimal]0;$weightedFinal=[decimal]0;$weightedInterest=[decimal]0;$weightedTiming=[decimal]0;$weightedTerminal=[decimal]0;$weightedPartition=[decimal]0;$weightedEconomics=[decimal]0;$weightedMoat=[decimal]0
foreach($s in $cases){
    $oldSales=BuildRows $s $false $false
    $oldFixed=BuildRows $s $false $true
    $timedFixed=BuildRows $s $true $true
    $v0=Value $s $oldSales $false
    $v1=Value $s $oldFixed $false
    $v2=Value $s $timedFixed $false
    $v3=Value $s $timedFixed $true
    $partitionCase=PartitionAdjustedCase $s
    $partitionBuilt=$timedFixed
    if($s.id -eq 'O3'){$partitionBuilt=BuildRows $partitionCase $true $true}
    $v4=Value $partitionCase $partitionBuilt $true
    $finalCase=EconomicAdjustedCase $partitionCase
    $finalBuilt=BuildRows $finalCase $true $true
    $v5=Value $finalCase $finalBuilt $true
    $low=Value $finalCase $finalBuilt $true ($r-[decimal]0.01)
    $high=Value $finalCase $finalBuilt $true ($r+[decimal]0.01)
    $nf=[decimal]0
    if($s.id -ne 'O6'){$nfs=NoFadeCase $finalCase;$nfb=BuildRows $nfs $true $true;$nf=Value $nfs $nfb $true $r}
    $term=TerminalChecks $finalCase $finalBuilt
    $interestEffect=$v1-$v0;$timingEffect=$v2-$v1;$terminalEffect=$v3-$v2;$partitionEffect=$v4-$v3;$economicsEffect=$v5-$v4
    $weightedOriginal+=$s.p*$v0;$weightedFinal+=$s.p*$v5
    $weightedInterest+=$s.p*$interestEffect;$weightedTiming+=$s.p*$timingEffect;$weightedTerminal+=$s.p*$terminalEffect;$weightedPartition+=$s.p*$partitionEffect;$weightedEconomics+=$s.p*$economicsEffect;$weightedMoat+=$s.p*$term.moatCapPer
    $peak=$baseRevenue;$maxDraw=[decimal]0;$minMargin=[decimal]100
    foreach($rw in $finalBuilt.rows){if($rw.revenue -gt $peak){$peak=$rw.revenue};$draw=($peak-$rw.revenue)/$peak;if($draw -gt $maxDraw){$maxDraw=$draw};if($rw.revenue -ne 0){$m=$rw.ocf/$rw.revenue;if($m -lt $minMargin){$minMargin=$m}}}
    $p4m=[decimal]0;$p5m=[decimal]0
    if($finalBuilt.rows[3].revenue -ne 0){$p4m=$finalBuilt.rows[3].ocf/$finalBuilt.rows[3].revenue}
    if($finalBuilt.rows[4].revenue -ne 0){$p5m=$finalBuilt.rows[4].ocf/$finalBuilt.rows[4].revenue}
    $output+=@{id=$s.id;name=$s.name;p=$s.p;modeled=$v0;fixed=$v1;timed=$v2;prePartition=$v3;partitioned=$v4;final=$v5;low=$low;high=$high;nofade=$nf;interestEffect=$interestEffect;timingEffect=$timingEffect;terminalEffect=$terminalEffect;partitionEffect=$partitionEffect;economicsEffect=$economicsEffect;p1old=$oldSales.rows[0].revenue;p1new=$finalBuilt.rows[0].revenue;p10=$finalBuilt.rows[9].revenue;p4pg=$finalBuilt.rows[3].seg[0];p4margin=$p4m;p5margin=$p5m;maxDraw=$maxDraw;minMargin=$minMargin;cashRonic=$term.cashRonic;bsRonic=$term.bsRonic;reinvest11=$term.reinvest11;moatCapPer=$term.moatCapPer;balanceError=$finalBuilt.maxBalanceError}
}

foreach($x in $output){
    Write-Output ('VALUE|{0}|modeled={1:N6}|fixed={2:N6}|timed={3:N6}|prePartition={4:N6}|partitioned={5:N6}|final={6:N6}|interest={7:N6}|timing={8:N6}|terminal={9:N6}|partition={10:N6}|economics={11:N6}|P1old={12:N3}|P1new={13:N3}|P10={14:N3}|P4PG={15:N3}|P4m={16:P4}|P5m={17:P4}|maxDraw={18:P4}|minM={19:P4}|cashRONIC={20:P6}|bsRONIC={21:P6}|reinvest11={22:N3}|moatCap={23:N6}|r-1={24:N6}|r+1={25:N6}|nofade={26:N6}|balanceError={27}' -f $x.id,$x.modeled,$x.fixed,$x.timed,$x.prePartition,$x.partitioned,$x.final,$x.interestEffect,$x.timingEffect,$x.terminalEffect,$x.partitionEffect,$x.economicsEffect,$x.p1old,$x.p1new,$x.p10,$x.p4pg,$x.p4margin,$x.p5margin,$x.maxDraw,$x.minMargin,$x.cashRonic,$x.bsRonic,$x.reinvest11,$x.moatCapPer,$x.low,$x.high,$x.nofade,$x.balanceError)
}
Write-Output ('WEIGHTED|modeled={0:N9}|final={1:N9}|interest={2:N9}|timing={3:N9}|terminal={4:N9}|partition={5:N9}|economics={6:N9}|moatCap={7:N9}' -f $weightedOriginal,$weightedFinal,$weightedInterest,$weightedTiming,$weightedTerminal,$weightedPartition,$weightedEconomics,$weightedMoat)

$output | Export-Clixml -LiteralPath '.\refute_results.xml'
