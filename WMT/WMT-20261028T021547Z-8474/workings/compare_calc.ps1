$ErrorActionPreference = 'Stop'

# Import the refuted model without repeating its report output. Variables and
# functions remain available in this scope after dot-sourcing.
. .\model_calc.ps1 | Out-Null

function Q([decimal]$x, [int]$n = 6) { return $x.ToString("N$n") }

function Weighted-PerShareAtRate([decimal]$rate) {
    $weighted = [decimal]0
    foreach ($m in $models) {
        $factor = [decimal]1
        $pv = [decimal]0
        foreach ($row in $m.Rows) {
            $factor = $factor * ([decimal]1 + $rate)
            $pv = $pv + $row.Owner / $factor
        }
        if ($m.Outcome.Id -ne 'O5') {
            $pv = $pv + $m.Rows[9].Owner * ([decimal]1 + $m.Outcome.G) / ($rate - $m.Outcome.G) / $factor + $excessAssets
        }
        if ($pv -lt 0) { $pv = [decimal]0 }
        $weighted = $weighted + $m.Outcome.Probability * ($pv / $shares)
    }
    return $weighted
}

function Weighted-PerShareAtShares([decimal]$newShares) {
    $weighted = [decimal]0
    foreach ($m in $models) {
        $weighted = $weighted + $m.Outcome.Probability * ($m.Equity / $newShares)
    }
    return $weighted
}

function Weighted-PerShareAtTerminalRonic([decimal]$ronic) {
    $weighted = [decimal]0
    foreach ($m in $models) {
        if ($m.Outcome.Id -eq 'O5') {
            $ps = [decimal]0
        } else {
            $x = $m.Rows[9]
            $g = $m.Outcome.G
            $nextCommonNi = $x.CommonNi * ([decimal]1 + $g)
            $nextNopat = $x.Nopat * ([decimal]1 + $g)
            $nextReinvestment = $nextNopat * $g / $ronic
            $nextOwner = $nextCommonNi - $nextReinvestment
            $eq = $m.PvCf + ($nextOwner / ($r - $g)) / $x.Discount + $excessAssets
            if ($eq -lt 0) { $eq = [decimal]0 }
            $ps = $eq / $shares
        }
        $weighted = $weighted + $m.Outcome.Probability * $ps
    }
    return $weighted
}

function Weighted-PerShareAtGrowth([decimal]$newGrowth) {
    $weighted = [decimal]0
    foreach ($m in $models) {
        if ($m.Outcome.Id -eq 'O5') {
            $ps = [decimal]0
        } else {
            $x = $m.Rows[9]
            $eq = $m.PvCf + ($x.Owner * ([decimal]1 + $newGrowth) / ($r - $newGrowth)) / $x.Discount + $excessAssets
            if ($eq -lt 0) { $eq = [decimal]0 }
            $ps = $eq / $shares
        }
        $weighted = $weighted + $m.Outcome.Probability * $ps
    }
    return $weighted
}

function Weighted-PerShareAtHorizonFive {
    $weighted = [decimal]0
    foreach ($m in $models) {
        $pv = [decimal]0
        for ($i = 0; $i -lt 5; $i++) { $pv = $pv + $m.Rows[$i].PvCf }
        if ($m.Outcome.Id -ne 'O5') {
            $x = $m.Rows[4]
            $g = $m.Outcome.G
            $pv = $pv + ($x.Owner * ([decimal]1 + $g) / ($r - $g)) / $x.Discount + $excessAssets
        }
        if ($pv -lt 0) { $pv = [decimal]0 }
        $weighted = $weighted + $m.Outcome.Probability * ($pv / $shares)
    }
    return $weighted
}

