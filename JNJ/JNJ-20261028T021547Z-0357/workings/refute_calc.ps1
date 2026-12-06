param([switch]$VerboseRows)
$ErrorActionPreference = 'Stop'

# Independent decimal rebuild for the Refute stage. Monetary units are USD millions.
$control = [decimal]2 + [decimal]3
$r = [decimal]0.0499 + [decimal]0.0420
$g = [decimal]0.025
$shares = [decimal]2448.6
$reportedExcess = [decimal]6777
$verifiedExcess = [decimal]4628 + [decimal]824
$unquotedInvestment = [decimal]1325
$talcReservePV = [decimal]9000
$talcTaxRate = [decimal]0.22
$talcAfterTaxPV = $talcReservePV*(1-$talcTaxRate)
$opioidRemaining = [decimal]900

$ttmRevenue = [decimal]94193 + [decimal]74771 - [decimal]69629
$ttmNI = [decimal]26804 + [decimal]10979 - [decimal]21688
$ttmDA = [decimal]7503 + [decimal]6080 - [decimal]5492
$ttmCapex = [decimal]4832 + [decimal]3732 - [decimal]2995
$ttmWC = [decimal]854 + [decimal]1462 - [decimal]2465
$ttmOther = ([decimal]385 + [decimal]995 - [decimal]385) + ([decimal]162 + [decimal]199 - [decimal]99)
$ttmOwner = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $ttmOther

$base = @{
  FW=[decimal]12812; Dar=[decimal]16313; Tre=[decimal]7639; Ren=[decimal]27566
  Card=[decimal]9387; Surg=[decimal]10336; Vis=[decimal]5697; Orth=[decimal]9585
}
$baseRevenue = $base.FW+$base.Dar+$base.Tre+$base.Ren+$base.Card+$base.Surg+$base.Vis+$base.Orth

function DecArray([object[]]$items) {
  $out = @()
  foreach($item in $items){ $out += [decimal]$item }
  return ,$out
}

