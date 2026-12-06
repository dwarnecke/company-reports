param([string]$Mode = "Summary")

$ErrorActionPreference = "Stop"

function D([string]$s) {
    $a = @()
    foreach ($v in ($s -split ',')) { $a += [decimal]$v.Trim() }
    return ,$a
}
function N([decimal]$v) { '{0:N3}' -f $v }
function P([decimal]$v) { '{0:N4}%' -f ($v * [decimal]100) }
function Price([decimal]$v) { '$' + ('{0:N2}' -f $v) }

$rate = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]458.871690 + [decimal]92.664912 + [decimal]29 + [decimal]24 + [decimal]4
$exerciseProceeds = [decimal]24 * [decimal]1.84 + [decimal]4 * [decimal]1.5495
$excessAssets = [decimal]3854
$debt = [decimal]42151
$openingActive = [decimal]1.75
$openingNOWC = [decimal]-20000
$openingPPE = [decimal]46736 + [decimal]12500 + ([decimal]8300 * [decimal]29 / [decimal]92) - ([decimal]1393 * [decimal]4 / [decimal]3)
$openingOther = [decimal]3397
$openingIC = [decimal]2000 + $openingNOWC + $openingPPE + $openingOther + [decimal]276

# Filing-derived TTM baseline, not imported from Model.
$ttmRevenue = [decimal]5131 + [decimal]4653 - [decimal]2194
$ttmCommonNI = [decimal]-1196 + [decimal]-1366 - ([decimal]-634)
$ttmDA = [decimal]2454 + [decimal]2540 - [decimal]1003
$ttmCapex = [decimal]10309 + [decimal]14117 - [decimal]3860
$fy25WC = -(-[decimal]2749 - [decimal]784 + [decimal]253 + [decimal]4174)
$h126WC = -([decimal]607 - [decimal]611 + [decimal]304 + [decimal]1365)
$h125WC = -(-[decimal]1505 - [decimal]70 - [decimal]289 + [decimal]743)
$ttmWC = $fy25WC + $h126WC - $h125WC
$ttmOther = ([decimal]108 + [decimal]90 + [decimal]14) + ([decimal]550 + [decimal]138 + [decimal]87) - ([decimal]32 + [decimal]73 + [decimal]46 - [decimal]6)
$ttmOwner = $ttmCommonNI + $ttmDA - $ttmCapex - $ttmWC - $ttmOther

$O = @{}
$O.O1 = @{ Name='Platform scale'; Prob=[decimal]0.30; G=[decimal]0.03;
 Active=(D '3,4.5,6.2,8,9,9.8,10.5,11.1,11.6,12'); Yield=(D '9000,8800,8600,8400,8200,8000,7900,7800,7750,7700');
 EM=(D '0.12,0.18,0.22,0.25,0.27,0.28,0.28,0.27,0.252,0.25'); DM=(D '0.42,0.35,0.30,0.25,0.22,0.20,0.18,0.17,0.16,0.15');
 Capex=(D '30000,32000,30000,28000,25000,23000,21000,20000,19000,19001'); NOWC=(D '-21000,-22000,-21000,-19000,-16000,-12000,-8000,-6000,-5000,-4543');
 OR=(D '0.02,0.015,0.01,0.008,0.007,0.006,0.005,0.005,0.005,0.005'); DR=(D '0.078,0.072,0.066,0.062,0.058,0.055,0.055,0.055,0.055,0.055');
 TR=(D '0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21,0.21'); LR=(D '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') }
$O.O2 = @{ Name='Contract runoff'; Prob=[decimal]0.27; G=[decimal]-0.02;
 Active=(D '2.8,4,5,5.8,6,5.9,5.75,5.6,5.45,5.3'); Yield=(D '8800,8300,7800,7200,6700,6400,6200,6050,5950,5900');
 EM=(D '0.09,0.14,0.16,0.17,0.17,0.16,0.15,0.14,0.13,0.12'); DM=(D '0.42,0.36,0.32,0.29,0.27,0.26,0.25,0.24,0.23,0.22');
 Capex=(D '22000,20000,17000,14000,10000,8000,7500,7000,6800,6650'); NOWC=(D '-20000,-20000,-18000,-15000,-11000,-8000,-5000,-2000,-1000,-634.25');
 OR=(D '0.01,0.008,0.005,0.004,0.003,0.003,0.003,0.003,0.003,0.003'); DR=(D '0.08,0.078,0.075,0.072,0.07,0.068,0.065,0.063,0.062,0.06');
 TR=(D '0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21,0.21'); LR=(D '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') }
