# Independent refute-stage recomputation of the SARO model.
# USD millions except shares and per-share values.  This file does not source
# or invoke 03-model-dcf.ps1.  Inputs are transcribed from the stated model and
# filing figures so formulas can be independently checked.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Ds([string[]]$xs) { $a=@(); foreach($x in $xs){$a += (D $x)}; return ,$a }

# Known arithmetic test.
[decimal]$sanity=(D '100')/(D '4')
if($sanity -ne (D '25')){throw 'decimal arithmetic failed'}

# Rate and capital inputs.
[decimal]$tsy=D '0.0498'; [decimal]$erp=D '0.0441'; [decimal]$r=$tsy+$erp
[decimal]$shares=D '328.498879'; [decimal]$excess=D '91.329'; [decimal]$opCash=D '100'
[decimal]$debt0=D '2470.833'; [decimal]$equity0=D '2801.163'
[decimal]$ic0=$debt0+$equity0-$excess
[decimal]$nwc0=D '1678.269'; [decimal]$long0=$ic0-$opCash-$nwc0
[decimal]$L=$debt0/$ic0

# Independently re-derived TTM = FY25 + 9M26 - 9M25.
$fy25=@{Rev=D '6062.513';NI=D '277.417';DA=D '193.664';Capex=D '82.408';Intang=D '30.403';Acq=D '-1.285';Proceeds=D '715';DebtPay=D '738.449';OtherPay=D '2.058'}
$m26=@{Rev=D '4783.999';NI=D '270.007';DA=D '147.193';Capex=D '67.343';Intang=D '180.595';Acq=D '33.142';Proceeds=D '455';DebtPay=D '202.613';OtherPay=D '1.340'}
$m25=@{Rev=D '4462.493';NI=D '198.776';DA=D '145.329';Capex=D '66.733';Intang=D '30';Acq=D '-1.285';Proceeds=D '545';DebtPay=D '452.573';OtherPay=D '1.503'}
$wc25=Ds @('-73.722','-156.503','19.327','-15.816','41.385','11.296','-0.907','12.440')
$wc26=Ds @('-257.237','-263.884','75.159','4.756','140.367','-35.836','-0.438','-10.974')
$wc25m=Ds @('-122.580','-210.300','-109.713','-21.150','92.353','28.633','-0.475','-24.699')
[decimal]$wcInv=-(($wc25|Measure-Object -Sum).Sum+($wc26|Measure-Object -Sum).Sum-($wc25m|Measure-Object -Sum).Sum)
[decimal]$ttmRev=$fy25.Rev+$m26.Rev-$m25.Rev
[decimal]$ttmNI=$fy25.NI+$m26.NI-$m25.NI
[decimal]$ttmDA=$fy25.DA+$m26.DA-$m25.DA
[decimal]$ttmCapex=$fy25.Capex+$m26.Capex-$m25.Capex
[decimal]$ttmIntang=$fy25.Intang+$m26.Intang-$m25.Intang
[decimal]$ttmAcq=$fy25.Acq+$m26.Acq-$m25.Acq
[decimal]$ttmBorrow=($fy25.Proceeds-$fy25.DebtPay-$fy25.OtherPay)+($m26.Proceeds-$m26.DebtPay-$m26.OtherPay)-($m25.Proceeds-$m25.DebtPay-$m25.OtherPay)
[decimal]$ttmOCF=$ttmNI+$ttmDA-$ttmCapex-$wcInv-$ttmIntang-$ttmAcq+$ttmBorrow

# P1 source components.
[decimal]$es9=D '4220.985'; [decimal]$crs9=D '563.014'
[decimal]$esQ4=(D '5820')-$es9; [decimal]$crsQ4=(D '765')-$crs9
[decimal]$fRemain=(D '51')/(D '92'); [decimal]$fNext=(D '41')/(D '92')
$dates=@('2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10','2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10')

