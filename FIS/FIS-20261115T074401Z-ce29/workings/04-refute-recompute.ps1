# FIS refute-stage independent recomputation. USD millions except per-share values.
# Rebuilds stated model drivers without importing or executing 03-model-dcf.ps1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Arr([string[]]$x) { @($x | ForEach-Object { Dec $_ }) }
function DF([decimal]$rate,[int]$n) { $f=Dec '1'; 1..$n | ForEach-Object {$f=$f*((Dec '1')+$rate)}; $f }
function RoundD([decimal]$x,[int]$n=2) { [math]::Round($x,$n) }

if ((Dec '10')/(Dec '4') -ne (Dec '2.5')) { throw 'Decimal test failed' }

# Re-derived source inputs.
$fy25Revenue=Dec '10677'; $ytd26Revenue=Dec '10126'; $ytd25Revenue=Dec '7865'
$fy25Ni=Dec '382'; $ytd26Ni=Dec '2954'; $ytd25Ni=Dec '-128'
$fy25Da=Dec '1883'; $ytd26Da=Dec '1969'; $ytd25Da=Dec '1415'
$fy25Capex=Dec '1174'; $ytd26Capex=Dec '1086'; $ytd25Capex=Dec '806'
$fy25Wc=Dec '55'; $ytd26Wc=Dec '532'; $ytd25Wc=Dec '30'
$fy25Other=Dec '469'; $ytd26Other=Dec '292'; $ytd25Other=Dec '304'
$fy25Sbc=Dec '181'; $ytd26Sbc=Dec '146'; $ytd25Sbc=Dec '136'
$fy25NetBorrow=Dec '1080'; $ytd26NetBorrow=Dec '7677'; $ytd25NetBorrow=Dec '1004'

$ttm=[ordered]@{
 Revenue=$fy25Revenue+$ytd26Revenue-$ytd25Revenue
 NetIncome=$fy25Ni+$ytd26Ni-$ytd25Ni
 DA=$fy25Da+$ytd26Da-$ytd25Da
 Capex=$fy25Capex+$ytd26Capex-$ytd25Capex
 WC=$fy25Wc+$ytd26Wc-$ytd25Wc
 Other=$fy25Other+$ytd26Other-$ytd25Other
 SBC=$fy25Sbc+$ytd26Sbc-$ytd25Sbc
 NetBorrow=$fy25NetBorrow+$ytd26NetBorrow-$ytd25NetBorrow
}
$ttmOwnerCashBeforeBorrow=$ttm.NetIncome+$ttm.DA-$ttm.Capex-$ttm.WC-$ttm.Other
$ttmOwnerCash=$ttmOwnerCashBeforeBorrow+$ttm.NetBorrow

$treasury=(Dec '5.15')/(Dec '100'); $erp=(Dec '4.41')/(Dec '100'); $r=$treasury+$erp
$shares=Dec '516.470244'; $excess=Dec '240'; $debt0=Dec '20769'; $totalEquity=Dec '16231'; $cash=Dec '740'; $minimumOperatingCash=Dec '500'
$reportedIc=$debt0+$totalEquity-$cash
$operatingIc=$debt0+$totalEquity-$excess # includes the $500 minimum operating cash
$reportedL=$debt0/$reportedIc; $correctL=$debt0/$operatingIc

$q4=(Dec '46')/(Dec '92'); $y27=(Dec '319')/(Dec '365')
$fy26=[ordered]@{B=Dec '9818'; C=Dec '3341'; O=Dec '316'}
$ytd=[ordered]@{B=Dec '7405'; C=Dec '2456'; O=Dec '265'}
function P1([decimal]$tg,[decimal]$bg,[decimal]$cg) {
 $t=($fy26.B+$fy26.C+$fy26.O)*((Dec '1')+$tg); $b=$fy26.B*((Dec '1')+$bg); $c=$fy26.C*((Dec '1')+$cg); $o=$t-$b-$c
 [ordered]@{B=(($fy26.B-$ytd.B)*$q4)+($b*$y27); C=(($fy26.C-$ytd.C)*$q4)+($c*$y27); O=(($fy26.O-$ytd.O)*$q4)+($o*$y27)}
}

