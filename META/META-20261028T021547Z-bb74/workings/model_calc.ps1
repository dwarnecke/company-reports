$ErrorActionPreference = 'Stop'

# All monetary amounts are USD billions. Percent inputs are decimals.
$R = [decimal]0.0919
$Shares = [decimal]2.577241253
$Excess = [decimal]62.449
$Debt = [decimal]84.000
$Interest = [decimal]3.900
$BaseAds = [decimal]235.587
$BaseDirect = [decimal]3.787
$BaseRL = [decimal]2.231
$BaseDA = [decimal]24.920
$BasePPE = [decimal]253.222
$BaseNWC = [decimal]5.000
$BaseOtherOp = [decimal]18.824
$MinCash = [decimal]20.000
$Q4Mid = [decimal]74.500
$Q4AdsShare = [decimal]0.9751
$Q4DirectShare = [decimal]0.0157
$Q4RLShare = [decimal]0.0092
$Q4Weight = [decimal]65 / [decimal]92
$FY27Weight = [decimal]300 / [decimal]365
$Inflation = [decimal]0.025

$Dates = @('2027-10-27','2028-10-27','2029-10-27','2030-10-27','2031-10-27','2032-10-27','2033-10-27','2034-10-27','2035-10-27','2036-10-27')

function D([string]$x) { return [decimal]$x }
function Pct([decimal]$x) { return ('{0:N1}%' -f ($x * [decimal]100)) }
function Num([decimal]$x) { return ('{0:N2}' -f $x) }
function PerShare([decimal]$x) { return ('$' + ('{0:N2}' -f $x)) }

$Cases = @{}

