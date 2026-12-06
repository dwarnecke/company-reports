$ErrorActionPreference = 'Stop'

# CLX compare-stage calculation ledger. USD millions except per-share figures.
$null = . .\model_calc.ps1

$ids = @('H','S','G','E','P','F')
$auditR = [decimal]'0.0918'
$auditShares = [decimal]'121.288005'
$auditExcess = [decimal]'18'

function Weighted-Value([hashtable]$values) {
  $total = [decimal]0
  foreach ($id in $ids) { $total += $cfg[$id].Prob * $values[$id] }
  return $total
}

function Values-At-Rate([decimal]$rate) {
  $values = @{}
  foreach ($id in $ids) {
    $df = [decimal]1
    $pv = [decimal]0
    foreach ($row in $results[$id].Rows) {
      $df = $df * ([decimal]1 + $rate)
      $pv += $row.Receipt / $df
    }
    if ($id -ne 'F') {
      $g = $cfg[$id].G
      $terminal = $results[$id].Rows[9].OwnerCash * ([decimal]1 + $g) / ($rate - $g)
      $pv += $terminal / $df + $auditExcess
    }
    $value = $pv / $auditShares
    if ($value -lt 0) { $value = [decimal]0 }
    $values[$id] = $value
  }
  return $values
}

function Values-At-Horizon([int]$horizon) {
  $values = @{}
  foreach ($id in $ids) {
    $df = [decimal]1
    $pv = [decimal]0
    for ($t = 1; $t -le $horizon; $t++) {
      $df = $df * ([decimal]1 + $auditR)
      $pv += $results[$id].Rows[$t-1].Receipt / $df
    }
    if ($id -ne 'F') {
      $g = $cfg[$id].G
      $terminal = $results[$id].Rows[$horizon-1].OwnerCash * ([decimal]1 + $g) / ($auditR - $g)
      $pv += $terminal / $df + $auditExcess
    }
    $value = $pv / $auditShares
    if ($value -lt 0) { $value = [decimal]0 }
    $values[$id] = $value
  }
  return $values
}

function Values-At-Terminal-Ronic([decimal]$ronic) {
  $values = @{}
  foreach ($id in $ids) {
    if ($id -eq 'F') {
      $values[$id] = $results[$id].PS
      continue
    }
    $row10 = $results[$id].Rows[9]
    $g = $cfg[$id].G
    $cash11 = $row10.NormNI * ([decimal]1 + $g) - $row10.NOPAT * ([decimal]1 + $g) * $g / $ronic
    $terminal = $cash11 / ($auditR - $g)
    $df10 = [decimal]1
    1..10 | ForEach-Object { $df10 = $df10 * ([decimal]1 + $auditR) }
    $equity = $results[$id].PVFlows + $terminal / $df10 + $auditExcess
    $values[$id] = $equity / $auditShares
  }
  return $values
}

function Values-With-Twenty-Year-Moat([decimal]$ronic) {
  $values = @{}
  foreach ($id in $ids) {
    if ($id -eq 'F') {
      $values[$id] = $results[$id].PS
      continue
    }
    $g = $cfg[$id].G
    $df = [decimal]1
    $pv = [decimal]0
    foreach ($row in $results[$id].Rows) {
      $df = $df * ([decimal]1 + $auditR)
      $pv += $row.Receipt / $df
    }
    $normNi = $results[$id].Rows[9].NormNI
    $nopat = $results[$id].Rows[9].NOPAT
    for ($t = 11; $t -le 20; $t++) {
      $normNi = $normNi * ([decimal]1 + $g)
      $nopat = $nopat * ([decimal]1 + $g)
      $owner = $normNi - $nopat * $g / $ronic
      $df = $df * ([decimal]1 + $auditR)
      $pv += $owner / $df
    }
    # After the outside 20-year moat life, incremental return fades to the policy hurdle.
    $cash21 = $normNi * ([decimal]1 + $g) - $nopat * ([decimal]1 + $g) * $g / $auditR
    $terminal20 = $cash21 / ($auditR - $g)
    $pv += $terminal20 / $df + $auditExcess
    $values[$id] = $pv / $auditShares
  }
  return $values
}

function Values-At-Terminal-Multiple([decimal]$multiple) {
  $values = @{}
  foreach ($id in $ids) {
    if ($id -eq 'F') {
      $values[$id] = $results[$id].PS
      continue
    }
    $df10 = [decimal]1
    1..10 | ForEach-Object { $df10 = $df10 * ([decimal]1 + $auditR) }
    $terminal = $results[$id].Rows[9].OwnerCash * $multiple
    $equity = $results[$id].PVFlows + $terminal / $df10 + $auditExcess
    $values[$id] = $equity / $auditShares
  }
  return $values
}

$base = @{}
foreach ($id in $ids) { $base[$id] = $results[$id].PS }
$baseWeighted = Weighted-Value $base