$tax=Arr @('0.1225','0.14','0.16','0.18','0.20','0.215','0.225','0.23','0.235','0.24')
$int=Arr @('0.041','0.042','0.045','0.0455','0.046','0.0465','0.047','0.0475','0.048','0.048')

$cases=[ordered]@{
 O1=[ordered]@{Name='Portfolio separation';Prob=Dec '.15';P1=P1 (Dec '.0025') (Dec '.0075') (Dec '-.005');BG=Arr @('0','.035','.0375','.035','.0325','.03','.0275','.025','.0225','.02');CG=Arr @('0','.04','.04','.035','.0325','.03','.0275','.025','.0225','.02');OG=Arr @('0','-.20','-.15','-.10','-.05','0','0','0','0','0');M=Arr @('.4095','.405','.415','.422','.425','.425','.424','.423','.422','.420');Cost=Arr @('.045','.05','.035','.02','.01','.005','0','0','0','0');DA=Arr @('.19','.18','.17','.16','.15','.14','.13','.12','.11','.10');Capex=Arr @('.108','.105','.10','.095','.092','.092','.094','.096','.098','.10');WC=Arr @('-.01','.008','.01','.01','.008','.006','.005','.005','.004','.004');Other=Arr @('.035','.045','.035','.032','.03','.03','.03','.031','.031','.032');Tax=$tax;Int=$int;G=Dec '.02';Event=0}
 O2=[ordered]@{Name='Platform acceleration';Prob=Dec '.17';P1=P1 (Dec '.01') (Dec '.015') (Dec '.005');BG=Arr @('0','.055','.06','.055','.045','.04','.035','.03','.0275','.025');CG=Arr @('0','.055','.06','.055','.05','.045','.04','.035','.03','.025');OG=Arr @('0','-.10','0','.01','.01','.01','.01','.01','.01','.01');M=Arr @('.4145','.422','.43','.44','.445','.445','.442','.438','.434','.43');Cost=Arr @('.043','.038','.03','.02','.01','.005','0','0','0','0');DA=Arr @('.19','.18','.165','.155','.145','.135','.125','.1175','.11','.105');Capex=Arr @('.105','.105','.10','.098','.096','.096','.098','.099','.10','.102');WC=Arr @('-.01','.01','.015','.015','.012','.01','.008','.006','.005','.005');Other=Arr @('.035','.035','.035','.035','.033','.033','.034','.034','.035','.035');Tax=$tax;Int=$int;G=Dec '.025';Event=0}
 O3=[ordered]@{Name='Recurring normalization';Prob=Dec '.38';P1=P1 (Dec '.0025') (Dec '.0075') (Dec '-.005');BG=Arr @('0','.032','.035','.035','.03','.0275','.025','.025','.0225','.02');CG=Arr @('0','.04','.04','.035','.03','.03','.0275','.025','.0225','.02');OG=Arr @('0','-.10','-.05','0','0','0','0','0','0','0');M=Arr @('.4095','.412','.417','.422','.425','.425','.424','.423','.422','.42');Cost=Arr @('.045','.04','.035','.025','.015','.008','.003','0','0','0');DA=Arr @('.19','.18','.17','.16','.15','.14','.13','.12','.11','.105');Capex=Arr @('.108','.108','.105','.102','.10','.098','.098','.099','.10','.10');WC=Arr @('-.01','.01','.015','.015','.012','.01','.008','.006','.005','.004');Other=Arr @('.035','.035','.035','.035','.033','.033','.034','.034','.035','.035');Tax=$tax;Int=$int;G=Dec '.02';Event=0}
 O4=[ordered]@{Name='Captive stagnation';Prob=Dec '.20';P1=P1 (Dec '-.005') (Dec '0') (Dec '-.015');BG=Arr @('0','.01','.01','.01','.01','.01','.01','.01','.01','.01');CG=Arr @('0','.015','.015','.01','.01','.01','.01','.01','.01','.01');OG=Arr @('0','-.10','-.05','0','0','0','0','0','0','0');M=Arr @('.4045','.40','.398','.398','.40','.40','.40','.40','.40','.40');Cost=Arr @('.048','.045','.04','.035','.03','.025','.02','.015','.01','.005');DA=Arr @('.19','.18','.17','.16','.15','.14','.13','.12','.11','.105');Capex=Arr @('.11','.11','.11','.108','.105','.103','.103','.104','.105','.105');WC=Arr @('-.01','.003','.003','.002','.002','.001','.001','.001','.001','.001');Other=Arr @('.035','.035','.035','.035','.033','.032','.03','.029','.028','.028');Tax=$tax;Int=$int;G=Dec '.01';Event=0}
 O5=[ordered]@{Name='Core displacement';Prob=Dec '.08';P1=P1 (Dec '-.02') (Dec '-.02') (Dec '0');BG=Arr @('0','-.025','-.025','-.02','-.015','-.01','-.005','0','.005','.01');CG=Arr @('0','.01','.01','.015','.015','.015','.015','.015','.015','.015');OG=Arr @('0','-.10','-.05','0','0','0','0','0','0','0');M=Arr @('.39','.375','.36','.35','.345','.345','.345','.347','.35','.35');Cost=Arr @('.055','.055','.05','.045','.04','.035','.03','.025','.02','.015');DA=Arr @('.19','.185','.18','.17','.16','.15','.14','.13','.12','.11');Capex=Arr @('.12','.12','.12','.118','.115','.112','.11','.108','.105','.102');WC=Arr @('-.005','-.005','-.005','-.003','-.002','-.001','0','0','0','0');Other=Arr @('.035','.035','.035','.035','.033','.03','.028','.026','.025','.025');Tax=Arr @('.10','.12','.14','.16','.18','.20','.215','.225','.235','.24');Int=$int;G=Dec '0';Event=0}
 O6=[ordered]@{Name='Funding failure';Prob=Dec '.02';P1=P1 (Dec '-.005') (Dec '0') (Dec '-.015');BG=Arr @('0','-.12','0','0','0','0','0','0','0','0');CG=Arr @('0','-.08','0','0','0','0','0','0','0','0');OG=Arr @('0','-.20','0','0','0','0','0','0','0','0');M=Arr @('.36','.25','0','0','0','0','0','0','0','0');Cost=Arr @('.07','.10','0','0','0','0','0','0','0','0');DA=Arr @('.19','.18','0','0','0','0','0','0','0','0');Capex=Arr @('.10','.08','0','0','0','0','0','0','0','0');WC=Arr @('-.01','-.02','0','0','0','0','0','0','0','0');Other=Arr @('.025','.015','0','0','0','0','0','0','0','0');Tax=Arr @('.10','0','0','0','0','0','0','0','0','0');Int=Arr @('.05','.075','0','0','0','0','0','0','0','0');G=Dec '0';Event=2}
}

