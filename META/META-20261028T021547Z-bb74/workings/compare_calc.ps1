$ErrorActionPreference = 'Stop'

# Compare-stage calculations. Monetary amounts are USD billions except per-share values.
# Import the independently recomputed and corrected Refute schedules; discard their display output.
$null = . .\refute_calc.ps1

function ComparePow([decimal]$rate, [int]$n) {
  $f = [decimal]1
  1..$n | ForEach-Object { $f = $f * ([decimal]1 + $rate) }
  return $f
}

function WeightedAtRate([decimal]$rate, [decimal]$shareCount) {
  $weighted = [decimal]0
  foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $x = $correctedResults[$id]
    $pv = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
      $pv += $x.Owner[$i] / (ComparePow $rate ($i + 1))
    }
    if ($id -ne 'O6') {
      $tv = $x.TerminalOwner / ($rate - $c.G)
      $pv += $tv / (ComparePow $rate 10)
    }
    $unfloored = ($pv + $excess + $separateNonDataCenterInvestments) / $shareCount
    $reported = $unfloored
    if ($reported -lt [decimal]0) { $reported = [decimal]0 }
    $weighted += $c.Prob * $reported
  }
  return $weighted
}

function WeightedWithAssetDeduction([decimal]$deduction) {
  $weighted = [decimal]0
  foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $x = $correctedResults[$id]
    $unfloored = $x.Unfloored + ($separateNonDataCenterInvestments / $shares) - ($deduction / $shares)
    $reported = $unfloored
    if ($reported -lt [decimal]0) { $reported = [decimal]0 }
    $weighted += $c.Prob * $reported
  }
  return $weighted
}

function WeightedFiveYearImmediateSteadyState {
  # Isolates a five-year explicit-horizon convention: P1-P5 remain unchanged and the
  # model's P10 steady-state ratios are reached immediately in the P6 continuing value.
  $weighted = [decimal]0
  foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $x = $correctedResults[$id]
    $pv = [decimal]0
    for ($i = 0; $i -lt 5; $i++) { $pv += $x.Owner[$i] / (ComparePow $r ($i + 1)) }
    if ($id -ne 'O6') {
      $rev6 = $x.Revenue[4] * ([decimal]1 + $c.G)
      $ni6 = (($rev6 * $c.Margin[9]) - $interest) * ([decimal]1 - $c.Tax[9])
      $da6 = $rev6 * ($x.DA[9] / $x.Revenue[9])
      $capex6 = $rev6 * ($c.Capex[9] / $x.Revenue[9])
      $wc6 = $c.WCRate * ($rev6 - $x.Revenue[4])
      $other6 = $rev6 * $c.Strategic[9]
      $owner6 = $ni6 - ($capex6 - $da6 + $wc6 + $other6)
      $tv5 = $owner6 / ($r - $c.G)
      $pv += $tv5 / (ComparePow $r 5)
    }
    $unfloored = ($pv + $excess + $separateNonDataCenterInvestments) / $shares
    $reported = $unfloored
    if ($reported -lt [decimal]0) { $reported = [decimal]0 }
    $weighted += $c.Prob * $reported
  }
  return $weighted
}

function WeightedAtUniformTerminalGrowth([decimal]$terminalGrowth) {
  $weighted = [decimal]0
  foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $x = $correctedResults[$id]
    $pv = [decimal]0
    for ($i = 0; $i -lt 10; $i++) { $pv += $x.Owner[$i] / (ComparePow $r ($i + 1)) }
    if ($id -ne 'O6') {
      $rev11 = $x.Revenue[9] * ([decimal]1 + $terminalGrowth)
      $ni11 = (($rev11 * $c.Margin[9]) - $interest) * ([decimal]1 - $c.Tax[9])
      $da11 = $rev11 * ($x.DA[9] / $x.Revenue[9])
      $capex11 = $rev11 * ($c.Capex[9] / $x.Revenue[9])
      $wc11 = $c.WCRate * ($rev11 - $x.Revenue[9])
      $other11 = $rev11 * $c.Strategic[9]
      $owner11 = $ni11 - ($capex11 - $da11 + $wc11 + $other11)
      $tv = $owner11 / ($r - $terminalGrowth)
      $pv += $tv / (ComparePow $r 10)
    }
    $unfloored = ($pv + $excess + $separateNonDataCenterInvestments) / $shares
    $reported = $unfloored
    if ($reported -lt [decimal]0) { $reported = [decimal]0 }
    $weighted += $c.Prob * $reported
  }
  return $weighted
}

