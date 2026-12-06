$ErrorActionPreference = 'Stop'

# BRK.B compare-stage diagnostics. Dollars are millions. Decimal arithmetic
# only; every discount factor is built by repeated multiplication.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
"KNOWN 100/1.10={0:F12}" -f $known

. .\calc_model.ps1 *> $null

$baseR = [decimal]0.0919
$shares = [decimal]2140.710161
$excess = [decimal]322430
$interest = [decimal]5195

# Apply Refute F1 to O6 before any diagnostic.
$o6 = $models | Where-Object { $_.S.Id -eq 'O6' }
$correctMfg = @([decimal]0.1433333333333333333333333333,[decimal]0.1366666666666666666666666667,[decimal]0.13)
$correctSvc = @([decimal]0.0366666666666666666666666667,[decimal]0.0343333333333333333333333333,[decimal]0.032)
$o6Flows = @($o6.OCF | ForEach-Object { [decimal]$_ })
$o6NI = @($o6.NI | ForEach-Object { [decimal]$_ })
foreach ($j in 0..2) {
  $i = $j + 7
  $delta = [decimal]$o6.Rev.Manufacturing[$i] * ([decimal]$o6.S.Margin.Manufacturing[$i] - $correctMfg[$j])
  $delta += [decimal]$o6.Rev.ServiceRetail[$i] * ([decimal]$o6.S.Margin.ServiceRetail[$i] - $correctSvc[$j])
  $o6Flows[$i] -= $delta
  $o6NI[$i] -= $delta
}

function Get-Flows($m) {
  if ($m.S.Id -eq 'O6') { return ,@($o6Flows | ForEach-Object { [decimal]$_ }) }
  return ,@($m.OCF | ForEach-Object { [decimal]$_ })
}

function Get-NI($m) {
  if ($m.S.Id -eq 'O6') { return ,@($o6NI | ForEach-Object { [decimal]$_ }) }
  return ,@($m.NI | ForEach-Object { [decimal]$_ })
}

function DCF([decimal[]]$flows,[decimal]$g,[decimal]$rate,[decimal]$denominator,[decimal]$terminalFlow) {
  $factor = [decimal]1
  $pv = [decimal]0
  foreach ($flow in $flows) {
    $factor = $factor * ([decimal]1 + $rate)
    $pv += $flow / $factor
  }
  $tv = $terminalFlow * ([decimal]1 + $g) / ($rate - $g)
  return ($pv + $tv / $factor + $excess) / $denominator
}

function Weighted-DCF([decimal]$rate,[decimal]$denominator,[bool]$forceRonicToRate,[bool]$tax15) {
  $weighted = [decimal]0
  foreach ($m in $models) {
    if ($m.S.Id -eq 'O1') { continue }
    $flows = Get-Flows $m
    $nis = Get-NI $m
    if ($tax15) {
      for ($i=0; $i -lt 10; $i++) {
        $currentTax = [decimal]$m.S.Tax[$i]
        $ebt = $nis[$i] / ([decimal]1 - $currentTax)
        $altNI = $ebt * [decimal]0.85
        $flows[$i] += $altNI - $nis[$i]
        $nis[$i] = $altNI
      }
    }
    $terminalFlow = [decimal]$flows[9]
    if ($forceRonicToRate) {
      $taxRate = if ($tax15) { [decimal]0.15 } else { [decimal]$m.S.Tax[9] }
      $nopat = [decimal]$nis[9] + $interest * ([decimal]1 - $taxRate)
      $requiredReinvestment = [decimal]$m.S.G * $nopat / $rate
      $terminalFlow = [decimal]$nis[9] - $requiredReinvestment
    }
    $v = DCF $flows ([decimal]$m.S.G) $rate $denominator $terminalFlow
    $weighted += [decimal]$m.S.Prob * $v
  }
  return $weighted
}

