# Stage 05 Compare: consensus date rebase, model gaps, and outside-method diagnostics.
# All currency figures are USD millions except per-share figures.

$ErrorActionPreference = 'Stop'

# Reproducibility check for decimal arithmetic.
$known = [decimal]0.1 + [decimal]0.2
if ($known -ne [decimal]0.3) { throw 'Decimal arithmetic self-test failed.' }

# Model constants and corrected Refute-stage values.
$sharesDiluted = [decimal]449.226682
$sharesIssuedJune = [decimal]379.160066
$prob = @{
    O1 = [decimal]0.23
    O2 = [decimal]0.39
    O3 = [decimal]0.24
    O4 = [decimal]0.11
    O5 = [decimal]0.03
}
$value = @{
    O1 = [decimal]'20.521053050'
    O2 = [decimal]'14.092254457'
    O3 = [decimal]'2.052339375'
    O4 = [decimal]0
    O5 = [decimal]0
}

# Period 1 and 2 model revenue and common net income from the corrected schedules.
$model = @{
    O1 = @{ P1Rev=[decimal]'4866.809847'; P1NI=[decimal]'191.463924'; P2Rev=[decimal]'5642.475478'; P2NI=[decimal]'340.737426' }
    O2 = @{ P1Rev=[decimal]'4876.322802'; P1NI=[decimal]'140.707741'; P2Rev=[decimal]'5632.617704'; P2NI=[decimal]'254.341267' }
    O3 = @{ P1Rev=[decimal]'4268.264980'; P1NI=[decimal]'-35.077803'; P2Rev=[decimal]'4476.760843'; P2NI=[decimal]'7.375291' }
    O4 = @{ P1Rev=[decimal]'3655.065020'; P1NI=[decimal]'-446.805332'; P2Rev=[decimal]'3285.490416'; P2NI=[decimal]'-528.052667' }
    O5 = @{ P1Rev=[decimal]0; P1NI=[decimal]0; P2Rev=[decimal]0; P2NI=[decimal]0 }
}

# MarketScreener consensus inputs as retrieved 2026-11-12.
$q = @{
    Rev2026Q4 = [decimal]'1115'
    NI2026Q4  = [decimal]'40.8'
    Rev2027Q1 = [decimal]'1067'
    Rev2027Q2 = [decimal]'1145'
    Rev2027Q3 = [decimal]'1158'
    Rev2027Q4 = [decimal]'1362'
    NI2027Q1  = [decimal]'22.5'
    NI2027Q2  = [decimal]'51.27'
    NI2027Q3  = [decimal]'6.746'
    NI2027Q4  = [decimal]'121.1'
    Rev2028Q1 = [decimal]'1223'
    Rev2028Q2 = [decimal]'1306'
    NI2028Q1  = [decimal]'65.1'
    NI2028Q2  = [decimal]'87.06'
    Rev2028FY = [decimal]'5465'
    NI2028FY  = [decimal]'384.6'
}

# Q3/Q4 2028 are not published in the accessible consensus table. Allocate the
# published H2 remainder using the 2027 H2 Q3/Q4 seasonal split, separately for
# revenue and net income. This is a derived timing allocation, not a forecast.
$rev2028H2 = $q.Rev2028FY - $q.Rev2028Q1 - $q.Rev2028Q2
$ni2028H2 = $q.NI2028FY - $q.NI2028Q1 - $q.NI2028Q2
$revQ3Share = $q.Rev2027Q3 / ($q.Rev2027Q3 + $q.Rev2027Q4)
$niQ3Share = $q.NI2027Q3 / ($q.NI2027Q3 + $q.NI2027Q4)
$q.Rev2028Q3 = $rev2028H2 * $revQ3Share
$q.Rev2028Q4 = $rev2028H2 - $q.Rev2028Q3
$q.NI2028Q3 = $ni2028H2 * $niQ3Share
$q.NI2028Q4 = $ni2028H2 - $q.NI2028Q3

# Nov. 12-to-Nov. 12 rebasing. Q4 has 92 days. Period 1 includes the last 49
# days of 2026 Q4, 2027 Q1-Q3, and the first 43 days of 2027 Q4. Period 2 uses
# the corresponding pieces of 2027 Q4 and 2028 Q4.
$d49 = [decimal]49 / [decimal]92
$d43 = [decimal]43 / [decimal]92
$consP1Rev = $d49*$q.Rev2026Q4 + $q.Rev2027Q1 + $q.Rev2027Q2 + $q.Rev2027Q3 + $d43*$q.Rev2027Q4
$consP1NI  = $d49*$q.NI2026Q4  + $q.NI2027Q1  + $q.NI2027Q2  + $q.NI2027Q3  + $d43*$q.NI2027Q4
$consP2Rev = $d49*$q.Rev2027Q4 + $q.Rev2028Q1 + $q.Rev2028Q2 + $q.Rev2028Q3 + $d43*$q.Rev2028Q4
$consP2NI  = $d49*$q.NI2027Q4  + $q.NI2028Q1  + $q.NI2028Q2  + $q.NI2028Q3  + $d43*$q.NI2028Q4