function Weighted-PerShareAtHorizonTwentyStable {
    $weighted = [decimal]0
    foreach ($m in $models) {
        if ($m.Outcome.Id -eq 'O5') {
            $ps = [decimal]0
        } else {
            $pv = $m.PvCf
            $factor = $m.Rows[9].Discount
            $owner = $m.Rows[9].Owner
            for ($t = 11; $t -le 20; $t++) {
                $owner = $owner * ([decimal]1 + $m.Outcome.G)
                $factor = $factor * ([decimal]1 + $r)
                $pv = $pv + $owner / $factor
            }
            $tv = $owner * ([decimal]1 + $m.Outcome.G) / ($r - $m.Outcome.G)
            $eq = $pv + $tv / $factor + $excessAssets
            if ($eq -lt 0) { $eq = [decimal]0 }
            $ps = $eq / $shares
        }
        $weighted = $weighted + $m.Outcome.Probability * $ps
    }
    return $weighted
}

function Weighted-PerShareWithO1MoatEndingAtTwenty {
    $weighted = [decimal]0
    foreach ($m in $models) {
        if ($m.Outcome.Id -ne 'O1') {
            $ps = $m.PerShare
        } else {
            $g = $m.Outcome.G
            $pv = $m.PvCf
            $factor = $m.Rows[9].Discount
            $owner = $m.Rows[9].Owner
            $commonNi = $m.Rows[9].CommonNi
            $nopat = $m.Rows[9].Nopat
            for ($t = 11; $t -le 20; $t++) {
                $owner = $owner * ([decimal]1 + $g)
                $commonNi = $commonNi * ([decimal]1 + $g)
                $nopat = $nopat * ([decimal]1 + $g)
                $factor = $factor * ([decimal]1 + $r)
                $pv = $pv + $owner / $factor
            }
            # At P21 new investment earns only the model hurdle; existing P20
            # economics are retained through the stated 20-year moat life.
            $nextCommonNi = $commonNi * ([decimal]1 + $g)
            $nextNopat = $nopat * ([decimal]1 + $g)
            $nextOwner = $nextCommonNi - $nextNopat * $g / $r
            $tv = $nextOwner / ($r - $g)
            $eq = $pv + $tv / $factor + $excessAssets
            if ($eq -lt 0) { $eq = [decimal]0 }
            $ps = $eq / $shares
        }
        $weighted = $weighted + $m.Outcome.Probability * $ps
    }
    return $weighted
}

$baseWeighted = [decimal]0
$weightedP1Ni = [decimal]0
$weightedP2Ni = [decimal]0
foreach ($m in $models) {
    $baseWeighted = $baseWeighted + $m.Outcome.Probability * $m.PerShare
    $weightedP1Ni = $weightedP1Ni + $m.Outcome.Probability * $m.Rows[0].CommonNi
    $weightedP2Ni = $weightedP2Ni + $m.Outcome.Probability * $m.Rows[1].CommonNi
}
$weightedP1Eps = $weightedP1Ni / $shares
$weightedP2Eps = $weightedP2Ni / $shares

# Exact quarter-day splice for P1, 28 October 2026 through 27 October 2027.
$consensusP1Eps = ([decimal]4 / [decimal]92) * [decimal]0.64 + [decimal]0.78 + [decimal]0.74 + [decimal]0.84 + ([decimal]88 / [decimal]92) * [decimal]0.76
$consensusP1Revenue = ([decimal]4 / [decimal]92) * [decimal]187300 + [decimal]200550 + [decimal]185450 + [decimal]196410 + ([decimal]88 / [decimal]92) * [decimal]195720
$consensusP1RebasedNi = $consensusP1Eps * $shares

# A second aggregator reports 0.73/0.85/0.78 for FY28 Q1-Q3 rather than
# 0.74/0.84/0.76. Keep the difference as an observed consensus-source range.
$consensusP1EpsAlt = ([decimal]4 / [decimal]92) * [decimal]0.64 + [decimal]0.78 + [decimal]0.73 + [decimal]0.85 + ([decimal]88 / [decimal]92) * [decimal]0.78
$consensusP1RebasedNiAlt = $consensusP1EpsAlt * $shares

# P2 quarterly coverage ends after Q2 FY29. Approximate the rolling period as
# 25% FY28 plus 75% FY29 using the published annual consensus. This is disclosed
# as an alignment approximation, not a direct October-to-October consensus.
$consensusP2Eps = [decimal]0.25 * [decimal]3.23 + [decimal]0.75 * [decimal]3.62
$consensusP2RebasedNi = $consensusP2Eps * $shares
$consensusP2EpsAlt = [decimal]0.25 * [decimal]3.22 + [decimal]0.75 * [decimal]3.57
$consensusP2RebasedNiAlt = $consensusP2EpsAlt * $shares