$O.O3 = @{ Name='Capital treadmill'; Prob=[decimal]0.24; G=[decimal]0.02;
 Active=(D '3.1,5,7.2,9.5,11.5,13,14,14.7,15.2,15.6'); Yield=(D '8500,8100,7700,7300,7000,6800,6650,6550,6500,6450');
 EM=(D '0.05,0.09,0.12,0.14,0.15,0.15,0.14,0.13,0.12,0.11'); DM=(D '0.43,0.38,0.34,0.31,0.29,0.27,0.25,0.23,0.21,0.20');
 Capex=(D '33000,35000,38000,40000,40000,38000,35000,33000,31500,31000'); NOWC=(D '-23000,-27000,-30000,-32000,-33000,-32000,-30000,-27000,-24000,-20000');
 OR=(D '0.02,0.015,0.01,0.008,0.007,0.006,0.005,0.005,0.005,0.005'); DR=(D '0.085,0.087,0.088,0.088,0.085,0.082,0.08,0.078,0.075,0.072');
 TR=(D '0,0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21'); LR=(D '0.015,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') }
$O.O4 = @{ Name='Delivery reset'; Prob=[decimal]0.12; G=[decimal]0.0125;
 Active=(D '2.2,2.4,2.2,2,2,2.1,2.15,2.2,2.25,2.3'); Yield=(D '7800,7000,6200,5800,5700,5800,5850,5900,5950,6000');
 EM=(D '-0.08,-0.12,-0.18,-0.15,-0.08,-0.02,0.02,0.05,0.09,0.12'); DM=(D '0.44,0.42,0.40,0.37,0.34,0.30,0.27,0.24,0.22,0.20');
 Capex=(D '18000,12000,8000,5000,3500,3000,2700,2500,2200,2000'); NOWC=(D '-18000,-14000,-8000,-4000,-2000,-1000,-500,-200,0,0');
 OR=(D '0.03,0.02,0.01,0.005,0.003,0.003,0.003,0.003,0.003,0.003'); DR=(D '0.09,0.095,0.10,0.10,0.095,0.09,0.085,0.08,0.075,0.07');
 TR=(D '0,0,0,0,0,0,0,0,0,0'); LR=(D '0.015,0.015,0.015,0.015,0.015,0.01,0.01,0.01,0.01,0.01') }

function PV($rows, [decimal]$terminalCash, [decimal]$growth, [decimal]$extra) {
    $f=[decimal]1; $pv=[decimal]0
    foreach($x in $rows){ $f=$f*([decimal]1+$rate); $pv=$pv+$x.OCF/$f }
    $tv=$terminalCash/($rate-$growth); $pvtv=$tv/$f
    return [pscustomobject]@{ PV=$pv; TV=$tv; PVTV=$pvtv; Equity=$pv+$pvtv+$excessAssets+$extra }
}

