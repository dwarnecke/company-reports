$ErrorActionPreference = 'Stop'

# Reuse the independently reconstructed driver schedules from the refute stage.
# Capturing its emitted audit text leaves all [decimal] inputs, functions and
# reconstructed rows in this scope without importing any outside valuation.
$refuteAudit = . .\refute_calc.ps1

function WeightedFlow([int]$rowIndex, [string]$field) {
    $total = [decimal]0
    foreach ($x in $results) {
        $total += $x.Probability * [decimal]$x.Rows[$rowIndex].$field
    }
    return $total
}

$p1Ni = WeightedFlow 0 'Nopat'
$p2Ni = WeightedFlow 1 'Nopat'
$p1Eps = $p1Ni / $shares
$p2Eps = $p2Ni / $shares
$modelFy2027Ni = $p1Ni + ([decimal]0.25 * ($p2Ni - $p1Ni))
$modelFy2027Eps = $modelFy2027Ni / $shares

# MarketScreener/FactSet-style quarterly consensus, rebased to the model's
# rolling October-to-October periods. P1 contains 2/91 of current Q3 and 90/91
# of the next Q3. P2 uses the remaining 1/91, next Q4, and allocates FY2029 Q1-
# Q3 net income using FY2028's observed consensus seasonal share.
$consP1Ni = ([decimal]2/[decimal]91)*[decimal]7.16 + [decimal]14.56 + [decimal]10.5 + [decimal]9.8 + ([decimal]90/[decimal]91)*[decimal]10.9
$fy2028Q1ToQ3 = [decimal]10.5 + [decimal]9.8 + [decimal]10.9
$fy2028AnnualNi = [decimal]46.8
$fy2029AnnualNi = [decimal]48.5
$fy2029Q1ToQ3Allocated = $fy2029AnnualNi * $fy2028Q1ToQ3 / $fy2028AnnualNi
$consP2Ni = ([decimal]1/[decimal]91)*[decimal]10.9 + [decimal]15.5 + $fy2029Q1ToQ3Allocated
$consP1EpsModelShares = $consP1Ni / $shares
$consP2EpsModelShares = $consP2Ni / $shares

# Share-count convention diagnostic using Argus's projected 12.1m shares.
$argusShares = [decimal]12.1
$shareConventionValue = $correctedScenario * $shares / $argusShares

# Argus multiple bridge. The model-aligned FY2027 earnings proxy linearly
# interpolates the rolling annual NI between P1 (Oct-2027) and P2 (Oct-2028).
$modelEpsAt14x = [decimal]14 * $modelFy2027Eps
$argusEpsAt14x = [decimal]14 * [decimal]3.86

# Kennondale exit-method diagnostic: first change only the P10 terminal method
# to 7x EBITDA; then additionally shorten the exit date to P2. The model's
# hurdle is retained because the outside paper does not disclose a discount rate.
$exit10Weighted = [decimal]0
$exit2Weighted = [decimal]0
foreach ($x in $results) {
    $exit10Equity = $x.PvExplicit
    $exit2Equity = [decimal]0
    if ($x.Id -ne 'O6') {
        $p10 = $x.Rows[9]
        $p2 = $x.Rows[1]
        $exit10Equity += ([decimal]7 * ($p10.Pretax + $p10.Da)) / (DF $rate 10)
        $exit2Equity = ($x.Rows[0].OwnerCash / (DF $rate 1)) + ($x.Rows[1].OwnerCash / (DF $rate 2)) + (([decimal]7 * ($p2.Pretax + $p2.Da)) / (DF $rate 2))
    } else {
        foreach ($row in $x.Rows) { $exit2Equity += $row.OwnerCash / (DF $rate $row.P) }
    }
    $exit10Ps = $exit10Equity / $shares
    $exit2Ps = $exit2Equity / $shares
    if ($exit10Ps -lt 0) { $exit10Ps = [decimal]0 }
    if ($exit2Ps -lt 0) { $exit2Ps = [decimal]0 }
    $exit10Weighted += $x.Probability * $exit10Ps
    $exit2Weighted += $x.Probability * $exit2Ps
}

# Practitioner rate diagnostic: replace 9.18% with 10.5%, retaining every
# operating driver. At 10.5%, O1's modeled 10.20% terminal RONIC is already
# below the hurdle, so no additional refute-stage reinvestment correction binds.
$baseRate = $rate
$rate = [decimal]0.105
$highRateResults = @()
foreach ($c in $cases) { $highRateResults += Rebuild $c }
$highRateScenario = [decimal]0
foreach ($x in $highRateResults) { $highRateScenario += $x.Probability * $x.PerShare }
$rate = $baseRate

"known-test=$([decimal]2+[decimal]2)"
"model|P1NI=$p1Ni|P1EPS=$p1Eps|P2NI=$p2Ni|P2EPS=$p2Eps|FY2027ProxyNI=$modelFy2027Ni|FY2027ProxyEPS=$modelFy2027Eps"
"consensus|P1NI=$consP1Ni|P1EPSModelShares=$consP1EpsModelShares|P1NIGap=$($p1Ni-$consP1Ni)|P1GapPct=$(($p1Ni/$consP1Ni)-1)|P2NI=$consP2Ni|P2EPSModelShares=$consP2EpsModelShares|P2NIGap=$($p2Ni-$consP2Ni)|P2GapPct=$(($p2Ni/$consP2Ni)-1)|FY2029Q1ToQ3Allocated=$fy2029Q1ToQ3Allocated"
foreach ($x in $results) {
    "outcome|$($x.Id)|P1NI=$($x.Rows[0].Nopat)|P1EPS=$($x.Rows[0].Nopat/$shares)|P2NI=$($x.Rows[1].Nopat)|P2EPS=$($x.Rows[1].Nopat/$shares)"
}
"argus|base=$correctedScenario|shareConvention=$shareConventionValue|shareEffect=$($shareConventionValue-$correctedScenario)|modelEPS14x=$modelEpsAt14x|multipleEffect=$($modelEpsAt14x-$correctedScenario)|argusEPS14x=$argusEpsAt14x|earningsStep=$($argusEpsAt14x-$modelEpsAt14x)"
"kennondale|base=$correctedScenario|P10Exit7x=$exit10Weighted|terminalMethodEffect=$($exit10Weighted-$correctedScenario)|P2Exit7x=$exit2Weighted|shortenEffect=$($exit2Weighted-$exit10Weighted)|totalEffect=$($exit2Weighted-$correctedScenario)"
"rate|base=$correctedScenario|at10.5=$highRateScenario|effect=$($highRateScenario-$correctedScenario)"