function Calc([string]$id,[System.Collections.IDictionary]$c,[decimal]$ic0,[decimal]$lev,[bool]$stableTerminal,[bool]$holdFade=$false,[bool]$noBorrow=$false) {
 $b=$c.P1.B;$cm=$c.P1.C;$o=$c.P1.O;$debt=$debt0;$ic=$ic0;$pv=Dec '0';$rows=@();$n=if($c.Event -gt 0){$c.Event}else{10}
 for($i=0;$i -lt $n;$i++){
  $s=if($holdFade -and $i -ge 5){4}else{$i}
  if($i -gt 0){$b=$b*((Dec '1')+$c.BG[$s]);$cm=$cm*((Dec '1')+$c.CG[$s]);$o=$o*((Dec '1')+$c.OG[$s])}
  $rev=$b+$cm+$o;$ebitda=$rev*$c.M[$s];$cost=$rev*$c.Cost[$s];$da=$rev*$c.DA[$s];$ebit=$ebitda-$cost-$da;$interest=$debt*$c.Int[$s];$pbt=$ebit-$interest;$taxAmt=if($pbt -gt 0){$pbt*$c.Tax[$s]}else{Dec '0'};$ni=$pbt-$taxAmt
  $cap=$rev*$c.Capex[$s];$wc=$rev*$c.WC[$s];$other=$rev*$c.Other[$s];$netInv=$cap-$da+$wc+$other
  $nb=if($noBorrow){Dec '0'}elseif($id -eq 'O6'){if($i -eq 0){-$rev*(Dec '.08')}else{-$rev*(Dec '.15')}}else{$lev*$netInv}
  $ocf=$ni+$da-$cap-$wc-$other+$nb;$endDebt=$debt+$nb;$endIc=$ic+$netInv;$owners=$endIc-$endDebt
  if([math]::Abs([double](($b+$cm+$o)-$rev)) -gt 0.000001){throw "$id revenue does not add"}
  if([math]::Abs([double](($ic+$netInv)-$endIc)) -gt 0.000001){throw "$id IC does not roll"}
  if([math]::Abs([double](($debt+$nb)-$endDebt)) -gt 0.000001){throw "$id debt does not roll"}
  if([math]::Abs([double](($ni+$da-$cap-$wc-$other+$nb)-$ocf)) -gt 0.000001){throw "$id OCF bridge fails"}
  if([math]::Abs([double](($endIc-$endDebt)-$owners)) -gt 0.000001){throw "$id balance sheet fails"}
  $pvcf=$ocf/(DF $r ($i+1));$pv+=$pvcf
  $rows+=[pscustomobject]@{P=$i+1;Rev=$rev;NI=$ni;DA=$da;Capex=$cap;WC=$wc;Other=$other;NetInv=$netInv;NB=$nb;OCF=$ocf;Debt=$endDebt;IC=$endIc;Owners=$owners;PV=$pvcf;EBIT=$ebit;TaxRate=$c.Tax[$s];Margin=$c.M[$s];CostRate=$c.Cost[$s];DARate=$c.DA[$s];CapexRate=$c.Capex[$s];WCRate=$c.WC[$s];OtherRate=$c.Other[$s]}
  $debt=$endDebt;$ic=$endIc
 }
 $pvExplicit=$pv;$terminal=$null
 if($c.Event -eq 0){
  $last=$rows[-1];$tr=$last.Rev*((Dec '1')+$c.G);$tebit=$tr*$last.Margin-$tr*$last.CostRate-$tr*$last.DARate;$ti=$last.Debt*$c.Int[9];$tpbt=$tebit-$ti;$ttax=if($tpbt -gt 0){$tpbt*$c.Tax[9]}else{Dec '0'};$tni=$tpbt-$ttax;$tda=$tr*$last.DARate
  if($stableTerminal){$tnet=$c.G*$last.IC;$tother=$tnet-($tr*$last.CapexRate)+$tda-($tr*$last.WCRate)}else{$tother=$tr*$last.OtherRate;$tnet=($tr*$last.CapexRate)-$tda+($tr*$last.WCRate)+$tother}
  $tnb=if($noBorrow){Dec '0'}else{$lev*$tnet};$tocf=$tni+$tda-($tr*$last.CapexRate)-($tr*$last.WCRate)-$tother+$tnb
  $tv=$tocf/($r-$c.G);$pvtv=$tv/(DF $r 10);$pv+=$pvtv
  $period10Nopat=$last.EBIT*((Dec '1')-$last.TaxRate);$tnopat=$tebit*((Dec '1')-$c.Tax[9]);$terminalIc=$last.IC+$tnet
  # A stable-capital reinvestment rate uses period-10 NOPAT because terminal investment funds the move from period 10 to 11.
  $rr=if($period10Nopat -ne 0){$tnet/$period10Nopat}else{Dec '0'};$ronc=if($rr -ne 0){$c.G/$rr}else{Dec '0'};$terminalRoic=if($terminalIc-ne 0){$tnopat/$terminalIc}else{Dec '0'}
  $terminal=[pscustomobject]@{Revenue=$tr;DA=$tda;Capex=$tr*$last.CapexRate;WC=$tr*$last.WCRate;NetInv=$tnet;Other=$tother;NB=$tnb;OCF=$tocf;PVTV=$pvtv;RR=$rr;RONC=$ronc;TerminalROIC=$terminalRoic;TerminalIC=$terminalIc;Nopat=$tnopat;Period10Nopat=$period10Nopat}
 }
 $eq=if($id -eq 'O6'){$pv}else{$pv+$excess};$unfloored=$eq/$shares;$per=if($unfloored-lt 0){Dec '0'}else{$unfloored}
 [pscustomobject]@{ID=$id;Rows=$rows;Terminal=$terminal;ExplicitPV=$pvExplicit;Equity=$eq;Unfloored=$unfloored;PerShare=$per}
}

