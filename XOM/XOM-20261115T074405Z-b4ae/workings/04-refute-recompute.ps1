$ErrorActionPreference = 'Stop'

# XOM refute-stage independent recomputation. USD millions except per-share data.
# Inputs are transcribed from the stated model drivers and the cited filings; no
# modeled schedule rows are imported from 03-model-dcf.ps1.

$valuationDate = [datetime]'2026-11-15'
$treasury = [decimal]0.0515
$erp = [decimal]0.0441
$r = $treasury + $erp
$shares = [decimal]4079.222444
$cash = [decimal]12153
$operatingCash = [decimal]8000
$excess = $cash - $operatingCash
$openingDebt = [decimal]34250
$openingEquityIncludingNci = [decimal]272520
$openingIc = $openingDebt + $openingEquityIncludingNci - $excess
$debtShare = $openingDebt / $openingIc
$openingPpe = [decimal]296955
$openingNwc = ([decimal]66533 + [decimal]21532 + [decimal]3270 + [decimal]4137) - ([decimal]78642 + [decimal]7044)
$openingOther = $openingIc - $openingPpe - $openingNwc
$segmentNames = @('U','E','C','S')
$segmentBase = [ordered]@{ U=[decimal]124624; E=[decimal]430272; C=[decimal]38664; S=[decimal]26716 }
$eliminationRate = [decimal]42045 / [decimal]155069
$corporateRevenue0 = [decimal]560
$interestRates = @([decimal]0.030,[decimal]0.032,[decimal]0.034,[decimal]0.036,[decimal]0.038,[decimal]0.040,[decimal]0.042,[decimal]0.044,[decimal]0.046,[decimal]0.0475)
$probabilities = [ordered]@{ O1=[decimal]0.44; O2=[decimal]0.12; O3=[decimal]0.27; O4=[decimal]0.13; O5=[decimal]0.04 }
$reportedValues = [ordered]@{ O1=[decimal]145.84; O2=[decimal]245.65; O3=[decimal]98.27; O4=[decimal]56.54; O5=[decimal]29.81 }

function Vec([object[]]$x) { $a=@(); foreach($v in $x){$a += [decimal]$v}; return ,$a }
function Seg([decimal]$u,[decimal]$e,[decimal]$c,[decimal]$s) { [ordered]@{U=$u;E=$e;C=$c;S=$s} }
function Lerp([decimal]$a,[decimal]$b,[int]$p,[int]$last=10) { $a + ($b-$a)*[decimal]($p-1)/[decimal]($last-1) }
function Pos([decimal]$x) { if($x -gt 0){$x}else{[decimal]0} }
function AbsD([decimal]$x) { if($x -lt 0){-$x}else{$x} }