# Align fiscal consensus to Oct. 29-to-Oct. 29 periods using the model's filed FY2026
# quarterly-revenue seasonality weights: 70.4365% current FY and 29.5635% next FY.
$q1Weight = [decimal]1429 / [decimal]6720
$q2Weight = [decimal]1673 / [decimal]6720
$nextFiscalWeight = $q1Weight + $q2Weight / [decimal]3
$currentFiscalWeight = [decimal]1 - $nextFiscalWeight
$fy27Ni = [decimal]'690.91'
$fy28Ni = [decimal]'735'
$fy29Ni = [decimal]'785'
$consensusP1Ni = $currentFiscalWeight * $fy27Ni + $nextFiscalWeight * $fy28Ni
$consensusP2Ni = $currentFiscalWeight * $fy28Ni + $nextFiscalWeight * $fy29Ni
$consensusP1Eps = $consensusP1Ni / $auditShares
$consensusP2Eps = $consensusP2Ni / $auditShares

$modelP1Ni = [decimal]0
$modelP2Ni = [decimal]0
foreach ($id in $ids) {
  $modelP1Ni += $cfg[$id].Prob * $results[$id].Rows[0].GAAPNI
  $modelP2Ni += $cfg[$id].Prob * $results[$id].Rows[1].GAAPNI
}
$modelP1Eps = $modelP1Ni / $auditShares
$modelP2Eps = $modelP2Ni / $auditShares

"CONSENSUS|currentFYweight=$currentFiscalWeight|nextFYweight=$nextFiscalWeight"
"CONSENSUS|P1_NI=$consensusP1Ni|P1_EPS=$consensusP1Eps|P2_NI=$consensusP2Ni|P2_EPS=$consensusP2Eps"
"MODEL|P1_NI=$modelP1Ni|P1_EPS=$modelP1Eps|P2_NI=$modelP2Ni|P2_EPS=$modelP2Eps"
"DIFFERENCE|P1_NI="+($modelP1Ni-$consensusP1Ni)+"|P1_EPS="+($modelP1Eps-$consensusP1Eps)+"|P2_NI="+($modelP2Ni-$consensusP2Ni)+"|P2_EPS="+($modelP2Eps-$consensusP2Eps)
"CORE_S|P1_NI="+$results.S.Rows[0].GAAPNI+"|P1_EPS="+($results.S.Rows[0].GAAPNI/$auditShares)+"|P2_NI="+$results.S.Rows[1].GAAPNI+"|P2_EPS="+($results.S.Rows[1].GAAPNI/$auditShares)

$rate7 = Values-At-Rate ([decimal]'0.07')
$rate75 = Values-At-Rate ([decimal]'0.075')
$horizon5 = Values-At-Horizon 5
$ronic12 = Values-At-Terminal-Ronic ([decimal]'0.12')
$ronic35 = Values-At-Terminal-Ronic ([decimal]'0.35')
$moat20 = Values-With-Twenty-Year-Moat ([decimal]'0.35')
$multiple14 = Values-At-Terminal-Multiple ([decimal]'14')

foreach ($pair in @(
  @{Name='Morningstar_rate_7.0'; Values=$rate7},
  @{Name='MCH_rate_7.5'; Values=$rate75},
  @{Name='MCH_horizon_5_Gordon'; Values=$horizon5},
  @{Name='MCH_terminal_RONIC_12'; Values=$ronic12},
  @{Name='Morningstar_terminal_RONIC_35'; Values=$ronic35},
  @{Name='Morningstar_20yr_moat_35'; Values=$moat20},
  @{Name='MCH_terminal_14x_at_P10'; Values=$multiple14}
)) {
  $weighted = Weighted-Value $pair.Values
  "BRIDGE|$($pair.Name)|value=$weighted|effect="+($weighted-$baseWeighted)
  foreach ($id in $ids) { "BRIDGE_OUTCOME|$($pair.Name)|$id|value="+$pair.Values[$id] }
}

$mchShares = [decimal]'122'
$mchSharesValue = $baseWeighted * $auditShares / $mchShares
$sbcDilutedValue = $baseWeighted / ([decimal]1 + [decimal]'0.015')
$mchNetDebtOverstatement = [decimal]'5377' - (([decimal]'1086' + [decimal]'3982') - [decimal]'143')
"BRIDGE|MCH_shares_122|value=$mchSharesValue|effect="+($mchSharesValue-$baseWeighted)
"BRIDGE|MCH_SBC_dilution_1.5pct|value=$sbcDilutedValue|effect="+($sbcDilutedValue-$baseWeighted)
"MCH_INPUT|netDebtOverstatement=$mchNetDebtOverstatement|outsideValueEffect="+($mchNetDebtOverstatement/$auditShares)

"OUTCOMES"
foreach ($id in $ids) { "$id|prob="+$cfg[$id].Prob+"|value="+$base[$id] }
"WEIGHTED|value=$baseWeighted"