function Calc($x, [string]$id) {
    $rows=@(); $pa=$openingActive; $pn=$openingNOWC; $ppe=$openingPPE; $other=$openingOther
    $equity=$openingIC-$debt; $maxBalanceError=[decimal]0
    for($i=0;$i-lt10;$i++){
        $rev=(($pa+$x.Active[$i])/[decimal]2)*$x.Yield[$i]
        $ebit=$rev*$x.EM[$i]; $da=$rev*$x.DM[$i]; $interest=$debt*$x.DR[$i]; $pretax=$ebit-$interest
        if($pretax-gt0){$tax=$pretax*$x.TR[$i]}else{$tax=$rev*$x.LR[$i]}
        $ni=$pretax-$tax; $wc=$x.NOWC[$i]-$pn; $oth=$rev*$x.OR[$i]
        $ocf=$ni+$da-$x.Capex[$i]-$wc-$oth
        $ppe=$ppe+$x.Capex[$i]-$da; $other=$other+$oth
        $ic=[decimal]2000+$x.NOWC[$i]+$ppe+$other+[decimal]276
        $equity=$equity+$ni-$ocf
        $err=($debt+$equity)-$ic; if($err-lt0){$err=-$err}; if($err-gt$maxBalanceError){$maxBalanceError=$err}
        $rows += [pscustomobject]@{P=$i+1; Revenue=$rev; EBIT=$ebit; DA=$da; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni; Capex=$x.Capex[$i]; WC=$wc; Other=$oth; OCF=$ocf; NOWC=$x.NOWC[$i]; IC=$ic}
        $pa=$x.Active[$i]; $pn=$x.NOWC[$i]
    }
    $last=$rows[9]; $tr=$last.Revenue*([decimal]1+$x.G); $te=$tr*$x.EM[9]; $tda=$tr*$x.DM[9]
    $ti=$debt*$x.DR[9]; $tp=$te-$ti
    if($tp-gt0){$tt=$tp*$x.TR[9]}else{$tt=$tr*$x.LR[9]}
    $tni=$tp-$tt; $tnowc=$last.NOWC/$last.Revenue*$tr; $twc=$tnowc-$last.NOWC
    $tcap=$last.Capex/$last.Revenue*$tr; $tother=$tr*$x.OR[9]
    $treinv=$tcap-$tda+$twc+$tother; $tocf=$tni-$treinv
    $tnopat=$te*([decimal]1-$x.TR[9]); $nopatRate=$treinv/$tnopat; $gOver=$x.G/$nopatRate
    $base=PV $rows $tocf $x.G ([decimal]0)
    $correctedTerminal=$tocf; $correctedReinv=$treinv
    if($id-eq'O1'){
        $correctedReinv=$tnopat*$x.G/$rate
        $correctedTerminal=$tni-$correctedReinv
    }
    $corrected=PV $rows $correctedTerminal $x.G $exerciseProceeds
    return [pscustomobject]@{ID=$id; Rows=$rows; TerminalRevenue=$tr; TerminalNI=$tni; TerminalNOPAT=$tnopat; TerminalReinv=$treinv; TerminalOCF=$tocf; NOPATReinvRate=$nopatRate; GOverReinv=$gOver; CorrectedReinv=$correctedReinv; CorrectedTerminal=$correctedTerminal; Base=$base; Corrected=$corrected; MaxBalanceError=$maxBalanceError}
}

function PreFade($x, $calc) {
    $rows=@(); for($i=0;$i-lt5;$i++){$rows+=$calc.Rows[$i]}
    $growth=$calc.Rows[4].Revenue/$calc.Rows[3].Revenue-[decimal]1
    $em=$x.EM[4]; $dm=$x.DM[4]; $capRate=$calc.Rows[4].Capex/$calc.Rows[4].Revenue
    $nowcRate=$calc.Rows[4].NOWC/$calc.Rows[4].Revenue; $or=$x.OR[4]; $dr=$x.DR[4]; $tr=$x.TR[4]; $lr=$x.LR[4]
    $rev=$calc.Rows[4].Revenue; $nowc=$calc.Rows[4].NOWC
    for($i=5;$i-lt10;$i++){
        $rev=$rev*([decimal]1+$growth); $ebit=$rev*$em; $da=$rev*$dm; $pretax=$ebit-$debt*$dr
        if($pretax-gt0){$tax=$pretax*$tr}else{$tax=$rev*$lr}; $ni=$pretax-$tax
        $nextNOWC=$rev*$nowcRate; $wc=$nextNOWC-$nowc; $cap=$rev*$capRate; $oth=$rev*$or
        $rows += [pscustomobject]@{OCF=$ni+$da-$cap-$wc-$oth; Revenue=$rev; NI=$ni; DA=$da; Capex=$cap; NOWC=$nextNOWC}
        $nowc=$nextNOWC
    }
    $last=$rows[9]; $trev=$last.Revenue*([decimal]1+$x.G); $tebit=$trev*$em; $tpretax=$tebit-$debt*$dr
    if($tpretax-gt0){$ttax=$tpretax*$tr}else{$ttax=$trev*$lr}; $tni=$tpretax-$ttax
    $tda=$trev*$dm; $tnowc=$trev*$nowcRate; $twc=$tnowc-$last.NOWC; $tcap=$trev*$capRate; $toth=$trev*$or
    $tocf=$tni+$tda-$tcap-$twc-$toth
    return (PV $rows $tocf $x.G ([decimal]0)).Equity
}

$R=@{}
foreach($id in @('O1','O2','O3','O4')){$R[$id]=Calc $O[$id] $id}
foreach($id in @('O1','O2','O3','O4')){$R[$id] | Add-Member -NotePropertyName PreFade -NotePropertyValue (PreFade $O[$id] $R[$id])}