$defs = @(
 [ordered]@{Id='O1';G=[decimal]0.025;P1V=(Seg 1.05 1.01 1.02 1.02);P1P=(Seg .95 .84 1.01 1.02)
  VG=[ordered]@{U=(Vec @(.07,.07,.04,.02,0,-.01,-.01,0,0));E=(Vec @(.01,.01,.005,0,0,0,0,0,0));C=(Vec @(.02,.02,.015,.01,.005,.005,.005,.005,.005));S=(Vec @(.03,.03,.02,.015,.01,.01,.005,.005,.005))}
  PG=[ordered]@{U=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025));E=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025));C=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02));S=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02))}
  MS=(Seg .32 .04 .06 .20);ME=(Seg .28 .05 .08 .20);CS=[decimal]0.011;CE=[decimal]0.009;DA1=[decimal]29000;DAE=[decimal]0.065;CashCapex1=[decimal]28000;Capex7=[decimal]0.073;WCS=[decimal]0.025;WCE=[decimal]0.025;OS=[decimal]0.001;OE=[decimal]0.001;TS=[decimal]0.26;TE=[decimal]0.25},
 [ordered]@{Id='O2';G=[decimal]0.0275;P1V=(Seg 1.07 1.02 1.05 1.05);P1P=(Seg .97 .86 1.02 1.03)
  VG=[ordered]@{U=(Vec @(.10,.09,.08,.07,.05,.04,.03,.02,.01));E=(Vec @(.02,.02,.02,.02,.015,.01,.01,.005,.005));C=(Vec @(.05,.05,.04,.04,.03,.02,.015,.01,.005));S=(Vec @(.06,.06,.05,.04,.03,.02,.015,.01,.005))}
  PG=[ordered]@{U=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025));E=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025));C=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025));S=(Vec @(.025,.025,.025,.025,.025,.025,.025,.025,.025))}
  MS=(Seg .33 .045 .07 .21);ME=(Seg .38 .07 .12 .25);CS=[decimal]0.012;CE=[decimal]0.008;DA1=[decimal]29800;DAE=[decimal]0.06;CashCapex1=[decimal]30000;Capex7=[decimal]0.08;WCS=[decimal]0.027;WCE=[decimal]0.027;OS=[decimal]0.0025;OE=[decimal]0.0025;TS=[decimal]0.26;TE=[decimal]0.25},
 [ordered]@{Id='O3';G=[decimal]0.02;P1V=(Seg 1.01 .99 1 1);P1P=(Seg .92 .81 .97 1)
  VG=[ordered]@{U=(Vec @(.03,.03,.02,.01,0,-.01,-.01,-.005,0));E=(Vec @(.005,.005,0,0,0,0,0,0,0));C=(Vec @(.01,.01,.005,0,0,0,0,0,0));S=(Vec @(.02,.02,.01,.01,.005,.005,0,0,0))}
  PG=[ordered]@{U=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02));E=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02));C=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02));S=(Vec @(.02,.02,.02,.02,.02,.02,.02,.02,.02))}
  MS=(Seg .28 .03 .03 .18);ME=(Seg .24 .04 .05 .18);CS=[decimal]0.012;CE=[decimal]0.011;DA1=[decimal]28500;DAE=[decimal]0.07;CashCapex1=[decimal]27000;Capex7=[decimal]0.07;WCS=[decimal]0.023;WCE=[decimal]0.023;OS=[decimal]0.001;OE=[decimal]0.001;TS=[decimal]0.26;TE=[decimal]0.25},
 [ordered]@{Id='O4';G=[decimal]0.01;P1V=(Seg .95 .95 .95 .96);P1P=(Seg .92 .81 .95 .98)
  VG=[ordered]@{U=(Vec @(-.01,-.02,-.01,0,0,.005,.005,.005,.005));E=(Vec @(0,-.01,-.01,0,0,.005,.005,.005,.005));C=(Vec @(-.01,-.02,-.01,0,.005,.005,.005,.005,.005));S=(Vec @(0,-.01,0,.005,.005,.005,.005,.005,.005))}
  PG=[ordered]@{U=(Vec @(.01,.01,.01,.01,.01,.01,.01,.01,.01));E=(Vec @(.01,.01,.01,.01,.01,.01,.01,.01,.01));C=(Vec @(.01,.01,.01,.01,.01,.01,.01,.01,.01));S=(Vec @(.01,.01,.01,.01,.01,.01,.01,.01,.01))}
  MS=(Seg .22 .02 .01 .14);ME=(Seg .22 .03 .04 .15);CS=[decimal]0.017;CE=[decimal]0.014;DA1=[decimal]29800;DAE=[decimal]0.075;CashCapex1=[decimal]29000;Capex7=[decimal]0.085;WCS=[decimal]0.035;WCE=[decimal]0.03;OS=[decimal]0.0025;OE=[decimal]0.0015;TS=[decimal]0.26;TE=[decimal]0.25},
 [ordered]@{Id='O5';G=[decimal]0;P1V=(Seg .95 .92 .92 .95);P1P=(Seg .88 .80 .92 .97)
  VG=[ordered]@{U=(Vec @(-.03,-.04,-.03,-.02,-.01,0,0,0,0));E=(Vec @(-.05,-.06,-.05,-.04,-.03,-.02,-.01,0,0));C=(Vec @(-.04,-.04,-.03,-.02,-.01,0,0,0,0));S=(Vec @(-.02,-.02,-.01,-.01,0,0,0,0,0))}
  PG=[ordered]@{U=(Vec @(0,0,0,0,0,0,0,0,0));E=(Vec @(0,0,0,0,0,0,0,0,0));C=(Vec @(0,0,0,0,0,0,0,0,0));S=(Vec @(0,0,0,0,0,0,0,0,0))}
  MS=(Seg .18 .01 -.02 .10);ME=(Seg .14 .015 .01 .10);CS=[decimal]0.025;CE=[decimal]0.015;DA1=[decimal]29800;DAE=[decimal]0.08;CashCapex1=[decimal]26000;Capex7=[decimal]0.065;WCS=[decimal]0.02;WCE=[decimal]0.02;OS=[decimal]0.005;OE=[decimal]0.002;TS=[decimal]0.26;TE=[decimal]0.25}
)