$bridges = [ordered]@{
    MorningstarRate = Weighted-PerShareAtRate ([decimal]0.073)
    MorningstarHorizon20 = Weighted-PerShareAtHorizonTwentyStable
    MorningstarTerminalRonic = Weighted-PerShareAtTerminalRonic ([decimal]0.073)
    MorningstarMoat20 = Weighted-PerShareWithO1MoatEndingAtTwenty
    MorningstarShares = Weighted-PerShareAtShares ([decimal]7970)
    HenryRate = Weighted-PerShareAtRate ([decimal]0.0709)
    HenryHorizon5 = Weighted-PerShareAtHorizonFive
    HenryTerminalRonic = Weighted-PerShareAtTerminalRonic ([decimal]0.203)
    HenryGrowth = Weighted-PerShareAtGrowth ([decimal]0.030)
    HenryShares = Weighted-PerShareAtShares ([decimal]7970)
    AutomatedRateSeven = Weighted-PerShareAtRate ([decimal]0.070)
    AutomatedTerminalGrowthThree = Weighted-PerShareAtGrowth ([decimal]0.030)
    MarketFairValueTerminalGrowth = Weighted-PerShareAtGrowth ([decimal]0.025)
    MarketFairValueSafetyCushion = $baseWeighted * [decimal]0.85
}

Write-Output ("Sanity 1/3 = {0}; 1.10^3 = {1}" -f ([decimal]1/[decimal]3), (([decimal]1.10)*([decimal]1.10)*([decimal]1.10)))
Write-Output ("Base weighted value = {0}" -f (Q $baseWeighted 9))
Write-Output ("P1 model NI = {0}; EPS = {1}" -f (Q $weightedP1Ni 3),(Q $weightedP1Eps 6))
Write-Output ("P2 model NI = {0}; EPS = {1}" -f (Q $weightedP2Ni 3),(Q $weightedP2Eps 6))
Write-Output ("P1 consensus EPS = {0}; rebased NI = {1}; revenue = {2}" -f (Q $consensusP1Eps 6),(Q $consensusP1RebasedNi 3),(Q $consensusP1Revenue 3))
Write-Output ("P1 alternate consensus EPS = {0}; rebased NI = {1}" -f (Q $consensusP1EpsAlt 6),(Q $consensusP1RebasedNiAlt 3))
Write-Output ("P2 consensus EPS approximate = {0}; rebased NI = {1}" -f (Q $consensusP2Eps 6),(Q $consensusP2RebasedNi 3))
Write-Output ("P2 alternate consensus EPS approximate = {0}; rebased NI = {1}" -f (Q $consensusP2EpsAlt 6),(Q $consensusP2RebasedNiAlt 3))
Write-Output ("P1 differences consensus-model EPS = {0}; NI = {1}" -f (Q ($consensusP1Eps-$weightedP1Eps) 6),(Q ($consensusP1RebasedNi-$weightedP1Ni) 3))
Write-Output ("P2 differences consensus-model EPS = {0}; NI = {1}" -f (Q ($consensusP2Eps-$weightedP2Eps) 6),(Q ($consensusP2RebasedNi-$weightedP2Ni) 3))
foreach ($item in $bridges.GetEnumerator()) {
    Write-Output ("{0} = {1}; effect = {2}" -f $item.Key,(Q $item.Value 6),(Q ($item.Value-$baseWeighted) 6))
}

Write-Output 'Outcome P1/P2 net income and EPS'
foreach ($m in $models) {
    Write-Output ("{0} P1 NI {1} EPS {2}; P2 NI {3} EPS {4}" -f $m.Outcome.Id,(Q $m.Rows[0].CommonNi 3),(Q ($m.Rows[0].CommonNi/$shares) 6),(Q $m.Rows[1].CommonNi 3),(Q ($m.Rows[1].CommonNi/$shares) 6))
}