$cfg=[ordered]@{}
$cfg.O1=[pscustomobject]@{Id='O1';P=D '0.33';P1E=D '0.095';P1C=D '0.08';Q4=D '1';
 E=Ds @('0.095','0.085','0.08','0.075','0.065','0.06','0.055','0.05','0.045','0.04'); C=Ds @('0.08','0.09','0.085','0.08','0.075','0.07','0.065','0.06','0.05','0.04');
 M=Ds @('0.108','0.113','0.118','0.122','0.125','0.127','0.129','0.13','0.13','0.13'); T=Ds @('0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24');
 DA=Ds @('0.03','0.029','0.028','0.027','0.026','0.0255','0.025','0.025','0.025','0.025'); Cap=Ds @('0.018','0.018','0.018','0.018','0.018','0.02','0.022','0.023','0.024','0.025');
 Other=Ds @('0.015','0.01','0.009','0.008','0.008','0.012','0.015','0.019','0.023','0.026'); NWC=Ds @('0.255','0.24','0.225','0.21','0.20','0.20','0.20','0.20','0.20','0.20');
 SBC=Ds @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003'); Int=Ds @('0.06','0.061','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625');
 Leap0=D '485'; LeapG=Ds @('0','0.30','0.28','0.25','0.20','0.15','0.12','0.10','0.08','0.06'); Acc=Ds @('0','0','0','1','1','1','1','1','1','1'); Event=Ds @('0','0','0','0','0','0','0','0','0','0'); Default=Ds @('0','0','0','0','0','0','0','0','0','0'); G=D '0.03'}
$cfg.O2=[pscustomobject]@{Id='O2';P=D '0.47';P1E=D '0.06';P1C=D '0.06';Q4=D '1';
 E=Ds @('0.06','0.055','0.05','0.045','0.04','0.035','0.035','0.0325','0.03','0.03'); C=Ds @('0.06','0.06','0.055','0.05','0.045','0.04','0.035','0.0325','0.03','0.03');
 M=Ds @('0.103','0.105','0.107','0.108','0.109','0.11','0.11','0.111','0.112','0.112'); T=Ds @('0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24');
 DA=Ds @('0.03','0.0295','0.029','0.0285','0.028','0.0275','0.027','0.0265','0.026','0.0255'); Cap=Ds @('0.016','0.016','0.0165','0.0165','0.017','0.018','0.02','0.022','0.024','0.0255');
 Other=Ds @('0.012','0.012','0.012','0.012','0.0125','0.013','0.014','0.015','0.016','0.017'); NWC=Ds @('0.26','0.255','0.25','0.245','0.24','0.24','0.24','0.24','0.24','0.24');
 SBC=Ds @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003'); Int=Ds @('0.06','0.061','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625');
 Leap0=D '420'; LeapG=Ds @('0','0.22','0.18','0.15','0.12','0.10','0.08','0.06','0.05','0.04'); Acc=Ds @('0','0','0','0','0','0','0','1','1','1'); Event=Ds @('0','0','0','0','0','0','0','0','0','0'); Default=Ds @('0','0','0','0','0','0','0','0','0','0'); G=D '0.025'}
$cfg.O3=[pscustomobject]@{Id='O3';P=D '0.17';P1E=D '0.03';P1C=D '0.01';Q4=D '1';
 E=Ds @('0.03','0','-0.02','-0.02','0','0.01','0.015','0.02','0.025','0.03'); C=Ds @('0.01','0','-0.01','-0.01','0','0.01','0.015','0.02','0.025','0.03');
 M=Ds @('0.088','0.08','0.065','0.055','0.055','0.06','0.065','0.07','0.073','0.075'); T=Ds @('0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24','0.24');
 DA=Ds @('0.03','0.03','0.0295','0.029','0.0285','0.028','0.0275','0.027','0.0265','0.026'); Cap=Ds @('0.014','0.014','0.013','0.012','0.012','0.013','0.014','0.015','0.0165','0.0177');
 Other=Ds @('0.013','0.013','0.012','0.011','0.01','0.01','0.011','0.012','0.014','0.015'); NWC=Ds @('0.27','0.28','0.29','0.30','0.30','0.295','0.29','0.285','0.28','0.28');
 SBC=Ds @('0.003','0.003','0.0028','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025'); Int=Ds @('0.0625','0.065','0.07','0.075','0.08','0.08','0.075','0.0725','0.07','0.07');
 Leap0=D '350'; LeapG=Ds @('0','0.12','0.05','0','-0.05','-0.05','0','0.02','0.02','0.02'); Acc=Ds @('0','0','0','0','0','0','0','0','0','0'); Event=Ds @('0','0','0','1','1','1','1','1','1','1'); Default=Ds @('0','0','0','0','0','0','0','0','0','0'); G=D '0.02'}
