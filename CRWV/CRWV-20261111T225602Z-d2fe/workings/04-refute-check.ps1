# Independent refutation of the CRWV research/model. USD billions except shares/per-share.
# Does not import or execute the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

if (([decimal]2+[decimal]3) -ne [decimal]5) { throw 'decimal addition failed' }
if (([decimal]10/[decimal]4) -ne [decimal]2.5) { throw 'decimal division failed' }

function DecArray([string]$s) {
  $a=@()
  foreach($x in $s.Split(',')){ $a += [decimal]$x.Trim() }
  return ,$a
}
function AbsD([decimal]$x){if($x-lt 0){-$x}else{$x}}

# Fixed inputs rechecked from the cited original sources.
[decimal]$Treasury=0.0498
[decimal]$Erp=0.0441
[decimal]$R=$Treasury+$Erp
[decimal]$Shares=0.616370916
[decimal]$Excess=2.184
[decimal]$OpeningIc=48.714
[decimal]$OpeningDebt=46.873
[decimal]$L=$OpeningDebt/$OpeningIc

# Independent TTM bridge from FY2025 + 9M2026 - 9M2025, USD millions.
$TtmInputs=[ordered]@{
 Revenue=(DecArray '5131,8314,3559')
 CommonNetIncome=(DecArray '-1223,-2075,-771')
 Da=(DecArray '2454,4429,1633')
 CashCapex=(DecArray '10309,23558,6249')
 WcCashEffect=(DecArray '632,1623,-215')
 Sbc=(DecArray '630,478,473')
 OperatingIncome=(DecArray '-46,14,44')
 NetBorrowing=(DecArray '8430,19485,4538')
}
$Ttm=[ordered]@{}
foreach($k in $TtmInputs.Keys){
  $v=$TtmInputs[$k]
  $Ttm[$k]=$v[0]+$v[1]-$v[2]
}
$Ttm['WcInvestment']=-$Ttm.WcCashEffect
$Ttm['OwnerCashBeforeOther']=$Ttm.CommonNetIncome+$Ttm.Da-$Ttm.CashCapex-$Ttm.WcInvestment+$Ttm.NetBorrowing

function New-O {
 param([string]$Id,[decimal]$Prob,[decimal[]]$Rev,[decimal[]]$Margin,[decimal[]]$Da,[decimal[]]$Capex,[decimal[]]$Wc,[decimal[]]$Other,[decimal[]]$Interest,[decimal[]]$Tax,[decimal]$G,[decimal]$TermMargin)
 [pscustomobject]@{Id=$Id;Prob=$Prob;Rev=$Rev;Margin=$Margin;Da=$Da;Capex=$Capex;Wc=$Wc;Other=$Other;Interest=$Interest;Tax=$Tax;G=$G;TermMargin=$TermMargin}
}