$Cases['O1'] = @{
  Name='Core Flywheel'; Prob=(D '0.42'); FY27=(D '335'); AdsShare=(D '0.965'); DirectShare=(D '0.023'); RLShare=(D '0.012')
  DAP=@('0.025','0.018','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005')
  Imp=@('0.100','0.070','0.060','0.050','0.040','0.035','0.030','0.025','0.022','0.020')
  Price=@('0','0.080','0.070','0.060','0.050','0.045','0.040','0.035','0.030','0.025')
  DirectG=@('0','0.30','0.25','0.20','0.15','0.12','0.10','0.08','0.06','0.05')
  RLG=@('0','0.18','0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.03')
  OpMargin=@('0.34','0.36','0.375','0.39','0.40','0.405','0.405','0.40','0.395','0.39')
  Capex=@('155','170','175','175','170','165','155','145','135','125')
  Tax=@('0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16')
  SBC=@('0.105','0.102','0.098','0.094','0.090','0.087','0.085','0.083','0.081','0.080')
  Strategic=@('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
  Legal=@('1.27','1.27','6.27','1.27','1.27','1.27','1.27','1.27','1.27','1.27')
  DirectOCMargin=@('0.10','0.12','0.14','0.16','0.18','0.20','0.20','0.20','0.20','0.20')
  WCRate=(D '0.005'); G=(D '0.030')
}
$Cases['O2'] = @{
  Name='Agent Interface'; Prob=(D '0.17'); FY27=(D '347'); AdsShare=(D '0.885'); DirectShare=(D '0.100'); RLShare=(D '0.015')
  DAP=@('0.025','0.020','0.018','0.015','0.012','0.010','0.008','0.007','0.006','0.005')
  Imp=@('0.090','0.070','0.060','0.050','0.040','0.030','0.025','0.020','0.018','0.015')
  Price=@('0','0.080','0.070','0.060','0.050','0.040','0.035','0.030','0.025','0.020')
  DirectG=@('0','0.50','0.45','0.40','0.35','0.25','0.18','0.12','0.08','0.05')
  RLG=@('0','0.25','0.22','0.20','0.18','0.15','0.12','0.10','0.08','0.05')
  OpMargin=@('0.30','0.295','0.305','0.32','0.34','0.36','0.375','0.385','0.385','0.38')
  Capex=@('165','190','200','195','185','170','155','145','150','160')
  Tax=@('0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16')
  SBC=@('0.110','0.108','0.104','0.100','0.096','0.093','0.091','0.089','0.087','0.085')
  Strategic=@('0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020')
  Legal=@('1.27','1.27','6.27','1.27','1.27','1.27','1.27','1.27','1.27','1.27')
  DirectOCMargin=@('-0.40','-0.25','-0.10','0.05','0.12','0.18','0.22','0.25','0.27','0.28')
  WCRate=(D '0.005'); G=(D '0.030')
}
$Cases['O3'] = @{
  Name='Compute Overbuild'; Prob=(D '0.21'); FY27=(D '323'); AdsShare=(D '0.965'); DirectShare=(D '0.022'); RLShare=(D '0.013')
  DAP=@('0.020','0.015','0.012','0.010','0.008','0.006','0.005','0.005','0.004','0.004')
  Imp=@('0.080','0.050','0.040','0.030','0.030','0.025','0.020','0.020','0.015','0.015')
  Price=@('0','0.060','0.050','0.040','0.035','0.030','0.025','0.020','0.020','0.015')
  DirectG=@('0','0.30','0.25','0.20','0.15','0.12','0.10','0.08','0.06','0.05')
  RLG=@('0','0.12','0.10','0.08','0.06','0.05','0.04','0.03','0.02','0.02')
  OpMargin=@('0.29','0.27','0.25','0.24','0.25','0.26','0.27','0.28','0.29','0.30')
  Capex=@('180','200','220','230','235','230','220','210','200','183')
  Tax=@('0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16')
  SBC=@('0.115','0.113','0.111','0.108','0.105','0.102','0.099','0.096','0.093','0.090')
  Strategic=@('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
  Legal=@('1.27','1.27','6.27','1.27','1.27','1.27','1.27','1.27','1.27','1.27')
  DirectOCMargin=@('-0.30','-0.25','-0.20','-0.15','-0.10','-0.05','0.00','0.03','0.05','0.05')
  WCRate=(D '0.005'); G=(D '0.025')
}
$Cases['O4'] = @{
  Name='Attention Migration'; Prob=(D '0.09'); FY27=(D '301'); AdsShare=(D '0.967'); DirectShare=(D '0.020'); RLShare=(D '0.013')
  DAP=@('0.010','-0.010','-0.020','-0.025','-0.025','-0.020','-0.015','-0.010','-0.005','0.000')
  Imp=@('0.040','-0.030','-0.040','-0.040','-0.030','-0.020','-0.010','0.000','0.010','0.015')
  Price=@('0','0.020','0.010','0.010','0.015','0.020','0.020','0.020','0.020','0.020')
  DirectG=@('0','0.20','0.15','0.10','0.08','0.06','0.05','0.04','0.03','0.03')
  RLG=@('0','0.05','0.00','-0.05','-0.05','-0.03','0.00','0.02','0.02','0.02')
  OpMargin=@('0.30','0.27','0.24','0.23','0.23','0.24','0.25','0.26','0.27','0.27')
  Capex=@('145','150','145','130','115','100','90','80','75','70')
  Tax=@('0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16','0.16')
  SBC=@('0.105','0.102','0.098','0.094','0.091','0.088','0.085','0.083','0.081','0.080')
  Strategic=@('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
  Legal=@('1.27','1.27','6.27','1.27','1.27','1.27','1.27','1.27','1.27','1.27')
  DirectOCMargin=@('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')
  WCRate=(D '0.003'); G=(D '0.020')
}
$Cases['O5'] = @{
  Name='Regulatory Fragmentation'; Prob=(D '0.10'); FY27=(D '306'); AdsShare=(D '0.960'); DirectShare=(D '0.025'); RLShare=(D '0.015')
  DAP=@('0.020','0.015','0.010','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
  Imp=@('0.050','0.020','0.000','-0.010','0.000','0.010','0.010','0.010','0.010','0.010')
  Price=@('0','0.020','-0.030','-0.020','0.000','0.010','0.015','0.015','0.015','0.015')
  DirectG=@('0','0.25','0.20','0.15','0.12','0.10','0.08','0.06','0.05','0.04')
  RLG=@('0','0.10','0.08','0.06','0.05','0.04','0.03','0.03','0.02','0.02')
  OpMargin=@('0.29','0.26','0.23','0.24','0.26','0.28','0.29','0.30','0.31','0.31')
  Capex=@('150','160','155','145','130','115','105','95','90','85')
  Tax=@('0.17','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18')
  SBC=@('0.108','0.105','0.102','0.098','0.094','0.091','0.088','0.085','0.083','0.082')
  Strategic=@('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008')
  Legal=@('1.859','26.859','1.859','1.859','1.859','1.859','1.859','1.859','1.859','1.859')
  DirectOCMargin=@('-0.10','-0.10','-0.05','0.00','0.00','0.02','0.03','0.04','0.05','0.05')
  WCRate=(D '0.005'); G=(D '0.020')
}
$Cases['O6'] = @{
  Name='Funding Reset'; Prob=(D '0.01'); FY27=(D '313'); AdsShare=(D '0.960'); DirectShare=(D '0.025'); RLShare=(D '0.015')
  DAP=@('0.015','0.000','0','0','0','0','0','0','0','0')
  Imp=@('0.060','-0.020','0','0','0','0','0','0','0','0')
  Price=@('0','-0.030','0','0','0','0','0','0','0','0')
  DirectG=@('0','0.10','0','0','0','0','0','0','0','0')
  RLG=@('0','-0.10','0','0','0','0','0','0','0','0')
  OpMargin=@('0.25','0.15','0','0','0','0','0','0','0','0')
  Capex=@('175','220','0','0','0','0','0','0','0','0')
  Tax=@('0.16','0.16','0','0','0','0','0','0','0','0')
  SBC=@('0.12','0.12','0','0','0','0','0','0','0','0')
  Strategic=@('0.030','0.030','0','0','0','0','0','0','0','0')
  Legal=@('10','35','0','0','0','0','0','0','0','0')
  DirectOCMargin=@('-0.50','-0.50','0','0','0','0','0','0','0','0')
  WCRate=(D '0.005'); G=(D '0')
}

function DiscountValue($Flows, [decimal]$Terminal, [decimal]$Rate) {
  $df = [decimal]1
  $pv = [decimal]0
  for ($i=0; $i -lt $Flows.Count; $i++) {
    $df = $df * ([decimal]1 + $Rate)
    $pv = $pv + ([decimal]$Flows[$i] / $df)
  }
  if ($Terminal -ne [decimal]0) { $pv = $pv + ($Terminal / $df) }
  return $pv
}

$Results = @{}
$Order = @('O1','O2','O3','O4','O5','O6')

foreach ($id in $Order) {
  $c = $Cases[$id]
  $ads=@(); $direct=@(); $rl=@(); $rev=@(); $adGrowth=@(); $da=@(); $opinc=@(); $ni=@(); $capex=@(); $wc=@(); $strategic=@(); $legal=@(); $ocf=@(); $sbcexp=@(); $ppe=@(); $nwc=@(); $otherop=@(); $ic=@(); $directShare=@(); $directOC=@(); $pvflow=@(); $dfs=@()
  $q4Ads = $Q4Mid * $Q4AdsShare
  $q4Direct = $Q4Mid * $Q4DirectShare
  $q4RL = $Q4Mid * $Q4RLShare
  $ads += ($Q4Weight * $q4Ads) + ($FY27Weight * ([decimal]$c.FY27 * [decimal]$c.AdsShare))
  $direct += ($Q4Weight * $q4Direct) + ($FY27Weight * ([decimal]$c.FY27 * [decimal]$c.DirectShare))
  $rl += ($Q4Weight * $q4RL) + ($FY27Weight * ([decimal]$c.FY27 * [decimal]$c.RLShare))
  $rev += $ads[0] + $direct[0] + $rl[0]
  $adGrowth += ($ads[0] / $BaseAds) - [decimal]1
  $dap1=[decimal]$c.DAP[0]; $imp1=[decimal]$c.Imp[0]
  $c.Price[0] = (($ads[0] / $BaseAds) / (([decimal]1+$dap1)*([decimal]1+$imp1))) - [decimal]1
  for ($i=1; $i -lt 10; $i++) {
    $ag = (([decimal]1+[decimal]$c.DAP[$i]) * ([decimal]1+[decimal]$c.Imp[$i]) * ([decimal]1+[decimal]$c.Price[$i])) - [decimal]1
    $adGrowth += $ag
    $ads += $ads[$i-1] * ([decimal]1 + $ag)
    $direct += $direct[$i-1] * ([decimal]1 + [decimal]$c.DirectG[$i])
    $rl += $rl[$i-1] * ([decimal]1 + [decimal]$c.RLG[$i])
    $rev += $ads[$i] + $direct[$i] + $rl[$i]
  }
  $prevRev = $BaseAds + $BaseDirect + $BaseRL
  $prevDA = $BaseDA
  $prevPPE = $BasePPE
  $prevNWC = $BaseNWC
  $prevOther = $BaseOtherOp
  for ($i=0; $i -lt 10; $i++) {
    if ($id -eq 'O6' -and $i -ge 2) {
      $da += [decimal]0; $opinc += [decimal]0; $ni += [decimal]0; $capex += [decimal]0; $wc += [decimal]0; $strategic += [decimal]0; $legal += [decimal]0; $ocf += [decimal]0; $sbcexp += [decimal]0; $ppe += $prevPPE; $nwc += $prevNWC; $otherop += $prevOther; $ic += $MinCash+$prevNWC+$prevPPE+$prevOther; $directShare += [decimal]0; $directOC += [decimal]0
      continue
    }
    $cx = [decimal]$c.Capex[$i]
    $d = ($prevDA * [decimal]0.85) + ($cx * [decimal]0.06)
    $oi = $rev[$i] * [decimal]$c.OpMargin[$i]
    $pretax = $oi - $Interest
    $n = $pretax * ([decimal]1 - [decimal]$c.Tax[$i])
    $w = [decimal]$c.WCRate * ($rev[$i] - $prevRev)
    $s = $rev[$i] * [decimal]$c.Strategic[$i]
    $l = [decimal]$c.Legal[$i]
    $o = $n + $d - $cx - $w - $s - $l
    $newPPE = $prevPPE + $cx - $d
    $newNWC = $prevNWC + $w
    $newOther = $prevOther + $s
    $da += $d; $opinc += $oi; $ni += $n; $capex += $cx; $wc += $w; $strategic += $s; $legal += $l; $ocf += $o; $sbcexp += $rev[$i]*[decimal]$c.SBC[$i]; $ppe += $newPPE; $nwc += $newNWC; $otherop += $newOther; $ic += $MinCash+$newNWC+$newPPE+$newOther; $directShare += $direct[$i]/$rev[$i]
    $directOC += $direct[$i]*[decimal]$c.DirectOCMargin[$i]
    $prevRev=$rev[$i]; $prevDA=$d; $prevPPE=$newPPE; $prevNWC=$newNWC; $prevOther=$newOther
  }
  $terminalOCF=[decimal]0; $tv=[decimal]0; $preFadeTV=[decimal]0; $reinvRate=[decimal]0; $ronic=[decimal]0; $bsRonic=[decimal]0
  $runningDF=[decimal]1
  for ($i=0; $i -lt 10; $i++) { $runningDF=$runningDF*([decimal]1+$R); $dfs+=$runningDF; $pvflow+=$ocf[$i]/$runningDF }
  if ($id -ne 'O6') {
    $g=[decimal]$c.G
    $rev11=$rev[9]*([decimal]1+$g)
    $margin10=[decimal]$c.OpMargin[9]
    $tax10=[decimal]$c.Tax[9]
    $ni11=(($rev11*$margin10)-$Interest)*([decimal]1-$tax10)
    $da11=$rev11*($da[9]/$rev[9])
    $capex11=$rev11*($capex[9]/$rev[9])
    $wc11=[decimal]$c.WCRate*($rev11-$rev[9])
    $strat11=$rev11*[decimal]$c.Strategic[9]
    $terminalOCF=$ni11+$da11-$capex11-$wc11-$strat11
    $tv=$terminalOCF/($R-$g)
    $reinv=$capex11-$da11+$wc11+$strat11
    $reinvRate=$reinv/$ni11
    if ($reinvRate -ne [decimal]0) { $ronic=$g/$reinvRate }
    $deltaIC=$ic[9]-$ic[8]
    if ($deltaIC -ne [decimal]0) { $bsRonic=($ni[9]-$ni[8])/$deltaIC }
    $m3=[decimal]$c.OpMargin[2]; $t3=[decimal]$c.Tax[2]
    $niPF=(($rev11*$m3)-$Interest)*([decimal]1-$t3)
    $daPF=$rev11*($da[2]/$rev[2]); $capexPF=$rev11*($capex[2]/$rev[2]); $stratPF=$rev11*[decimal]$c.Strategic[2]
    $ocfPF=$niPF+$daPF-$capexPF-$wc11-$stratPF
    $preFadeTV=$ocfPF/($R-$g)
  }
  $operatingPV=DiscountValue $ocf $tv $R
  $equity=$operatingPV+$Excess
  $unfloored=$equity/$Shares
  $reported=$unfloored
  if ($reported -lt [decimal]0) { $reported=[decimal]0 }
  $lowTV=[decimal]0; $highTV=[decimal]0
  if ($terminalOCF -ne [decimal]0) {
    $lowTV=$terminalOCF/(([decimal]0.0819)-[decimal]$c.G)
    $highTV=$terminalOCF/(([decimal]0.1019)-[decimal]$c.G)
  }
  $lowPV=(DiscountValue $ocf $lowTV ([decimal]0.0819))+$Excess
  $highPV=(DiscountValue $ocf $highTV ([decimal]0.1019))+$Excess
  $preFadeEquity=(DiscountValue $ocf $preFadeTV $R)+$Excess
  $Results[$id]=@{Ads=$ads;Direct=$direct;RL=$rl;Rev=$rev;AdGrowth=$adGrowth;DA=$da;OpInc=$opinc;NI=$ni;Capex=$capex;WC=$wc;Strategic=$strategic;Legal=$legal;OCF=$ocf;SBC=$sbcexp;PPE=$ppe;NWC=$nwc;OtherOp=$otherop;IC=$ic;DirectShare=$directShare;DirectOC=$directOC;DF=$dfs;PVFlow=$pvflow;TerminalOCF=$terminalOCF;TV=$tv;ReinvRate=$reinvRate;RONIC=$ronic;BSRONIC=$bsRonic;OperatingPV=$operatingPV;Equity=$equity;Unfloored=$unfloored;Reported=$reported;LowPS=$lowPV/$Shares;HighPS=$highPV/$Shares;PreFadePS=$preFadeEquity/$Shares}
}

"CALCULATION CONTROL"
"Known test 1.10^2 = 1.21 (run separately); probabilities = " + (Num (($Cases['O1'].Prob)+($Cases['O2'].Prob)+($Cases['O3'].Prob)+($Cases['O4'].Prob)+($Cases['O5'].Prob)+($Cases['O6'].Prob)))
foreach ($id in $Order) {
  $c=$Cases[$id]; $x=$Results[$id]
  ""
  "## $id $($c.Name)"
  "|P|End|DAP %|Imp/user %|Price/ad %|Ad revenue|Direct revenue|RL revenue|Total revenue|Ad growth %|"
  "|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|"
  for ($i=0;$i -lt 10;$i++) {
    if ($id -eq 'O6' -and $i -ge 2) { "|$($i+1)|$($Dates[$i])|RESET|RESET|RESET|RESET|RESET|RESET|RESET|RESET|" }
    else { "|$($i+1)|$($Dates[$i])|$(Pct ([decimal]$c.DAP[$i]))|$(Pct ([decimal]$c.Imp[$i]))|$(Pct ([decimal]$c.Price[$i]))|$(Num $x.Ads[$i])|$(Num $x.Direct[$i])|$(Num $x.RL[$i])|$(Num $x.Rev[$i])|$(Pct $x.AdGrowth[$i])|" }
  }
  ""
  "|P|Op margin|Op income|Interest|Tax %|Net income common|D&A|Capex|WC invest.|Strategic reinvest.|Legal cash|Owner cash|OC margin|SBC expense|DF|PV owner cash|"
  "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
  for ($i=0;$i -lt 10;$i++) {
    if ($id -eq 'O6' -and $i -ge 2) { "|$($i+1)|RESET|NA|NA|NA|NA|NA|NA|NA|NA|NA|NA|NA|NA|$(Num $x.DF[$i])|0.00|" }
    else { "|$($i+1)|$(Pct ([decimal]$c.OpMargin[$i]))|$(Num $x.OpInc[$i])|$(Num $Interest)|$(Pct ([decimal]$c.Tax[$i]))|$(Num $x.NI[$i])|$(Num $x.DA[$i])|$(Num $x.Capex[$i])|$(Num $x.WC[$i])|$(Num $x.Strategic[$i])|$(Num $x.Legal[$i])|$(Num $x.OCF[$i])|$(Pct ($x.OCF[$i]/$x.Rev[$i]))|$(Num $x.SBC[$i])|$(Num $x.DF[$i])|$(Num $x.PVFlow[$i])|" }
  }
  ""
  "|P|Minimum cash|NWC|Net PP&E|Other op capital|Operating invested capital|Debt|Owner distribution/(funding)|"
  "|---:|---:|---:|---:|---:|---:|---:|---:|"
  for ($i=0;$i -lt 10;$i++) { "|$($i+1)|$(Num $MinCash)|$(Num $x.NWC[$i])|$(Num $x.PPE[$i])|$(Num $x.OtherOp[$i])|$(Num $x.IC[$i])|$(Num $Debt)|$(Num $x.OCF[$i])|" }
  ""
  if ($id -ne 'O6') {
    "Terminal OCF P11=$(Num $x.TerminalOCF); TV=$(Num $x.TV); reinvestment rate=$(Pct $x.ReinvRate); g/RR=$(Pct $x.RONIC); balance-sheet incremental return=$(Pct $x.BSRONIC)."
  } else { "Reset at P2; common recovery judgment = 0." }
  "Operating PV=$(Num $x.OperatingPV); excess assets=$(Num $Excess); equity=$(Num $x.Equity); unfloored PS=$(PerShare $x.Unfloored); reported PS=$(PerShare $x.Reported); r-100bp=$(PerShare $x.LowPS); r+100bp=$(PerShare $x.HighPS); pre-fade ratios PS=$(PerShare $x.PreFadePS)."
}

""
"OUTCOME TABLE"
"|ID|Name|Probability|Per-share value|"
"|---|---|---:|---:|"
$weighted=[decimal]0
foreach ($id in $Order) { $c=$Cases[$id];$x=$Results[$id];$weighted=$weighted+([decimal]$c.Prob*$x.Reported); "|$id|$($c.Name)|$(Pct ([decimal]$c.Prob))|$(PerShare $x.Reported)|" }
"Scenario value=$(PerShare $weighted)"