$paths = @{}
$paths.O1 = @{
  Prob=[decimal]0.25
  FW=(DecArray @(-.28,-.24,-.20,-.16,-.13,-.10,-.08,-.06,-.05,-.04)); Dar=(DecArray @(.11,.08,-.06,-.18,-.18,-.15,-.12,-.10,-.08,-.06)); Tre=(DecArray @(.18,.14,.10,.06,-.08,-.20,-.18,-.14,-.10,-.08)); Ren=(DecArray @(.35,.16,.13,.11,.09,.075,.06,.045,.035,.03))
  Card=(DecArray @(.08,.08,.07,.065,.055,.045,.04,.035,.03,.028)); Surg=(DecArray @(.04,.06,.07,.07,.06,.05,.045,.04,.035,.03)); Vis=(DecArray @(.055,.05,.045,.04,.035,.03,.03,.028,.026,.025)); Orth=(DecArray @(.03,.03,.028,.026,.024,.022,.02,.02,.02,.02))
  IMm=(DecArray @(.325,.325,.320,.315,.310,.305,.300,.295,.290,.285)); MTm=(DecArray @(.190,.195,.200,.205,.205,.200,.195,.190,.185,.180)); Om=(DecArray @(.140,.140,.138,.136,.134,.132,.130,.130,.130,.130)); Corp=(DecArray @(.012,.012,.012,.012,.012,.012,.012,.012,.012,.012)); Tax=(DecArray @(.175,.175,.178,.178,.180,.180,.180,.180,.180,.180))
  DA=(DecArray @(.081,.080,.078,.075,.072,.070,.068,.066,.064,.062)); Cap=(DecArray @(.060,.062,.062,.060,.058,.056,.054,.052,.050,.050)); Other=(DecArray @(.0135,.015,.015,.0145,.010,.010,.010,.010,.010,.000)); WC=[decimal]0.15; Target=[decimal]0.190
}
$paths.O2 = @{
  Prob=[decimal]0.45
  FW=(DecArray @(-.33,-.28,-.23,-.18,-.15,-.12,-.10,-.08,-.06,-.05)); Dar=(DecArray @(.09,.06,-.10,-.23,-.22,-.18,-.15,-.12,-.10,-.08)); Tre=(DecArray @(.16,.12,.08,.04,-.16,-.27,-.22,-.17,-.12,-.10)); Ren=(DecArray @(.20,.08,.06,.04,.03,.12,.10,.08,.06,.05))
  Card=(DecArray @(.055,.05,.045,.04,.038,.035,.032,.03,.028,.025)); Surg=(DecArray @(.025,.04,.05,.05,.045,.04,.035,.03,.028,.025)); Vis=(DecArray @(.045,.04,.04,.035,.032,.03,.028,.025,.025,.025)); Orth=(DecArray @(.025,.025,.025,.022,.02,.02,.02,.02,.02,.02))
  IMm=(DecArray @(.315,.310,.305,.295,.285,.280,.275,.270,.265,.260)); MTm=(DecArray @(.180,.185,.190,.190,.185,.180,.175,.170,.165,.160)); Om=(DecArray @(.135,.135,.133,.130,.128,.125,.123,.120,.120,.120)); Corp=(DecArray @(.014,.014,.014,.014,.013,.013,.013,.012,.012,.012)); Tax=(DecArray @(.180,.180,.182,.185,.187,.188,.190,.190,.190,.190))
  DA=(DecArray @(.081,.080,.078,.076,.074,.072,.070,.068,.066,.064)); Cap=(DecArray @(.057,.058,.058,.057,.055,.053,.052,.051,.050,.050)); Other=(DecArray @(.040,.035,.032,.030,.025,.027,.026,.025,.024,.000)); WC=[decimal]0.15; Target=[decimal]0.175
}
$paths.O3 = @{
  Prob=[decimal]0.20
  FW=(DecArray @(-.40,-.34,-.28,-.22,-.18,-.15,-.12,-.10,-.08,-.06)); Dar=(DecArray @(.07,.03,-.16,-.30,-.27,-.23,-.20,-.17,-.14,-.12)); Tre=(DecArray @(.13,.08,.04,.00,-.24,-.34,-.29,-.24,-.19,-.15)); Ren=(DecArray @(.16,.07,.05,.04,.03,.025,.025,.025,.025,.025))
  Card=(DecArray @(.055,.05,.045,.04,.038,.035,.032,.03,.028,.025)); Surg=(DecArray @(.025,.04,.05,.05,.045,.04,.035,.03,.028,.025)); Vis=(DecArray @(.045,.04,.04,.035,.032,.03,.028,.025,.025,.025)); Orth=(DecArray @(.025,.025,.025,.022,.02,.02,.02,.02,.02,.02))
  IMm=(DecArray @(.285,.275,.260,.245,.230,.220,.215,.210,.205,.200)); MTm=(DecArray @(.175,.175,.175,.172,.170,.168,.165,.163,.160,.160)); Om=(DecArray @(.130,.128,.126,.124,.122,.120,.118,.116,.115,.115)); Corp=(DecArray @(.016,.016,.016,.016,.016,.016,.016,.016,.016,.016)); Tax=(DecArray @(.190,.190,.192,.195,.198,.200,.200,.200,.200,.200))
  DA=(DecArray @(.081,.080,.078,.076,.074,.072,.070,.068,.066,.064)); Cap=(DecArray @(.050,.048,.047,.046,.045,.045,.045,.045,.045,.045)); Other=(DecArray @(.045,.040,.035,.025,.016,.015,.015,.015,.015,.000)); WC=[decimal]0.15; Target=[decimal]0.145
}
$paths.O4 = @{
  Prob=[decimal]0.09
  FW=$paths.O1.FW; Dar=$paths.O1.Dar; Tre=$paths.O1.Tre; Ren=$paths.O1.Ren
  Card=(DecArray @(-.08,-.07,-.06,-.05,-.04,-.02,.00,.01,.015,.02)); Surg=(DecArray @(-.05,-.04,-.03,-.02,-.01,.00,.01,.015,.02,.02)); Vis=(DecArray @(.03,.03,.028,.025,.022,.02,.02,.02,.02,.02)); Orth=$paths.O2.Orth
  IMm=$paths.O1.IMm; MTm=(DecArray @(.140,.135,.130,.120,.110,.110,.112,.115,.118,.120)); Om=(DecArray @(.130,.130,.128,.126,.124,.122,.120,.120,.120,.120)); Corp=(DecArray @(.020,.020,.020,.020,.020,.018,.017,.016,.015,.015)); Tax=(DecArray @(.190,.190,.190,.192,.195,.195,.195,.195,.195,.195))
  DA=$paths.O2.DA; Cap=(DecArray @(.048,.045,.043,.042,.042,.043,.044,.045,.046,.047)); Other=(DecArray @(.035,.040,.040,.040,.035,.023,.022,.021,.020,.000)); WC=[decimal]0.15; Target=[decimal]0.155
}

