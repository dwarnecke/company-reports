$ErrorActionPreference = 'Stop'

# CLX model-stage calculation ledger. All monetary amounts are USD millions.
$r = [decimal]0.0918
$shares = [decimal]121.288005
$excessCash = [decimal]18
$taxRate = [decimal]0.23
$nciRate = [decimal]0.002
$owcRate = [decimal]0.015
$filedOWC = [decimal]81
$openingOWC = ([decimal]3308 + [decimal]1787 + [decimal]1123 + [decimal]1113) * $owcRate
$openingPPE = [decimal]1512
$filedIC = [decimal]5194
$openingIC = $filedIC + ($openingOWC - $filedOWC)
$historyROIC = ([decimal]1030 * ([decimal]1 - $taxRate)) / $filedIC

$base = @{
  HW = [decimal]3308
  HH = [decimal]1787
  LS = [decimal]1123
  IN = [decimal]1113
}

function D([string]$x) { return [decimal]$x }

function A([string[]]$x) {
  $a = @()
  foreach ($v in $x) { $a += [decimal]$v }
  return ,$a
}

$cfg = @{}

$cfg.H = @{
  Name='Hygiene Platform'; Prob=D '0.24'; G=D '0.02'
  HW=A @('0.09','0.07','0.07','0.06','0.05','0.045','0.04','0.035','0.03','0.02')
  HH=A @('0.02','0.02','0.025','0.025','0.023','0.022','0.021','0.02','0.02','0.02')
  LS=A @('0.02','0.02','0.025','0.025','0.023','0.022','0.021','0.02','0.02','0.02')
  IN=A @('0.03','0.03','0.03','0.03','0.028','0.025','0.023','0.022','0.021','0.02')
  GM=A @('0.425','0.435','0.442','0.448','0.452','0.454','0.455','0.455','0.454','0.454')
  SGA=A @('0.158','0.155','0.152','0.150','0.148','0.148','0.148','0.148','0.148','0.148')
  AD=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
  RD=A @('0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017')
  DA=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.034','0.033','0.033')
  CAP=A @('0.034','0.033','0.032','0.032','0.031','0.031','0.031','0.031','0.031','0.031')
  CHG=A @('0','0','0','0','0','0','0','0','0','0')
  INT=A @('210','210','210','210','210','210','210','210','210','210')
}