# Model-stage stated drivers, transcribed independently as decimal inputs.
$Os=@()
$Os += New-O 'P1' 0.17 (DecArray '27.700,42,55,66,75,82.5,89.1,94.45,99.17,103.14') (DecArray '.12,.16,.20,.23,.25,.26,.26,.26,.26,.26') (DecArray '.379061,.40,.40,.35,.30,.255,.22,.20,.19,.18') (DecArray '1.331047,.714286,.454545,.333333,.266667,.230303,.22,.22,.22,.21') (DecArray '-.10,-.06,-.03,0,.002,.004,.005,.005,.005,.005') (DecArray '.020,.015,.010,.008,.006,.005,.005,.005,.005,.005') (DecArray '.088,.084,.080,.076,.073,.071,.070,.070,.070,.070') (DecArray '0,0,0,0,.10,.18,.22,.23,.24,.25') .030 .25
$Os += New-O 'P2' 0.30 (DecArray '26.840,39,50,58,64,69,73.14,76.8,80.26,83.47') (DecArray '.10,.14,.17,.19,.20,.21,.215,.22,.22,.22') (DecArray '.38,.42,.42,.38,.34,.31,.29,.28,.28,.28') (DecArray '1.373696,.769231,.58,.45,.38,.34,.32,.31,.31,.31') (DecArray '-.10,-.05,-.02,0,0,0,0,0,0,0') (DecArray '.020,.015,.010,.008,.006,.005,.005,.005,.005,.005') (DecArray '.088,.085,.082,.080,.078,.077,.076,.075,.075,.075') (DecArray '0,0,0,0,.05,.12,.18,.21,.23,.25') .030 .21
$Os += New-O 'P3' 0.28 (DecArray '25.980,37,46,52,56,59,61.95,64.43,66.68,68.68') (DecArray '.08,.11,.13,.14,.15,.17,.185,.195,.195,.195') (DecArray '.385,.45,.45,.42,.39,.36,.34,.34,.34,.34') (DecArray '1.419169,.972973,.75,.60,.50,.44,.40,.38,.38,.38') (DecArray '-.10,-.04,-.01,0,0,0,0,0,0,0') (DecArray '.020,.015,.010,.008,.006,.005,.005,.005,.005,.005') (DecArray '.088,.087,.086,.085,.085,.085,.085,.085,.085,.085') (DecArray '0,0,0,0,0,0,0,0,0,0') .025 .185
$Os += New-O 'P4' 0.17 (DecArray '21.670,25,24,22,21,21,21.42,21.85,22.29,22.74') (DecArray '.14,.17,.205,.24,.28,.245,.223,.206,.202,.198') (DecArray '.415,.43,.42,.40,.35,.30,.27,.25,.25,.25') (DecArray '1.183664,.40,.25,.22,.22,.23,.24,.24,.24,.24') (DecArray '-.10,.02,.03,.02,.01,0,0,0,0,0') (DecArray '.020,.010,.005,.005,.005,.005,.005,.005,.005,.005') (DecArray '.088,.090,.100,.110,.100,.090,.085,.080,.080,.080') (DecArray '0,0,0,0,0,0,0,0,0,0') .020 .185

function Copy-O([object]$o){
 New-O $o.Id $o.Prob ([decimal[]]$o.Rev.Clone()) ([decimal[]]$o.Margin.Clone()) ([decimal[]]$o.Da.Clone()) ([decimal[]]$o.Capex.Clone()) ([decimal[]]$o.Wc.Clone()) ([decimal[]]$o.Other.Clone()) ([decimal[]]$o.Interest.Clone()) ([decimal[]]$o.Tax.Clone()) $o.G $o.TermMargin
}