"DECIMAL TEST 10/4 = $((Dec '10')/(Dec '4'))"
"RATE CHECK = $treasury + $erp = $r"
"TTM | Revenue $($ttm.Revenue) | NI $($ttm.NetIncome) | DA $($ttm.DA) | Capex $($ttm.Capex) | WC $($ttm.WC) | Other $($ttm.Other) | SBC $($ttm.SBC)"
"TTM BRIDGE | $($ttm.NetIncome) + $($ttm.DA) - $($ttm.Capex) - $($ttm.WC) - $($ttm.Other) = $ttmOwnerCashBeforeBorrow before borrowing; + $($ttm.NetBorrow) = $ttmOwnerCash"
"REPORTED IC/L | $reportedIc | $reportedL"
"CORRECT OPERATING IC/L | $operatingIc | $correctL"

$prob=Dec '0';foreach($id in $cases.Keys){$prob+=$cases[$id].Prob};if($prob-ne(Dec '1')){throw "Probability $prob"};"PROBABILITY = $prob"

$modeled=[ordered]@{O1=Dec '63.19';O2=Dec '77.18';O3=Dec '61.55';O4=Dec '43.17';O5=Dec '23.82';O6=Dec '0'}
$modeledNoBorrow=[ordered]@{O1=Dec '60.26';O2=Dec '72.86';O3=Dec '58.44';O4=Dec '41.66';O5=Dec '23.72';O6=Dec '1.18'}
$guideRevMid=((Dec '13445')+(Dec '13505'))/(Dec '2');$runRev=(Dec '3454')*(Dec '4');$guideMargin=((Dec '.414')+(Dec '.415'))/(Dec '2');$runMargin=(Dec '1482')/(Dec '3454');$runCapex=(Dec '361')*(Dec '4');$runDa=(Dec '675')*(Dec '4')
$original=[ordered]@{};$corrected=[ordered]@{};$weightedOld=Dec '0';$weightedNew=Dec '0'
foreach($id in $cases.Keys){
 $original[$id]=Calc $id $cases[$id] $reportedIc $reportedL $false
 $corrected[$id]=Calc $id $cases[$id] $operatingIc $correctL $true
 $weightedOld+=$cases[$id].Prob*$original[$id].PerShare;$weightedNew+=$cases[$id].Prob*$corrected[$id].PerShare
 $hold=Calc $id $cases[$id] $reportedIc $reportedL $false $true
 $holdCorrected=Calc $id $cases[$id] $operatingIc $correctL $true $true
 $noBorrow=Calc $id $cases[$id] $reportedIc $reportedL $false $false $true
 $p1=$original[$id].Rows[0]
 $p1c=$corrected[$id].Rows[0]
 "$id P1 | Revenue $(RoundD $p1.Rev 1) | Margin $(RoundD ($p1.Margin*100) 2)% | Capex $(RoundD $p1.Capex 1) | DA $(RoundD $p1.DA 1)"
 "$id P1 CHECK | Rev vs guide $(RoundD ((($p1.Rev/$guideRevMid)-1)*100) 2)% | Rev vs run $(RoundD ((($p1.Rev/$runRev)-1)*100) 2)% | Margin vs guide $(RoundD (($p1.Margin-$guideMargin)*100) 2)pp | Margin vs run $(RoundD (($p1.Margin-$runMargin)*100) 2)pp | Capex vs run $(RoundD ((($p1.Capex/$runCapex)-1)*100) 2)% | DA vs run $(RoundD ((($p1.DA/$runDa)-1)*100) 2)%"
 "$id VALUE | model stated $($modeled[$id]) | independently recomputed $(RoundD $original[$id].PerShare) | corrected $(RoundD $corrected[$id].PerShare) | effect $(RoundD ($corrected[$id].PerShare-$original[$id].PerShare)) | hold P5 original $(RoundD $hold.PerShare) | hold P5 corrected $(RoundD $holdCorrected.PerShare)"
 "$id ZERO BORROW | model stated $($modeledNoBorrow[$id]) | independently recomputed $(RoundD $noBorrow.PerShare)"
 "$id CORRECTED P1 BRIDGE | NI $(RoundD $p1c.NI 1) + DA $(RoundD $p1c.DA 1) - Capex $(RoundD $p1c.Capex 1) - WC $(RoundD $p1c.WC 1) - Other $(RoundD $p1c.Other 1) + NB $(RoundD $p1c.NB 1) = OCF $(RoundD $p1c.OCF 1) | Debt $(RoundD $p1c.Debt 1) | IC $(RoundD $p1c.IC 1) | Owners $(RoundD $p1c.Owners 1)"
 if($id -eq 'O6'){"O6 FLOOR | unfloored $(RoundD $original[$id].Unfloored 4) | reported 0"}
 if($null-ne$original[$id].Terminal){
  $a=$original[$id].Terminal;$z=$corrected[$id].Terminal
  "$id TERMINAL | original net investment $(RoundD $a.NetInv 1), RONC $(RoundD ($a.RONC*100) 2)%, terminal ROIC $(RoundD ($a.TerminalROIC*100) 2)% | corrected net investment $(RoundD $z.NetInv 1), RONC $(RoundD ($z.RONC*100) 2)%, terminal ROIC $(RoundD ($z.TerminalROIC*100) 2)%"
  "$id CORRECTED TERMINAL | Revenue $(RoundD $z.Revenue 1) | DA $(RoundD $z.DA 1) | Capex $(RoundD $z.Capex 1) | WC $(RoundD $z.WC 1) | Other $(RoundD $z.Other 1) | NetInv $(RoundD $z.NetInv 1) | NB $(RoundD $z.NB 1) | OCF $(RoundD $z.OCF 1) | RR $(RoundD ($z.RR*100) 2)% | IC $(RoundD $z.TerminalIC 1) | PVTV $(RoundD $z.PVTV 1)"
 }
 "$id CORRECTED VALUATION | ExplicitPV $(RoundD $corrected[$id].ExplicitPV 1) | Equity $(RoundD $corrected[$id].Equity 1) | Unfloored/share $(RoundD $corrected[$id].Unfloored 4) | Reported/share $(RoundD $corrected[$id].PerShare 2)"
}
"WEIGHTED | independently recomputed $(RoundD $weightedOld) | corrected $(RoundD $weightedNew) | effect $(RoundD ($weightedNew-$weightedOld))"