# Corrected O4 keeps the O4 MedTech failure mechanism but uses the modal O2 pharmaceutical
# path and O2 IM margins; the partition gives no evidence that MedTech failure causes O1 pharma.
$paths.O4C = @{}
foreach($k in $paths.O4.Keys){ $paths.O4C[$k]=$paths.O4[$k] }
$paths.O4C.FW=$paths.O2.FW; $paths.O4C.Dar=$paths.O2.Dar; $paths.O4C.Tre=$paths.O2.Tre; $paths.O4C.Ren=$paths.O2.Ren; $paths.O4C.IMm=$paths.O2.IMm

function Build-Path([hashtable]$s, [bool]$forceTarget, [decimal]$terminalGrowth) {
  $fw=$base.FW; $dar=$base.Dar; $tre=$base.Tre; $ren=$base.Ren; $card=$base.Card; $surg=$base.Surg; $vis=$base.Vis; $orth=$base.Orth
  $prev=$baseRevenue; $df=[decimal]1; $pv=[decimal]0; $rows=@(); $p5=@()
  for($i=0;$i -lt 10;$i++){
    $fw=$fw*(1+$s.FW[$i]); $dar=$dar*(1+$s.Dar[$i]); $tre=$tre*(1+$s.Tre[$i]); $ren=$ren*(1+$s.Ren[$i])
    $card=$card*(1+$s.Card[$i]); $surg=$surg*(1+$s.Surg[$i]); $vis=$vis*(1+$s.Vis[$i]); $orth=$orth*(1+$s.Orth[$i])
    $im=$fw+$dar+$tre+$ren; $mt=$card+$surg+$vis; $rev=$im+$mt+$orth
    $ebt=($im*$s.IMm[$i])+($mt*$s.MTm[$i])+($orth*$s.Om[$i])-($rev*$s.Corp[$i])
    $ni=$ebt*(1-$s.Tax[$i]); $da=$rev*$s.DA[$i]; $cap=$rev*$s.Cap[$i]; $wc=($rev-$prev)*$s['WC']; $other=$rev*$s.Other[$i]
    if($i -eq 9 -and -not $forceTarget){$other=$rev*$s.Other[8]}
    if($i -eq 9 -and $forceTarget){ $other=$ni+$da-$cap-$wc-($rev*$s['Target']); if($other -lt 0){$other=0} }
    $ocf=$ni+$da-$cap-$wc-$other
    $df=$df*(1+$r); $pv=$pv+($ocf/$df)
    $erosion=$base.FW-$fw; if($erosion -lt 0){$erosion=0}; $x=$base.Dar-$dar; if($x -gt 0){$erosion+=$x}; $x=$base.Tre-$tre; if($x -gt 0){$erosion+=$x}
    $renewal=$ren-$base.Ren
    $rows += ,[pscustomobject]@{P=$i+1;Rev=$rev;NI=$ni;DA=$da;Capex=$cap;WC=$wc;Other=$other;OCF=$ocf;DF=$df;PV=$ocf/$df;E=$erosion;N=$renewal;CashReinv=$cap-$da+$wc+$other}
    $prev=$rev
  }
  $last=$rows[9]
  if($terminalGrowth -eq 0){$tv=$last.OCF/$r}else{$tv=$last.OCF*(1+$terminalGrowth)/($r-$terminalGrowth)}
  [pscustomobject]@{Rows=$rows;PVFlows=$pv;TV=$tv;PVTV=$tv/$df;DF10=$df}
}

