# Final independent review of the corrected MRNA outcomes.
# Valuation date 2026-11-11. USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function DArray([string]$s){[decimal[]]($s.Split(',')|ForEach-Object{[decimal]$_.Trim()})}
function AbsDec([decimal]$x){if($x-lt 0){-$x}else{$x}}
function F2R([decimal]$x){'{0:N2}' -f [double]$x}

if(([decimal]1.25*[decimal]2.00)-ne [decimal]2.50){throw 'Decimal control failed'}
$reviewR=[decimal]0.0498+[decimal]0.0441
$reviewShares=[decimal]428.620975
$reviewExcess=[decimal]5475+([decimal]224*[decimal]42/[decimal]92)
$reviewOpeningNwc=[decimal]145
$reviewOpeningFixed=[decimal]4765
$reviewOpeningIc=$reviewOpeningNwc+$reviewOpeningFixed
$reviewDebt=[decimal]3549
$reviewL=$reviewDebt/$reviewOpeningIc
$reviewLoanRate=[decimal]0.0923
$reviewO1TerminalMargin=[decimal]'0.0265680059039414224030344792'

function MakeCase([string]$id,[decimal]$p,[decimal[]]$rev,[decimal[]]$margin,[decimal[]]$tax,[decimal[]]$da,[decimal[]]$capex,[decimal[]]$wc,[decimal[]]$other,[decimal]$g,[int]$n=10,[bool]$default=$false){
 [pscustomobject]@{ID=$id;P=$p;Rev=$rev;Margin=$margin;Tax=$tax;DA=$da;Capex=$capex;WC=$wc;Other=$other;G=$g;N=$n;Default=$default}
}

$q4Mid=[decimal]1944*[decimal]1.20-[decimal]1847
$q4Stub=$q4Mid*[decimal]50/[decimal]92
$y27=[decimal]315/[decimal]365
$rcases=@(
 (MakeCase O1 .30 (@($q4Stub+[decimal]3100*$y27)+(DArray '4100,5400,6800,8000,8900,9500,9900,10100,10300')) (DArray '-.42,-.10,.05,.12,.18,.17,.14,.10,.05,.03') (DArray '0,0,0,.10,.20,.22,.22,.25,.25,.25') (DArray '0,.055,.042,.035,.03,.028,.027,.027,.028,.03') (DArray '.065,.055,.045,.035,.03,.03,.03,.03,.03,.03') (DArray '.02,.02,.02,.02,.02,.02,.02,.02,.02,.02') (DArray '.01,.01,.01,.01,.01,.01,.01,.01,.01,.01') .02),
 (MakeCase O2 .28 (@($q4Stub+[decimal]3000*$y27)+(DArray '3550,4100,4400,4500,4580,4620,4650,4680,4727')) (DArray '-.43,-.16,0,.06,.10,.09,.075,.06,.045,.03') (DArray '0,0,0,.10,.20,.22,.23,.24,.25,.25') (DArray '0,.06,.05,.045,.04,.038,.037,.036,.035,.035') (DArray '.065,.055,.045,.035,.03,.031,.032,.033,.034,.035') (DArray '.01,.01,.01,.01,.01,.01,.01,.01,.01,.01') (DArray '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005') .01),
 (MakeCase O3 .24 (@($q4Stub+[decimal]2400*$y27)+(DArray '2200,2050,2050,2200,2180,2160,2140,2120,2100')) (DArray '-.55,-.38,-.18,-.04,.02,.02,.015,.012,.01,.01') (DArray '0,0,0,0,0,0,.05,.10,.15,.20') (DArray '0,.08,.07,.06,.05,.045,.04,.035,.032,.03') (DArray '.06,.05,.04,.035,.03,.03,.03,.03,.03,.03') (DArray '0,0,0,0,0,0,0,0,0,0') (DArray '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005') 0),
 (MakeCase O4 .14 (@($q4Stub+[decimal]2300*$y27)+(DArray '1900,1500,1600,1800,1900,1950,2000,2020,2040')) (DArray '-.60,-.52,-.32,-.17,-.05,-.04,-.03,-.02,-.005,.005') (DArray '0,0,0,0,0,0,0,0,0,0') (DArray '0,.09,.08,.07,.06,.05,.04,.032,.027,.025') (DArray '.05,.04,.03,.025,.02,.021,.022,.023,.024,.025') (DArray '0,0,0,0,0,0,0,0,0,0') (DArray '.005,.005,.005,.005,.005,.006,.007,.008,.009,.01') .005),
 (MakeCase O5 .04 (@($q4Stub+[decimal]2200*$y27)+(DArray '1800,1400,1200')) (DArray '-.65,-.65,-.55,-.60') (DArray '0,0,0,0') (DArray '0,.10,.10,.10') (DArray '.04,.03,.025,.02') (DArray '0,0,0,-.05') (DArray '0,0,0,0') 0 4 $true)
)
foreach($c in $rcases){$c.DA[0]=[decimal]272/$c.Rev[0]}