$base = Weighted-DCF $baseR $shares $false $false
$rate9 = Weighted-DCF ([decimal]0.09) $shares $false $false
$ronicAtR = Weighted-DCF $baseR $shares $true $false
$tax15Value = Weighted-DCF $baseR $shares $false $true
$morningstarShares = ([decimal]47862 / [decimal]32736.81) * [decimal]1500
$oldShareValue = Weighted-DCF $baseR $morningstarShares $false $false
"BASE weighted={0:F8}" -f $base
"BRIDGE rate 9.00 value={0:F8}; effect={1:+0.00000000;-0.00000000;0.00000000}" -f $rate9,($rate9-$base)
"BRIDGE terminal RONIC=r value={0:F8}; effect={1:+0.00000000;-0.00000000;0.00000000}" -f $ronicAtR,($ronicAtR-$base)
"BRIDGE tax 15 value={0:F8}; effect={1:+0.00000000;-0.00000000;0.00000000}" -f $tax15Value,($tax15Value-$base)
"MORNINGSTAR implied B shares={0:F8}" -f $morningstarShares
"BRIDGE old shares value={0:F8}; effect={1:+0.00000000;-0.00000000;0.00000000}" -f $oldShareValue,($oldShareValue-$base)
"OUTSIDE current Morningstar 510 gap={0:+0.00000000;-0.00000000;0.00000000}" -f ([decimal]510-$base)
"OUTSIDE old Morningstar 487 gap={0:+0.00000000;-0.00000000;0.00000000}" -f ([decimal]487-$base)

# Probability-weighted model P1/P2 figures. Add back the excess-cash income
# removed for DCF comparability because consensus adjusted EPS includes all
# operating investment income. The model has no quarterly schedule, so the P2
# three-quarter comparator uses a disclosed straight-line 75% allocation.
$weightedRev = @([decimal]0,[decimal]0)
$weightedNI = @([decimal]0,[decimal]0)
foreach ($m in $models) {
  $nis = Get-NI $m
  foreach ($i in 0..1) {
    $weightedRev[$i] += [decimal]$m.S.Prob * [decimal]$m.TotalRev[$i]
    $weightedNI[$i] += [decimal]$m.S.Prob * [decimal]$nis[$i]
  }
}
$excessCashIncome = [decimal]8856.281
foreach ($i in 0..1) {
  $dcfEPS = $weightedNI[$i] / $shares
  $consensusBasisNI = $weightedNI[$i] + $excessCashIncome
  $consensusBasisEPS = $consensusBasisNI / $shares
  "MODEL P{0}: revenue={1:F6}; normalized NI={2:F6}; normalized EPS={3:F8}; consensus-basis NI={4:F6}; consensus-basis EPS={5:F8}" -f ($i+1),$weightedRev[$i],$weightedNI[$i],$dcfEPS,$consensusBasisNI,$consensusBasisEPS
}

$q4OldWeight = [decimal]65/[decimal]92
$q4NewWeight = [decimal]27/[decimal]92
$consP1EPS = $q4OldWeight*[decimal]5.29+[decimal]5.41+[decimal]5.38+[decimal]5.75+$q4NewWeight*[decimal]5.42
$consP1Rev = ($q4OldWeight*[decimal]99.84+[decimal]99.11+[decimal]104.65+[decimal]103.47+$q4NewWeight*[decimal]102.62)*[decimal]1000
$consP1NI = $consP1EPS*$shares
$modelP1EPS = ($weightedNI[0]+$excessCashIncome)/$shares
"CONS P1: EPS={0:F8}; revenue={1:F6}; NI at model shares={2:F6}; EPS diff model-cons={3:+0.00000000;-0.00000000;0.00000000}; NI diff={4:+0.000000;-0.000000;0.000000}; revenue diff={5:+0.000000;-0.000000;0.000000}" -f $consP1EPS,$consP1Rev,$consP1NI,($modelP1EPS-$consP1EPS),(($weightedNI[0]+$excessCashIncome)-$consP1NI),($weightedRev[0]-$consP1Rev)
"CONS P1 pct: EPS={0:P6}; NI={1:P6}; revenue={2:P6}" -f ($modelP1EPS/$consP1EPS-1),(($weightedNI[0]+$excessCashIncome)/$consP1NI-1),($weightedRev[0]/$consP1Rev-1)