function Run-Operating {
 param([object]$O,[switch]$StableTerminal)
 [decimal]$debt=$OpeningDebt;[decimal]$ic=$OpeningIc;[decimal]$df=1;[decimal]$pv=0
 $rows=@()
 for($i=0;$i-lt 10;$i++){
   [decimal]$rev=$O.Rev[$i];[decimal]$ebit=$rev*$O.Margin[$i];[decimal]$int=$debt*$O.Interest[$i]
   [decimal]$pt=$ebit-$int;[decimal]$tax=if($pt-gt 0){$pt*$O.Tax[$i]}else{0};[decimal]$ni=$pt-$tax
   [decimal]$da=$rev*$O.Da[$i];[decimal]$cap=$rev*$O.Capex[$i];[decimal]$wc=$rev*$O.Wc[$i];[decimal]$other=$rev*$O.Other[$i]
   [decimal]$netInv=$cap-$da+$wc+$other;[decimal]$borrow=$L*$netInv;[decimal]$oc=$ni-$netInv+$borrow
   $ic+=$netInv;$debt+=$borrow;$df*=1+$R;[decimal]$pvoc=$oc/$df;$pv+=$pvoc
   $rows += [pscustomobject]@{Rev=$rev;Ebit=$ebit;Ni=$ni;Da=$da;Capex=$cap;Wc=$wc;Other=$other;NetInv=$netInv;Borrow=$borrow;Oc=$oc;Ic=$ic;Debt=$debt;Df=$df;Pv=$pvoc;Equity=$ic-$debt}
 }
 $last=$rows[-1];[decimal]$trev=$last.Rev*(1+$O.G);[decimal]$tebit=$trev*$O.TermMargin;[decimal]$tnopat=$tebit*.75
 if($StableTerminal){
   [decimal]$tnetInv=$O.G*$last.Ic
 }else{
   [decimal]$targetRonic=switch($O.Id){'P1'{$R};'P2'{.085};'P3'{.070};'P4'{.060}}
   [decimal]$tnetInv=$tnopat*($O.G/$targetRonic)
 }
 [decimal]$tda=$trev*$O.Da[9];[decimal]$twc=$trev*$O.Wc[9];[decimal]$tother=$trev*$O.Other[9]
 [decimal]$tcap=$tnetInv+$tda-$twc-$tother;[decimal]$tborrow=$L*$tnetInv
 [decimal]$tint=$last.Debt*$O.Interest[9];[decimal]$tpt=$tebit-$tint;[decimal]$ttax=if($tpt-gt 0){$tpt*.25}else{0};[decimal]$tni=$tpt-$ttax
 [decimal]$toc=$tni-$tnetInv+$tborrow;[decimal]$tv=$toc/($R-$O.G);[decimal]$pvtv=$tv/$last.Df
 [decimal]$unfloored=$pv+$pvtv+$Excess;[decimal]$eq=if($unfloored-gt 0){$unfloored}else{0}
 [pscustomobject]@{Rows=$rows;PvExplicit=$pv;TRev=$trev;TNopat=$tnopat;TNetInv=$tnetInv;TCapex=$tcap;TOc=$toc;TV=$tv;PvTv=$pvtv;Unfloored=$unfloored;PerShare=$eq/$Shares;Ronic=if($tnetInv-ne 0){$O.G/($tnetInv/$tnopat)}else{0};BalanceRonic=$tnopat/$last.Ic;EndIc=$last.Ic;EndDebt=$last.Debt;TermMargin=$O.TermMargin}
}

function Run-Distress {
 param([switch]$TimingCorrected)
 [decimal[]]$rev=DecArray '19.930,15';[decimal[]]$m=DecArray '.16,.28';[decimal[]]$daR=DecArray '.40,.40';[decimal[]]$capR=DecArray '.33432,.15';[decimal[]]$wcR=DecArray '.05,.05';[decimal[]]$othR=DecArray '.005,.005';[decimal[]]$ir=DecArray '.12,.14';[decimal[]]$br=DecArray '-.20,-.20'
 [decimal]$debt=$OpeningDebt;[decimal]$ic=$OpeningIc;[decimal]$df=1;[decimal]$pv=0
 [decimal]$oneDayRev=4.836/92;[decimal]$oneDayCap=7.350/92
 for($i=0;$i-lt 2;$i++){
  [decimal]$oldRev=$rev[$i]
  if($i-eq 0-and$TimingCorrected){$rev[$i]-=$oneDayRev}
  [decimal]$ebit=$rev[$i]*$m[$i];[decimal]$int=$debt*$ir[$i];[decimal]$ni=$ebit-$int
  [decimal]$da=$rev[$i]*$daR[$i]
  [decimal]$cap=if($i-eq 0-and$TimingCorrected){$oldRev*$capR[$i]-$oneDayCap}else{$rev[$i]*$capR[$i]}
  [decimal]$wc=$rev[$i]*$wcR[$i];[decimal]$other=$rev[$i]*$othR[$i];[decimal]$netInv=$cap-$da+$wc+$other
  [decimal]$borrow=$rev[$i]*$br[$i];[decimal]$oc=$ni-$netInv+$borrow
  $ic+=$netInv;$debt+=$borrow;$df*=1+$R;$pv+=$oc/$df
 }
 [decimal]$unfloored=$pv+$Excess;[decimal]$eq=if($unfloored-gt 0){$unfloored}else{0}
 [pscustomobject]@{Unfloored=$unfloored;PerShare=$eq/$Shares}
}

# A: exact independent recomputation of the model as written.
$Original=@{}
foreach($o in $Os){$Original[$o.Id]=Run-Operating $o}
$Original['P5']=Run-Distress

