param([string]$Only='')
$ErrorActionPreference = 'Stop'

# All monetary amounts are USD millions.  Decimal arithmetic is used throughout.
$r = [decimal]0.0919
$g = [decimal]0.025
$shares = [decimal]2448.6
$excessAssets = [decimal]6777
$openingIC = [decimal]119403
$baseFW = [decimal]12812
$baseDar = [decimal]16313
$baseTre = [decimal]7639
$baseRen = [decimal]27566
$baseCard = [decimal]9387
$baseSurg = [decimal]10336
$baseVis = [decimal]5697
$baseOrth = [decimal]9585
$baseRevenue = $baseFW+$baseDar+$baseTre+$baseRen+$baseCard+$baseSurg+$baseVis+$baseOrth

$ends = @('2027-10-26','2028-10-26','2029-10-26','2030-10-26','2031-10-26','2032-10-26','2033-10-26','2034-10-26','2035-10-26','2036-10-26')

function A([decimal[]]$v) { return $v }

$scenarios = @(
  @{
    Id='O1'; Name='Innovation Compounding'; Prob=[decimal]0.25
    FW=(A @(-.28,-.24,-.20,-.16,-.13,-.10,-.08,-.06,-.05,-.04)); Dar=(A @(.11,.08,-.06,-.18,-.18,-.15,-.12,-.10,-.08,-.06)); Tre=(A @(.18,.14,.10,.06,-.08,-.20,-.18,-.14,-.10,-.08)); Ren=(A @(.35,.16,.13,.11,.09,.075,.06,.045,.035,.03))
    Card=(A @(.08,.08,.07,.065,.055,.045,.04,.035,.03,.028)); Surg=(A @(.04,.06,.07,.07,.06,.05,.045,.04,.035,.03)); Vis=(A @(.055,.05,.045,.04,.035,.03,.03,.028,.026,.025)); Orth=(A @(.03,.03,.028,.026,.024,.022,.02,.02,.02,.02))
    IMm=(A @(.325,.325,.320,.315,.310,.305,.300,.295,.290,.285)); MTm=(A @(.190,.195,.200,.205,.205,.200,.195,.190,.185,.180)); Om=(A @(.140,.140,.138,.136,.134,.132,.130,.130,.130,.130)); Corp=(A @(.012,.012,.012,.012,.012,.012,.012,.012,.012,.012)); Tax=(A @(.175,.175,.178,.178,.180,.180,.180,.180,.180,.180))
    DA=(A @(.081,.080,.078,.075,.072,.070,.068,.066,.064,.062)); Cap=(A @(.060,.062,.062,.060,.058,.056,.054,.052,.050,.050)); Other=(A @(.0135,.015,.015,.0145,.010,.010,.010,.010,.010,.000)); WC=[decimal]0.15; TargetOCF=[decimal]0.190
  },
  @{
    Id='O2'; Name='Managed Renewal'; Prob=[decimal]0.45
    FW=(A @(-.33,-.28,-.23,-.18,-.15,-.12,-.10,-.08,-.06,-.05)); Dar=(A @(.09,.06,-.10,-.23,-.22,-.18,-.15,-.12,-.10,-.08)); Tre=(A @(.16,.12,.08,.04,-.16,-.27,-.22,-.17,-.12,-.10)); Ren=(A @(.20,.08,.06,.04,.03,.12,.10,.08,.06,.05))
    Card=(A @(.055,.05,.045,.04,.038,.035,.032,.03,.028,.025)); Surg=(A @(.025,.04,.05,.05,.045,.04,.035,.03,.028,.025)); Vis=(A @(.045,.04,.04,.035,.032,.03,.028,.025,.025,.025)); Orth=(A @(.025,.025,.025,.022,.02,.02,.02,.02,.02,.02))
    IMm=(A @(.315,.310,.305,.295,.285,.280,.275,.270,.265,.260)); MTm=(A @(.180,.185,.190,.190,.185,.180,.175,.170,.165,.160)); Om=(A @(.135,.135,.133,.130,.128,.125,.123,.120,.120,.120)); Corp=(A @(.014,.014,.014,.014,.013,.013,.013,.012,.012,.012)); Tax=(A @(.180,.180,.182,.185,.187,.188,.190,.190,.190,.190))
    DA=(A @(.081,.080,.078,.076,.074,.072,.070,.068,.066,.064)); Cap=(A @(.057,.058,.058,.057,.055,.053,.052,.051,.050,.050)); Other=(A @(.040,.035,.032,.030,.025,.027,.026,.025,.024,.000)); WC=[decimal]0.15; TargetOCF=[decimal]0.175
  },
  @{
    Id='O3'; Name='Exclusivity Squeeze'; Prob=[decimal]0.20
    FW=(A @(-.40,-.34,-.28,-.22,-.18,-.15,-.12,-.10,-.08,-.06)); Dar=(A @(.07,.03,-.16,-.30,-.27,-.23,-.20,-.17,-.14,-.12)); Tre=(A @(.13,.08,.04,.00,-.24,-.34,-.29,-.24,-.19,-.15)); Ren=(A @(.16,.07,.05,.04,.03,.025,.025,.025,.025,.025))
    Card=(A @(.055,.05,.045,.04,.038,.035,.032,.03,.028,.025)); Surg=(A @(.025,.04,.05,.05,.045,.04,.035,.03,.028,.025)); Vis=(A @(.045,.04,.04,.035,.032,.03,.028,.025,.025,.025)); Orth=(A @(.025,.025,.025,.022,.02,.02,.02,.02,.02,.02))
    IMm=(A @(.285,.275,.260,.245,.230,.220,.215,.210,.205,.200)); MTm=(A @(.175,.175,.175,.172,.170,.168,.165,.163,.160,.160)); Om=(A @(.130,.128,.126,.124,.122,.120,.118,.116,.115,.115)); Corp=(A @(.016,.016,.016,.016,.016,.016,.016,.016,.016,.016)); Tax=(A @(.190,.190,.192,.195,.198,.200,.200,.200,.200,.200))
    DA=(A @(.081,.080,.078,.076,.074,.072,.070,.068,.066,.064)); Cap=(A @(.050,.048,.047,.046,.045,.045,.045,.045,.045,.045)); Other=(A @(.045,.040,.035,.025,.016,.015,.015,.015,.015,.000)); WC=[decimal]0.15; TargetOCF=[decimal]0.145
  },
  @{
    Id='O4'; Name='Platform Dislocation'; Prob=[decimal]0.09
    FW=(A @(-.28,-.24,-.20,-.16,-.13,-.10,-.08,-.06,-.05,-.04)); Dar=(A @(.11,.08,-.06,-.18,-.18,-.15,-.12,-.10,-.08,-.06)); Tre=(A @(.18,.14,.10,.06,-.08,-.20,-.18,-.14,-.10,-.08)); Ren=(A @(.35,.16,.13,.11,.09,.075,.06,.045,.035,.03))
    Card=(A @(-.08,-.07,-.06,-.05,-.04,-.02,.00,.01,.015,.02)); Surg=(A @(-.05,-.04,-.03,-.02,-.01,.00,.01,.015,.02,.02)); Vis=(A @(.03,.03,.028,.025,.022,.02,.02,.02,.02,.02)); Orth=(A @(.025,.025,.025,.022,.02,.02,.02,.02,.02,.02))
    IMm=(A @(.325,.325,.320,.315,.310,.305,.300,.295,.290,.285)); MTm=(A @(.140,.135,.130,.120,.110,.110,.112,.115,.118,.120)); Om=(A @(.130,.130,.128,.126,.124,.122,.120,.120,.120,.120)); Corp=(A @(.020,.020,.020,.020,.020,.018,.017,.016,.015,.015)); Tax=(A @(.190,.190,.190,.192,.195,.195,.195,.195,.195,.195))
    DA=(A @(.081,.080,.078,.076,.074,.072,.070,.068,.066,.064)); Cap=(A @(.048,.045,.043,.042,.042,.043,.044,.045,.046,.047)); Other=(A @(.035,.040,.040,.040,.035,.023,.022,.021,.020,.000)); WC=[decimal]0.15; TargetOCF=[decimal]0.155
  },
  @{
    Id='O5'; Name='Capital Failure'; Prob=[decimal]0.01
    FW=(A @(-.33,-.28,-.80,-1,-1,-1,-1,-1,-1,-1)); Dar=(A @(.09,.06,-.80,-1,-1,-1,-1,-1,-1,-1)); Tre=(A @(.16,.12,-.80,-1,-1,-1,-1,-1,-1,-1)); Ren=(A @(.262,.12,-.80,-1,-1,-1,-1,-1,-1,-1))
    Card=(A @(.055,.05,-.80,-1,-1,-1,-1,-1,-1,-1)); Surg=(A @(.025,.04,-.80,-1,-1,-1,-1,-1,-1,-1)); Vis=(A @(.045,.04,-.80,-1,-1,-1,-1,-1,-1,-1)); Orth=(A @(.025,.025,-.80,-1,-1,-1,-1,-1,-1,-1))
    IMm=(A @(.315,.300,-2,0,0,0,0,0,0,0)); MTm=(A @(.180,.175,-2,0,0,0,0,0,0,0)); Om=(A @(.135,.130,-2,0,0,0,0,0,0,0)); Corp=(A @(.014,.020,.25,0,0,0,0,0,0,0)); Tax=(A @(.180,.180,.000,0,0,0,0,0,0,0))
    DA=(A @(.081,.080,.020,0,0,0,0,0,0,0)); Cap=(A @(.057,.050,.000,0,0,0,0,0,0,0)); Other=(A @(.050,.020,.000,0,0,0,0,0,0,0)); WC=[decimal]0.15; TargetOCF=[decimal]0
  }
)

