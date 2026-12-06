$ErrorActionPreference = 'Stop'

# Reuse the independently corrected cases and decimal-only mechanics from Refute.
. .\refute_calc.ps1 | Out-Null

$finals = @()
$weightedValue = [decimal]0
$weightedP1Ni = [decimal]0
$weightedP2Ni = [decimal]0
$weightedP1Revenue = [decimal]0
$weightedP2Revenue = [decimal]0
$weightedP5Revenue = [decimal]0
$weightedP5Op = [decimal]0
$weightedP5Capex = [decimal]0
$weightedCapex1 = [decimal]0

foreach ($s in $cases) {
    $partition = PartitionAdjustedCase $s
    $finalCase = EconomicAdjustedCase $partition
    $built = BuildRows $finalCase $true $true
    $value = Value $finalCase $built $true
    $p1 = $built.rows[0]
    $p2 = $built.rows[1]
    $p4 = $built.rows[3]
    $p5 = $built.rows[4]
    $weightedValue += $s.p * $value
    $weightedP1Ni += $s.p * $p1.ni
    $weightedP2Ni += $s.p * $p2.ni
    $weightedP1Revenue += $s.p * $p1.revenue
    $weightedP2Revenue += $s.p * $p2.revenue
    $weightedP5Revenue += $s.p * $p5.revenue
    $weightedP5Op += $s.p * $p5.op
    $weightedP5Capex += $s.p * $p5.capex
    $weightedCapex1 += $s.p * $p1.capex
    $finals += @{case=$finalCase;built=$built;value=$value}
    $p5OpM = [decimal]0
    if ($p5.revenue -ne 0) { $p5OpM = $p5.op/$p5.revenue }
    Write-Output ('FORECAST|{0}|P1Rev={1}|P1NI={2}|P1EPS={3}|P1Capex={4}|P2Rev={5}|P2NI={6}|P2EPS={7}|P2Capex={8}|P4PE={9}|P4Total={10}|P5Rev={11}|P5OpM={12}|P5Capex={13}' -f $s.id,$p1.revenue,$p1.ni,($p1.ni/$shares),$p1.capex,$p2.revenue,$p2.ni,($p2.ni/$shares),$p2.capex,($p4.seg[0]+$p4.seg[1]),$p4.revenue,$p5.revenue,$p5OpM,$p5.capex)
}

$weightedP1Eps = $weightedP1Ni / $shares
$weightedP2Eps = $weightedP2Ni / $shares
$weightedP5OpM = $weightedP5Op / $weightedP5Revenue
Write-Output ('WEIGHTED_FORECAST|Value={0}|P1Rev={1}|P1NI={2}|P1EPS={3}|P1Capex={4}|P2Rev={5}|P2NI={6}|P2EPS={7}|P5Rev={8}|P5OpM={9}|P5Capex={10}' -f $weightedValue,$weightedP1Revenue,$weightedP1Ni,$weightedP1Eps,$weightedCapex1,$weightedP2Revenue,$weightedP2Ni,$weightedP2Eps,$weightedP5Revenue,$weightedP5OpM,$weightedP5Capex)

# Calendar-align outside fiscal-year consensus to the model's 12-month periods.
# Period 1 = 65/365 of FY2026 + 300/365 of FY2027; period 2 rolls that convention.
$consNi26 = [decimal]12417
$consNi27 = [decimal]14530
$consNi28 = [decimal]17034
$consEps26 = [decimal]27.74
$consEps27 = [decimal]33.48
$consEps28 = [decimal]40.63
$consP1Ni = $consNi26*$days2026/$daysYear + $consNi27*$days2027/$daysYear
$consP2Ni = $consNi27*$days2026/$daysYear + $consNi28*$days2027/$daysYear
$consP1DerivedEps = $consP1Ni/$shares
$consP2DerivedEps = $consP2Ni/$shares
$consP1PublishedEps = $consEps26*$days2026/$daysYear + $consEps27*$days2027/$daysYear
$consP2PublishedEps = $consEps27*$days2026/$daysYear + $consEps28*$days2027/$daysYear
Write-Output ('CONSENSUS|P1NI={0}|P1DerivedEPS={1}|P1PublishedEPS={2}|P2NI={3}|P2DerivedEPS={4}|P2PublishedEPS={5}|P1NIGap={6}|P1EPSGap={7}|P2NIGap={8}|P2EPSGap={9}' -f $consP1Ni,$consP1DerivedEps,$consP1PublishedEps,$consP2Ni,$consP2DerivedEps,$consP2PublishedEps,($weightedP1Ni-$consP1Ni),($weightedP1Eps-$consP1DerivedEps),($weightedP2Ni-$consP2Ni),($weightedP2Eps-$consP2DerivedEps))

# Morningstar-method diagnostics. These do not enter the model.
# 1) Refute's already-calculated +/-100bp cost-of-equity sensitivities.
$weightedRateDown = [decimal]0
$weightedRateUp = [decimal]0
$weightedImmediateRonicCap = [decimal]0
foreach ($f in $finals) {
    $weightedRateDown += $f.case.p * (Value $f.case $f.built $true ($r-[decimal]0.01))
    $weightedRateUp += $f.case.p * (Value $f.case $f.built $true ($r+[decimal]0.01))
    $term = TerminalChecks $f.case $f.built
    $weightedImmediateRonicCap += $f.case.p * ($f.value + $term.moatCapPer)
}
Write-Output ('BRIDGE_RATE|Base={0}|RateDown={1}|EffectDown={2}|RateUp={3}|EffectUp={4}|ImmediateRonicCap={5}|RonicCapEffect={6}' -f $weightedValue,$weightedRateDown,($weightedRateDown-$weightedValue),$weightedRateUp,($weightedRateUp-$weightedValue),$weightedImmediateRonicCap,($weightedImmediateRonicCap-$weightedValue))