function Run-Dcf {
 param([hashtable]$D,[bool]$CorrectCashCapex=$false,[bool]$HoldCapex7ForO2=$false,[bool]$HoldAll7=$false)
 $seg=[ordered]@{}
 foreach($s in $segmentNames){$seg[$s]=$segmentBase[$s]*$D.P1V[$s]*$D.P1P[$s]}
 $corp=$corporateRevenue0; $nwc=$openingNwc; $ppe=$openingPpe; $other=$openingOther; $debt=$openingDebt; $ic=$openingIc
 $rows=@(); $df=[decimal]1; $pv=[decimal]0
 for($p=1;$p -le 10;$p++){
  if($p -gt 1){$i=$p-2;if($HoldAll7 -and $p -ge 8){$i=5};foreach($s in $segmentNames){$seg[$s]*=([decimal]1+$D.VG[$s][$i])*([decimal]1+$D.PG[$s][$i])};$corp*=([decimal]1+$D.G)}
  $gross=[decimal]0;foreach($s in $segmentNames){$gross+=$seg[$s]};$revenue=$gross*([decimal]1-$eliminationRate)+$corp
  $rp=$p;if($HoldAll7 -and $p -ge 8){$rp=7}
  $segmentPretax=[decimal]0;foreach($s in $segmentNames){$segmentPretax+=$seg[$s]*(Lerp $D.MS[$s] $D.ME[$s] $rp)}
  $corpCost=$revenue*(Lerp $D.CS $D.CE $rp);$interest=$debt*$interestRates[$p-1];$pretax=$segmentPretax-$corpCost-$interest
  $taxRate=Lerp $D.TS $D.TE $rp;$tax=(Pos $pretax)*$taxRate;$afterTax=$pretax-$tax;$nci=(Pos $afterTax)*[decimal]0.038;$ni=$afterTax-$nci
  if($p -eq 1){$da=$D.DA1}else{$da=$revenue*(Lerp ($D.DA1/$rows[0].Revenue) $D.DAE $rp)}
  $wcRatio=Lerp $D.WCS $D.WCE $rp;$endingNwc=$revenue*$wcRatio;$dWc=$endingNwc-$nwc
  $otherRatio=Lerp $D.OS $D.OE $rp;$otherInv=$revenue*$otherRatio
  $p1PpeCapex = if($CorrectCashCapex){$D.CashCapex1-$rowsP1Other}else{$D.CashCapex1}
  if($p -eq 1){
   $rowsP1Other=$otherInv
   $capex=if($CorrectCashCapex){$D.CashCapex1-$otherInv}else{$D.CashCapex1}
  } else {
   $startRatio=$p1PpeCapex/$rows[0].Revenue
   $rawRatio=if($p -le 7){Lerp $startRatio $D.Capex7 $p 7}else{$D.Capex7}
   $rawCapex=$revenue*$rawRatio
   if($HoldAll7 -and $p -ge 8){$capex=$rawCapex}
   elseif($HoldCapex7ForO2 -and $D.Id -eq 'O2' -and $p -ge 8){$capex=$rawCapex}
   elseif($p -ge 8){$sustainable=$da+$D.G*$ic-$dWc-$otherInv;$w=[decimal]($p-7)/[decimal]3;$capex=$rawCapex*([decimal]1-$w)+$sustainable*$w}
   else{$capex=$rawCapex}
  }
  $netInv=$capex-$da+$dWc+$otherInv;$netBorrow=$debtShare*$netInv;$owner=$ni+$da-$capex-$dWc-$otherInv+$netBorrow
  $ppe+=$capex-$da;$other+=$otherInv;$ic+=$netInv;$debt+=$netBorrow;$nwc=$endingNwc
  $df*=([decimal]1+$r);$pvNow=$owner/$df;$pv+=$pvNow
  $balanceError=$ic-($ppe+$nwc+$other);$financingError=$ic-($debt+($ic-$debt))
  $rows += [pscustomobject]@{P=$p;Revenue=$revenue;SegmentPretax=$segmentPretax;CorpCost=$corpCost;Interest=$interest;Tax=$tax;Nci=$nci;NI=$ni;DA=$da;Capex=$capex;WC=$dWc;Other=$otherInv;NetInv=$netInv;Borrow=$netBorrow;Owner=$owner;PV=$pvNow;PPE=$ppe;NWC=$nwc;OtherNet=$other;IC=$ic;Debt=$debt;BalanceError=$balanceError;FinancingError=$financingError;TaxRate=$taxRate;DARatio=$da/$revenue;CapexRatio=$capex/$revenue;WCRatio=$wcRatio;OtherRatio=$otherRatio;CorpRatio=(Lerp $D.CS $D.CE $rp);SegU=$seg.U;SegE=$seg.E;SegC=$seg.C;SegS=$seg.S;MU=(Lerp $D.MS.U $D.ME.U $rp);ME=(Lerp $D.MS.E $D.ME.E $rp);MC=(Lerp $D.MS.C $D.ME.C $rp);MS=(Lerp $D.MS.S $D.ME.S $rp);DF=$df}
 }
 $last=$rows[-1];$terminalGross=[decimal]0;$terminalSegmentPretax=[decimal]0
 foreach($s in $segmentNames){$rv=$last.("Seg$s")*([decimal]1+$D.G);$terminalGross+=$rv;$terminalSegmentPretax+=$rv*$last.("M$s")}
 $terminalRevenue=$terminalGross*([decimal]1-$eliminationRate)+$corp*([decimal]1+$D.G)
 $terminalCorpCost=$terminalRevenue*$last.CorpRatio;$terminalInterest=$last.Debt*$interestRates[-1];$terminalPretax=$terminalSegmentPretax-$terminalCorpCost-$terminalInterest
 $terminalTax=(Pos $terminalPretax)*$last.TaxRate;$terminalAfterTax=$terminalPretax-$terminalTax;$terminalNci=(Pos $terminalAfterTax)*[decimal]0.038;$terminalNi=$terminalAfterTax-$terminalNci
 $terminalDa=$terminalRevenue*$last.DARatio;$terminalNwc=$terminalRevenue*$last.WCRatio;$terminalWc=$terminalNwc-$last.NWC;$terminalOther=$terminalRevenue*$last.OtherRatio
 if($HoldAll7){$terminalCapex=$terminalRevenue*$last.CapexRatio}
 elseif($HoldCapex7ForO2 -and $D.Id -eq 'O2'){$terminalCapex=$terminalRevenue*$D.Capex7}else{$terminalCapex=$terminalDa+$D.G*$last.IC-$terminalWc-$terminalOther}
 $terminalNetInv=$terminalCapex-$terminalDa+$terminalWc+$terminalOther;$terminalBorrow=$debtShare*$terminalNetInv
 $terminalOwner=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrow
 $tv=$terminalOwner/($r-$D.G);$pvTv=$tv/$last.DF;$equity=$pv+$pvTv+$excess;if($equity -lt 0){$equity=[decimal]0}
 # Correct NOPAT test is before interest and before the minority ownership deduction.
 $lastNopat=($last.SegmentPretax-$last.CorpCost)*([decimal]1-$last.TaxRate)
 $terminalNopat=($terminalSegmentPretax-$terminalCorpCost)*([decimal]1-$last.TaxRate)
 $ronic=if($terminalNetInv -ne 0){($terminalNopat-$lastNopat)/$terminalNetInv}else{[decimal]0}
 [pscustomobject]@{Id=$D.Id;Rows=$rows;PVForecast=$pv;PVTerminal=$pvTv;TerminalRevenue=$terminalRevenue;TerminalNI=$terminalNi;TerminalDA=$terminalDa;TerminalWC=$terminalWc;TerminalOther=$terminalOther;TerminalBorrow=$terminalBorrow;TerminalOwner=$terminalOwner;TerminalCapex=$terminalCapex;TerminalNetInv=$terminalNetInv;TerminalNopat=$terminalNopat;LastNopat=$lastNopat;RONIC=$ronic;PerShare=$equity/$shares}
}