function F([decimal]$v) { return ('{0:N1}' -f $v) }
function P([decimal]$v) { return ('{0:P1}' -f $v) }

$weighted = [decimal]0
foreach ($s in $scenarios) {
  if($Only -ne '' -and $s.Id -ne $Only){continue}
  $fw=$baseFW; $dar=$baseDar; $tre=$baseTre; $ren=$baseRen; $card=$baseCard; $surg=$baseSurg; $vis=$baseVis; $orth=$baseOrth
  $prevRev=$baseRevenue; $ic=$openingIC; $df=[decimal]1; $pvFlows=[decimal]0; $pvTV=[decimal]0
  $rows=@(); $part=@()
  for ($i=0; $i -lt 10; $i++) {
    $fw=$fw*(1+$s.FW[$i]); $dar=$dar*(1+$s.Dar[$i]); $tre=$tre*(1+$s.Tre[$i]); $ren=$ren*(1+$s.Ren[$i]); $card=$card*(1+$s.Card[$i]); $surg=$surg*(1+$s.Surg[$i]); $vis=$vis*(1+$s.Vis[$i]); $orth=$orth*(1+$s.Orth[$i])
    if ($s.Id -eq 'O5' -and $i -ge 3) { $fw=0;$dar=0;$tre=0;$ren=0;$card=0;$surg=0;$vis=0;$orth=0 }
    $im=$fw+$dar+$tre+$ren; $mt=$card+$surg+$vis; $rev=$im+$mt+$orth
    $imPbt=$im*$s.IMm[$i]; $mtPbt=$mt*$s.MTm[$i]; $oPbt=$orth*$s.Om[$i]
    $unalloc=$rev*$s.Corp[$i]; $ebt=$imPbt+$mtPbt+$oPbt-$unalloc
    if ($s.Id -eq 'O5' -and $i -eq 2) { $ebt=[decimal]-70000 }
    $tax=$ebt*$s.Tax[$i]; $ni=$ebt-$tax
    $da=$rev*$s.DA[$i]; $cap=$rev*$s.Cap[$i]; $wc=($rev-$prevRev)*$s.WC
    if($s.Id -eq 'O5' -and $i -ge 3){$wc=0}
    $other=$rev*$s.Other[$i]
    if ($i -eq 9 -and $s.Id -ne 'O5') {
      $target=$rev*$s.TargetOCF
      $other=$ni+$da-$cap-$wc-$target
      if ($other -lt 0) { $other=0 }
    }
    $ocf=$ni+$da-$cap-$wc-$other
    $cashReinv=$cap-$da+$wc+$other
    $k=$g/$r; $growthRD=[decimal]0
    if ($s.Id -ne 'O5') {
      $need=($k*$ni)-$cashReinv
      if ($need -gt 0) { $growthRD=$need/(1-$k) }
    }
    $econNI=$ni+$growthRD; $econReinv=$cashReinv+$growthRD; $ic=$ic+$econReinv
    if($s.Id -eq 'O5' -and $i -ge 2){$ic=0}
    $df=$df*(1+$r); $pv=$ocf/$df; $pvFlows=$pvFlows+$pv
    $erosion=($baseFW-$fw); if ($erosion -lt 0) {$erosion=0}; $x=$baseDar-$dar; if($x -gt 0){$erosion=$erosion+$x}; $x=$baseTre-$tre;if($x -gt 0){$erosion=$erosion+$x}
    $renewal=$ren-$baseRen; if($renewal -lt 0){$renewal=0}
    $rows += ,@($ends[$i],$fw,$dar,$tre,$ren,$im,$card,$surg,$vis,$orth,$rev,$imPbt,$mtPbt,$oPbt,$unalloc,$ebt,$tax,$ni,$da,$cap,$wc,$other,$ocf,$cashReinv,$growthRD,$econNI,$econReinv,$ic,$pv)
    $part += ,@($erosion,$renewal)
    $prevRev=$rev
  }
  if ($s.Id -ne 'O5') {
    $last=$rows[9]; $lastOCF=$last[22]; $tv=$lastOCF*(1+$g)/($r-$g); $pvTV=$tv/$df
    $equity=$pvFlows+$pvTV+$excessAssets
  } else {
    $tv=0; $equity=$pvFlows
  }
  $unfloored=$equity/$shares; $perShare=$unfloored; if($perShare -lt 0){$perShare=0}
  $weighted=$weighted+($perShare*$s.Prob)
  "SCENARIO|$($s.Id)|$($s.Name)|prob=$($s.Prob)|pvflows=$(F $pvFlows)|pvtv=$(F $pvTV)|equity=$(F $equity)|unfloored=$(F $unfloored)|perShare=$(F $perShare)"
  'END|FW|DAR|TRE|RENEW|IM|CARD|SURG|VISION|ORTH|REV|IM_PBT|MT_PBT|ORTH_PBT|UNALLOC|EBT|TAX|NI|DA|CAPEX|WC|OTHER_REINV|OWNER_CF|CASH_REINV|GROWTH_RD_RECLASS|ECON_NI|ECON_REINV|ECON_IC|PV_OWNER_CF|EROSION|RENEWAL'
  for($i=0;$i -lt 10;$i++) {
    $q=$rows[$i]; $p=$part[$i]
    "ROW|$($q[0])|$(F $q[1])|$(F $q[2])|$(F $q[3])|$(F $q[4])|$(F $q[5])|$(F $q[6])|$(F $q[7])|$(F $q[8])|$(F $q[9])|$(F $q[10])|$(F $q[11])|$(F $q[12])|$(F $q[13])|$(F $q[14])|$(F $q[15])|$(F $q[16])|$(F $q[17])|$(F $q[18])|$(F $q[19])|$(F $q[20])|$(F $q[21])|$(F $q[22])|$(F $q[23])|$(F $q[24])|$(F $q[25])|$(F $q[26])|$(F $q[27])|$(F $q[28])|$(F $p[0])|$(F $p[1])"
  }
  $last=$rows[9]; $reinvRate=[decimal]0; $ronic=[decimal]0
  if($last[25] -ne 0){$reinvRate=$last[26]/$last[25];$ronic=$g/$reinvRate}
  $ownerMargin=[decimal]0;if($last[10] -ne 0){$ownerMargin=$last[22]/$last[10]}
  "TERMINAL|g=$(P $g)|ownerCF=$(F $last[22])|ownerMargin=$(P $ownerMargin)|cashReinv=$(F $last[23])|growthRD=$(F $last[24])|econNI=$(F $last[25])|econReinv=$(F $last[26])|reinvRate=$(P $reinvRate)|ronic=$(P $ronic)|IC=$(F $last[27])|TV=$(F $tv)"
  foreach($sr in @([decimal]0.0819,[decimal]0.0919,[decimal]0.1019)) {
    $sdf=[decimal]1;$spv=[decimal]0
    for($i=0;$i -lt 10;$i++){ $sdf=$sdf*(1+$sr);$spv=$spv+($rows[$i][22]/$sdf) }
    if($s.Id -ne 'O5'){$stv=$rows[9][22]*(1+$g)/($sr-$g);$spv=$spv+($stv/$sdf)+$excessAssets}
    $sps=$spv/$shares;if($sps -lt 0){$sps=0}
    "RATE|$(P $sr)|$(F $sps)"
  }
  if($s.Id -ne 'O5') {
    $afw=$baseFW;$adar=$baseDar;$atre=$baseTre;$aren=$baseRen;$acard=$baseCard;$asurg=$baseSurg;$avis=$baseVis;$aorth=$baseOrth
    $aprev=$baseRevenue;$adf=[decimal]1;$apv=[decimal]0;$alastOCF=[decimal]0
    for($i=0;$i -lt 10;$i++) {
      $j=$i;if($i -ge 5){$j=4}
      $afw=$afw*(1+$s.FW[$j]);$adar=$adar*(1+$s.Dar[$j]);$atre=$atre*(1+$s.Tre[$j]);$aren=$aren*(1+$s.Ren[$j]);$acard=$acard*(1+$s.Card[$j]);$asurg=$asurg*(1+$s.Surg[$j]);$avis=$avis*(1+$s.Vis[$j]);$aorth=$aorth*(1+$s.Orth[$j])
      $aim=$afw+$adar+$atre+$aren;$amt=$acard+$asurg+$avis;$arev=$aim+$amt+$aorth
      $aebt=($aim*$s.IMm[$j])+($amt*$s.MTm[$j])+($aorth*$s.Om[$j])-($arev*$s.Corp[$j]);$ani=$aebt*(1-$s.Tax[$j])
      $ada=$arev*$s.DA[$j];$acap=$arev*$s.Cap[$j];$awc=($arev-$aprev)*$s.WC;$aother=$arev*$s.Other[$j]
      $alastOCF=$ani+$ada-$acap-$awc-$aother;$adf=$adf*(1+$r);$apv=$apv+($alastOCF/$adf);$aprev=$arev
    }
    $atv=$alastOCF*(1+$g)/($r-$g);$apv=$apv+($atv/$adf)+$excessAssets;$aps=$apv/$shares
    "PREFADE|p5_ratios_held_perShare=$(F $aps)|p10_ownerCF=$(F $alastOCF)"
  }
}
"WEIGHTED|$(F $weighted)"
"PROBSUM|$([decimal]0.25+[decimal]0.45+[decimal]0.20+[decimal]0.09+[decimal]0.01)"
