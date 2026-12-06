$ErrorActionPreference = 'Stop'

# Stage 05 Compare: rebase outside calendar-year consensus to the run's
# November 15 period ends and compare it with the refute-stage schedules.
# Monetary amounts are USD millions except EPS and per-share effects.

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function N([decimal]$x, [int]$places = 4) { $x.ToString("F$places", [Globalization.CultureInfo]::InvariantCulture) }

# Decimal arithmetic self-test required by policy.
$test = (D '1.25') + (D '2.75')
if ($test -ne (D '4.00')) { throw 'Decimal self-test failed.' }

# Constants from the corrected model.
$shares = D '326.197152'
$r = D '0.0956'
$probability = @((D '0.24'), (D '0.46'), (D '0.22'), (D '0.08'))

# S&P Global Market Intelligence consensus as displayed by Simply Wall St,
# updated 2026-11-13. Calendar-year figures.
$consensus2026Revenue = D '3205'
$consensus2026Earnings = D '-45'
$consensus2027Revenue = D '12298'
$consensus2027Earnings = D '-932'
$consensus2028Revenue = D '26024'
$consensus2028Earnings = D '325'
$consensus2027FCF = D '-22319'
$consensus2028FCF = D '-21217'
$consensus2027CFO = D '11098'
$consensus2028CFO = D '21711'

# Reported 9M 2026 figures from Nebius Q3 2026 interim statements.
$actual9M2026Revenue = D '1962.1'
$actual9M2026NetIncome = D '393.3'

# Exact calendar fractions. Period 1 is 2026-11-16 through 2027-11-15:
# 46/92 of Q4 2026 plus 319/365 of CY2027. Period 2 contains the
# remaining 46/365 of CY2027 and 320/366 of leap-year CY2028.
$q4DaysRemaining = D '46'
$q4Days = D '92'
$p1CY2027Days = D '319'
$days2027 = D '365'
$p2CY2027Days = D '46'
$p2CY2028Days = D '320'
$days2028 = D '366'

$consensusQ42026Revenue = $consensus2026Revenue - $actual9M2026Revenue
$consensusQ42026Earnings = $consensus2026Earnings - $actual9M2026NetIncome

$consensusP1Revenue = $consensusQ42026Revenue * $q4DaysRemaining / $q4Days + $consensus2027Revenue * $p1CY2027Days / $days2027
$consensusP1NI = $consensusQ42026Earnings * $q4DaysRemaining / $q4Days + $consensus2027Earnings * $p1CY2027Days / $days2027
$consensusP2Revenue = $consensus2027Revenue * $p2CY2027Days / $days2027 + $consensus2028Revenue * $p2CY2028Days / $days2028
$consensusP2NI = $consensus2027Earnings * $p2CY2027Days / $days2027 + $consensus2028Earnings * $p2CY2028Days / $days2028

# Refute-stage representative schedules. O4 is a six-month pre-event path;
# its corrected net income includes the estimated $143.6m customer-funding cost.
$p1Revenue = @((D '11850.0'), (D '11366.0'), (D '9720.0'), (D '3000.0'))
$p1NI = @((D '-2971.1'), (D '-3339.0'), (D '-4545.1'), (D '-2242.9'))
$p2Revenue = @((D '24400.0'), (D '21715.0'), (D '18940.0'), (D '0'))
$p2NI = @((D '-7997.6'), (D '-9344.0'), (D '-10484.3'), (D '0'))

function Weighted([decimal[]]$values) {
    [decimal]$sum = D '0'
    for ($i = 0; $i -lt $values.Count; $i++) { $sum += $values[$i] * $probability[$i] }
    $sum
}

$weightedP1Revenue = Weighted $p1Revenue
$weightedP1NI = Weighted $p1NI
$weightedP2Revenue = Weighted $p2Revenue
$weightedP2NI = Weighted $p2NI