# Joint not-applied sensitivity: no excess assets at the valuation date, but use the disclosed
# $4.3bn federal NOL without a section 382 limitation. It is deliberately separate from corrections.
$nol=[decimal]4300; $taxPV=[decimal]0; $f=[decimal]1
foreach($row in $R.O1.Rows){
    $f=$f*([decimal]1+$rate); $save=[decimal]0
    if($row.Pretax-gt0 -and $nol-gt0){
        $offset=$row.Pretax; if($offset-gt$nol){$offset=$nol}
        $effectiveRate=$row.Tax/$row.Pretax; $save=$offset*$effectiveRate; $nol=$nol-$offset
    }
    $taxPV=$taxPV+$save/$f
}
$jointEquity=$R.O1.Corrected.Equity-$excessAssets+$taxPV
$jointPS=$jointEquity/$shares

Write-Output "Arithmetic test: 2 + 3 = $([decimal]2+[decimal]3)"
Write-Output "TTM: revenue=$(N $ttmRevenue); NI=$(N $ttmCommonNI); D&A=$(N $ttmDA); capex=$(N $ttmCapex); WC=$(N $ttmWC); other=$(N $ttmOther); owner cash=$(N $ttmOwner)."
Write-Output "Rate: 0.0498 + 0.0420 = $rate; shares=$(N $shares); omitted gross exercise proceeds=$(N $exerciseProceeds)."
Write-Output ""
Write-Output "|Outcome|Modeled reproduction|Corrected unfloored|Corrected per share|Balance error|NOPAT reinv. rate|g / NOPAT reinv. rate|"
Write-Output "|---|---:|---:|---:|---:|---:|---:|"
$weighted=[decimal]0
foreach($id in @('O1','O2','O3','O4')){
    $m=$R[$id].Base.Equity/$shares; $eq=$R[$id].Corrected.Equity; $ps=if($eq-gt0){$eq/$shares}else{[decimal]0}; $weighted=$weighted+$O[$id].Prob*$ps
    Write-Output "|$id|$(Price $(if($m-gt0){$m}else{[decimal]0}))|$(N $eq)|$(Price $ps)|$(N $R[$id].MaxBalanceError)|$(P $R[$id].NOPATReinvRate)|$(P $R[$id].GOverReinv)|"
}
Write-Output "|O5|`$0.00|0.000|`$0.00|N/A|N/A|N/A|"
Write-Output "Corrected O1 terminal reinvestment=$(N $R.O1.CorrectedReinv), terminal owner cash=$(N $R.O1.CorrectedTerminal)."
Write-Output "Corrected weighted value=$(Price $weighted); probability sum=$([decimal]0.30+[decimal]0.27+[decimal]0.24+[decimal]0.12+[decimal]0.07)."
Write-Output "Joint not-applied sensitivity: O1=$(Price $jointPS); weighted=$(Price ($jointPS*[decimal]0.30)); NOL-tax PV=$(N $taxPV); excess-assets change=-3,854."
Write-Output "Pre-fade check (unfloored): O1=$(N $R.O1.PreFade); O2=$(N $R.O2.PreFade); O3=$(N $R.O3.PreFade); O4=$(N $R.O4.PreFade)."
Write-Output "P1 check: O1 rev=$(N $R.O1.Rows[0].Revenue), EBIT=12.0%, capex=30,000, D&A=$(N $R.O1.Rows[0].DA), tax=$(N $R.O1.Rows[0].Tax); O2 rev=$(N $R.O2.Rows[0].Revenue); O3 rev=$(N $R.O3.Rows[0].Revenue); O4 rev=$(N $R.O4.Rows[0].Revenue)."

if($Mode-eq'Rows'){
    foreach($id in @('O1','O2','O3','O4')){
        Write-Output ""
        Write-Output "## $id independent rows"
        Write-Output "|P|Revenue|EBIT|D&A|Interest|Tax|NI|Capex|WC|Other|Owner cash|IC|"
        Write-Output "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
        foreach($z in $R[$id].Rows){ Write-Output "|$($z.P)|$(N $z.Revenue)|$(N $z.EBIT)|$(N $z.DA)|$(N $z.Interest)|$(N $z.Tax)|$(N $z.NI)|$(N $z.Capex)|$(N $z.WC)|$(N $z.Other)|$(N $z.OCF)|$(N $z.IC)|" }
    }
}
