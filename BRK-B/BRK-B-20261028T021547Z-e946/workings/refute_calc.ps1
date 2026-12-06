$ErrorActionPreference = 'Stop'

# BRK.B refute-stage audit. Dollars are millions. Decimal arithmetic only;
# discount factors are formed by repeated multiplication.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
"KNOWN 100/1.10={0:F12}" -f $known

# Rebuild the filed TTM bridge from the three reported amounts.
$baseline = [ordered]@{
  Revenue = @([decimal]371444,[decimal]195483,[decimal]182240)
  NetIncome = @([decimal]66968,[decimal]35773,[decimal]16973)
  DA = @([decimal]13476,[decimal]7116,[decimal]6594)
  Capex = @([decimal]20927,[decimal]10631,[decimal]9139)
  WCInvestment = @([decimal]-2355,[decimal]886,[decimal]4463)
}
foreach ($k in $baseline.Keys) {
  $v = $baseline[$k]
  $ttm = $v[0] + $v[1] - $v[2]
  "BASELINE {0}: {1}+{2}-{3}={4}" -f $k,$v[0],$v[1],$v[2],$ttm
}

# Load the model's unrounded schedules, discard its valuation output, and
# value those cash flows again with an independent DCF loop.
. .\calc_model.ps1 *> $null

$auditR = [decimal]0.0919
$auditShares = [decimal]2140.710161
$auditExcess = [decimal]322430

function Audit-DCF([decimal[]]$flows,[decimal]$g,[bool]$addExcess) {
  $fac = [decimal]1
  $pv = [decimal]0
  foreach ($flow in $flows) {
    $fac = $fac * ([decimal]1 + $auditR)
    $pv = $pv + ($flow / $fac)
  }
  $tv = [decimal]0
  if ($g -gt 0) {
    $tv = $flows[9] * ([decimal]1 + $g) / ($auditR - $g)
    $pv = $pv + ($tv / $fac)
  }
  if ($addExcess) { $pv = $pv + $auditExcess }
  return $pv / $auditShares
}

$probTotal = [decimal]0
$weightedAudit = [decimal]0
foreach ($m in $models) {
  $probTotal += [decimal]$m.S.Prob
  if ($m.S.Id -eq 'O1') {
    $v = [decimal]0
  } else {
    $v = Audit-DCF $m.OCF ([decimal]$m.S.G) $true
  }
  $weightedAudit += [decimal]$m.S.Prob * $v
  "AUDIT {0}: modeled={1:F8}; recomputed={2:F8}; difference={3:F12}" -f $m.S.Id,$m.PerShare,$v,($v-$m.PerShare)
}
"PROBABILITY TOTAL={0:F12}" -f $probTotal
"WEIGHTED RECOMPUTED={0:F8}" -f $weightedAudit

