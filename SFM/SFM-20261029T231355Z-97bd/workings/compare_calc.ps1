$ErrorActionPreference = 'Stop'

# Stage: Compare — decimal reproductions. Dollars are millions except per-share.
$known = [decimal]2 + [decimal]3
"Known decimal test: 2 + 3 = $known"

. .\refute_calc.ps1 | Out-Null

$baseRate = [decimal]0.0918
$baseShares = [decimal]92.770635
$baseWeighted = [decimal]45.122194882068346355393910405

function Weighted-At-Rate([decimal]$newRate) {
    $script:r = $newRate
    $weighted = [decimal]0
    foreach($c in $cases) {
        $m = Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
        $weighted += $c.P * $m.PerShare
    }
    # O5 remains floored at zero at all tested rates.
    return $weighted
}

function Weighted-Five-Year-Terminal([decimal]$rate) {
    $script:r = $rate
    $weighted = [decimal]0
    foreach($c in $cases) {
        $m = Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
        $pv5 = [decimal]0
        foreach($i in 0..4) { $pv5 += $m.Rows[$i].Owner / $m.Rows[$i].Discount }
        # Convention-only diagnostic: P6 owner cash is treated as the first
        # terminal receipt and grows thereafter at the outcome terminal g.
        $tv5 = ($m.Rows[5].Owner / ($rate - $c.G)) / $m.Rows[4].Discount
        $equity = $pv5 + $tv5 + $correctedExcessCash
        if($equity -lt 0) { $equity = [decimal]0 }
        $weighted += $c.P * ($equity / $baseShares)
    }
    return $weighted
}

function Weighted-Five-Year-Exit([decimal]$rate,[decimal]$multiple) {
    $script:r = $rate
    $weighted = [decimal]0
    foreach($c in $cases) {
        $m = Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
        $pv5 = [decimal]0
        foreach($i in 0..4) { $pv5 += $m.Rows[$i].Owner / $m.Rows[$i].Discount }
        $exitPv = ($m.Rows[4].Owner * $multiple) / $m.Rows[4].Discount
        $equity = $pv5 + $exitPv + $correctedExcessCash
        if($equity -lt 0) { $equity = [decimal]0 }
        $weighted += $c.P * ($equity / $baseShares)
    }
    return $weighted
}

function Weighted-Finite-Twenty-Year([decimal]$rate) {
    $script:r = $rate
    $weighted = [decimal]0
    foreach($c in $cases) {
        $m = Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
        $pv = $m.PV
        $cash = $m.Owner11
        $discount = $m.Rows[9].Discount
        foreach($year in 11..20) {
            if($year -gt 11) { $cash = $cash * ([decimal]1 + $c.G) }
            $discount = $discount * ([decimal]1 + $rate)
            $pv += $cash / $discount
        }
        $equity = $pv + $correctedExcessCash
        if($equity -lt 0) { $equity = [decimal]0 }
        $weighted += $c.P * ($equity / $baseShares)
    }
    return $weighted
}

"RATE BRIDGES"
foreach($testRate in @([decimal]0.0610,[decimal]0.0695,[decimal]0.0800,[decimal]0.1100)) {
    $v = Weighted-At-Rate $testRate
    "Rate=$testRate|Value=$v|Effect=$($v-$baseWeighted)"
}

$fiveYear = Weighted-Five-Year-Terminal $baseRate
$fiveYearExit = Weighted-Five-Year-Exit $baseRate ([decimal]11)
$finiteTwenty = Weighted-Finite-Twenty-Year $baseRate
"HORIZON BRIDGES"
"Five-year perpetuity convention|Value=$fiveYear|Effect=$($fiveYear-$baseWeighted)"
"Five-year 11x owner-cash exit|Value=$fiveYearExit|Effect=$($fiveYearExit-$baseWeighted)"
"Finite 20-year, no value after P20|Value=$finiteTwenty|Effect=$($finiteTwenty-$baseWeighted)"

"SHARE BRIDGES"
foreach($outsideShares in @([decimal]93.25,[decimal]96.70,[decimal]100.00)) {
    $v = $baseWeighted * $baseShares / $outsideShares
    "Shares=$outsideShares|Value=$v|Effect=$($v-$baseWeighted)"
}

# Refute-stage cents-rounded prefade sensitivity, weighted. This is only a
# diagnostic for extending P5 economics, not a revised valuation.
$prefadeWeighted = [decimal]0.14*[decimal]107.57 + [decimal]0.39*[decimal]66.92 + [decimal]0.31*[decimal]37.65 + [decimal]0.15*[decimal]16.94
"PREFADE|Value=$prefadeWeighted|Effect=$($prefadeWeighted-$baseWeighted)"