# Isolate denominator-only and terminal-only effects for the ledger.
$denomOnly=[ordered]@{};$terminalOnly=[ordered]@{};$weightedDenom=Dec '0';$weightedTerminalSequential=Dec '0'
foreach($id in $cases.Keys){
 $denomOnly[$id]=Calc $id $cases[$id] $operatingIc $correctL $false
 $terminalOnly[$id]=Calc $id $cases[$id] $reportedIc $reportedL $true
 $r1=$denomOnly[$id].PerShare-$original[$id].PerShare;$r2=$corrected[$id].PerShare-$denomOnly[$id].PerShare
 $weightedDenom+=$cases[$id].Prob*$r1;$weightedTerminalSequential+=$cases[$id].Prob*$r2
 "$id ATTRIBUTION | IC/L only $(RoundD $r1 4) | stable terminal after IC/L $(RoundD $r2 4) | stable terminal standalone $(RoundD ($terminalOnly[$id].PerShare-$original[$id].PerShare) 4) | combined $(RoundD ($corrected[$id].PerShare-$original[$id].PerShare) 4)"
}
"WEIGHTED ATTRIBUTION | IC/L $(RoundD $weightedDenom 4) | stable terminal after IC/L $(RoundD $weightedTerminalSequential 4) | combined $(RoundD ($weightedDenom+$weightedTerminalSequential) 4)"
foreach($id in $cases.Keys){"$id CHANGE VALUES | original $(RoundD $original[$id].PerShare 4) | after R1 $(RoundD $denomOnly[$id].PerShare 4) | after R2 $(RoundD $corrected[$id].PerShare 4)"}
"WEIGHTED CHANGE VALUES | original $(RoundD $weightedOld 4) | after R1 $(RoundD ($weightedOld+$weightedDenom) 4) | after R2 $(RoundD $weightedNew 4)"