# Correct O6: the model says PCC's time-boxed advantage receives no credit
# after P7. Fade manufacturing and service/retail after-tax margins from the
# P7 levels (15.0%, 3.9%) to the O7 terminal levels (13.0%, 3.2%) by P10.
$o6 = $models | Where-Object { $_.S.Id -eq 'O6' }
$correctMfg = @([decimal]0.1433333333333333333333333333,[decimal]0.1366666666666666666666666667,[decimal]0.13)
$correctSvc = @([decimal]0.0366666666666666666666666667,[decimal]0.0343333333333333333333333333,[decimal]0.032)
$correctedFlows = @($o6.OCF | ForEach-Object { [decimal]$_ })
$correctedNI = @($o6.NI | ForEach-Object { [decimal]$_ })
$correction = @()
foreach ($j in 0..2) {
  $i = $j + 7
  $mfgDelta = $o6.Rev.Manufacturing[$i] * ($o6.S.Margin.Manufacturing[$i] - $correctMfg[$j])
  $svcDelta = $o6.Rev.ServiceRetail[$i] * ($o6.S.Margin.ServiceRetail[$i] - $correctSvc[$j])
  $correction += ($mfgDelta + $svcDelta)
  $correctedNI[$i] = $correctedNI[$i] - $correction[$j]
  $correctedFlows[$i] = $correctedFlows[$i] - $correction[$j]
  "O6 CORRECTION P{0}: mfg={1:F6}; service={2:F6}; total={3:F6}; corrected OCF={4:F6}" -f ($i+1),$mfgDelta,$svcDelta,$correction[$j],$correctedFlows[$i]
}
$o6Corrected = Audit-DCF $correctedFlows ([decimal]$o6.S.G) $true
$o6Effect = $o6Corrected - [decimal]$o6.PerShare
$weightedCorrected = $weightedAudit + ([decimal]$o6.S.Prob * $o6Effect)
"O6 CORRECTED value={0:F8}; effect={1:F8}; corrected weighted={2:F8}; weighted effect={3:F8}" -f $o6Corrected,$o6Effect,$weightedCorrected,($weightedCorrected-$weightedAudit)
"O6 CORRECTED P10 margin={0:P8}" -f ($correctedFlows[9]/$o6.TotalRev[9])
$fac=[decimal]1;$pvExplicit=[decimal]0
for($i=0;$i -lt 10;$i++){
  $fac=$fac*([decimal]1+$auditR)
  $pvExplicit+=$correctedFlows[$i]/$fac
  if($i -ge 7){
    "O6 CORRECTED P{0}: revenue={1:F6}; NI={2:F6}; DA={3:F6}; capex={4:F6}; WC={5:F6}; other={6:F6}; OCF={7:F6}; PV={8:F6}" -f ($i+1),$o6.TotalRev[$i],$correctedNI[$i],$o6.DA[$i],$o6.Cap[$i],$o6.WC[$i],$o6.Other[$i],$correctedFlows[$i],($correctedFlows[$i]/$fac)
  }
}
$correctedTV=$correctedFlows[9]*([decimal]1+$o6.S.G)/($auditR-$o6.S.G)
$correctedPVTV=$correctedTV/$fac
"O6 CORRECTED totals: PV explicit={0:F6}; TV10={1:F6}; PVTV={2:F6}; excess={3:F6}; equity={4:F6}" -f $pvExplicit,$correctedTV,$correctedPVTV,$auditExcess,($pvExplicit+$correctedPVTV+$auditExcess)

# Recompute the terminal return on new invested capital on NOPAT. TTM
# interest = 5,069 + 2,636 - 2,510 = 5,195; constant nominal debt implies
# constant nominal interest for this check. NOPAT = NI + interest*(1-tax).
$ttmInterest = [decimal]5069 + [decimal]2636 - [decimal]2510
"TTM INTEREST=5069+2636-2510={0}" -f $ttmInterest
foreach ($m in $models | Where-Object { $_.S.Id -ne 'O1' }) {
  $i = 9
  $ni10 = [decimal]$m.NI[$i]
  if ($m.S.Id -eq 'O6') { $ni10 = $correctedNI[$i] }
  $nopat = $ni10 + $ttmInterest * ([decimal]1 - [decimal]$m.S.Tax[$i])
  $reinvest = [decimal]$m.Cap[$i] - [decimal]$m.DA[$i] + [decimal]$m.WC[$i] + [decimal]$m.Other[$i]
  $rate = $reinvest / $nopat
  $ronic = [decimal]$m.S.G / $rate
  "NOPAT {0}: NI={1:F6}; NOPAT={2:F6}; reinvest={3:F6}; rate={4:P8}; RONIC={5:P8}" -f $m.S.Id,$ni10,$nopat,$reinvest,$rate,$ronic
}

