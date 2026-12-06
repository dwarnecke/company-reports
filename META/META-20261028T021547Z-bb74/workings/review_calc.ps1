$ErrorActionPreference = 'Stop'

# Load only the recorded drivers and constants. The earlier displayed results are ignored.
$null = . .\refute_calc.ps1

function ReviewFactor([decimal]$rate, [int]$n) {
  $factor = [decimal]1
  1..$n | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
  return $factor
}

function ReviewCase([string]$id, $driver, [switch]$IncludeO5Interest) {
  $ad = @(); $direct = @(); $rl = @(); $revenue = @()
  $da = @(); $ni = @(); $wc = @(); $other = @(); $legal = @(); $owner = @(); $discounted = @()

  $q4Mix = @([decimal]0.9751, [decimal]0.0157, [decimal]0.0092)
  $ad += ($q4Weight * $q4Mid * $q4Mix[0]) + ($fy27Weight * $driver.FY27 * $driver.Mix[0])
  $direct += ($q4Weight * $q4Mid * $q4Mix[1]) + ($fy27Weight * $driver.FY27 * $driver.Mix[1])
  $rl += ($q4Weight * $q4Mid * $q4Mix[2]) + ($fy27Weight * $driver.FY27 * $driver.Mix[2])
  $revenue += $ad[0] + $direct[0] + $rl[0]

  for ($i = 1; $i -lt 10; $i++) {
    $adGrowth = (([decimal]1 + $driver.DAP[$i]) * ([decimal]1 + $driver.Imp[$i]) * ([decimal]1 + $driver.Price[$i])) - [decimal]1
    $ad += $ad[$i - 1] * ([decimal]1 + $adGrowth)
    $direct += $direct[$i - 1] * ([decimal]1 + $driver.DirectG[$i])
    $rl += $rl[$i - 1] * ([decimal]1 + $driver.RLG[$i])
    $revenue += $ad[$i] + $direct[$i] + $rl[$i]
  }

  $priorRevenue = $baseRevenue
  $priorDA = $baseDA
  for ($i = 0; $i -lt 10; $i++) {
    if ($id -eq 'O6' -and $i -ge 2) {
      $da += [decimal]0; $ni += [decimal]0; $wc += [decimal]0; $other += [decimal]0
      $legal += [decimal]0; $owner += [decimal]0; $discounted += [decimal]0
      continue
    }
    $daNow = ([decimal]0.85 * $priorDA) + ([decimal]0.06 * $driver.Capex[$i])
    $operatingIncome = $revenue[$i] * $driver.Margin[$i]
    $niNow = ($operatingIncome - $interest) * ([decimal]1 - $driver.Tax[$i])
    $wcNow = $driver.WCRate * ($revenue[$i] - $priorRevenue)
    $otherNow = $revenue[$i] * $driver.Strategic[$i]
    $legalNow = $driver.Legal[$i]
    if ($IncludeO5Interest -and $id -eq 'O5' -and $i -eq 1) { $legalNow += [decimal]7.500 }
    $ownerNow = $niNow + $daNow - $driver.Capex[$i] - $wcNow - $otherNow - $legalNow

    $da += $daNow; $ni += $niNow; $wc += $wcNow; $other += $otherNow
    $legal += $legalNow; $owner += $ownerNow
    $discounted += $ownerNow / (ReviewFactor $r ($i + 1))
    $priorRevenue = $revenue[$i]
    $priorDA = $daNow
  }

  $terminalOwner = [decimal]0
  $terminalValue = [decimal]0
  if ($id -ne 'O6') {
    $rev11 = $revenue[9] * ([decimal]1 + $driver.G)
    $ni11 = (($rev11 * $driver.Margin[9]) - $interest) * ([decimal]1 - $driver.Tax[9])
    $da11 = $rev11 * ($da[9] / $revenue[9])
    $capex11 = $rev11 * ($driver.Capex[9] / $revenue[9])
    $wc11 = $driver.WCRate * ($rev11 - $revenue[9])
    $other11 = $rev11 * $driver.Strategic[9]
    $terminalOwner = $ni11 - ($capex11 - $da11 + $wc11 + $other11)
    $terminalValue = $terminalOwner / ($r - $driver.G)
  }

  $pvExplicit = [decimal]0
  foreach ($amount in $discounted) { $pvExplicit += $amount }
  $pvTerminal = [decimal]0
  if ($id -ne 'O6') { $pvTerminal = $terminalValue / (ReviewFactor $r 10) }
  $equityBeforeSeparateInvestment = $pvExplicit + $pvTerminal + $excess
  $unflooredBeforeSeparateInvestment = $equityBeforeSeparateInvestment / $shares
  $equityAfterSeparateInvestment = $equityBeforeSeparateInvestment + $separateNonDataCenterInvestments
  $unfloored = $equityAfterSeparateInvestment / $shares
  $reported = $unfloored
  if ($reported -lt [decimal]0) { $reported = [decimal]0 }

  return @{
    Revenue=$revenue; DA=$da; NI=$ni; WC=$wc; Other=$other; Legal=$legal; Owner=$owner; Discounted=$discounted
    TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
    UnflooredBeforeSeparateInvestment=$unflooredBeforeSeparateInvestment; Unfloored=$unfloored; Reported=$reported
  }
}