function Build-O5 {
  $s=$paths.O2; $fw=$base.FW;$dar=$base.Dar;$tre=$base.Tre;$ren=$base.Ren;$card=$base.Card;$surg=$base.Surg;$vis=$base.Vis;$orth=$base.Orth
  $prev=$baseRevenue;$df=[decimal]1;$pv=[decimal]0;$rows=@()
  $growths=@(
    @{FW=-.33;Dar=.09;Tre=.16;Ren=.262;Card=.055;Surg=.025;Vis=.045;Orth=.025},
    @{FW=-.28;Dar=.06;Tre=.12;Ren=.12;Card=.05;Surg=.04;Vis=.04;Orth=.025},
    @{FW=-.80;Dar=-.80;Tre=-.80;Ren=-.80;Card=-.80;Surg=-.80;Vis=-.80;Orth=-.80}
  )
  for($i=0;$i -lt 3;$i++){
    $z=$growths[$i];$fw*=1+$z.FW;$dar*=1+$z.Dar;$tre*=1+$z.Tre;$ren*=1+$z.Ren;$card*=1+$z.Card;$surg*=1+$z.Surg;$vis*=1+$z.Vis;$orth*=1+$z.Orth
    $im=$fw+$dar+$tre+$ren;$mt=$card+$surg+$vis;$rev=$im+$mt+$orth
    if($i -eq 0){$ebt=($im*.315)+($mt*.180)+($orth*.135)-($rev*.014);$tax=.18;$da=.081;$cap=.057;$other=.05}
    elseif($i -eq 1){$ebt=($im*.300)+($mt*.175)+($orth*.130)-($rev*.020);$tax=.18;$da=.080;$cap=.050;$other=.02}
    else{$ebt=[decimal]-70000;$tax=0;$da=.020;$cap=0;$other=0}
    $ni=$ebt*(1-$tax);$dav=$rev*$da;$capv=$rev*$cap;$wc=($rev-$prev)*.15;$otherv=$rev*$other;$ocf=$ni+$dav-$capv-$wc-$otherv
    $df*=1+$r;$pv+=$ocf/$df;$rows+=,[pscustomobject]@{P=$i+1;Rev=$rev;OCF=$ocf;PV=$ocf/$df};$prev=$rev
  }
  [pscustomobject]@{Rows=$rows;PVFlows=$pv;Unfloored=$pv/$shares;PerShare=[decimal]0}
}

$built=@{}
foreach($id in 'O1','O2','O3','O4','O4C'){$built[$id]=Build-Path $paths[$id] $true $g}
$o5=Build-O5

$modeled=@{}
foreach($id in 'O1','O2','O3','O4'){$modeled[$id]=($built[$id].PVFlows+$built[$id].PVTV+$reportedExcess)/$shares}
$modeled.O5=[decimal]0

