$ErrorActionPreference = 'Stop'

# Albemarle compare-stage calculations. Monetary figures are USD millions,
# shares are millions and rates are decimals. All arithmetic is decimal.

function D5([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F5([decimal]$x, [int]$n = 3) { $x.ToString("0.$(('0' * $n))", [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic smoke test.
$smoke5 = (D5 '1') + ((D5 '2') / (D5 '4'))
if ($smoke5 -ne (D5 '1.5')) { throw 'Decimal arithmetic failed' }

# Import the independently recomputed, corrected paths from the refute stage.
# Suppress that script's report output; this script uses its stated drivers and
# calculation function, not a transcribed value schedule.
$ignored5 = . "$PSScriptRoot\04-refute-recompute.ps1"

$daysP1Cy2026 = D5 '47'
$daysP1Cy2027 = D5 '318'
$daysCy = D5 '365'
$daysP2Cy2027 = D5 '47'
$daysP2Cy2028 = D5 '319'
$daysLeap = D5 '366'

function Rebase-Calendar([decimal]$cyA, [decimal]$cyB, [decimal]$daysA, [decimal]$daysB, [decimal]$denominator) {
    (($cyA * $daysA) + ($cyB * $daysB)) / $denominator
}

# Outside consensus inputs. QDD is adjusted EPS; its implied NI is rebased to
# this run's 137.136849m diluted count. Simply Wall St's "earnings" is treated
# as GAAP common earnings because its 9/30/26 TTM observation (515m) reconciles
# to Albemarle's filed TTM common NI (514.881m).
$qdd = [ordered]@{
    Revenue2026=D5 '6093'; Revenue2027=D5 '5687'; Revenue2028=D5 '6167'
    EPS2026=D5 '10.44'; EPS2027=D5 '7.79'; EPS2028=D5 '9.86'
}
$sws = [ordered]@{
    Revenue2026=D5 '6030'; Revenue2027=D5 '5853'; Revenue2028=D5 '6249'
    Earnings2026=D5 '1080'; Earnings2027=D5 '1110'; Earnings2028=D5 '1883'
}

$qddNi2026 = $qdd.EPS2026 * $shareCount
$qddNi2027 = $qdd.EPS2027 * $shareCount
$qddNi2028 = $qdd.EPS2028 * $shareCount

$consensus = [ordered]@{
    P1QddRevenue=Rebase-Calendar $qdd.Revenue2026 $qdd.Revenue2027 $daysP1Cy2026 $daysP1Cy2027 $daysCy
    P1QddNI=Rebase-Calendar $qddNi2026 $qddNi2027 $daysP1Cy2026 $daysP1Cy2027 $daysCy
    P2QddRevenue=Rebase-Calendar $qdd.Revenue2027 $qdd.Revenue2028 $daysP2Cy2027 $daysP2Cy2028 $daysLeap
    P2QddNI=Rebase-Calendar $qddNi2027 $qddNi2028 $daysP2Cy2027 $daysP2Cy2028 $daysLeap
    P1SwsRevenue=Rebase-Calendar $sws.Revenue2026 $sws.Revenue2027 $daysP1Cy2026 $daysP1Cy2027 $daysCy
    P1SwsNI=Rebase-Calendar $sws.Earnings2026 $sws.Earnings2027 $daysP1Cy2026 $daysP1Cy2027 $daysCy
    P2SwsRevenue=Rebase-Calendar $sws.Revenue2027 $sws.Revenue2028 $daysP2Cy2027 $daysP2Cy2028 $daysLeap
    P2SwsNI=Rebase-Calendar $sws.Earnings2027 $sws.Earnings2028 $daysP2Cy2027 $daysP2Cy2028 $daysLeap
}

# Corrected model series. O5 is a restructuring path and is included in the
# probability-weighted series with its stated period revenue and common NI.
$o5Compare = @(
    [pscustomobject]@{ Revenue=D5 '4000'; CommonNI=D5 '-720' },
    [pscustomobject]@{ Revenue=D5 '3500'; CommonNI=D5 '-700' }
)
$weightedModel = @()
for ($i=0; $i -lt 2; $i++) {
    $revenue = D5 '0'
    $commonNI = D5 '0'
    foreach ($id in @('O1','O2','O3','O4')) {
        $revenue += $probability[$id] * $audit[$id].Corrected.Rows[$i].Revenue
        $commonNI += $probability[$id] * $audit[$id].Corrected.Rows[$i].CommonNI
    }
    $revenue += $probability.O5 * $o5Compare[$i].Revenue
    $commonNI += $probability.O5 * $o5Compare[$i].CommonNI
    $weightedModel += [pscustomobject]@{ Revenue=$revenue; CommonNI=$commonNI; EPS=$commonNI/$shareCount }
}

$o1P1 = $audit.O1.Corrected.Rows[0]
$o1P2 = $audit.O1.Corrected.Rows[1]

# Gap convention: consensus GAAP common NI minus O1 common NI. "Basis" is the
# preferred-dividend calendar-allocation mismatch that can be calculated from
# primary evidence. The rest of any basis mismatch (future one-offs, cash
# income and adjusted items) is unavailable and is not assigned a number.
$annualPreferred2026 = $onePreferredDividend * (D5 '4')
$annualPreferred2027 = $onePreferredDividend
$consensusPreferredP1 = Rebase-Calendar $annualPreferred2026 $annualPreferred2027 $daysP1Cy2026 $daysP1Cy2027 $daysCy
$modelPreferredP1 = $onePreferredDividend * (D5 '2')
$basisP1 = $modelPreferredP1 - $consensusPreferredP1
$consensusPreferredP2 = Rebase-Calendar $annualPreferred2027 (D5 '0') $daysP2Cy2027 $daysP2Cy2028 $daysLeap
$modelPreferredP2 = D5 '0'
$basisP2 = $modelPreferredP2 - $consensusPreferredP2

function Gap-Parts([decimal]$consensusNI, [decimal]$consensusRevenue, $o1Row, [decimal]$basis) {
    $gap = $consensusNI - $o1Row.CommonNI
    $o1NetMargin = $o1Row.CommonNI / $o1Row.Revenue
    $scale = ($consensusRevenue - $o1Row.Revenue) * $o1NetMargin
    $margin = $gap - $basis - $scale
    [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin-$gap; O1NetMargin=$o1NetMargin }
}
$gapP1 = Gap-Parts $consensus.P1SwsNI $consensus.P1SwsRevenue $o1P1 $basisP1
$gapP2 = Gap-Parts $consensus.P2SwsNI $consensus.P2SwsRevenue $o1P2 $basisP2

# Corrected weighted base value.
$baseValues = [ordered]@{}
$weightedBase = D5 '0'
foreach ($id in @('O1','O2','O3','O4')) {
    $baseValues[$id] = $audit[$id].Corrected.PerShare
    $weightedBase += $probability[$id] * $baseValues[$id]
}

# MCH diagnostic 1: use 10.5% as the equity discount rate while holding all
# model drivers fixed. MCH calls 10.5% WACC, so this is a diagnostic convention
# change rather than an economically equivalent valuation.
$savedRate5 = $rate
$rate = D5 '0.105'
$weightedAtMchRate = D5 '0'
$mchRateValues = [ordered]@{}
foreach ($s in $scenarios) {
    $result = Get-AuditPath $s (D5 '0') 2 $correctedExcess
    $mchRateValues[$s.ID] = $result.PerShare
    $weightedAtMchRate += $probability[$s.ID] * $result.PerShare
}
# O5 remains at the common-equity floor at both rates.
$mchRateEffect = $weightedAtMchRate - $weightedBase
$rate = $savedRate5

# MCH diagnostic 2: its single DCF uses 2.5% terminal growth. O1-O3 already use
# 2.5%; change only O4 from 2.0% to 2.5%, holding every other driver fixed.
$o4 = $scenarios | Where-Object ID -eq 'O4'
$o4At25 = $o4.PSObject.Copy()
$o4At25.G = D5 '0.025'
$o4At25Result = Get-AuditPath $o4At25 (D5 '0') 2 $correctedExcess
$mchGrowthWeightedEffect = ($o4At25Result.PerShare - $baseValues.O4) * $probability.O4

# MCH diagnostic 3: replace this run's 137.136849m diluted denominator with
# MCH's disclosed 119m denominator, holding total model equity fixed.
$mchShares = D5 '119'
$weightedAtMchShares = ($weightedBase * $shareCount) / $mchShares
$mchShareEffect = $weightedAtMchShares - $weightedBase

# MCH diagnostic 4: replace the owner-cash continuing value with MCH's 10x
# EBITDA exit convention at period 10. Since 10x EBITDA is an enterprise-value
# convention, subtract period-10 debt before discounting. Keep this run's
# 10-year horizon, 9.56% equity rate, owner-cash explicit receipts, corrected
# excess assets and diluted share count so that only the terminal convention
# changes. This intentionally capitalizes the pre-2044 O1/O2 economics and is
# a diagnostic, not an adopted valuation.
$weightedAt10x = D5 '0'
$exit10xValues = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $path = $audit[$id].Corrected
    $pvExplicit = D5 '0'
    foreach ($row in $path.Rows) { $pvExplicit += $row.OwnerCash / (Pow4 $savedRate5 $row.Period) }
    $last = $path.Rows[-1]
    $terminalEquityAt10 = ((D5 '10') * $last.EBITDA) - $last.Debt
    $equity = $pvExplicit + ($terminalEquityAt10 / (Pow4 $savedRate5 10)) + $correctedExcess
    $perShare = $equity / $shareCount
    if ($perShare -lt 0) { $perShare = D5 '0' }
    $exit10xValues[$id] = $perShare
    $weightedAt10x += $probability[$id] * $perShare
}
$mchExitEffect = $weightedAt10x - $weightedBase

"Decimal smoke test: 1 + 2 / 4 = $(F5 $smoke5 3) PASS"
"Calendar weights: P1 47/365 CY2026 + 318/365 CY2027; P2 47/366 CY2027 + 319/366 CY2028"
""
"Period | Series | Revenue | Common NI | EPS"
"P1 | QDD adjusted | $(F5 $consensus.P1QddRevenue 3) | $(F5 $consensus.P1QddNI 3) | $(F5 ($consensus.P1QddNI/$shareCount) 3)"
"P1 | Simply Wall St GAAP proxy | $(F5 $consensus.P1SwsRevenue 3) | $(F5 $consensus.P1SwsNI 3) | $(F5 ($consensus.P1SwsNI/$shareCount) 3)"
"P1 | Model weighted | $(F5 $weightedModel[0].Revenue 3) | $(F5 $weightedModel[0].CommonNI 3) | $(F5 $weightedModel[0].EPS 3)"
"P1 | O1 | $(F5 $o1P1.Revenue 3) | $(F5 $o1P1.CommonNI 3) | $(F5 ($o1P1.CommonNI/$shareCount) 3)"
"P2 | QDD adjusted | $(F5 $consensus.P2QddRevenue 3) | $(F5 $consensus.P2QddNI 3) | $(F5 ($consensus.P2QddNI/$shareCount) 3)"
"P2 | Simply Wall St GAAP proxy | $(F5 $consensus.P2SwsRevenue 3) | $(F5 $consensus.P2SwsNI 3) | $(F5 ($consensus.P2SwsNI/$shareCount) 3)"
"P2 | Model weighted | $(F5 $weightedModel[1].Revenue 3) | $(F5 $weightedModel[1].CommonNI 3) | $(F5 $weightedModel[1].EPS 3)"
"P2 | O1 | $(F5 $o1P2.Revenue 3) | $(F5 $o1P2.CommonNI 3) | $(F5 ($o1P2.CommonNI/$shareCount) 3)"
""
"P1 gap: total $(F5 $gapP1.Gap 3) = basis $(F5 $gapP1.Basis 3) + scale $(F5 $gapP1.Scale 3) + margin $(F5 $gapP1.Margin 3); check $(F5 $gapP1.Check 9); O1 net margin $(F5 $gapP1.O1NetMargin 6)"
"P2 gap: total $(F5 $gapP2.Gap 3) = basis $(F5 $gapP2.Basis 3) + scale $(F5 $gapP2.Scale 3) + margin $(F5 $gapP2.Margin 3); check $(F5 $gapP2.Check 9); O1 net margin $(F5 $gapP2.O1NetMargin 6)"
"Preferred allocation: consensus P1 $(F5 $consensusPreferredP1 3), model P1 $(F5 $modelPreferredP1 3); consensus P2 $(F5 $consensusPreferredP2 3), model P2 $(F5 $modelPreferredP2 3)"
""
"Corrected weighted base $(F5 $weightedBase 6)"
"MCH 10.5% rate diagnostic: weighted $(F5 $weightedAtMchRate 6); effect $(F5 $mchRateEffect 6)"
foreach ($id in @('O1','O2','O3','O4')) { "MCH rate ${id}: $(F5 $mchRateValues[$id] 6); effect $(F5 ($mchRateValues[$id]-$baseValues[$id]) 6)" }
"MCH 2.5% terminal-growth diagnostic: O4 $(F5 $o4At25Result.PerShare 6); O4 effect $(F5 ($o4At25Result.PerShare-$baseValues.O4) 6); weighted effect $(F5 $mchGrowthWeightedEffect 6)"
"MCH 119m share-count diagnostic: weighted $(F5 $weightedAtMchShares 6); effect $(F5 $mchShareEffect 6)"
foreach ($id in @('O1','O2','O3','O4')) {
    $atMchShares = ($baseValues[$id] * $shareCount) / $mchShares
    "MCH shares ${id}: $(F5 $atMchShares 6); effect $(F5 ($atMchShares-$baseValues[$id]) 6)"
}
"MCH 10x period-10 EBITDA exit diagnostic: weighted $(F5 $weightedAt10x 6); effect $(F5 $mchExitEffect 6)"
foreach ($id in @('O1','O2','O3','O4')) { "MCH exit ${id}: $(F5 $exit10xValues[$id] 6); effect $(F5 ($exit10xValues[$id]-$baseValues[$id]) 6)" }