# B: correct the one-day period-1 double count, holding all calendar-year assumptions fixed.
[decimal]$OneDayRevenue=4.836/92
[decimal]$OneDayCapex=7.350/92
$TimingOs=@()
foreach($o0 in $Os){
 $o=Copy-O $o0
 [decimal]$oldCap=$o.Rev[0]*$o.Capex[0]
 $o.Rev[0]-=$OneDayRevenue
 [decimal]$newCap=$oldCap-$OneDayCapex
 $o.Capex[0]=$newCap/$o.Rev[0]
 $TimingOs += $o
}
$Timing=@{}
foreach($o in $TimingOs){$Timing[$o.Id]=Run-Operating $o}
$Timing['P5']=Run-Distress -TimingCorrected

# C: correct the Gordon-growth balance-sheet formula while holding the stated margin paths.
$StableFormula=@{}
foreach($o in $TimingOs){$StableFormula[$o.Id]=Run-Operating $o -StableTerminal}
$StableFormula['P5']=$Timing['P5']

# D: fade margin inside periods 8-10. With no structural moat,
# P1/P2 terminal balance-sheet RONIC is capped at r. P3/P4 already fall below r.
$CorrectedOs=@()
foreach($o0 in $TimingOs){
 $o=Copy-O $o0
 $pre=Run-Operating $o
 [decimal]$trev=$o.Rev[9]*(1+$o.G)
 [decimal]$desiredRonic=switch($o.Id){'P1'{$R};'P2'{[decimal]0.085};'P3'{[decimal]0.070};'P4'{[decimal]0.060}}
 [decimal]$capMargin=$desiredRonic*$pre.EndIc/($trev*.75)
 [decimal]$target=if($o.TermMargin-gt$capMargin){$capMargin}else{$o.TermMargin}
 [decimal]$start=$o.Margin[6]
 $o.Margin[7]=$start+($target-$start)/3
 $o.Margin[8]=$start+2*($target-$start)/3
 $o.Margin[9]=$target
 $o.TermMargin=$target
 $CorrectedOs += $o
}
$Corrected=@{}
foreach($o in $CorrectedOs){$Corrected[$o.Id]=Run-Operating $o -StableTerminal}
$Corrected['P5']=$Timing['P5']

# Integrity checks: owner-cash bridge, financing share, operating balance sheet, probabilities.
[decimal]$prob=.08
foreach($o in $CorrectedOs){
 $prob+=$o.Prob
 foreach($row in $Corrected[$o.Id].Rows){
   if((AbsD ($row.Oc-($row.Ni-$row.NetInv+$row.Borrow))) -gt [decimal]0.0000001){throw "$($o.Id) bridge"}
   if((AbsD ($row.Debt-$L*$row.Ic)) -gt [decimal]0.00001){throw "$($o.Id) debt/IC"}
   if((AbsD ($row.Equity-($row.Ic-$row.Debt))) -gt [decimal]0.0000001){throw "$($o.Id) balance"}
 }
}
if((AbsD ($prob-1)) -gt [decimal]0.000000001){throw 'probability'}

function Weighted([hashtable]$h){
 [decimal]$w=.08*$h['P5'].PerShare
 foreach($o in $Os){$w+=$o.Prob*$h[$o.Id].PerShare}
 $w
}
[decimal]$WOriginal=Weighted $Original
[decimal]$WTiming=Weighted $Timing
[decimal]$WStable=Weighted $StableFormula
[decimal]$WCorrected=Weighted $Corrected

function PreFadeValue([object]$o,[object]$res){
  $last=$res.Rows[-1]
  [decimal]$trev=$last.Rev*(1+$o.G)
  [decimal]$tebit=$trev*$o.Margin[9]
  [decimal]$tda=$trev*$o.Da[9]
  [decimal]$tcap=$trev*$o.Capex[9]
  [decimal]$twc=$trev*$o.Wc[9]
  [decimal]$tother=$trev*$o.Other[9]
  [decimal]$tnetInv=$tcap-$tda+$twc+$tother
  [decimal]$tborrow=$L*$tnetInv
  [decimal]$tint=$last.Debt*$o.Interest[9]
  [decimal]$tpt=$tebit-$tint
  [decimal]$ttax=if($tpt-gt 0){$tpt*$o.Tax[9]}else{0}
  [decimal]$tni=$tpt-$ttax
  [decimal]$toc=$tni+$tda-$tcap-$twc-$tother+$tborrow
  [decimal]$tv=$toc/($R-$o.G)
  [decimal]$unfloored=$res.PvExplicit+$tv/$last.Df+$Excess
  [decimal]$eq=if($unfloored-gt 0){$unfloored}else{0}
  return $eq/$Shares
}