# Decimal arithmetic control.
$known=[decimal]100/([decimal]1+[decimal]0.10)
if((AbsD ($known-[decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000001'){throw 'Decimal control failed'}

Write-Output 'CONTROL AND BASELINE'
Write-Output ('100/1.10={0:N12}; r={1:N6}; IC={2:N3}; L={3:N12}' -f $known,$r,$openingIc,$debtShare)
$ttm=[ordered]@{
 Revenue=[decimal]332238+[decimal]314319-[decimal]249930
 NI=[decimal]28844+[decimal]34121-[decimal]22343
 DA=[decimal]25993+[decimal]22263-[decimal]18278
 PpeCapex=[decimal]28358+[decimal]20175-[decimal]20908
 CashCapex=[decimal]28997+[decimal]19976-[decimal]21134
 WC=[decimal]7728+[decimal]1641-[decimal]5000
 NetBorrowing=[decimal]53-[decimal]8326+[decimal]1713
}
$ttmOther=$ttm.CashCapex-$ttm.PpeCapex
$ttmOwner=$ttm.NI+$ttm.DA-$ttm.PpeCapex-$ttm.WC-$ttmOther+$ttm.NetBorrowing
Write-Output ('TTM Revenue {0:N0}; NI {1:N0}; DA {2:N0}; PP&E capex {3:N0}; cash capex {4:N0}; WC {5:N0}; other {6:N0}; borrowing {7:N0}; owner cash {8:N0}' -f $ttm.Revenue,$ttm.NI,$ttm.DA,$ttm.PpeCapex,$ttm.CashCapex,$ttm.WC,$ttmOther,$ttm.NetBorrowing,$ttmOwner)

$base=@();$cashCorrected=@();$fullyCorrected=@();$preFade=@()
foreach($d in $defs){
 $b=Run-Dcf $d $false $false;$c=Run-Dcf $d $true $false;$f=Run-Dcf $d $true ($d.Id -eq 'O2');$pf=Run-Dcf $d $false $false $true
 $base+=$b;$cashCorrected+=$c;$fullyCorrected+=$f;$preFade+=$pf
 $maxBalance=($b.Rows|ForEach-Object{AbsD $_.BalanceError}|Measure-Object -Maximum).Maximum
 $maxFinancing=($b.Rows|ForEach-Object{AbsD $_.FinancingError}|Measure-Object -Maximum).Maximum
 Write-Output ('{0}: reported {1:N2}; independent {2:N12}; cash-capex corrected {3:N12}; fully corrected {4:N12}; pre-fade {5:N12}; RONIC correct {6:N6}%; max BS error {7:N12}; max financing error {8:N12}' -f $d.Id,$reportedValues[$d.Id],$b.PerShare,$c.PerShare,$f.PerShare,$pf.PerShare,($f.RONIC*100),$maxBalance,$maxFinancing)
}

$probSum=[decimal]0;$reportedWeighted=[decimal]0;$baseWeighted=[decimal]0;$cashWeighted=[decimal]0;$fullWeighted=[decimal]0
for($i=0;$i -lt $base.Count;$i++){$id=$base[$i].Id;$p=$probabilities[$id];$probSum+=$p;$reportedWeighted+=$p*$reportedValues[$id];$baseWeighted+=$p*$base[$i].PerShare;$cashWeighted+=$p*$cashCorrected[$i].PerShare;$fullWeighted+=$p*$fullyCorrected[$i].PerShare}
Write-Output ('Probability sum {0:N12}; weighted reported (rounded rows) {1:N6}; independent {2:N12}; after capex correction {3:N12}; after all corrections {4:N12}' -f $probSum,$reportedWeighted,$baseWeighted,$cashWeighted,$fullWeighted)

Write-Output 'FINDING EFFECTS'
for($i=0;$i -lt $base.Count;$i++){Write-Output ('Cash capex {0}: {1:+0.000000;-0.000000;0.000000}' -f $base[$i].Id,($cashCorrected[$i].PerShare-$base[$i].PerShare))}
Write-Output ('Cash capex weighted: {0:+0.000000;-0.000000;0.000000}' -f ($cashWeighted-$baseWeighted))
$o2Index=1
Write-Output ('O2 unsupported terminal capex fade: {0:+0.000000;-0.000000;0.000000}; weighted {1:+0.000000;-0.000000;0.000000}' -f ($fullyCorrected[$o2Index].PerShare-$cashCorrected[$o2Index].PerShare),($fullWeighted-$cashWeighted))

Write-Output 'PERIOD-1 AND FADE CHECKS (fully corrected)'
foreach($m in $fullyCorrected){$x=$m.Rows[0];Write-Output ('{0} P1 rev {1:N0}; NI margin {2:N4}%; cash capex (PP&E+other) {3:N0}; DA {4:N0}; tax {5:N2}%' -f $m.Id,$x.Revenue,($x.NI/$x.Revenue*100),($x.Capex+$x.Other),$x.DA,($x.TaxRate*100))}
foreach($m in $fullyCorrected){$x=$m.Rows[-1];Write-Output ('{0} P10 rev {1:N0}; capex {2:N0}; capex/rev {3:N4}%; terminal capex {4:N0}; terminal RONIC {5:N4}%' -f $m.Id,$x.Revenue,$x.Capex,($x.Capex/$x.Revenue*100),$m.TerminalCapex,($m.RONIC*100))}

Write-Output 'CORRECTED OWNER-CASH BRIDGES AND VALUATION'
foreach($m in $fullyCorrected){
 $x=$m.Rows[0]
 Write-Output ('{0} P1: NI {1:N3}+DA {2:N3}-PP&E capex {3:N3}-WC {4:N3}-other {5:N3}+borrowing {6:N3}=owner {7:N3}' -f $m.Id,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Other,$x.Borrow,$x.Owner)
 Write-Output ('{0} Terminal: revenue {1:N3}; NI {2:N3}+DA {3:N3}-PP&E capex {4:N3}-WC {5:N3}-other {6:N3}+borrowing {7:N3}=owner {8:N3}; PV forecast {9:N3}; PV terminal {10:N3}; excess {11:N3}; value {12:N6}' -f $m.Id,$m.TerminalRevenue,$m.TerminalNI,$m.TerminalDA,$m.TerminalCapex,$m.TerminalWC,$m.TerminalOther,$m.TerminalBorrow,$m.TerminalOwner,$m.PVForecast,$m.PVTerminal,$excess,$m.PerShare)
}

if($probSum -ne [decimal]1){throw 'Probability sum failed'}
