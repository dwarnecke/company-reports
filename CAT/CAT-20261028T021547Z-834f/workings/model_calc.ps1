$ErrorActionPreference = 'Stop'

# All monetary figures are USD millions unless stated otherwise.  No Math.Pow:
# discount factors are built by repeated decimal multiplication.
$r = [decimal]0.0919
$shares = [decimal]461.774889
$excessAssets = [decimal]3462
$taxRate = [decimal]0.23
$interestRate = [decimal]0.007
$baselineRevenue = [decimal]74729
$baselineOwnerMargin = [decimal]0.077667304527
$openingNwc = [decimal]10752
$openingPpe = [decimal]15628
$openingFinanceAssets = [decimal]25208
$debt = [decimal]45146
$minimumCash = [decimal]4000
$dates = @('2027-10-27','2028-10-27','2029-10-27','2030-10-27','2031-10-27','2032-10-27','2033-10-27','2034-10-27','2035-10-27','2036-10-27')
$baseSeg = @([decimal]11787,[decimal]17416,[decimal]28896,[decimal]13088,[decimal]3542)
$segNames = @('Power generation','Other Power & Energy','Construction Industries','Resource Industries','Financial Products/other/eliminations')

function DArray([string]$text) {
    $parts = $text -split ','
    $out = @()
    foreach ($p in $parts) { $out += [decimal]$p }
    return $out
}

function Scenario(
    [string]$id,[string]$name,[decimal]$prob,[string]$mechanism,
    [string]$gPg,[string]$gOpe,[string]$gCi,[string]$gRi,[string]$gFo,
    [string]$opm,[string]$da,[string]$capex,[string]$wc,[string]$other,[string]$sbc,
    [decimal]$terminalG,[string]$capacity,[string]$services,[string]$displacement,
    [string]$underutil,[string]$defaultFlags
) {
    return @{
        id=$id; name=$name; prob=$prob; mechanism=$mechanism;
        growth=@((DArray $gPg),(DArray $gOpe),(DArray $gCi),(DArray $gRi),(DArray $gFo));
        opm=(DArray $opm); da=(DArray $da); capex=(DArray $capex); wc=(DArray $wc); other=(DArray $other); sbc=(DArray $sbc);
        terminalG=$terminalG; capacity=(DArray $capacity); services=(DArray $services); displacement=(DArray $displacement);
        underutil=(DArray $underutil); defaultFlags=(DArray $defaultFlags)
    }
}