# Quantify the unsupported excess-cash assumption. Removing all $322,430 is
# a conservative bound, not an estimate of the undisclosed operating reserve.
$perShareExcess = $auditExcess / $auditShares
$weightedExcessBound = -$perShareExcess * ([decimal]1 - [decimal]0.01)
"EXCESS bound per operating outcome={0:F8}; weighted={1:F8}" -f (-$perShareExcess),$weightedExcessBound

# Opening operating balance sheet identity and roll-forward checks.
"OPENING IC=747910+128599-329230+6800={0}" -f ([decimal]747910+[decimal]128599-[decimal]329230+[decimal]6800)
foreach ($m in $models | Where-Object { $_.S.Id -ne 'O1' }) {
  $maxIdentity = [decimal]0
  $maxRoll = [decimal]0
  for ($i=0; $i -lt 10; $i++) {
    $identity = [decimal]$m.IC[$i] - ([decimal]$m.OpEq[$i] + [decimal]128599)
    if ($identity -lt 0) { $identity = -$identity }
    if ($identity -gt $maxIdentity) { $maxIdentity = $identity }
    $prior = if ($i -eq 0) { [decimal]554079 } else { [decimal]$m.IC[$i-1] }
    $roll = [decimal]$m.IC[$i] - ($prior + [decimal]$m.Cap[$i] - [decimal]$m.DA[$i] + [decimal]$m.WC[$i] + [decimal]$m.Other[$i])
    if ($roll -lt 0) { $roll = -$roll }
    if ($roll -gt $maxRoll) { $maxRoll = $roll }
  }
  "BALANCE {0}: max identity diff={1:F12}; max roll diff={2:F12}" -f $m.S.Id,$maxIdentity,$maxRoll
}

# Correct the stated P7-ratio sensitivity: the prior calculation held NI,
# D&A and capex ratios but silently faded P7 other reinvestment to zero.
foreach ($m in $models | Where-Object { $_.S.Id -ne 'O1' }) {
  $rev7 = [decimal]$m.TotalRev[6]
  $rev10 = [decimal]$m.TotalRev[9]
  $niMargin7 = [decimal]$m.NI[6] / $rev7
  if ($m.S.Id -eq 'O6') {
    # P7 is before the applied O6 margin correction, so it is unchanged.
    $niMargin7 = [decimal]$m.NI[6] / $rev7
  }
  $otherRatio7 = [decimal]$m.Other[6] / $rev7
  $preFlow = $rev10*$niMargin7 + $rev10*[decimal]$m.S.DA[6] - $rev10*[decimal]$m.S.Cap[6] - $rev10*[decimal]$m.S.G*[decimal]0.05 - $rev10*$otherRatio7
  $flows = @($m.OCF | ForEach-Object { [decimal]$_ })
  if ($m.S.Id -eq 'O6') { $flows = @($correctedFlows | ForEach-Object { [decimal]$_ }) }
  # Preserve the explicit P1-P10 flow PV and replace only terminal cash.
  $fac=[decimal]1;$pv=[decimal]0
  foreach($flow in $flows){$fac=$fac*([decimal]1+$auditR);$pv+=$flow/$fac}
  $tv=$preFlow*([decimal]1+[decimal]$m.S.G)/($auditR-[decimal]$m.S.G)
  $value=($pv+$tv/$fac+$auditExcess)/$auditShares
  "P7 SENS {0}: reported={1:F8}; corrected={2:F8}; difference={3:F8}; held other ratio={4:P8}" -f $m.S.Id,$m.PreFade,$value,($value-$m.PreFade),$otherRatio7
}