$cfg.S = @{
  Name='Core Stability'; Prob=D '0.38'; G=D '0.02'
  HW=A @('0.06','0.04','0.04','0.035','0.03','0.025','0.023','0.022','0.021','0.02')
  HH=A @('0.02','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.02')
  LS=A @('0.02','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.02')
  IN=A @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')
  GM=A @('0.420','0.425','0.430','0.434','0.436','0.437','0.438','0.438','0.438','0.438')
  SGA=A @('0.160','0.157','0.155','0.153','0.152','0.152','0.152','0.152','0.152','0.152')
  AD=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
  RD=A @('0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017')
  DA=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.034','0.033','0.033')
  CAP=A @('0.032','0.031','0.031','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
  CHG=A @('0','0','0','0','0','0','0','0','0','0')
  INT=A @('210','210','210','210','210','210','210','210','210','210')
}

$cfg.G = @{
  Name='GOJO Drag'; Prob=D '0.12'; G=D '0.018'
  HW=A @('0.03','0.01','0.01','0.015','0.015','0.018','0.018','0.018','0.018','0.018')
  HH=A @('0.02','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.018')
  LS=A @('0.02','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.018')
  IN=A @('0.02','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.018')
  GM=A @('0.415','0.413','0.415','0.420','0.423','0.425','0.427','0.429','0.430','0.430')
  SGA=A @('0.165','0.165','0.163','0.160','0.158','0.158','0.158','0.158','0.158','0.158')
  AD=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
  RD=A @('0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017')
  DA=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.034','0.033','0.033')
  CAP=A @('0.032','0.031','0.031','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
  CHG=A @('0.005','0.004','0.003','0.002','0','0','0','0','0','0')
  INT=A @('210','210','210','210','210','210','210','210','210','210')
}

$cfg.E = @{
  Name='Brand Erosion'; Prob=D '0.17'; G=D '0.01'
  HW=A @('0.05','0.03','0.02','0.02','0.02','0.02','0.018','0.015','0.012','0.01')
  HH=A @('-0.01','-0.02','-0.02','-0.015','-0.01','-0.005','0','0','0.005','0.01')
  LS=A @('-0.01','-0.02','-0.02','-0.015','-0.01','-0.005','0','0','0.005','0.01')
  IN=A @('0.01','0','0','0.005','0.005','0.01','0.01','0.01','0.01','0.01')
  GM=A @('0.410','0.405','0.400','0.398','0.395','0.397','0.400','0.402','0.405','0.405')
  SGA=A @('0.162','0.162','0.162','0.161','0.160','0.160','0.160','0.160','0.160','0.160')
  AD=A @('0.105','0.107','0.110','0.110','0.110','0.110','0.108','0.108','0.107','0.107')
  RD=A @('0.018','0.018','0.018','0.018','0.018','0.018','0.018','0.018','0.018','0.018')
  DA=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.034','0.033','0.033')
  CAP=A @('0.028','0.027','0.027','0.027','0.027','0.027','0.027','0.027','0.027','0.027')
  CHG=A @('0','0','0','0','0','0','0','0','0','0')
  INT=A @('210','210','210','210','210','210','210','210','210','210')
}

$cfg.P = @{
  Name='Portfolio Reset'; Prob=D '0.07'; G=D '0.02'
  HW=A @('0.06','0.04','0.04','0.03','0.03','0.025','0.023','0.022','0.021','0.02')
  HH=A @('0.02','0.015','0.015','0','0','0','0','0','0','0')
  LS=A @('0.02','0.015','0.015','0.01','0.015','0.018','0.018','0.019','0.02','0.02')
  IN=A @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')
  GM=A @('0.420','0.425','0.425','0.400','0.410','0.420','0.425','0.430','0.435','0.435')
  SGA=A @('0.160','0.157','0.155','0.170','0.165','0.160','0.157','0.155','0.153','0.153')
  AD=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
  RD=A @('0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017','0.017')
  DA=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.034','0.033','0.033')
  CAP=A @('0.032','0.031','0.031','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
  CHG=A @('0','0','0.010','0','0','0','0','0','0','0')
  INT=A @('210','210','210','210','210','210','210','210','210','210')
}

$cfg.F = @{
  Name='Financial Restructuring'; Prob=D '0.02'; G=D '0'
  HW=A @('0.03','-0.05','-0.10','0','0','0','0','0','0','0')
  HH=A @('-0.02','-0.07','-0.10','0','0','0','0','0','0','0')
  LS=A @('-0.02','-0.07','-0.10','0','0','0','0','0','0','0')
  IN=A @('0','-0.03','-0.10','0','0','0','0','0','0','0')
  GM=A @('0.380','0.340','0.300','0','0','0','0','0','0','0')
  SGA=A @('0.170','0.180','0.200','0','0','0','0','0','0','0')
  AD=A @('0.100','0.090','0.070','0','0','0','0','0','0','0')
  RD=A @('0.017','0.015','0.010','0','0','0','0','0','0','0')
  DA=A @('0.040','0.038','0.035','0','0','0','0','0','0','0')
  CAP=A @('0.025','0.020','0.015','0','0','0','0','0','0','0')
  CHG=A @('0.010','0.020','0.030','0','0','0','0','0','0','0')
  INT=A @('210','250','350','0','0','0','0','0','0','0')
}

$results = @{}

foreach ($id in @('H','S','G','E','P','F')) {
  $c = $cfg[$id]
  $rows = @()
  $hw = $base.HW; $hh = $base.HH; $ls = $base.LS; $inn = $base.IN
  $prevOWC = $openingOWC
  $prevPPE = $openingPPE
  $prevIC = $openingIC
  $discount = [decimal]1
  $pvFlows = [decimal]0
  $txn = [decimal]0

  for ($t=1; $t -le 10; $t++) {
    $i = $t - 1
    if (($id -eq 'F') -and ($t -gt 3)) {
      $rows += [pscustomobject]@{T=$t;HW=0;HH=0;LS=0;IN=0;Rev=0;Growth=0;GM=0;EBIT=0;Interest=0;Tax=0;GAAPNI=0;NormNI=0;DA=0;Capex=0;OWC=0;WCInv=0;OtherReinv=0;OwnerCash=0;Receipt=0;NOPAT=0;PPE=0;OtherOp=0;IC=0;SBC=0;Impair=0}
      continue
    }

    $priorRev = $hw + $hh + $ls + $inn
    $hw = $hw * ([decimal]1 + $c.HW[$i])
    if (($id -eq 'P') -and ($t -eq 4)) { $hh = [decimal]0 } else { $hh = $hh * ([decimal]1 + $c.HH[$i]) }
    $ls = $ls * ([decimal]1 + $c.LS[$i])
    $inn = $inn * ([decimal]1 + $c.IN[$i])
    $rev = $hw + $hh + $ls + $inn
    $growth = ($rev / $priorRev) - [decimal]1
    $gross = $rev * $c.GM[$i]
    $sga = $rev * $c.SGA[$i]
    $ad = $rev * $c.AD[$i]
    $rd = $rev * $c.RD[$i]
    $recurringCharge = $rev * $c.CHG[$i]
    $impair = [decimal]0
    if (($id -eq 'G') -and ($t -eq 3)) { $impair = [decimal]443.25 }
    $normalizedEBIT = $gross - $sga - $ad - $rd - $recurringCharge
    $gaapEBIT = $normalizedEBIT - $impair
    $interest = $c.INT[$i]
    $taxablePBT = $normalizedEBIT - $interest
    if ($taxablePBT -gt 0) { $tax = $taxablePBT * $taxRate } else { $tax = [decimal]0 }
    $nci = $rev * $nciRate
    $gaapNI = $gaapEBIT - $interest - $tax - $nci
    $normNI = $gaapNI + $impair
    $nopat = $normalizedEBIT * ([decimal]1 - $taxRate)
    $da = $rev * $c.DA[$i]
    $capex = $rev * $c.CAP[$i]
    $owc = $rev * $owcRate
    $wcInv = $owc - $prevOWC
    $baseNetReinv = $capex - $da + $wcInv
    $otherReinv = [decimal]0
    if (($id -ne 'F') -and ($t -ge 6)) {
      $fadeFraction = [decimal]($t - 5) / [decimal]5
      $desiredNetReinv = $nopat * ($c.G / $r) * $fadeFraction
      if ($desiredNetReinv -gt $baseNetReinv) { $otherReinv = $desiredNetReinv - $baseNetReinv }
    }
    $ownerCash = $normNI + $da - $capex - $wcInv - $otherReinv
    $receipt = $ownerCash
    if (($id -eq 'P') -and ($t -eq 3)) {
      # Representative non-distressed sale: 8x 8% owner cash, less 20% tax/stranded-cost haircut.
      $txn = $hh * [decimal]0.08 * [decimal]8 * [decimal]0.80
      $receipt += $txn
    }

    $ppeDep = $rev * [decimal]0.032
    if ($ppeDep -gt $da) { $ppeDep = $da }
    $disposedPPE = [decimal]0
    $disposedIC = [decimal]0
    if (($id -eq 'P') -and ($t -eq 4)) { $disposedPPE = [decimal]350; $disposedIC = [decimal]800 }
    $ppe = $prevPPE + $capex - $ppeDep - $disposedPPE
    $ic = $prevIC + $baseNetReinv + $otherReinv - $disposedIC - $impair
    $otherOp = $ic - $owc - $ppe
    $sbc = $rev * [decimal]0.008

    $discount = $discount * ([decimal]1 + $r)
    $pvFlows += $receipt / $discount

    $rows += [pscustomobject]@{T=$t;HW=$hw;HH=$hh;LS=$ls;IN=$inn;Rev=$rev;Growth=$growth;GM=$c.GM[$i];EBIT=$gaapEBIT;Interest=$interest;Tax=$tax;GAAPNI=$gaapNI;NormNI=$normNI;DA=$da;Capex=$capex;OWC=$owc;WCInv=$wcInv;OtherReinv=$otherReinv;OwnerCash=$ownerCash;Receipt=$receipt;NOPAT=$nopat;PPE=$ppe;OtherOp=$otherOp;IC=$ic;SBC=$sbc;Impair=$impair}
    $prevOWC = $owc; $prevPPE = $ppe; $prevIC = $ic
  }

  $tv = [decimal]0
  $pvTV = [decimal]0
  if ($id -ne 'F') {
    $last = $rows[9]
    $tv = $last.OwnerCash * ([decimal]1 + $c.G) / ($r - $c.G)
    $df10 = [decimal]1
    1..10 | ForEach-Object { $df10 = $df10 * ([decimal]1 + $r) }
    $pvTV = $tv / $df10
  }
  $equityUnfloored = $pvFlows + $pvTV
  if ($id -ne 'F') { $equityUnfloored += $excessCash }
  $perShareUnfloored = $equityUnfloored / $shares
  if ($perShareUnfloored -lt 0) { $perShare = [decimal]0 } else { $perShare = $perShareUnfloored }

  $sens = @{}
  foreach ($sr in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
    $df = [decimal]1; $pv=[decimal]0
    foreach ($row in $rows) {
      if ($row.T -le 10) { $df=$df*([decimal]1+$sr); $pv += $row.Receipt/$df }
    }
    if ($id -ne 'F') {
      $stv = $rows[9].OwnerCash * ([decimal]1+$c.G) / ($sr-$c.G)
      $pv += $stv/$df + $excessCash
    }
    $sv = $pv/$shares
    if ($sv -lt 0) { $sv=[decimal]0 }
    $sens[($sr.ToString())]=$sv
  }

  $noFade = [decimal]0
  $dfNF = [decimal]1
  $revNF = [decimal]0
  $ocfNF = [decimal]0
  $g5 = [decimal]0
  $m5 = [decimal]0
  for ($t=1; $t -le 10; $t++) {
    $dfNF = $dfNF * ([decimal]1+$r)
    if (($t -le 5) -or ($id -eq 'F')) {
      $nfReceipt = $rows[$t-1].Receipt
      if ($t -eq 5) {
        $revNF = $rows[4].Rev
        $g5 = $rows[4].Growth
        if ($revNF -ne 0) { $m5 = $rows[4].OwnerCash/$revNF }
      }
    } else {
      $revNF = $revNF * ([decimal]1+$g5)
      $ocfNF = $revNF * $m5
      $nfReceipt = $ocfNF
    }
    $noFade += $nfReceipt/$dfNF
  }
  if ($id -ne 'F') {
    $tvNF = $ocfNF*([decimal]1+$c.G)/($r-$c.G)
    $noFade += $tvNF/$dfNF + $excessCash
  }
  $noFadePS = $noFade/$shares
  if ($noFadePS -lt 0) { $noFadePS=[decimal]0 }

  $termRate=[decimal]0; $impliedRONIC=[decimal]0; $bsRONIC=[decimal]0
  if ($id -ne 'F') {
    $netReinv10 = $rows[9].Capex-$rows[9].DA+$rows[9].WCInv+$rows[9].OtherReinv
    if ($rows[9].NOPAT -ne 0) { $termRate=$netReinv10/$rows[9].NOPAT }
    if ($termRate -ne 0) { $impliedRONIC=$c.G/$termRate }
    $deltaIC=$rows[9].IC-$rows[8].IC
    if ($deltaIC -ne 0) { $bsRONIC=($rows[9].NOPAT-$rows[8].NOPAT)/$deltaIC }
  }
  $results[$id]=@{Rows=$rows;TV=$tv;PVFlows=$pvFlows;PVTV=$pvTV;Equity=$equityUnfloored;Unfloored=$perShareUnfloored;PS=$perShare;Sens=$sens;NoFade=$noFadePS;Txn=$txn;TermRate=$termRate;RONIC=$impliedRONIC;BSRONIC=$bsRONIC}
}

"CHECK|probability=" + (($cfg.H.Prob+$cfg.S.Prob+$cfg.G.Prob+$cfg.E.Prob+$cfg.P.Prob+$cfg.F.Prob).ToString())
"CHECK|historyROIC=" + $historyROIC.ToString()
$q1Weight = [decimal]1429 / [decimal]6720
$q2Weight = [decimal]1673 / [decimal]6720
$earlyFY28Weight = $q1Weight + $q2Weight / [decimal]3
$remainingFY27Weight = [decimal]1 - $earlyFY28Weight
$fy27Assumption = @{H=[decimal]'7627.2';S=[decimal]'7593.6';G=[decimal]'7550';E=[decimal]'7500';P=[decimal]'7593.6';F=[decimal]'7400'}
"STUB|remainingFY27=$remainingFY27Weight|earlyFY28=$earlyFY28Weight"
foreach ($id in @('H','S','G','E','P','F')) {
  $p1Revenue = $results[$id].Rows[0].Rev
  $fy28Assumption = ($p1Revenue - $remainingFY27Weight*$fy27Assumption[$id]) / $earlyFY28Weight
  "STUB|$id|FY27=$($fy27Assumption[$id])|FY28=$fy28Assumption|P1=$p1Revenue"
}
"SUMMARY"
foreach ($id in @('H','S','G','E','P','F')) {
  $z=$results[$id]
  $s=$z.Sens
  "{0}|{1}|prob={2}|PVflows={3:N2}|PVTV={4:N2}|equity={5:N2}|unflooredPS={6:N2}|PS={7:N2}|r-100={8:N2}|r+100={9:N2}|nofade={10:N2}|txn={11:N2}|termRR={12:P4}|RONIC={13:P4}|BSRONIC={14:P4}" -f $id,$cfg[$id].Name,$cfg[$id].Prob,$z.PVFlows,$z.PVTV,$z.Equity,$z.Unfloored,$z.PS,$s['0.0818'],$s['0.1018'],$z.NoFade,$z.Txn,$z.TermRate,$z.RONIC,$z.BSRONIC
}

foreach ($id in @('H','S','G','E','P','F')) {
  "SCHEDULE|$id|"+$cfg[$id].Name
  "P|HW|HH|LS|Intl|Revenue|Growth|GM|GAAP_EBIT|Interest|Tax|GAAP_NI|Norm_NI|DA|Capex|WC_inv|Other_reinv|Owner_cash|Receipt|NOPAT|SBC"
  foreach ($x in $results[$id].Rows) {
    "{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:P2}|{7:P2}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}" -f $x.T,$x.HW,$x.HH,$x.LS,$x.IN,$x.Rev,$x.Growth,$x.GM,$x.EBIT,$x.Interest,$x.Tax,$x.GAAPNI,$x.NormNI,$x.DA,$x.Capex,$x.WCInv,$x.OtherReinv,$x.OwnerCash,$x.Receipt,$x.NOPAT,$x.SBC
  }
  "BALANCE|$id"
  "P|OWC|PPE_net|Other_operating_capital|Invested_capital"
  foreach ($x in $results[$id].Rows) {
    "{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}" -f $x.T,$x.OWC,$x.PPE,$x.OtherOp,$x.IC
  }
}

"WEIGHTED"
$weighted=[decimal]0
foreach ($id in @('H','S','G','E','P','F')) { $weighted += $cfg[$id].Prob*$results[$id].PS }
"scenario_value_per_share=" + ('{0:N2}' -f $weighted)