function ReviewValue([pscustomobject]$c,[ValidateSet('Original','R1','R2','Final')]$stage='Final'){
 $nwc=$reviewOpeningNwc;$fixed=$reviewOpeningFixed;$debt=$reviewDebt;$loan=[decimal]600;$convert=[decimal]3000;$df=[decimal]1;$pv=[decimal]0;$rows=@();$p5ratio=[decimal]0
 for($t=1;$t-le$c.N;$t++){
  $i=$t-1;$rev=$c.Rev[$i]
  $margin=if($stage-eq'Final'-and$c.ID-eq'O1'-and$t-eq10){$reviewO1TerminalMargin}else{$c.Margin[$i]}
  $ni=$rev*$margin;$tr=$c.Tax[$i]
  if($t-le5){$interest=$loan*$reviewLoanRate}elseif($t-eq6){$interest=$loan*$reviewLoanRate+$convert*$reviewLoanRate*[decimal]8/[decimal]12}else{$interest=($loan+$convert)*$reviewLoanRate}
  $pretax=if($ni-gt0-and$tr-gt0){$ni/(1-$tr)}else{$ni};$op=$pretax+$interest
  $da=$rev*$c.DA[$i];$capex=$rev*$c.Capex[$i];$other=$rev*$c.Other[$i]
  if($stage-ne'Original'-and($c.ID-eq'O1'-or$c.ID-eq'O2')-and$t-ge6){$target=$rev*$p5ratio;$wc=$target-$nwc}else{$wc=$rev*$c.WC[$i]}
  $netinv=$capex-$da+$wc+$other;$nb=if($c.Default){0}else{$reviewL*$netinv};$owner=$ni-$netinv+$nb
  $nwc+=$wc;$fixed+=$capex-$da+$other;$ic=$nwc+$fixed;$debt+=$nb
  if($nb-ge0){$loan+=$nb}else{$repay=-$nb;$lr=if($repay-lt$loan){$repay}else{$loan};$loan-=$lr;$repay-=$lr;if($repay-gt0){$convert=[decimal][math]::Max(0,[double]($convert-$repay))}}
  if($t-eq6){$loan+=$convert;$convert=0}
  $df*=1+$reviewR;$pvcash=$owner/$df;$pv+=$pvcash
  $rows+=[pscustomobject]@{T=$t;Revenue=$rev;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netinv;NetBorrowing=$nb;OwnerCash=$owner;NWC=$nwc;IC=$ic;Debt=$debt;DF=$df;PV=$pvcash;OpIncome=$op;TaxRate=$tr}
  if($t-eq5){$p5ratio=$nwc/$rev}
 }
 if($c.Default){
  $remaining=$reviewExcess;foreach($z in $rows){$remaining+=$z.OwnerCash};if($remaining-lt0){$remaining=0}
  $assetRecovery=$remaining+[decimal]0.30*$rows[-1].IC;$recovery=$assetRecovery-($loan+$convert);if($recovery-lt0){$recovery=0}
  $equity=$recovery/$rows[-1].DF
  return [pscustomobject]@{ID=$c.ID;Rows=$rows;Terminal=$null;Equity=$equity;PerShare=$equity/$reviewShares;Recovery=$recovery;ExplicitPV=0}
 }
 $last=$rows[-1];$rev11=$last.Revenue*(1+$c.G)
 $tm=if($stage-eq'Final'-and$c.ID-eq'O1'){$reviewO1TerminalMargin}else{$c.Margin[-1]};$ni11=$rev11*$tm
 if($stage-eq'R2'-or$stage-eq'Final'){$netinv11=$c.G*$last.IC}else{$netinv11=$rev11*$c.Capex[-1]-$rev11*$c.DA[-1]+$rev11*$c.WC[-1]+$rev11*$c.Other[-1]}
 $nb11=$reviewL*$netinv11;$owner11=$ni11-$netinv11+$nb11;$tv=$owner11/($reviewR-$c.G);$pvtv=$tv/$last.DF
 $equity=$reviewExcess+$pv+$pvtv;if($equity-lt0){$equity=0}
 $interest11=($loan+$convert)*$reviewLoanRate;$pretax11=if($ni11-gt0-and$c.Tax[-1]-gt0){$ni11/(1-$c.Tax[-1])}else{$ni11};$nopat11=($pretax11+$interest11)*(1-$c.Tax[-1]);$roc=$nopat11/$last.IC
 [pscustomobject]@{ID=$c.ID;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$rev11;NI=$ni11;NetInvestment=$netinv11;NetBorrowing=$nb11;OwnerCash=$owner11;PV=$pvtv;ROC=$roc};Equity=$equity;PerShare=$equity/$reviewShares;Recovery=0;ExplicitPV=$pv}
}