# Gap convention: outside consensus minus O2. Scale is the revenue gap at
# O2's modeled net margin. The consensus provider does not disclose enough
# line-item detail to calculate basis, so the reported margin term is the
# zero-basis intercept: actual margin component = intercept - basis.
$o2P1Margin = $p1NI[1] / $p1Revenue[1]
$o2P2Margin = $p2NI[1] / $p2Revenue[1]
$gapP1 = $consensusP1NI - $p1NI[1]
$gapP2 = $consensusP2NI - $p2NI[1]
$scaleP1 = ($consensusP1Revenue - $p1Revenue[1]) * $o2P1Margin
$scaleP2 = ($consensusP2Revenue - $p2Revenue[1]) * $o2P2Margin
$marginInterceptP1 = $gapP1 - $scaleP1
$marginInterceptP2 = $gapP2 - $scaleP2

# Diagnostic only: assume the two net-income gaps flow one-for-one to owner
# cash while every other O2 input remains fixed. This is not an adoption.
$discount1 = D '1' + $r
$discount2 = $discount1 * $discount1
$twoPeriodPV = $gapP1 / $discount1 + $gapP2 / $discount2
$twoPeriodPerShare = $twoPeriodPV / $shares
$o2UnflooredBefore = D '-232.02'
$o2UnflooredAfterDiagnostic = $o2UnflooredBefore + $twoPeriodPerShare
$weightedUnflooredNIOnlyEffect = $twoPeriodPerShare * $probability[1]

# QDD's displayed 272m shares is a current-data discrepancy. Show the purely
# mechanical effect of replacing the model denominator, without adopting it.
$qddShares = D '272'
$o1EquityValue = D '29233.0'
$weightedEquityEquivalent = (D '21.51') * $shares
$qddO1PerShare = $o1EquityValue / $qddShares
$qddWeightedPerShare = $weightedEquityEquivalent / $qddShares

"Decimal self-test: $(N $test 2)"
"Probability total: $(N (($probability | Measure-Object -Sum).Sum) 10)"
"Consensus Q4 2026 residual: revenue $(N $consensusQ42026Revenue 4); earnings $(N $consensusQ42026Earnings 4)"
"Consensus P1: revenue $(N $consensusP1Revenue 4); NI $(N $consensusP1NI 4); EPS $(N ($consensusP1NI/$shares) 4)"
"Consensus P2: revenue $(N $consensusP2Revenue 4); NI $(N $consensusP2NI 4); EPS $(N ($consensusP2NI/$shares) 4)"
"Weighted model P1: revenue $(N $weightedP1Revenue 4); NI $(N $weightedP1NI 4); EPS $(N ($weightedP1NI/$shares) 4)"
"Weighted model P2: revenue $(N $weightedP2Revenue 4); NI $(N $weightedP2NI 4); EPS $(N ($weightedP2NI/$shares) 4)"
"O2 P1: revenue $(N $p1Revenue[1] 4); NI $(N $p1NI[1] 4); EPS $(N ($p1NI[1]/$shares) 4); net margin $(N ($o2P1Margin*100) 4)%"
"O2 P2: revenue $(N $p2Revenue[1] 4); NI $(N $p2NI[1] 4); EPS $(N ($p2NI[1]/$shares) 4); net margin $(N ($o2P2Margin*100) 4)%"
"P1 gap (consensus-O2): $(N $gapP1 4); scale $(N $scaleP1 4); zero-basis margin intercept $(N $marginInterceptP1 4)"
"P2 gap (consensus-O2): $(N $gapP2 4); scale $(N $scaleP2 4); zero-basis margin intercept $(N $marginInterceptP2 4)"
"Two-period NI-only PV effect on O2: $(N $twoPeriodPV 4), $(N $twoPeriodPerShare 4)/share; weighted unfloored effect $(N $weightedUnflooredNIOnlyEffect 4)/share; O2 unfloored diagnostic $(N $o2UnflooredAfterDiagnostic 4)/share; reported floor remains 0"
"QDD 272m-share diagnostic: O1 $(N $qddO1PerShare 4), effect $(N ($qddO1PerShare-(D '89.62')) 4); weighted $(N $qddWeightedPerShare 4), effect $(N ($qddWeightedPerShare-(D '21.51')) 4)"
"Annual consensus FCF: 2027 $(N $consensus2027FCF 1); 2028 $(N $consensus2028FCF 1)"
"Consensus-implied capex (CFO-FCF): 2027 $(N ($consensus2027CFO-$consensus2027FCF) 1); 2028 $(N ($consensus2028CFO-$consensus2028FCF) 1)"