# Post-Q3 consensus alignment. Company guidance supplies the remaining FY2026
# component; S&P Global's Oct. 29 aggregate supplies FY2027 EPS. Constant run
# shares convert outside EPS to a model-comparable net-income amount.
$remainingQ4Days = [decimal]66
$fullQ4Days = [decimal]98
$q4GuideMid = ([decimal]0.47 + [decimal]0.51) / [decimal]2
$extraWeekEps = [decimal]0.16
$fy27DaysInP1 = [decimal]299
$fy27Days = [decimal]364
$postQ3Fy27Eps = [decimal]5.18
$consensusP1Eps = (($q4GuideMid + $extraWeekEps) * $remainingQ4Days / $fullQ4Days) + ($postQ3Fy27Eps * $fy27DaysInP1 / $fy27Days)
$consensusP1Ni = $consensusP1Eps * $baseShares
"CONSENSUS P1|EPS=$consensusP1Eps|NI=$consensusP1Ni"

# No public post-Q3 FY2028 estimate was available. This pre-Q3 FactSet snapshot
# is retained only as a stale comparator, never as a model input.
$fy27DaysInP2 = [decimal]65
$fy28DaysInP2 = [decimal]301
$preQ3Fy27Eps = [decimal]5.91
$preQ3Fy28Eps = [decimal]6.45
$staleP2Eps = ($preQ3Fy27Eps * $fy27DaysInP2 / $fy27Days) + ($preQ3Fy28Eps * $fy28DaysInP2 / $fy27Days)
$staleP2Ni = $staleP2Eps * $baseShares
"STALE P2|EPS=$staleP2Eps|NI=$staleP2Ni"

# Model P1/P2 comparison, including probability-weighted values.
$script:r = $baseRate
$weightedNi1=[decimal]0;$weightedNi2=[decimal]0
foreach($c in $cases) {
    $m = Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
    foreach($idx in 0..1) {
        $row = $m.Rows[$idx]
        $ni = ($row.Ebit - $row.Revenue*$interestRatio) * ([decimal]1-$taxRate)
        $eps = $ni / $baseShares
        "$($c.Id)|P=$($idx+1)|NI=$ni|EPS=$eps"
        if($idx -eq 0){$weightedNi1 += $c.P*$ni}else{$weightedNi2 += $c.P*$ni}
    }
}
# O5 net income from the model-stage schedule.
$o5Ni1=[decimal]129.576750;$o5Ni2=[decimal]-156.2288
$weightedNi1 += [decimal]0.01*$o5Ni1
$weightedNi2 += [decimal]0.01*$o5Ni2
"Weighted|P1NI=$weightedNi1|P1EPS=$($weightedNi1/$baseShares)|P2NI=$weightedNi2|P2EPS=$($weightedNi2/$baseShares)"

$df1 = [decimal]1 + $baseRate
$df2 = $df1 * ([decimal]1 + $baseRate)
$consensusP1OnlyEffect = ($consensusP1Ni-$weightedNi1)/$df1/$baseShares
$staleP2OnlyEffect = ($staleP2Ni-$weightedNi2)/$df2/$baseShares
$bofaFy27Eps = [decimal]3.90
$bofaAlignedP1Eps = (($q4GuideMid+$extraWeekEps)*$remainingQ4Days/$fullQ4Days)+($bofaFy27Eps*$fy27DaysInP1/$fy27Days)
$bofaAlignedP1Ni = $bofaAlignedP1Eps*$baseShares
$bofaP1OnlyEffect = ($bofaAlignedP1Ni-$weightedNi1)/$df1/$baseShares
"ONE-YEAR EFFECTS|PostQ3P1=$consensusP1OnlyEffect|StaleP2=$staleP2OnlyEffect|BofAAlignedP1EPS=$bofaAlignedP1Eps|BofAAlignedP1NI=$bofaAlignedP1Ni|BofAP1=$bofaP1OnlyEffect"

# Invalid-on-FCFE but useful diagnostics for outside capital-claim conventions.
$valueSenseDebt = [decimal]1943.3
$mchNetDebt = [decimal]1800
$valueSenseDebtEffect = -[decimal]0.99*$valueSenseDebt/$baseShares
$mchDebtEffect = -[decimal]0.99*$mchNetDebt/$baseShares
"CAPITAL CLAIM DIAGNOSTICS|ValueSenseDebtEffect=$valueSenseDebtEffect|MCHDebtEffect=$mchDebtEffect"

$script:r = $baseRate
