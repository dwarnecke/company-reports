$ErrorActionPreference = 'Stop'

# Load only the stated raw driver arrays and constants; independently rebuild every schedule.
$null = . .\model_calc.ps1

$audit = @{}
$auditR = [decimal]'0.0918'
$auditTax = [decimal]'0.23'
$auditNci = [decimal]'0.002'
$auditOwcRate = [decimal]'0.015'
$auditOpeningOwc = [decimal]'109.965'
$auditOpeningPpe = [decimal]'1512'
$auditOpeningIc = [decimal]'5222.965'
$auditShares = [decimal]'121.288005'
$auditExcess = [decimal]'18'

$ttmRevenue = [decimal]6720 + [decimal]0 - [decimal]0
$ttmNi = [decimal]587 + [decimal]0 - [decimal]0
$ttmDa = [decimal]247 + [decimal]0 - [decimal]0
$ttmCapex = [decimal]207 + [decimal]0 - [decimal]0
$ttmWc = [decimal]-120 + [decimal]0 - [decimal]0
$ttmOwner = $ttmNi + $ttmDa - $ttmCapex - $ttmWc
"BASELINE|Rev=$ttmRevenue|NI=$ttmNi|DA=$ttmDa|Capex=$ttmCapex|WC=$ttmWc|Owner=$ttmOwner"
"RATE|Treasury="+([decimal]'4.98'/[decimal]100)+"|ERP="+([decimal]'4.20'/[decimal]100)+"|r="+(([decimal]'4.98'+[decimal]'4.20')/[decimal]100)
"PROB|sum="+($cfg.H.Prob+$cfg.S.Prob+$cfg.G.Prob+$cfg.E.Prob+$cfg.P.Prob+$cfg.F.Prob)

foreach ($id in @('H','S','G','E','P','F')) {
  $driver = $cfg[$id]
  $segHw=[decimal]3308; $segHh=[decimal]1787; $segLs=[decimal]1123; $segIn=[decimal]1113
  $priorOwc=$auditOpeningOwc; $priorPpe=$auditOpeningPpe; $priorIc=$auditOpeningIc
  $flows=@(); $auditRows=@(); $df=[decimal]1; $pv=[decimal]0
  $maxRevenueResidual=[decimal]0; $maxOwnerResidual=[decimal]0; $maxBalanceResidual=[decimal]0

  for ($period=1; $period -le 10; $period++) {
    $idx=$period-1
    if (($id -eq 'F') -and ($period -gt 3)) {
      $flows += [decimal]0
      $auditRows += [pscustomobject]@{P=$period;Revenue=0;Owner=0;Nopat=0;Ic=0}
      continue
    }
    $priorRevenue=$segHw+$segHh+$segLs+$segIn
    $segHw=$segHw*([decimal]1+$driver.HW[$idx])
    if (($id -eq 'P') -and ($period -eq 4)) {$segHh=[decimal]0} else {$segHh=$segHh*([decimal]1+$driver.HH[$idx])}
    $segLs=$segLs*([decimal]1+$driver.LS[$idx])
    $segIn=$segIn*([decimal]1+$driver.IN[$idx])
    $revenue=$segHw+$segHh+$segLs+$segIn
    $grossProfit=$revenue*$driver.GM[$idx]
    $sga=$revenue*$driver.SGA[$idx]
    $advertising=$revenue*$driver.AD[$idx]
    $researchDevelopment=$revenue*$driver.RD[$idx]
    $recurringCharge=$revenue*$driver.CHG[$idx]
    $normalizedEbit=$grossProfit-$sga-$advertising-$researchDevelopment-$recurringCharge
    $impairment=[decimal]0
    if (($id -eq 'G') -and ($period -eq 3)) {$impairment=[decimal]'443.25'}
    $gaapEbit=$normalizedEbit-$impairment
    $interest=$driver.INT[$idx]
    $taxBase=$normalizedEbit-$interest
    if ($taxBase -gt 0) {$tax=$taxBase*$auditTax} else {$tax=[decimal]0}
    $nci=$revenue*$auditNci
    $gaapNi=$gaapEbit-$interest-$tax-$nci
    $normalizedNi=$gaapNi+$impairment
    $nopat=$normalizedEbit*([decimal]1-$auditTax)
    $da=$revenue*$driver.DA[$idx]
    $capex=$revenue*$driver.CAP[$idx]
    $owc=$revenue*$auditOwcRate
    $wcInvestment=$owc-$priorOwc
    $baseReinvestment=$capex-$da+$wcInvestment
    $otherReinvestment=[decimal]0
    if (($id -ne 'F') -and ($period -ge 6)) {
      $fade=[decimal]($period-5)/[decimal]5
      $required=$nopat*($driver.G/$auditR)*$fade
      if ($required -gt $baseReinvestment) {$otherReinvestment=$required-$baseReinvestment}
    }
    $owner=$normalizedNi+$da-$capex-$wcInvestment-$otherReinvestment
    $receipt=$owner
    if (($id -eq 'P') -and ($period -eq 3)) {$receipt += $segHh*[decimal]'0.08'*[decimal]8*[decimal]'0.80'}

    $ppeDep=$revenue*[decimal]'0.032'; if($ppeDep -gt $da){$ppeDep=$da}
    $disposedPpe=[decimal]0; $disposedIc=[decimal]0
    if (($id -eq 'P') -and ($period -eq 4)) {$disposedPpe=[decimal]350;$disposedIc=[decimal]800}
    $ppe=$priorPpe+$capex-$ppeDep-$disposedPpe
    $ic=$priorIc+$baseReinvestment+$otherReinvestment-$disposedIc-$impairment
    $otherOperating=$ic-$owc-$ppe

    $revenueResidual=$revenue-($segHw+$segHh+$segLs+$segIn); if($revenueResidual -lt 0){$revenueResidual=-$revenueResidual}
    $ownerResidual=$owner-($normalizedNi+$da-$capex-$wcInvestment-$otherReinvestment);if($ownerResidual-lt 0){$ownerResidual=-$ownerResidual}
    $balanceResidual=$ic-($owc+$ppe+$otherOperating);if($balanceResidual-lt 0){$balanceResidual=-$balanceResidual}
    if($revenueResidual-gt$maxRevenueResidual){$maxRevenueResidual=$revenueResidual}
    if($ownerResidual-gt$maxOwnerResidual){$maxOwnerResidual=$ownerResidual}
    if($balanceResidual-gt$maxBalanceResidual){$maxBalanceResidual=$balanceResidual}

    $df=$df*([decimal]1+$auditR)
    $pv += $receipt/$df
    $flows += $receipt
    $auditRows += [pscustomobject]@{P=$period;Revenue=$revenue;Owner=$owner;Nopat=$nopat;Ic=$ic;Interest=$interest;Other=$otherReinvestment}
    $priorOwc=$owc;$priorPpe=$ppe;$priorIc=$ic
  }

  $terminal=[decimal]0; $pvTerminal=[decimal]0
  if($id-ne'F'){
    $terminal=$auditRows[9].Owner*([decimal]1+$driver.G)/($auditR-$driver.G)
    $pvTerminal=$terminal/$df
    $pv += $pvTerminal+$auditExcess
  }
  $unfloored=$pv/$auditShares
  if($unfloored-lt 0){$value=[decimal]0}else{$value=$unfloored}

  $forwardRonic=[decimal]0
  if($id-ne'F'){
    $deltaIc=$auditRows[9].Ic-$auditRows[8].Ic
    $nopat11=$auditRows[9].Nopat*([decimal]1+$driver.G)
    if($deltaIc-ne0){$forwardRonic=($nopat11-$auditRows[9].Nopat)/$deltaIc}
  }
  $audit[$id]=@{Value=$value;Rows=$auditRows;PV=$pv;TV=$terminal;ForwardRonic=$forwardRonic;MaxRevenueResidual=$maxRevenueResidual;MaxOwnerResidual=$maxOwnerResidual;MaxBalanceResidual=$maxBalanceResidual}
  "AUDIT|$id|modeled=$($results[$id].PS)|recomputed=$value|difference="+($value-$results[$id].PS)+"|revResidual=$maxRevenueResidual|ownerResidual=$maxOwnerResidual|balanceResidual=$maxBalanceResidual|forwardRONIC=$forwardRonic"
}