# Joint non-applied sensitivity: extra operating reserve above $30bn and
# marginal working-capital rate. These are alternative judgments, not facts.
foreach ($wcAlt in @([decimal]0,[decimal]0.05,[decimal]0.10)) {
  foreach ($extraReserve in @([decimal]0,[decimal]50000,[decimal]100000,[decimal]150000)) {
    $weighted=[decimal]0
    foreach($m in $models) {
      if($m.S.Id -eq 'O1') { continue }
      $flows=@($m.OCF | ForEach-Object { [decimal]$_ })
      if($m.S.Id -eq 'O6'){$flows=@($correctedFlows | ForEach-Object { [decimal]$_ })}
      for($i=0;$i -lt 10;$i++){
        # Current OCF subtracts WC at 5%; reverse and apply alternative.
        $flows[$i]=$flows[$i]+[decimal]$m.WC[$i]-([decimal]$m.WC[$i]*$wcAlt/[decimal]0.05)
      }
      $fac=[decimal]1;$pv=[decimal]0
      foreach($f in $flows){$fac=$fac*([decimal]1+$auditR);$pv+=$f/$fac}
      $tv=$flows[9]*([decimal]1+[decimal]$m.S.G)/($auditR-[decimal]$m.S.G)
      $ex=[decimal]$auditExcess-$extraReserve
      if($ex -lt 0){$ex=[decimal]0}
      $value=($pv+$tv/$fac+$ex)/$auditShares
      $weighted+=[decimal]$m.S.Prob*$value
    }
    "JOINT wc={0:P0}; extraReserve={1}; weighted={2:F8}" -f $wcAlt,$extraReserve,$weighted
  }
}

# O5 partition-test impairment must also appear in invested capital. Treat the
# disclosed test percentages as cumulative economic write-downs; owner cash is
# unchanged because deployment cash was already deducted when spent.
$o5=$models | Where-Object { $_.S.Id -eq 'O5' }
$deployed=[decimal]65851
$impShares=@([decimal]0.046,[decimal]0.076,[decimal]0.121)
foreach($j in 0..2){
  $i=$j+7
  $cumImp=$deployed*$impShares[$j]
  "O5 IMPAIRMENT P{0}: cumulative={1:F6}; other assets={2:F6}; IC={3:F6}; op equity={4:F6}" -f ($i+1),$cumImp,([decimal]$o5.OtherBS[$i]-$cumImp),([decimal]$o5.IC[$i]-$cumImp),([decimal]$o5.OpEq[$i]-$cumImp)
}

# Per-outcome marginal-WC sensitivity around the applied 5% judgment.
foreach($m in $models | Where-Object { $_.S.Id -ne 'O1' }){
  $baseFlows=@($m.OCF | ForEach-Object {[decimal]$_})
  if($m.S.Id -eq 'O6'){$baseFlows=@($correctedFlows | ForEach-Object {[decimal]$_})}
  $base=Audit-DCF $baseFlows ([decimal]$m.S.G) $true
  $pieces=@()
  foreach($wcAlt in @([decimal]0,[decimal]0.10)){
    $alt=@($baseFlows | ForEach-Object {[decimal]$_})
    for($i=0;$i -lt 10;$i++){$alt[$i]=$alt[$i]+[decimal]$m.WC[$i]-([decimal]$m.WC[$i]*$wcAlt/[decimal]0.05)}
    $v=Audit-DCF $alt ([decimal]$m.S.G) $true
    $pieces += ("{0:P0}:{1:+0.00000000;-0.00000000;0.00000000}" -f $wcAlt,($v-$base))
  }
  "WC EFFECT {0}: {1}" -f $m.S.Id,($pieces -join '; ')
}

$runRevenue=[decimal]396025
$runMargin=[decimal]0.1055
$runCapex=[decimal]22580
$runDA=[decimal]14424
foreach($m in $models){
  $margin=[decimal]$m.NI[0]/[decimal]$m.TotalRev[0]
  "P1 CHECK {0}: revenue deviation={1:P8}; margin deviation={2:P8}; capex deviation={3:P8}; DA deviation={4:P8}" -f $m.S.Id,([decimal]$m.TotalRev[0]/$runRevenue-1),($margin/$runMargin-1),([decimal]$m.Cap[0]/$runCapex-1),([decimal]$m.DA[0]/$runDA-1)
}