$cfg.O4=[pscustomobject]@{Id='O4';P=D '0.03';P1E=D '-0.08';P1C=D '-0.10';Q4=D '0.90';
 E=Ds @('-0.08','-0.12','-0.15'); C=Ds @('-0.10','-0.15','-0.20'); M=Ds @('0.07','0.03','-0.02'); T=Ds @('0.20','0.10','0');
 DA=Ds @('0.03','0.03','0.03'); Cap=Ds @('0.01','0.008','0.005'); Other=Ds @('0.015','0.01','0.005'); NWC=Ds @('0.28','0.31','0.35'); Int=Ds @('0.07','0.08','0.10')}

function Recompute([object]$c,[bool]$holdP5=$false){
  [decimal]$debt=$debt0; [decimal]$nwc=$nwc0; [decimal]$long=$long0; [decimal]$df=1; [decimal]$pv=0; [decimal]$leap=$c.Leap0
  [decimal]$prevE=0; [decimal]$prevC=0; $rows=@()
  for($i=0;$i -lt 10;$i++){
    $j=if($holdP5 -and $i -ge 5){4}else{$i}
    if($i -eq 0){
      [decimal]$es=$esQ4*$c.Q4*$fRemain+$es9*(1+$c.P1E)+$esQ4*(1+$c.P1E)*$fNext
      [decimal]$crs=$crsQ4*$c.Q4*$fRemain+$crs9*(1+$c.P1C)+$crsQ4*(1+$c.P1C)*$fNext
    } else {
      [decimal]$es=$prevE*(1+$c.E[$j]); [decimal]$crs=$prevC*(1+$c.C[$j]); $leap=$leap*(1+$c.LeapG[$j])
    }
    [decimal]$rev=$es+$crs; [decimal]$op=$rev*$c.M[$j]; [decimal]$interest=$debt*$c.Int[$j]
    [decimal]$pretax=$op-$interest; [decimal]$tax=if($pretax -gt 0){$pretax*$c.T[$j]}else{0}; [decimal]$ni=$pretax-$tax
    [decimal]$da=$rev*$c.DA[$j]; [decimal]$cap=$rev*$c.Cap[$j]; [decimal]$other=$rev*$c.Other[$j]
    [decimal]$targetNwc=$rev*$c.NWC[$j]; [decimal]$dNwc=$targetNwc-$nwc
    [decimal]$netInv=$cap-$da+$dNwc+$other; [decimal]$nb=$L*$netInv; [decimal]$ocf=$ni-$netInv+$nb
    $long += $cap+$other-$da; $nwc=$targetNwc; [decimal]$ic=$opCash+$nwc+$long; [decimal]$closeDebt=$debt+$nb
    [decimal]$opEquity=$ic-$closeDebt; [decimal]$priorOpEquity=if($i -eq 0){$ic0-$debt0}else{$rows[$i-1].OpEquity}
    [decimal]$balanceError=$opEquity-($priorOpEquity+$ni-$ocf)
    $df=$df*(1+$r); [decimal]$pvOcf=$ocf/$df; $pv += $pvOcf
    $rows += [pscustomobject]@{P=$i+1;Date=$dates[$i];ES=$es;CRS=$crs;Rev=$rev;Leap=$leap;Op=$op;Interest=$interest;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$cap;DNWC=$dNwc;Other=$other;NetInv=$netInv;NB=$nb;OCF=$ocf;NWC=$nwc;Long=$long;IC=$ic;Debt=$closeDebt;OpEquity=$opEquity;BalanceError=$balanceError;DF=$df;PVOcf=$pvOcf;NOPAT=$op*(1-$c.T[$j])}
    $debt=$closeDebt; $prevE=$es; $prevC=$crs
  }
  $tj=if($holdP5){4}else{9}; [decimal]$g=$c.G; [decimal]$tr=$rows[9].Rev*(1+$g)
  [decimal]$top=$tr*$c.M[$tj]; [decimal]$tinterest=$rows[9].Debt*$c.Int[$tj]; [decimal]$tpretax=$top-$tinterest
  [decimal]$ttax=if($tpretax -gt 0){$tpretax*$c.T[$tj]}else{0}; [decimal]$tni=$tpretax-$ttax
  [decimal]$tda=$tr*$c.DA[$tj]; [decimal]$tcap=$tr*$c.Cap[$tj]; [decimal]$tother=$tr*$c.Other[$tj]
  [decimal]$tnwc=$tr*$c.NWC[$tj]; [decimal]$tdnwc=$tnwc-$rows[9].NWC; [decimal]$tinv=$tcap-$tda+$tdnwc+$tother
  [decimal]$tnb=$L*$tinv; [decimal]$tocf=$tni-$tinv+$tnb; [decimal]$tv=$tocf/($r-$g); [decimal]$pvtv=$tv/$rows[9].DF
  [decimal]$ev=$pv+$pvtv+$excess; [decimal]$ps=$ev/$shares
  [decimal]$tnopat=$top*(1-$c.T[$tj]); [decimal]$rr=$tinv/$tnopat; [decimal]$ronic=$g/$rr
  [decimal]$ronicBalance=($tnopat-$rows[9].NOPAT)/$tinv
  [decimal]$maxBalErr=($rows|ForEach-Object{if($_.BalanceError -lt 0){-$_.BalanceError}else{$_.BalanceError}}|Measure-Object -Maximum).Maximum
  return [pscustomobject]@{Rows=$rows;PV=$pv;TV=$tv;PVTV=$pvtv;EV=$ev;PS=$ps;TR=$tr;TOCF=$tocf;TInv=$tinv;RR=$rr;RONIC=$ronic;RONICBalance=$ronicBalance;MaxBalanceError=$maxBalErr}
}