$scenarios = @()
$scenarios += Scenario 'O1' 'Power platform' ([decimal]0.30) 'Power capacity, signed frameworks and services compound while the dealer ecosystem remains intact.' `
 '0.35,0.22,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.03' `
 '0.12,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025,0.025' `
 '0.07,0.035,0.03,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.06,0.04,0.035,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.03,0.04,0.04,0.035,0.035,0.03,0.03,0.0275,0.025,0.025' `
 '0.19,0.195,0.20,0.205,0.21,0.215,0.215,0.2125,0.2075,0.2075' `
 '0.032,0.032,0.032,0.032,0.0315,0.031,0.0305,0.03,0.03,0.03' `
 '0.070,0.068,0.070,0.077,0.053,0.049,0.049,0.0475,0.0445,0.045' `
 '0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15' `
 '0.022,0.022,0.021,0.020,0.019,0.018,0.017,0.0165,0.016,0.0155' `
 '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
 ([decimal]0.025) '35,45,55,62,65,65,65,65,65,65' '25,27,29,31,33,35,36.5,38,39,40' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$scenarios += Scenario 'O2' 'Core persists' ([decimal]0.39) 'Normal cyclical growth and services, with power growth meaningful but short of the full platform test.' `
 '0.20,0.10,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025' `
 '0.05,0.03,0.03,0.0275,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.025,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.02,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.03,0.03,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.185,0.18,0.175,0.18,0.185,0.185,0.1825,0.175,0.175,0.175' `
 '0.032,0.032,0.032,0.0315,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.055,0.052,0.050,0.048,0.046,0.045,0.045,0.045,0.045,0.045' `
 '0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.020,0.020,0.019,0.018,0.017,0.016,0.0155,0.015,0.015,0.015' `
 '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
 ([decimal]0.025) '30,38,45,50,52,52,52,52,52,52' '24.5,25.5,26.5,27.5,28.5,29.5,30.5,31.5,32.5,33.5' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$scenarios += Scenario 'O3' 'Cycle resets' ([decimal]0.19) 'A multi-segment dealer, construction, mining and credit contraction creates a trough, followed by recovery with the ecosystem intact.' `
 '0.15,-0.05,0.05,0.10,0.08,0.06,0.04,0.03,0.025,0.025' `
 '-0.03,-0.10,0.03,0.06,0.05,0.04,0.03,0.025,0.025,0.025' `
 '-0.15,-0.20,0.08,0.12,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.12,-0.18,0.08,0.10,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.03,-0.10,0.02,0.04,0.04,0.03,0.025,0.025,0.025,0.025' `
 '0.13,0.06,0.11,0.15,0.17,0.18,0.18,0.175,0.175,0.175' `
 '0.033,0.034,0.034,0.033,0.032,0.031,0.03,0.03,0.03,0.03' `
 '0.055,0.050,0.042,0.043,0.045,0.045,0.045,0.045,0.045,0.045' `
 '0.15,0.15,0.15,0.15,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.015,0.010,0.010,0.012,0.014,0.015,0.015,0.015,0.015,0.015' `
 '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
 ([decimal]0.025) '28,32,36,40,44,46,48,48,48,48' '23,22,23,24.5,26,27.5,29,30,31,32' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$scenarios += Scenario 'O4' 'Power overbuild' ([decimal]0.07) 'Capacity is built, but cancellations, substitution and competing supply cause underuse and impair the power economics.' `
 '0.30,0.20,-0.25,-0.30,-0.10,0.00,0.05,0.04,0.03,0.025' `
 '0.10,0.08,-0.10,-0.12,-0.04,0.00,0.02,0.02,0.02,0.02' `
 '0.05,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.04,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.03,0.03,-0.02,-0.03,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.19,0.17,0.10,0.06,0.08,0.10,0.12,0.145,0.145,0.145' `
 '0.032,0.034,0.036,0.036,0.035,0.034,0.033,0.032,0.031,0.03' `
 '0.070,0.070,0.060,0.050,0.040,0.035,0.035,0.035,0.035,0.035' `
 '0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12' `
 '0.020,0.020,0.012,0.008,0.008,0.010,0.012,0.013,0.014,0.015' `
 '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
 ([decimal]0.015) '35,50,58,65,65,65,65,65,65,65' '24.5,26,25,23,22,22,22.5,23,23.5,24' '0,0,0,0,0,0,0,0,0,0' '0,0,1,1,1,1,1,1,1,1' '0,0,0,0,0,0,0,0,0,0'