function WeightedAtUniformTerminalRONIC([decimal]$terminalRONIC) {
  $weighted = [decimal]0
  foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $x = $correctedResults[$id]
    $pv = [decimal]0
    for ($i = 0; $i -lt 10; $i++) { $pv += $x.Owner[$i] / (ComparePow $r ($i + 1)) }
    if ($id -ne 'O6') {
      $rev11 = $x.Revenue[9] * ([decimal]1 + $c.G)
      $nopat11 = $rev11 * $c.Margin[9] * ([decimal]1 - $c.Tax[9])
      $ni11 = (($rev11 * $c.Margin[9]) - $interest) * ([decimal]1 - $c.Tax[9])
      $reinvestment11 = $c.G * $nopat11 / $terminalRONIC
      $owner11 = $ni11 - $reinvestment11
      $tv = $owner11 / ($r - $c.G)
      $pv += $tv / (ComparePow $r 10)
    }
    $unfloored = ($pv + $excess + $separateNonDataCenterInvestments) / $shares
    $reported = $unfloored
    if ($reported -lt [decimal]0) { $reported = [decimal]0 }
    $weighted += $c.Prob * $reported
  }
  return $weighted
}

$control = [decimal]1.10 * [decimal]1.10
$base = WeightedAtRate $r $shares
$rate1020 = WeightedAtRate ([decimal]0.1020) $shares
$shares2534 = WeightedAtRate $r ([decimal]2.534)
$shares2599 = WeightedAtRate $r ([decimal]2.599)
$fiveYear = WeightedFiveYearImmediateSteadyState
$growth6 = WeightedAtUniformTerminalGrowth ([decimal]0.0600)
$ronic3812 = WeightedAtUniformTerminalRONIC ([decimal]0.3812)
$esopDeduction = WeightedWithAssetDeduction ([decimal]30.335)

# Consensus alignment. P1 is 65/92 of Q4 2026 plus 300/365 of FY2027;
# P2 is 65/365 of FY2027 plus 300/365 of FY2028.
$q4WeightCompare = [decimal]65 / [decimal]92
$fyWeightCompare = [decimal]300 / [decimal]365
$tailWeightCompare = [decimal]65 / [decimal]365
$actual9mNI = [decimal]52.481
$actual9mEPS = [decimal]20.44

$tryP1NI = $q4WeightCompare * ([decimal]74.028 - $actual9mNI) + $fyWeightCompare * [decimal]86.995
$tryP1EPS = $q4WeightCompare * ([decimal]29.23 - $actual9mEPS) + $fyWeightCompare * [decimal]33.66
$resP1NI = $q4WeightCompare * ([decimal]78 - $actual9mNI) + $fyWeightCompare * [decimal]90
$resP1EPS = $q4WeightCompare * ([decimal]30.81 - $actual9mEPS) + $fyWeightCompare * [decimal]34.01
$resP2NI = $tailWeightCompare * [decimal]90 + $fyWeightCompare * [decimal]104
$resP2EPS = $tailWeightCompare * [decimal]34.01 + $fyWeightCompare * [decimal]39.47

$weightedP1NI = [decimal]0
$weightedP2NI = [decimal]0
$weightedP1EPS = [decimal]0
$weightedP2EPS = [decimal]0
foreach ($id in $cases.Keys) {
  $p = $cases[$id].Prob
  $x = $correctedResults[$id]
  $weightedP1NI += $p * $x.NI[0]
  $weightedP2NI += $p * $x.NI[1]
  $weightedP1EPS += $p * $x.NI[0] / $shares
  $weightedP2EPS += $p * $x.NI[1] / $shares
}

"CONTROL known 1.10^2=$control; base=$base"
"CONSENSUS TryUpside P1 NI=$tryP1NI EPS=$tryP1EPS"
"CONSENSUS Resilience P1 NI=$resP1NI EPS=$resP1EPS"
"CONSENSUS Resilience P2 NI=$resP2NI EPS=$resP2EPS"
"CONSENSUS Resilience implied shares FY2027=$([decimal]90/[decimal]34.01) FY2028=$([decimal]104/[decimal]39.47)"
"MODEL weighted P1 NI=$weightedP1NI EPS=$weightedP1EPS; P2 NI=$weightedP2NI EPS=$weightedP2EPS"
foreach ($id in $cases.Keys) {
  $x = $correctedResults[$id]
  "MODEL $id P1 NI=$($x.NI[0]) EPS=$($x.NI[0]/$shares); P2 NI=$($x.NI[1]) EPS=$($x.NI[1]/$shares)"
}
"BRIDGE rate10.20=$rate1020 effect=$($rate1020-$base)"
"BRIDGE shares2.534=$shares2534 effect=$($shares2534-$base)"
"BRIDGE shares2.599=$shares2599 effect=$($shares2599-$base)"
"BRIDGE five-year immediate steady state=$fiveYear effect=$($fiveYear-$base)"
"BRIDGE uniform terminal growth6=$growth6 effect=$($growth6-$base)"
"BRIDGE uniform terminal RONIC38.12=$ronic3812 effect=$($ronic3812-$base)"
"BRIDGE deduct ESOP30.335=$esopDeduction effect=$($esopDeduction-$base)"