$corrected=@{}
foreach($id in 'O1','O2','O3'){$corrected[$id]=($built[$id].PVFlows+$built[$id].PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares}
$corrected.O4=($built.O4C.PVFlows+$built.O4C.PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares
$corrected.O5=[decimal]0

$weightedModeled=($modeled.O1*.25)+($modeled.O2*.45)+($modeled.O3*.20)+($modeled.O4*.09)
$weightedCorrected=($corrected.O1*.25)+($corrected.O2*.45)+($corrected.O3*.20)+($corrected.O4*.09)
$o4MechanismEffect=(($built.O4C.PVFlows+$built.O4C.PVTV)-($built.O4.PVFlows+$built.O4.PVTV))/$shares
$excessEffect=-$unquotedInvestment/$shares
$talcEffect=-$talcAfterTaxPV/$shares

# Joint, explicitly unapplied sensitivity: remove the P10 target-margin override, use g=0,
# deduct the separately disclosed $0.9bn opioid balance at face, and add no balance-sheet stub cash.
$joint=@{}
$noTarget=@{}
$zeroGrowth=@{}
foreach($id in 'O1','O2','O3'){
  $nt=Build-Path $paths[$id] $false $g
  $zg=Build-Path $paths[$id] $true ([decimal]0)
  $noTarget[$id]=($nt.PVFlows+$nt.PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares
  $zeroGrowth[$id]=($zg.PVFlows+$zg.PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares
  $tmp=Build-Path $paths[$id] $false ([decimal]0)
  $joint[$id]=($tmp.PVFlows+$tmp.PVTV+$verifiedExcess-$talcAfterTaxPV-$opioidRemaining)/$shares
}
$nt=Build-Path $paths.O4C $false $g
$zg=Build-Path $paths.O4C $true ([decimal]0)
$noTarget.O4=($nt.PVFlows+$nt.PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares
$zeroGrowth.O4=($zg.PVFlows+$zg.PVTV+$verifiedExcess-$talcAfterTaxPV)/$shares
$tmp=Build-Path $paths.O4C $false ([decimal]0)
$joint.O4=($tmp.PVFlows+$tmp.PVTV+$verifiedExcess-$talcAfterTaxPV-$opioidRemaining)/$shares
$joint.O5=[decimal]0;$noTarget.O5=[decimal]0;$zeroGrowth.O5=[decimal]0
$jointWeighted=($joint.O1*.25)+($joint.O2*.45)+($joint.O3*.20)+($joint.O4*.09)
$noTargetWeighted=($noTarget.O1*.25)+($noTarget.O2*.45)+($noTarget.O3*.20)+($noTarget.O4*.09)
$zeroGrowthWeighted=($zeroGrowth.O1*.25)+($zeroGrowth.O2*.45)+($zeroGrowth.O3*.20)+($zeroGrowth.O4*.09)

"CONTROL|2+3=$control"
"DATE|$((Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))"
"TTM|Revenue=$ttmRevenue|NI=$ttmNI|DA=$ttmDA|Capex=$ttmCapex|WC=$ttmWC|Other=$ttmOther|Owner=$ttmOwner"
"RATE|Treasury=.0499|ERP=.0420|r=$r"
"BASE|CohortSum=$baseRevenue|TTMRevenue=$ttmRevenue|Diff=$($baseRevenue-$ttmRevenue)"
"ASSETS|Reported=$reportedExcess|Verified=$verifiedExcess|ExcludedUnquoted=$unquotedInvestment|TalcGrossPV=$talcReservePV|TalcTaxRate=$talcTaxRate|TalcAfterTaxPV=$talcAfterTaxPV"
foreach($id in 'O1','O2','O3','O4'){
  $b=$built[$id];$last=$b.Rows[9]
  "MODEL|$id|PVFlows=$($b.PVFlows)|PVTV=$($b.PVTV)|TV=$($b.TV)|PS=$($modeled[$id])|P1Rev=$($b.Rows[0].Rev)|P1OCF=$($b.Rows[0].OCF)|P10Rev=$($last.Rev)|P10OCF=$($last.OCF)"
}
"MODEL|O5|PVFlows=$($o5.PVFlows)|Unfloored=$($o5.Unfloored)|PS=0"
"CORRECTED|O1=$($corrected.O1)|O2=$($corrected.O2)|O3=$($corrected.O3)|O4=$($corrected.O4)|O5=0|Weighted=$weightedCorrected"
"WEIGHTED|Modeled=$weightedModeled|Corrected=$weightedCorrected|ProbSum=$([decimal]0.25+[decimal]0.45+[decimal]0.20+[decimal]0.09+[decimal]0.01)"
"EFFECT|TalcEach=$talcEffect|TalcWeighted=$($talcEffect*.99)|UnquotedEach=$excessEffect|UnquotedWeighted=$($excessEffect*.99)|O4Mechanism=$o4MechanismEffect|O4Weighted=$($o4MechanismEffect*.09)"
"O4C|PVFlows=$($built.O4C.PVFlows)|PVTV=$($built.O4C.PVTV)|P1Rev=$($built.O4C.Rows[0].Rev)|P10Rev=$($built.O4C.Rows[9].Rev)|P10OCF=$($built.O4C.Rows[9].OCF)"
"NO_TARGET|O1=$($noTarget.O1)|O2=$($noTarget.O2)|O3=$($noTarget.O3)|O4=$($noTarget.O4)|Weighted=$noTargetWeighted|DeltaWeighted=$($noTargetWeighted-$weightedCorrected)"
"ZERO_GROWTH|O1=$($zeroGrowth.O1)|O2=$($zeroGrowth.O2)|O3=$($zeroGrowth.O3)|O4=$($zeroGrowth.O4)|Weighted=$zeroGrowthWeighted|DeltaWeighted=$($zeroGrowthWeighted-$weightedCorrected)"
"JOINT_UNAPPLIED|O1=$($joint.O1)|O2=$($joint.O2)|O3=$($joint.O3)|O4=$($joint.O4)|O5=0|Weighted=$jointWeighted|DeltaWeighted=$($jointWeighted-$weightedCorrected)"

foreach($id in 'O1','O2','O3','O4C'){
  $rows=$built[$id].Rows
  $tests=@()
  foreach($p in 2,3,4,7,9){$tests += [pscustomobject]@{P=$p+1;E=$rows[$p].E;N=$rows[$p].N;NgeE=([int]($rows[$p].N -ge $rows[$p].E));EgtN=([int]($rows[$p].E -gt $rows[$p].N))}}
  "PARTITION|$id|" + (($tests | ForEach-Object {"P$($_.P):E=$($_.E),N=$($_.N),NgeE=$($_.NgeE),EgtN=$($_.EgtN)"}) -join ';')
}

if($VerboseRows){
  foreach($id in 'O1','O2','O3','O4C'){
    foreach($row in $built[$id].Rows){"ROW|$id|$($row.P)|Rev=$($row.Rev)|NI=$($row.NI)|DA=$($row.DA)|Capex=$($row.Capex)|WC=$($row.WC)|Other=$($row.Other)|OCF=$($row.OCF)|DF=$($row.DF)|PV=$($row.PV)|CashReinv=$($row.CashReinv)"}
  }
}