$scenarios += Scenario 'O5' 'Ecosystem erosion' ([decimal]0.04) 'Open digital/autonomy alternatives and channel displacement weaken dealer/service captivity and compress margins.' `
 '0.20,0.05,0.02,0.00,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.05,0.01,-0.01,-0.02,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.03,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.02,0.00,-0.01,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.18,0.17,0.16,0.15,0.14,0.12,0.115,0.11,0.11,0.11' `
 '0.032,0.032,0.032,0.032,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.050,0.048,0.046,0.044,0.042,0.040,0.038,0.036,0.035,0.035' `
 '0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13' `
 '0.020,0.020,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015' `
 '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035' `
 ([decimal]0.015) '30,38,44,48,50,50,50,50,50,50' '24,24.5,25,24.5,24,23.5,23.5,23.5,23.5,23.5' '0,0.05,0.12,0.16,0.20,0.23,0.25,0.27,0.29,0.30' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$scenarios += Scenario 'O6' 'Solvency break' ([decimal]0.01) 'A severe contraction and financing stress exhaust liquidity; common is valued on pre-event owner flows and zero recovery.' `
 '0.10,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.08,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.07,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '0.05,-0.08,0,0,0,0,0,0,0,0' `
 '0.032,0.030,0,0,0,0,0,0,0,0' `
 '0.045,0.025,0,0,0,0,0,0,0,0' `
 '0.05,0.05,0,0,0,0,0,0,0,0' `
 '0.010,0.005,0,0,0,0,0,0,0,0' `
 '0.0035,0.0035,0,0,0,0,0,0,0,0' `
 ([decimal]0) '25,25,0,0,0,0,0,0,0,0' '22,18,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,1,1,1,1,1,1,1,1'

function BuildRows($s) {
    $rows = @()
    $seg = @($baseSeg[0],$baseSeg[1],$baseSeg[2],$baseSeg[3],$baseSeg[4])
    $priorRevenue = $baselineRevenue
    $nwc = $openingNwc
    $ppe = $openingPpe
    $fin = $openingFinanceAssets
    $funding = [decimal]0
    $df = [decimal]1
    for ($i=0; $i -lt 10; $i++) {
        for ($j=0; $j -lt 5; $j++) { $seg[$j] = $seg[$j] * ([decimal]1 + $s.growth[$j][$i]) }
        $revenue = [decimal]0
        foreach ($v in $seg) { $revenue += $v }
        $op = $revenue * $s.opm[$i]
        $interest = $revenue * $interestRate
        $pretax = $op - $interest
        $tax = $pretax * $taxRate
        $ni = $pretax - $tax
        $da = $revenue * $s.da[$i]
        $capex = $revenue * $s.capex[$i]
        $wc = ($revenue - $priorRevenue) * $s.wc[$i]
        $other = $revenue * $s.other[$i]
        $sbc = $revenue * $s.sbc[$i]
        $ocf = $ni + $da - $capex - $wc - $other
        $ocfMargin = [decimal]0
        if ($revenue -ne 0) { $ocfMargin = $ocf / $revenue }
        $nwc += $wc
        $ppe += ($capex - $da)
        $fin += $other
        $ic = $nwc + $ppe + $fin
        $funding = $funding * ([decimal]1 + $r) - $ocf
        $df = $df * ([decimal]1 + $r)
        $pv = $ocf / $df
        $rows += @{
            t=$i+1; date=$dates[$i]; seg=@($seg[0],$seg[1],$seg[2],$seg[3],$seg[4]); revenue=$revenue;
            opm=$s.opm[$i]; op=$op; interest=$interest; pretax=$pretax; tax=$tax; ni=$ni; sbc=$sbc;
            da=$da; capex=$capex; wc=$wc; other=$other; ocf=$ocf; ocfMargin=$ocfMargin; df=$df; pv=$pv;
            nwc=$nwc; ppe=$ppe; fin=$fin; ic=$ic; funding=$funding;
            capacity=$s.capacity[$i]; services=$s.services[$i]; displacement=$s.displacement[$i]; underutil=$s.underutil[$i]; default=$s.defaultFlags[$i]
        }
        $priorRevenue = $revenue
    }
    return $rows
}

function ValueAtRate($s,$rows,[decimal]$rate,[bool]$includeExcess) {
    if ($s.id -eq 'O6') {
        $df=[decimal]1; $pv=[decimal]0
        for ($i=0; $i -lt 2; $i++) { $df=$df*([decimal]1+$rate); $pv += $rows[$i].ocf/$df }
        return $pv
    }
    $df=[decimal]1; $pv=[decimal]0
    for ($i=0; $i -lt 10; $i++) { $df=$df*([decimal]1+$rate); $pv += $rows[$i].ocf/$df }
    $tv = $rows[9].ocf * ([decimal]1 + $s.terminalG) / ($rate - $s.terminalG)
    $pv += $tv/$df
    if ($includeExcess) { $pv += $excessAssets }
    return $pv
}

function BuildNoFadeRows($s,$rows) {
    $alt=@()
    for ($i=0; $i -lt 6; $i++) { $alt += $rows[$i] }
    $seg=@($rows[5].seg[0],$rows[5].seg[1],$rows[5].seg[2],$rows[5].seg[3],$rows[5].seg[4])
    $priorRevenue=$rows[5].revenue
    $nwc=$rows[5].nwc; $ppe=$rows[5].ppe; $fin=$rows[5].fin; $funding=$rows[5].funding
    $df=$rows[5].df
    for ($i=6; $i -lt 10; $i++) {
        for ($j=0; $j -lt 5; $j++) { $seg[$j]=$seg[$j]*([decimal]1+$s.growth[$j][5]) }
        $revenue=[decimal]0; foreach($v in $seg){$revenue+=$v}
        $op=$revenue*$s.opm[5]; $interest=$revenue*$interestRate; $pretax=$op-$interest; $tax=$pretax*$taxRate; $ni=$pretax-$tax
        $da=$revenue*$s.da[5]; $capex=$revenue*$s.capex[5]; $wc=($revenue-$priorRevenue)*$s.wc[5]; $other=$revenue*$s.other[5]; $sbc=$revenue*$s.sbc[5]
        $ocf=$ni+$da-$capex-$wc-$other; $ocfMargin=$ocf/$revenue
        $nwc+=$wc; $ppe+=($capex-$da); $fin+=$other; $ic=$nwc+$ppe+$fin; $funding=$funding*([decimal]1+$r)-$ocf; $df=$df*([decimal]1+$r); $pv=$ocf/$df
        $alt+=@{t=$i+1;date=$dates[$i];seg=@($seg[0],$seg[1],$seg[2],$seg[3],$seg[4]);revenue=$revenue;opm=$s.opm[5];op=$op;interest=$interest;pretax=$pretax;tax=$tax;ni=$ni;sbc=$sbc;da=$da;capex=$capex;wc=$wc;other=$other;ocf=$ocf;ocfMargin=$ocfMargin;df=$df;pv=$pv;nwc=$nwc;ppe=$ppe;fin=$fin;ic=$ic;funding=$funding}
        $priorRevenue=$revenue
    }
    return $alt
}

$results=@()
foreach($s in $scenarios){
    $rows=BuildRows $s
    $unfloored=ValueAtRate $s $rows $r ($s.id -ne 'O6')
    $equity=$unfloored
    if($equity -lt 0){$equity=[decimal]0}
    $perShare=$equity/$shares
    $lowR=ValueAtRate $s $rows ($r-[decimal]0.01) ($s.id -ne 'O6'); if($lowR -lt 0){$lowR=[decimal]0}
    $highR=ValueAtRate $s $rows ($r+[decimal]0.01) ($s.id -ne 'O6'); if($highR -lt 0){$highR=[decimal]0}
    $noFadePer=[decimal]0
    if($s.id -ne 'O6'){$alt=BuildNoFadeRows $s $rows; $noFade=ValueAtRate $s $alt $r $true; if($noFade -lt 0){$noFade=[decimal]0}; $noFadePer=$noFade/$shares}
    $termReinvest=[decimal]0; $reinvRate=[decimal]0; $ronic=[decimal]0; $bsRonic=[decimal]0
    if($s.id -ne 'O6'){
        $termReinvest=$rows[9].capex-$rows[9].da+$rows[9].wc+$rows[9].other
        $reinvRate=$termReinvest/$rows[9].ni
        if($reinvRate -ne 0){$ronic=$s.terminalG/$reinvRate}
        $deltaIc=$rows[9].ic-$rows[8].ic
        if($deltaIc -ne 0){$bsRonic=($rows[9].ni-$rows[8].ni)/$deltaIc}
    }
    $results+=@{s=$s;rows=$rows;unfloored=$unfloored;equity=$equity;perShare=$perShare;lowPer=$lowR/$shares;highPer=$highR/$shares;noFadePer=$noFadePer;termReinvest=$termReinvest;reinvRate=$reinvRate;ronic=$ronic;bsRonic=$bsRonic}
}

foreach($z in $results){
    $s=$z.s; $rw=$z.rows
    Write-Output ('{0}|{1}|P1rev={2:N1}|P1OCFm={3:P2}|P10rev={4:N1}|P10OCFm={5:P2}|unfloor={6:N1}|per={7:N2}|r-1={8:N2}|r+1={9:N2}|nofade={10:N2}|reinv={11:P2}|RONIC={12:P2}|BSRONIC={13:P2}' -f $s.id,$s.name,$rw[0].revenue,$rw[0].ocfMargin,$rw[9].revenue,$rw[9].ocfMargin,$z.unfloored,$z.perShare,$z.lowPer,$z.highPer,$z.noFadePer,$z.reinvRate,$z.ronic,$z.bsRonic)
}

$weighted=[decimal]0
foreach($z in $results){$weighted += $z.s.prob*$z.perShare}
Write-Output (('WEIGHTED={0:N2}' -f $weighted))

# Export the calculated object for the markdown renderer in model_render.ps1.
$results | Export-Clixml -Path 'model_results.xml'