$consP2PartialEPS = $q4OldWeight*[decimal]5.42+[decimal]5.70+[decimal]5.65
$consP2PartialRev = ($q4OldWeight*[decimal]102.62+[decimal]102.01+[decimal]107.59)*[decimal]1000
$publishedP2Fraction = ($q4OldWeight+[decimal]2)/[decimal]4
$modelP2PartialNI = $publishedP2Fraction*($weightedNI[1]+$excessCashIncome)
$modelP2PartialEPS = $modelP2PartialNI/$shares
$modelP2PartialRev = $publishedP2Fraction*$weightedRev[1]
$consP2PartialNI = $consP2PartialEPS*$shares
"CONS P2 PARTIAL: EPS={0:F8}; NI={1:F6}; revenue={2:F6}; model EPS={3:F8}; model NI={4:F6}; model revenue={5:F6}; EPS diff={6:+0.00000000;-0.00000000;0.00000000}; NI diff={7:+0.000000;-0.000000;0.000000}; revenue diff={8:+0.000000;-0.000000;0.000000}" -f $consP2PartialEPS,$consP2PartialNI,$consP2PartialRev,$modelP2PartialEPS,$modelP2PartialNI,$modelP2PartialRev,($modelP2PartialEPS-$consP2PartialEPS),($modelP2PartialNI-$consP2PartialNI),($modelP2PartialRev-$consP2PartialRev)
"CONS P2 PARTIAL pct: EPS={0:P6}; revenue={1:P6}" -f ($modelP2PartialEPS/$consP2PartialEPS-1),($modelP2PartialRev/$consP2PartialRev-1)

# Rebase Morningstar's April-2025 annual adjusted forecasts to the model's
# Oct-27 year boundaries with 2/12 of the first calendar year and 10/12 of the
# next. This is stale but supplies a complete P1/P2 outside schedule.
$msNI26=[decimal]47862;$msNI27=[decimal]44557;$msNI28=[decimal]51132
$msEPS26=[decimal]32736.81/[decimal]1500
$msEPS27=[decimal]29848.54/[decimal]1500
$msEPS28=[decimal]33858.82/[decimal]1500
$msP1NI=([decimal]2*$msNI26+[decimal]10*$msNI27)/[decimal]12
$msP2NI=([decimal]2*$msNI27+[decimal]10*$msNI28)/[decimal]12
$msP1EPS=([decimal]2*$msEPS26+[decimal]10*$msEPS27)/[decimal]12
$msP2EPS=([decimal]2*$msEPS27+[decimal]10*$msEPS28)/[decimal]12
"MORNINGSTAR REBASED P1: NI={0:F6}; EPS={1:F8}" -f $msP1NI,$msP1EPS
"MORNINGSTAR REBASED P2: NI={0:F6}; EPS={1:F8}" -f $msP2NI,$msP2EPS
"MORNINGSTAR DIFF P1: NI={0:+0.000000;-0.000000;0.000000}; EPS={1:+0.00000000;-0.00000000;0.00000000}" -f (($weightedNI[0]+$excessCashIncome)-$msP1NI),((($weightedNI[0]+$excessCashIncome)/$shares)-$msP1EPS)
"MORNINGSTAR DIFF P2: NI={0:+0.000000;-0.000000;0.000000}; EPS={1:+0.00000000;-0.00000000;0.00000000}" -f (($weightedNI[1]+$excessCashIncome)-$msP2NI),((($weightedNI[1]+$excessCashIncome)/$shares)-$msP2EPS)

# Primary-source public-equity amounts: June 13F Alphabet lines. These are
# already in the June balance sheet. Bending Spoons' completed July purchase
# is a cash-to-investment transfer after June; the announced $330m placement
# remained subject to closing in the cited release.
$alphabet = [decimal]9606489032+[decimal]5968079+[decimal]2394379000+[decimal]2233562500+[decimal]23523689772
"ALPHABET 13F value={0:F0}; billions={1:F6}" -f $alphabet,($alphabet/[decimal]1000000000)
$bendingCompleted = [decimal]600
$bendingConditional = [decimal]330
"BENDING completed cash change={0:F0}; investment at cost={1:F0}; component per share={2:F8}; net asset effect={3:F0}; net per share={4:F8}; conditional not booked={5:F0}" -f (-$bendingCompleted),$bendingCompleted,($bendingCompleted/$shares),([decimal]0),([decimal]0/$shares),$bendingConditional
