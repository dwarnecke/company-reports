$ErrorActionPreference = 'Stop'

# Independent refute-stage valuation check. Monetary amounts are USD billions.
# The code uses only decimal arithmetic and re-derives owner cash from segment
# revenue, operating margin, tax, D&A, capex and working-capital drivers.
$rate = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]4.894629865
$excessCash = [decimal]15.975
$interest = [decimal]0.778 * [decimal]4
$openingNwc = [decimal]13.707 + [decimal]4.523 + [decimal]9.968 - [decimal]4.000 - [decimal]1.506 - ([decimal]13.080 - [decimal]1.971 - [decimal]0.622)
$amort = @([decimal]6.980,[decimal]5.833,[decimal]4.686,[decimal]3.479,[decimal]0.800,[decimal]0.700,[decimal]0.600,[decimal]0.500,[decimal]0.400,[decimal]0.339)

function D($s) { @($s -split ',' | ForEach-Object { [decimal]$_ }) }
function C($id,$name,$prob,$ai,$na,$sw,$opm,$tax,$dep,$cap,$wc,$other,$g,$active) {
    @{Id=$id;Name=$name;Prob=[decimal]$prob;AI=(D $ai);NA=(D $na);SW=(D $sw);
      OPM=(D $opm);Tax=(D $tax);Dep=(D $dep);Cap=(D $cap);WC=(D $wc);
      Other=(D $other);G=[decimal]$g;Active=[int]$active}
}