# 2) Apply a finite Morningstar-style moat fade after year 10: marginal RONIC
# declines linearly to r over years 11-20, then equals r in perpetuity.
function ValueWithTwentyYearMoatFade($s,$built) {
    if ($s.id -eq 'O6') { return Value $s $built $true }
    $rows = $built.rows
    $df = [decimal]1
    $pv = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $df *= ([decimal]1+$r)
        $pv += $rows[$i].ocf/$df
    }
    $rev = $rows[9].revenue
    $nopat = $rows[9].nopat
    $start = TerminalChecks $s $built
    $startRonic = $start.cashRonic
    if ($startRonic -lt $r) { $startRonic = $r }
    $lastNi = $rows[9].ni
    for ($y=11; $y -le 20; $y++) {
        $revNext = $rev * ([decimal]1+$s.terminalG)
        $nopatNext = $revNext * $s.opm[9] * ([decimal]1-$tax)
        $niNext = ($revNext*$s.opm[9]-$fixedInterest)*([decimal]1-$tax)
        $step = [decimal]($y-10) / [decimal]10
        $ronic = $startRonic - ($startRonic-$r)*$step
        $reinvestment = ($nopatNext-$nopat)/$ronic
        $owner = $niNext-$reinvestment
        $df *= ([decimal]1+$r)
        $pv += $owner/$df
        $rev = $revNext
        $nopat = $nopatNext
        $lastNi = $niNext
    }
    $rev21 = $rev * ([decimal]1+$s.terminalG)
    $nopat21 = $rev21 * $s.opm[9] * ([decimal]1-$tax)
    $ni21 = ($rev21*$s.opm[9]-$fixedInterest)*([decimal]1-$tax)
    $reinvestment21 = ($nopat21-$nopat)/$r
    $owner21 = $ni21-$reinvestment21
    $terminal = $owner21/($r-$s.terminalG)
    $pv += $terminal/$df + $excess
    if ($pv -lt 0) { $pv = [decimal]0 }
    return $pv/$shares
}

$weightedTwentyYearFade = [decimal]0
foreach ($f in $finals) {
    $fadeValue = ValueWithTwentyYearMoatFade $f.case $f.built
    $weightedTwentyYearFade += $f.case.p*$fadeValue
    Write-Output ('MOAT_FADE|{0}|Base={1}|Fade20={2}|Effect={3}' -f $f.case.id,$f.value,$fadeValue,($fadeValue-$f.value))
}
Write-Output ('BRIDGE_MOAT|Base={0}|Fade20={1}|Effect={2}' -f $weightedValue,$weightedTwentyYearFade,($weightedTwentyYearFade-$weightedValue))

# 3) MCH's disclosed conventions: 9.5% WACC, five-year DCF and 490m shares.
# Keep cash-flow basis and terminal convention unchanged one at a time.
$mchRate = [decimal]0.095
$weightedMchRate = [decimal]0
foreach ($f in $finals) {
    $weightedMchRate += $f.case.p * (Value $f.case $f.built $true $mchRate)
}

function ValueAtFiveYears($s,$built) {
    if ($s.id -eq 'O6') { return Value $s $built $true }
    $df = [decimal]1
    $pv = [decimal]0
    for ($i=0; $i -lt 5; $i++) {
        $df *= ([decimal]1+$r)
        $pv += $built.rows[$i].ocf/$df
    }
    $terminal = $built.rows[5].ocf/($r-$s.terminalG)
    $pv += $terminal/$df + $excess
    if ($pv -lt 0) { $pv = [decimal]0 }
    return $pv/$shares
}

$weightedFiveYear = [decimal]0
foreach ($f in $finals) {
    $weightedFiveYear += $f.case.p * (ValueAtFiveYears $f.case $f.built)
}
$mchShares = [decimal]490
$weightedMchShares = $weightedValue*$shares/$mchShares
Write-Output ('BRIDGE_MCH|Base={0}|Rate9.5={1}|RateEffect={2}|FiveYear={3}|FiveYearEffect={4}|Shares490={5}|ShareEffect={6}|TTMRevenueGap={7}|GuideGap={8}' -f $weightedValue,$weightedMchRate,($weightedMchRate-$weightedValue),$weightedFiveYear,($weightedFiveYear-$weightedValue),$weightedMchShares,($weightedMchShares-$weightedValue),([decimal]70.8-[decimal]74.729),([decimal]72.9-$guide2026/1000))

# Direct two-period owner-income diagnostic for the consensus gap. This holds every
# other modeled cash-flow item and all later periods fixed.
$consensusTwoYearEffect = (($consP1Ni-$weightedP1Ni)/([decimal]1+$r) + ($consP2Ni-$weightedP2Ni)/(([decimal]1+$r)*([decimal]1+$r)))/$shares
$compactP1IfIncremental = -([decimal]1000/([decimal]1+$r))/$shares
Write-Output ('DIRECT_EFFECTS|ConsensusTwoYear={0}|CompactOneBillionP1={1}|CapexHeadroomVs3.5={2}' -f $consensusTwoYearEffect,$compactP1IfIncremental,($weightedCapex1-[decimal]3500))

# Arithmetic controls.
$probability = [decimal]0
foreach ($s in $cases) { $probability += $s.p }
Write-Output ('CONTROL|Known={0}|Probability={1}|Rate={2}' -f ([decimal]2+[decimal]3),$probability,$r)