# Corrected baseline, derived again from the filed FY2025 and 9M figures.
$reviewTTMRevenue = [decimal]200.966 + [decimal]181.712 - [decimal]141.073
$reviewTTMNI = [decimal]60.458 + [decimal]52.481 - [decimal]37.690
$reviewTTMDA = [decimal]18.616 + [decimal]19.509 - [decimal]13.205
$reviewTTMCapex = ([decimal]69.691 + [decimal]2.524) + ([decimal]83.055 + [decimal]2.769) - ([decimal]48.308 + [decimal]1.770)
$reviewFYWC = -(([decimal]-1.815) + ([decimal]-0.089) + ([decimal]-0.014) + [decimal]1.077)
$reviewCYWC = -(([decimal]-3.272) + ([decimal]-4.166) + [decimal]1.242 + [decimal]7.602)
$reviewPYWC = -([decimal]0.660 + ([decimal]-0.348) + ([decimal]-0.637) + ([decimal]-2.883))
$reviewTTMWC = $reviewFYWC + $reviewCYWC - $reviewPYWC
$reviewAcquisitions = [decimal]4.231 + [decimal]0.584 - [decimal]0.815
$reviewNonMarketPurchases = [decimal]18.330 + [decimal]2.544 - [decimal]18.260
$reviewHFS = ([decimal]2.432 - [decimal]2.554) + ([decimal]1.612 - [decimal]1.037) - ([decimal]1.797 - [decimal]0)
$reviewOtherReinvestment = $reviewAcquisitions + $reviewNonMarketPurchases + $reviewHFS
$reviewOwnerBeforeOther = $reviewTTMNI + $reviewTTMDA - $reviewTTMCapex - $reviewTTMWC
$reviewOwnerAfterOther = $reviewOwnerBeforeOther - $reviewOtherReinvestment

$review = [ordered]@{}
$reviewBeforeInterest = [ordered]@{}
$probabilityTotal = [decimal]0
$weightedExact = [decimal]0
$weightedRoundedInputs = [decimal]0
$reportedReview = @{O1=[decimal]611.82;O2=[decimal]584.73;O3=[decimal]0;O4=[decimal]20.46;O5=[decimal]62.89;O6=[decimal]0}

foreach ($id in $cases.Keys) {
  $review[$id] = ReviewCase $id $cases[$id] -IncludeO5Interest
  $reviewBeforeInterest[$id] = ReviewCase $id $cases[$id]
  $probabilityTotal += $cases[$id].Prob
  $weightedExact += $cases[$id].Prob * $review[$id].Reported
  $weightedRoundedInputs += $cases[$id].Prob * $reportedReview[$id]
}

$known = [decimal]1.10 * [decimal]1.10
"CONTROL known 1.10^2=$known"
"BASELINE revenue=$reviewTTMRevenue NI=$reviewTTMNI DA=$reviewTTMDA capex=$reviewTTMCapex WC=$reviewTTMWC other=$reviewOtherReinvestment owner-before-other=$reviewOwnerBeforeOther owner-after-other=$reviewOwnerAfterOther"
"PROBABILITY total=$probabilityTotal"
foreach ($id in $cases.Keys) {
  $x = $review[$id]
  "VALUE $id reported=$($x.Reported) unfloored=$($x.Unfloored) explicitPV=$($x.PVExplicit) terminalPV=$($x.PVTerminal) terminalOwner=$($x.TerminalOwner) terminalValue=$($x.TerminalValue) earlier=$($reportedReview[$id]) difference=$($x.Reported-$reportedReview[$id])"
}
"WEIGHTED exact=$weightedExact rounded-table-inputs=$weightedRoundedInputs"
"ASSET separate=$separateNonDataCenterInvestments per-share=$($separateNonDataCenterInvestments/$shares)"
foreach ($id in $cases.Keys) {
  $x = $review[$id]
  "CHANGE $id pre-asset-unfloored=$($x.UnflooredBeforeSeparateInvestment) post-asset-unfloored=$($x.Unfloored) reported=$($x.Reported) weighted-contribution=$($cases[$id].Prob*$x.Reported)"
}
"O5 INTEREST legal-before=$($reviewBeforeInterest.O5.Legal[1]) legal-after=$($review.O5.Legal[1]) owner-before=$($reviewBeforeInterest.O5.Owner[1]) owner-after=$($review.O5.Owner[1]) value-before=$($reviewBeforeInterest.O5.Reported) value-after=$($review.O5.Reported) per-share-effect=$($review.O5.Reported-$reviewBeforeInterest.O5.Reported)"