function Weighted([string]$field) {
    $sum = [decimal]0
    foreach ($id in @('O1','O2','O3','O4','O5')) { $sum += $prob[$id] * $model[$id][$field] }
    return $sum
}

$pwP1Rev = Weighted 'P1Rev'
$pwP1NI = Weighted 'P1NI'
$pwP2Rev = Weighted 'P2Rev'
$pwP2NI = Weighted 'P2NI'

# Gap convention: consensus NI less O2 NI. Basis is zero because both series
# use reported common-attributable NI; the outside share count affects EPS only.
# Scale values the revenue gap at O2's modeled net margin; margin is residual.
$gapP1 = $consP1NI - $model.O2.P1NI
$scaleP1 = ($consP1Rev - $model.O2.P1Rev) * ($model.O2.P1NI / $model.O2.P1Rev)
$marginP1 = $gapP1 - $scaleP1
$gapP2 = $consP2NI - $model.O2.P2NI
$scaleP2 = ($consP2Rev - $model.O2.P2Rev) * ($model.O2.P2NI / $model.O2.P2Rev)
$marginP2 = $gapP2 - $scaleP2

# Original probability-weighted value and a tested-but-not-adopted one-point
# reallocation from O3 to O1. Primary announcements prove availability, while
# partner pages show multi-homing and no usage or economics; the test therefore
# remains a sensitivity rather than a model correction.
$weightedOld = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) { $weightedOld += $prob[$id] * $value[$id] }
$probTest = @{} + $prob
$probTest.O1 = [decimal]0.24
$probTest.O3 = [decimal]0.23
$weightedTest = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) { $weightedTest += $probTest[$id] * $value[$id] }
$distributionTestEffect = $weightedTest - $weightedOld

# Diagnostic only: substitute issued shares for the model's gross diluted count.
# This is not applied because issued shares omit potential dilution.
$shareDiagnostic = @{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $equity = $value[$id] * $sharesDiluted
    $shareDiagnostic[$id] = ($equity / $sharesIssuedJune) - $value[$id]
}
$weightedShareDiagnostic = (($weightedOld * $sharesDiluted) / $sharesIssuedJune) - $weightedOld
$morningstarFv = [decimal]'38.30'
$simplyWallStFv = [decimal]'6.21'
$morningstarGap = $morningstarFv - $weightedOld
$simplyWallStGap = $simplyWallStFv - $weightedOld

"Decimal test: 0.1 + 0.2 = $known"
"Probability total, old: $(($prob.Values | Measure-Object -Sum).Sum)"
"Probability total, tested reallocation: $(($probTest.Values | Measure-Object -Sum).Sum)"
"Derived 2028 Q3/Q4 revenue: {0:N6} / {1:N6}" -f $q.Rev2028Q3,$q.Rev2028Q4
"Derived 2028 Q3/Q4 common NI: {0:N6} / {1:N6}" -f $q.NI2028Q3,$q.NI2028Q4
"Consensus P1 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $consP1Rev,$consP1NI,($consP1NI/$sharesDiluted)
"Consensus P2 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $consP2Rev,$consP2NI,($consP2NI/$sharesDiluted)
"PW model P1 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $pwP1Rev,$pwP1NI,($pwP1NI/$sharesDiluted)
"PW model P2 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $pwP2Rev,$pwP2NI,($pwP2NI/$sharesDiluted)
"O2 model P1 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $model.O2.P1Rev,$model.O2.P1NI,($model.O2.P1NI/$sharesDiluted)
"O2 model P2 revenue / NI / EPS: {0:N6} / {1:N6} / {2:N6}" -f $model.O2.P2Rev,$model.O2.P2NI,($model.O2.P2NI/$sharesDiluted)
"P1 NI gap / basis / scale / margin: {0:N6} / 0 / {1:N6} / {2:N6}" -f $gapP1,$scaleP1,$marginP1
"P2 NI gap / basis / scale / margin: {0:N6} / 0 / {1:N6} / {2:N6}" -f $gapP2,$scaleP2,$marginP2
"Weighted retained / tested / test effect: {0:N9} / {1:N9} / {2:N9}" -f $weightedOld,$weightedTest,$distributionTestEffect
foreach ($id in @('O1','O2','O3','O4','O5')) { "Issued-share diagnostic ${id}: {0:+0.000000;-0.000000;0.000000}" -f $shareDiagnostic[$id] }
"Issued-share diagnostic weighted: {0:+0.000000;-0.000000;0.000000}" -f $weightedShareDiagnostic
"Morningstar 38.30 less retained weighted value: {0:+0.000000;-0.000000;0.000000}" -f $morningstarGap
"Simply Wall St 6.21 less retained weighted value: {0:+0.000000;-0.000000;0.000000}" -f $simplyWallStGap