function RecomputeDistress([object]$c){
  [decimal]$debt=$debt0; [decimal]$nwc=$nwc0; [decimal]$prevE=0; [decimal]$prevC=0; $rows=@()
  for($i=0;$i -lt 3;$i++){
    if($i -eq 0){
      [decimal]$es=$esQ4*$c.Q4*$fRemain+$es9*(1+$c.P1E)+$esQ4*(1+$c.P1E)*$fNext
      [decimal]$crs=$crsQ4*$c.Q4*$fRemain+$crs9*(1+$c.P1C)+$crsQ4*(1+$c.P1C)*$fNext
    } else {
      [decimal]$es=$prevE*(1+$c.E[$i]); [decimal]$crs=$prevC*(1+$c.C[$i])
    }
    [decimal]$rev=$es+$crs; [decimal]$op=$rev*$c.M[$i]; [decimal]$interest=$debt*$c.Int[$i]
    [decimal]$pretax=$op-$interest; [decimal]$tax=if($pretax -gt 0){$pretax*$c.T[$i]}else{0}; [decimal]$ni=$pretax-$tax
    [decimal]$da=$rev*$c.DA[$i]; [decimal]$cap=$rev*$c.Cap[$i]; [decimal]$other=$rev*$c.Other[$i]
    [decimal]$targetNwc=$rev*$c.NWC[$i]; [decimal]$dNwc=$targetNwc-$nwc; [decimal]$netInv=$cap-$da+$dNwc+$other
    [decimal]$nb=$L*$netInv; [decimal]$ocf=$ni-$netInv+$nb; [decimal]$closeDebt=$debt+$nb
    $rows += [pscustomobject]@{P=$i+1;Rev=$rev;OpMargin=$c.M[$i];Interest=$interest;NI=$ni;DA=$da;Capex=$cap;DNWC=$dNwc;Other=$other;NetInv=$netInv;NB=$nb;OCF=$ocf;Debt=$closeDebt}
    $debt=$closeDebt; $nwc=$targetNwc; $prevE=$es; $prevC=$crs
  }
  return ,$rows
}

$res=[ordered]@{}
$hold=[ordered]@{}
foreach($k in @('O1','O2','O3')){$res[$k]=Recompute $cfg[$k]; $hold[$k]=Recompute $cfg[$k] $true}
$distress=RecomputeDistress $cfg.O4