# F5 classification sensitivity only: if O2's unresolved direct-owner-cash
# test fails, first-match classification would put the representative path in
# either the O1 residual or O3 failed-reinvestment path. This is not applied.
$o2ToO1Effect = $review.O1.Reported - $review.O2.Reported
$o2ToO3Effect = $review.O3.Reported - $review.O2.Reported
"O2 TEST BOUND outcome-effect=$o2ToO3Effect to $o2ToO1Effect weighted-effect=$($cases.O2.Prob*$o2ToO3Effect) to $($cases.O2.Prob*$o2ToO1Effect)"

# F6 legal-accrual timing bound, independently discounted from the recorded
# schedules. The increment is a value reduction, so report it with a minus sign.
$originalLegal = DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
$earlyLegal = DecArray '11.577,0,0,0.684,1.27,1.27,1.27,1.27,1.27,1.27'
$lateLegal = DecArray '11.577,1.27,6.27,0.764,0,0,0,0,0,0'
function ReviewLegalPV([decimal[]]$amounts) {
  $pv = [decimal]0
  for ($i = 0; $i -lt 10; $i++) { $pv += $amounts[$i] / (ReviewFactor $r ($i + 1)) }
  return $pv
}
$legalEarlyPS = ((ReviewLegalPV $earlyLegal) - (ReviewLegalPV $originalLegal)) / $shares
$legalLatePS = ((ReviewLegalPV $lateLegal) - (ReviewLegalPV $originalLegal)) / $shares
$legalWeightedEarly = ([decimal]0.42 + [decimal]0.17 + [decimal]0.09) * $legalEarlyPS
$legalWeightedLate = ([decimal]0.42 + [decimal]0.17 + [decimal]0.09) * $legalLatePS
"LEGAL TIMING effect-outcomes=-$legalEarlyPS to -$legalLatePS weighted=-$legalWeightedEarly to -$legalWeightedLate"

# F7 O1-only terminal return cap at r, using terminal NOPAT and the recorded
# terminal-growth convention.
$o1 = $review.O1
$o1Driver = $cases.O1
$o1Rev11 = $o1.Revenue[9] * ([decimal]1 + $o1Driver.G)
$o1TerminalNI = (($o1Rev11 * $o1Driver.Margin[9]) - $interest) * ([decimal]1 - $o1Driver.Tax[9])
$o1TerminalNOPAT = $o1Rev11 * $o1Driver.Margin[9] * ([decimal]1 - $o1Driver.Tax[9])
$o1RequiredReinvestment = $o1Driver.G * $o1TerminalNOPAT / $r
$o1CappedOwner = $o1TerminalNI - $o1RequiredReinvestment
$o1CappedTV = $o1CappedOwner / ($r - $o1Driver.G)
$o1CapEffect = (($o1CappedTV - $o1.TerminalValue) / (ReviewFactor $r 10)) / $shares
"O1 RONIC CAP required-reinvestment=$o1RequiredReinvestment owner=$o1CappedOwner tv=$o1CappedTV outcome-effect=$o1CapEffect weighted-effect=$($cases.O1.Prob*$o1CapEffect)"

# Ordered first-match partition after Compare: O6, O5, O2, O4, O3, O1.
$partitionOrder = @('O6','O5','O2','O4','O3','O1')
$pairCount = 0
for ($i = 0; $i -lt $partitionOrder.Count; $i++) {
  for ($j = $i + 1; $j -lt $partitionOrder.Count; $j++) {
    $pairCount++
    "PARTITION pair=$($partitionOrder[$i])/$($partitionOrder[$j]) first-match=$($partitionOrder[$i])"
  }
}
"PARTITION pair-count=$pairCount residual=O1"
"O5 CHANGED SCHEDULE"
for ($i = 0; $i -lt 10; $i++) {
  $x = $review.O5
  "P$($i+1)|Revenue=$($x.Revenue[$i])|NI=$($x.NI[$i])|DA=$($x.DA[$i])|Capex=$($cases.O5.Capex[$i])|WC=$($x.WC[$i])|Other=$($x.Other[$i])|Legal=$($x.Legal[$i])|Owner=$($x.Owner[$i])|Discounted=$($x.Discounted[$i])"
}