Write-Output "RATE: $Treasury + $Erp = $R"
Write-Output "TTM"
foreach($k in $Ttm.Keys){Write-Output "$k=$($Ttm[$k])"}
Write-Output "VALUES"
foreach($id in 'P1','P2','P3','P4','P5'){
 [decimal]$e1=$Timing[$id].PerShare-$Original[$id].PerShare
 [decimal]$e2=$StableFormula[$id].PerShare-$Timing[$id].PerShare
 [decimal]$e3=$Corrected[$id].PerShare-$StableFormula[$id].PerShare
 Write-Output ("{0}: original={1:N6}; timing={2:N6}; stableFormula={3:N6}; corrected={4:N6}; R1={5:N6}; R2={6:N6}; R3={7:N6}" -f $id,$Original[$id].PerShare,$Timing[$id].PerShare,$StableFormula[$id].PerShare,$Corrected[$id].PerShare,$e1,$e2,$e3)
}
Write-Output ("Weighted: original={0:N6}; timing={1:N6}; stableFormula={2:N6}; corrected={3:N6}; R1={4:N6}; R2={5:N6}; R3={6:N6}" -f $WOriginal,$WTiming,$WStable,$WCorrected,($WTiming-$WOriginal),($WStable-$WTiming),($WCorrected-$WStable))
Write-Output "PERIOD 1 CORRECTED"
foreach($o in $CorrectedOs){
 $row=$Corrected[$o.Id].Rows[0]
 Write-Output ("{0}: revenue={1:N6}; operating margin={2:P4}; D&A={3:N6}; capex={4:N6}; tax={5:N6}" -f $o.Id,$row.Rev,$o.Margin[0],$row.Da,$row.Capex,($row.Ebit-$row.Ni-$OpeningDebt*$o.Interest[0]))
}
Write-Output "TERMINAL CHECK"
foreach($id in 'P1','P2','P3','P4'){
 $a=$Original[$id];$c=$Corrected[$id]
 Write-Output ("{0}: original stated RONIC={1:P4}; original BS RONIC={2:P4}; corrected RONIC={3:P4}; corrected BS RONIC={4:P4}; corrected margin={5:P4}; endIC={6:N6}; terminal net investment={7:N6}; PV explicit={8:N6}; PV terminal={9:N6}; unfloored={10:N6}" -f $id,$a.Ronic,$a.BalanceRonic,$c.Ronic,$c.BalanceRonic,$c.TermMargin,$c.EndIc,$c.TNetInv,$c.PvExplicit,$c.PvTv,$c.Unfloored)
}
Write-Output "CORRECTED PERIODS 8-10"
foreach($o in $CorrectedOs){
 for($i=7;$i-le 9;$i++){
  $row=$Corrected[$o.Id].Rows[$i]
  Write-Output ("{0} P{1}: revenue={2:N6}; margin={3:P4}; NI={4:N6}; owner cash={5:N6}; endIC={6:N6}; endDebt={7:N6}; PV={8:N6}" -f $o.Id,($i+1),$row.Rev,$o.Margin[$i],$row.Ni,$row.Oc,$row.Ic,$row.Debt,$row.Pv)
 }
}
Write-Output ("P5 corrected unfloored={0:N6}; per-share={1:N6}" -f $Corrected['P5'].Unfloored,$Corrected['P5'].PerShare)
Write-Output "PRE-FADE SENSITIVITY (model definition)"
foreach($o in $Os){
 Write-Output ("{0}: {1:N6}" -f $o.Id,(PreFadeValue $o $Original[$o.Id]))
}