$z='0,0,0,0,0,0,0,0,0,0'
$cases=@(
 (C 'O1' 'Platform Leader' .30 `
  '115,230,285,320,342,359,373,386,398,408' '17.4,18,18.7,19.4,20.2,21,21.8,22.5,23.2,23.8' '36,38.2,40.7,43.1,45.5,47.8,50,52.1,54.1,56' `
  '.52,.51,.50,.49,.48,.47,.46,.45,.44,.43' '.16,.17,.18,.19,.20,.205,.21,.21,.21,.21' '.010,.012,.015,.018,.020,.022,.023,.024,.025,.025' `
  '.050,.050,.055,.052,.048,.045,.042,.039,.037,.035' '.14,.15,.16,.17,.17,.17,.17,.17,.17,.17' $z .025 10),
 (C 'O2' 'Silicon Leader' .10 `
  '115,230,285,320,342,359,373,386,398,408' '17.4,18,18.7,19.4,20.2,21,21.8,22.5,23.2,23.8' '35,32.2,28.3,24.9,22.4,21.3,21.1,21.4,21.8,22.3' `
  '.51,.48,.45,.42,.40,.39,.38,.37,.36,.35' '.16,.17,.18,.19,.20,.205,.21,.21,.21,.21' '.010,.012,.015,.018,.020,.022,.023,.024,.025,.025' `
  '.050,.050,.055,.052,.048,.045,.042,.039,.037,.035' '.14,.15,.16,.17,.17,.17,.17,.17,.17,.17' $z .020 10),
 (C 'O3' 'Contract Harvest' .25 `
  '100,175,205,180,150,125,110,105,107,110' '17.4,18,18.6,19.2,19.8,20.4,21,21.6,22.2,22.8' '35.5,37,38.2,39.3,40.4,41.5,42.6,43.7,44.8,45.9' `
  '.52,.51,.48,.44,.41,.39,.38,.37,.36,.35' '.16,.17,.18,.19,.20,.205,.21,.21,.21,.21' '.010,.012,.014,.016,.018,.020,.022,.023,.024,.025' `
  '.050,.050,.048,.044,.040,.037,.035,.033,.031,.030' '.14,.15,.16,.16,.16,.16,.16,.16,.16,.16' $z .020 10),
 (C 'O7' 'Silicon Displacement' .07 `
  '80,80,60,45,38,35,34,34,35,36' '17.2,17,16.8,16.5,16.3,16.2,16.1,16,16,16.1' '35.5,37,38.2,39.3,40.4,41.5,42.6,43.7,44.8,45.9' `
  '.45,.42,.38,.34,.31,.30,.29,.28,.28,.28' '.16,.17,.18,.19,.20,.205,.21,.21,.21,.21' '.010,.012,.014,.016,.018,.020,.022,.023,.024,.025' `
  '.040,.040,.035,.030,.030,.030,.031,.032,.033,.035' '.15,.16,.16,.15,.15,.15,.15,.15,.15,.15' $z .018 10),
 (C 'O4' 'Funding Break' .13 `
  '80,90,60,55,65,75,82,88,93,95' '17.2,17.5,17.8,18.2,18.7,19.2,19.7,20.2,20.7,21.2' '34.5,35,35.5,36,36.7,37.4,38.1,38.8,39.5,40.2' `
  '.45,.40,.08,.25,.30,.32,.33,.34,.34,.34' '.16,.17,0,.10,.15,.18,.20,.21,.21,.21' '.010,.012,.013,.015,.017,.019,.021,.022,.023,.024' `
  '.040,.040,.030,.030,.032,.033,.033,.032,.031,.030' '.15,.17,.18,.17,.16,.16,.16,.16,.16,.16' '0,0,20,0,0,0,0,0,0,0' .020 10),
 (C 'O5' 'Dual Erosion' .11 `
  '70,65,55,48,45,43,42,42,43,44' '17,16.8,16.5,16.2,16,15.9,15.8,15.7,15.7,15.8' '33,29,24,20,18,17,16.5,16.2,16.2,16.5' `
  '.38,.34,.28,.24,.22,.21,.22,.22,.225,.23' '.16,.17,.18,.19,.20,.205,.21,.21,.21,.21' '.010,.012,.013,.014,.015,.017,.019,.021,.023,.025' `
  '.035,.030,.025,.022,.020,.020,.022,.024,.027,.030' '.15,.16,.16,.15,.15,.15,.15,.15,.15,.15' $z .015 10),
 (C 'O6' 'Restructuring Event' .04 `
  '60,40,0,0,0,0,0,0,0,0' '17,15,0,0,0,0,0,0,0,0' '33,25,0,0,0,0,0,0,0,0' `
  '.25,-.10,0,0,0,0,0,0,0,0' '.16,0,0,0,0,0,0,0,0,0' '.010,.010,0,0,0,0,0,0,0,0' `
  '.030,.010,0,0,0,0,0,0,0,0' '.16,.20,0,0,0,0,0,0,0,0' '0,43,0,0,0,0,0,0,0,0' 0 2)
)

function Value-Case($c) {
    $prevNwc=$openingNwc; $factor=[decimal]1; $pv=[decimal]0; $last=$null
    for($i=0;$i -lt 10;$i++) {
        if($i -lt $c.Active) {
            $rev=$c.AI[$i]+$c.NA[$i]+$c.SW[$i]
            $op=$rev*$c.OPM[$i]
            $pretax=$op-$interest
            if($pretax -gt 0){$tax=$pretax*$c.Tax[$i]}else{$tax=[decimal]0}
            $ni=$pretax-$tax
            $da=$rev*$c.Dep[$i]+$amort[$i]
            $cap=$rev*$c.Cap[$i]
            $nwc=$rev*$c.WC[$i]
            $deltaWc=$nwc-$prevNwc
            $ocf=$ni+$da-$cap-$deltaWc-$c.Other[$i]
            $last=@{Rev=$rev;OPM=$c.OPM[$i];Tax=$c.Tax[$i];Dep=$c.Dep[$i];Cap=$c.Cap[$i];WC=$c.WC[$i];NWC=$nwc;OCF=$ocf}
            $prevNwc=$nwc
        } else { $ocf=[decimal]0 }
        $factor=$factor*([decimal]1+$rate)
        $pv=$pv+$ocf/$factor
    }
    $pvTv=[decimal]0; $tv=[decimal]0; $terminalOcf=[decimal]0
    if($c.Id -ne 'O6') {
        $terminalRev=$last.Rev*([decimal]1+$c.G)
        $terminalOp=$terminalRev*$last.OPM
        $terminalPretax=$terminalOp-$interest
        if($terminalPretax -gt 0){$terminalTax=$terminalPretax*$last.Tax}else{$terminalTax=[decimal]0}
        $terminalNi=$terminalPretax-$terminalTax
        $terminalDep=$terminalRev*$last.Dep
        $terminalCap=$terminalRev*$last.Cap
        $terminalNwc=$terminalRev*$last.WC
        $terminalOcf=$terminalNi+$terminalDep-$terminalCap-($terminalNwc-$last.NWC)
        $tv=$terminalOcf/($rate-$c.G)
        $pvTv=$tv/$factor
    }
    $unfloored=$pv+$pvTv+$excessCash
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    @{Case=$c;PV=$pv;TV=$tv;PVTV=$pvTv;TerminalOCF=$terminalOcf;Unfloored=$unfloored;PerShare=$equity/$shares}
}

"KNOWN|$([decimal]2+[decimal]3)"
"RATE|$rate"
"OPENING_NWC|$openingNwc"
$results=@();$weighted=[decimal]0;$probability=[decimal]0
foreach($c in $cases){
    $v=Value-Case $c;$results+=,$v
    $weighted=$weighted+$c.Prob*$v.PerShare;$probability=$probability+$c.Prob
    "CHECK|$($c.Id)|$($c.Name)|$($c.Prob)|$($v.PV)|$($v.TV)|$($v.PVTV)|$($v.Unfloored)|$($v.PerShare)"
}
"PROBABILITY|$probability"
"WEIGHTED|$weighted"

$ttmRevenue=[decimal]63.887+[decimal]71.089-[decimal]45.872
$ttmNetIncome=[decimal]23.126+[decimal]29.747-[decimal]14.608
$ttmDA=([decimal]8.201+[decimal]0.574)+([decimal]6.047+[decimal]0.484)-([decimal]6.116+[decimal]0.426)
$ttmCapex=[decimal]0.623+[decimal]1.013-[decimal]0.386
$ttmWc=[decimal]4.882+[decimal]9.996-[decimal]3.860
"TTM|$ttmRevenue|$ttmNetIncome|$ttmDA|$ttmCapex|$ttmWc|$($ttmNetIncome+$ttmDA-$ttmCapex-$ttmWc)"

# Joint sensitivity for unapplied assumption findings only: use a $10B operating
# cash reserve (rather than $8B), and from P6 normalize depreciation/capex to
# 1%/2% of revenue. The D&A and capex changes overlap through net reinvestment
# and therefore are calculated jointly rather than added as separate effects.
$excessCash=[decimal]13.975
$sensitivityWeighted=[decimal]0
foreach($c in $cases){
    if($c.Id -ne 'O6'){
        for($i=5;$i -lt 10;$i++){$c.Dep[$i]=[decimal]0.01;$c.Cap[$i]=[decimal]0.02}
    }
    $v=Value-Case $c
    $sensitivityWeighted=$sensitivityWeighted+$c.Prob*$v.PerShare
    "SENSITIVITY|$($c.Id)|$($v.PerShare)"
}
"SENSITIVITY_WEIGHTED|$sensitivityWeighted"