$expected=[ordered]@{O1=[decimal]21.691979;O2=[decimal]13.467805;O3=[decimal]8.466259;O4=[decimal]6.833985;O5=[decimal]0}
$prob=[decimal]0;$weighted=[decimal]0;$roundedWeighted=[decimal]0
Write-Output 'AUDIT|ID|Original|R1|R2|Final|EarlierRounded|Difference'
foreach($c in $rcases){
 $orig=ReviewValue $c Original;$r1=ReviewValue $c R1;$r2=ReviewValue $c R2;$fin=ReviewValue $c Final
 $prob+=$c.P;$weighted+=$c.P*$fin.PerShare;$roundedWeighted+=$c.P*([decimal](F2R $fin.PerShare))
 Write-Output ("AUDIT|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $c.ID,(F2R $orig.PerShare),(F2R $r1.PerShare),(F2R $r2.PerShare),(F2R $fin.PerShare),(F2R $expected[$c.ID]),(F2R ($fin.PerShare-$expected[$c.ID])))
 if((AbsDec($fin.PerShare-$expected[$c.ID]))-gt[decimal]0.0001){throw "Review mismatch $($c.ID)"}
 foreach($z in $fin.Rows){
  if((AbsDec(($z.NI-$z.NetInvestment+$z.NetBorrowing)-$z.OwnerCash))-gt[decimal]0.0000001){throw "Owner cash check $($c.ID) P$($z.T)"}
  if((AbsDec(($z.NWC+($z.IC-$z.NWC))-$z.IC))-gt[decimal]0.0000001){throw "Balance check $($c.ID) P$($z.T)"}
 }
}
if((AbsDec($prob-1))-gt[decimal]0.000000001){throw 'Probability total failed'}
if((F2R $weighted)-ne'13.27'){throw 'Weighted value failed'}
if((F2R $roundedWeighted)-ne'13.27'){throw 'Rounded table weighted value failed'}
Write-Output ("CONTROL|Probability={0}|ExactWeighted={1}|TableWeighted={2}|Rounded={3}" -f $prob,$weighted,$roundedWeighted,(F2R $weighted))

# Reprint only schedule portions changed by Refute: O1/O2 P6-P10, all corrected terminals,
# and the O5 creditor waterfall.
Write-Output 'CHANGED|ID|Period|Revenue|NI|WC|NetInvestment|NetBorrowing|OwnerCash|IC|Debt|PV'
foreach($id in @('O1','O2')){
 $c=$rcases|Where-Object ID -eq $id;$v=ReviewValue $c Final
 foreach($z in $v.Rows|Where-Object T -ge 6){Write-Output ("CHANGED|{0}|P{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f $id,$z.T,(F2R $z.Revenue),(F2R $z.NI),(F2R $z.WC),(F2R $z.NetInvestment),(F2R $z.NetBorrowing),(F2R $z.OwnerCash),(F2R $z.IC),(F2R $z.Debt),(F2R $z.PV))}
}
Write-Output 'TERMINAL|ID|Revenue|NI|NetInvestment|NetBorrowing|OwnerCash|PV|ROC'
foreach($c in $rcases|Where-Object{-not$_.Default}){$v=ReviewValue $c Final;Write-Output ("TERMINAL|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $c.ID,(F2R $v.Terminal.Revenue),(F2R $v.Terminal.NI),(F2R $v.Terminal.NetInvestment),(F2R $v.Terminal.NetBorrowing),(F2R $v.Terminal.OwnerCash),(F2R $v.Terminal.PV),(F2R ($v.Terminal.ROC*100)))}
$o5=ReviewValue ($rcases|Where-Object ID -eq O5) Final
Write-Output ("O5|Recovery={0}|Equity={1}|PerShare={2}" -f (F2R $o5.Recovery),(F2R $o5.Equity),(F2R $o5.PerShare))

# JSON schema/uniqueness/table check using the exact final rounded values.
$descriptions=[ordered]@{
 O1='Intismeran becomes a material therapeutic earnings engine, broader therapeutics add scale, and vaccines fund the transition.'
 O2='A diversified seasonal vaccine franchise becomes the earnings engine while therapeutics remain economically secondary.'
 O3='Government COVID contracts and cost reductions sustain a narrow self-funded core without material new franchises.'
 O4='Commercial and pipeline shortfalls require partnering, asset sales, or recapitalization that transfers material economics from common owners.'
 O5='Persistent losses and failed recapitalization lead to default, restructuring, or liquidation with no common recovery.'
}
$jsonItems=@();foreach($c in $rcases){$v=ReviewValue $c Final;$jsonItems+=[ordered]@{id=$c.ID;name=(@{O1='Therapeutic engine';O2='Vaccine network';O3='Contracted core';O4='Partnered retrenchment';O5='Creditor resolution'})[$c.ID];description=$descriptions[$c.ID];probability=[decimal]$c.P;fair_value=[decimal](F2R $v.PerShare)}}
$json=$jsonItems|ConvertTo-Json -Depth 3 -Compress;$parsed=$json|ConvertFrom-Json
if($parsed.Count-ne5){throw 'JSON count failed'}
if(($parsed.id|Sort-Object -Unique).Count-ne5){throw 'JSON ID uniqueness failed'}
$jsonProb=[decimal]0;foreach($x in $parsed){$jsonProb+=[decimal]$x.probability;if($null-eq$x.id-or$null-eq$x.name-or$null-eq$x.description-or$null-eq$x.probability-or$null-eq$x.fair_value){throw 'JSON schema failed'}}
if((AbsDec($jsonProb-1))-gt[decimal]0.000000001){throw 'JSON probability failed'}
Write-Output "JSONCHECK|$json"