# Current-balance-sheet upper-bound liquidation recovery.
[decimal]$gross=(D '191.329')+(D '912.770')*(D '0.60')+(D '1335.587')*(D '0.35')+(D '752.715')*(D '0.30')+(D '604.920')*(D '0.50')+((D '862.900')+(D '386.621'))*(D '0.10')
[decimal]$claims=$debt0+(D '247.099')+(D '100')
[decimal]$o4Unfloored=($gross-$claims)/$shares; [decimal]$o4=if($o4Unfloored -gt 0){$o4Unfloored}else{0}
[decimal]$weighted=$cfg.O1.P*$res.O1.PS+$cfg.O2.P*$res.O2.PS+$cfg.O3.P*$res.O3.PS+(D '0.03')*$o4

# O1 partition: distinguish policy financing from financing beyond policy.
$o1p25=$res.O1.Rows[1..4]
[decimal]$o1TotalNB=($o1p25|Measure-Object NB -Sum).Sum
[decimal]$o1PolicyNB=($o1p25|Measure-Object NetInv -Sum).Sum*$L
[decimal]$o1ExcessNB=$o1TotalNB-$o1PolicyNB

"SANITY=$sanity"
"RATE={0:F10}" -f $r
"TTM|Rev={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}|Intang={5:F3}|Acq={6:F3}|Borrow={7:F3}|OCF={8:F3}" -f $ttmRev,$ttmNI,$ttmDA,$ttmCapex,$wcInv,$ttmIntang,$ttmAcq,$ttmBorrow,$ttmOCF
"CAPITAL|IC={0:F3}|L={1:P9}|Shares={2:F6}" -f $ic0,$L,$shares
foreach($k in @('O1','O2','O3')){ $x=$res[$k]; "{0}|PV={1:F6}|PVTV={2:F6}|EV={3:F6}|PS={4:F6}|TR={5:F6}|TOCF={6:F6}|TInv={7:F6}|RR={8:P6}|RONIC={9:P6}|RONICBalance={10:P6}|MaxBalanceError={11}" -f $k,$x.PV,$x.PVTV,$x.EV,$x.PS,$x.TR,$x.TOCF,$x.TInv,$x.RR,$x.RONIC,$x.RONICBalance,$x.MaxBalanceError }
foreach($k in @('O1','O2','O3')){ $z=$res[$k].Rows[0]; "P1-{0}|Rev={1:F6}|Margin={2:P6}|Capex={3:F6}|DA={4:F6}" -f $k,$z.Rev,($z.Op/$z.Rev),$z.Capex,$z.DA }
foreach($z in $distress){ "O4-P{0}|Rev={1:F6}|Margin={2:P6}|Interest={3:F6}|NI={4:F6}|Capex={5:F6}|DA={6:F6}|OCF={7:F6}" -f $z.P,$z.Rev,$z.OpMargin,$z.Interest,$z.NI,$z.Capex,$z.DA,$z.OCF }
foreach($k in @('O1','O2','O3')){ "PREFADE-{0}|PS={1:F6}" -f $k,$hold[$k].PS }
"O4|Gross={0:F3}|Claims={1:F3}|UnflooredPS={2:F6}|PS={3:F6}" -f $gross,$claims,$o4Unfloored,$o4
"WEIGHTED={0:F6}|PROBSUM={1:F10}" -f $weighted,($cfg.O1.P+$cfg.O2.P+$cfg.O3.P+(D '0.03'))

# Bound the effect of the judgmental $100m minimum operating-cash balance.
# Upper end sets that minimum to zero. Lower end treats all $191.329m of
# reported cash as operating, removing the $91.329m reported excess asset.
[decimal]$cashBoundUpPerShare=(D '100')/$shares
[decimal]$cashBoundDownPerShare=-$excess/$shares
[decimal]$solventProbability=$cfg.O1.P+$cfg.O2.P+$cfg.O3.P
[decimal]$cashBoundUpWeighted=$cashBoundUpPerShare*$solventProbability
[decimal]$cashBoundDownWeighted=$cashBoundDownPerShare*$solventProbability
"CASH-BOUND|UpPS={0:F6}|UpWeighted={1:F6}|DownPS={2:F6}|DownWeighted={3:F6}" -f $cashBoundUpPerShare,$cashBoundUpWeighted,$cashBoundDownPerShare,$cashBoundDownWeighted

"O1PARTITION|TotalNB={0:F6}|PolicyNB={1:F6}|BeyondPolicy={2:F12}" -f $o1TotalNB,$o1PolicyNB,$o1ExcessNB