$weighted=[decimal]0
foreach($id in @('H','S','G','E','P','F')){$weighted += $cfg[$id].Prob*$audit[$id].Value}
"WEIGHTED|recomputed=$weighted"

# Quantified unsupported-assumption effects.
$pProceeds=[decimal]'961.45'
$df3=([decimal]1+$auditR)*([decimal]1+$auditR)*([decimal]1+$auditR)
$pProceedsPerShare=($pProceeds/$df3)/$auditShares
"P_PROCEEDS|perShare=$pProceedsPerShare|weighted="+($pProceedsPerShare*$cfg.P.Prob)

$excessPerShare=$auditExcess/$auditShares
$excessWeighted=$excessPerShare*([decimal]1-$cfg.F.Prob)
"EXCESS_CASH|perShareOperating=$excessPerShare|weighted=$excessWeighted"

$guideMid=[decimal]'7627.2'
$runRate=[decimal]7792
foreach($id in @('H','S','G','E','P','F')){
  $p1=$audit[$id].Rows[0].Revenue
  $guideDelta=$p1/$guideMid-[decimal]1
  $runDelta=$p1/$runRate-[decimal]1
  "P1_TEST|$id|revenue=$p1|guideMidDelta=$guideDelta|runRateDelta=$runDelta"
}

$noFadeWeighted=[decimal]0
foreach($id in @('H','S','G','E','P','F')){
  $noFade=$results[$id].NoFade
  $noFadeEffect=$noFade-$audit[$id].Value
  $noFadeWeighted += $cfg[$id].Prob*$noFade
  "NO_FADE|$id|value=$noFade|effect=$noFadeEffect"
}
"NO_FADE|weighted=$noFadeWeighted|effect="+($noFadeWeighted-$weighted)

$altShares=[decimal]'122.132'
$altWeighted=[decimal]0
foreach($id in @('H','S','G','E','P','F')){
  $altValue=$audit[$id].PV/$altShares
  $altWeighted += $cfg[$id].Prob*$altValue
  "ALT_SHARES|$id|value=$altValue|effect="+($altValue-$audit[$id].Value)
}
"ALT_SHARES|weighted=$altWeighted|effect="+($altWeighted-$weighted)

# Joint skeptical sensitivity: 122.132 shares, no P proceeds, and no $18 excess-cash add-on.
$joint=[decimal]0
foreach($id in @('H','S','G','E','P','F')){
  $equity=$audit[$id].PV
  if($id-ne'F'){$equity-=$auditExcess}
  if($id-eq'P'){$equity-=$pProceeds/$df3}
  $jointValue=$equity/$altShares
  if($jointValue-lt0){$jointValue=[decimal]0}
  $joint += $cfg[$id].Prob*$jointValue
  "JOINT|$id|value=$jointValue"
}
"JOINT|weighted=$joint|effect="+($joint-$weighted)
