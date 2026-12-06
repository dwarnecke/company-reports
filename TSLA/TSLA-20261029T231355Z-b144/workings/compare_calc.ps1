$ErrorActionPreference = 'Stop'

# Reuse the Refute-stage independently reconstructed schedules, then perform
# Compare-stage diagnostics with decimal arithmetic. Monetary amounts are USD
# millions. Output from the sourced audit is suppressed; its inputs and
# formulas remain in refute_calc.ps1.
. .\refute_calc.ps1 | Out-Null

$compareShares = [decimal]3541
$compareR = [decimal]0.0918
$compareG = [decimal]0.0180
$legalShares = [decimal]3952.757946
$outsideShares = [decimal]3790
$probability = @{
    R=[decimal]0.01; C=[decimal]0.05; M=[decimal]0.21; S=[decimal]0.10
    B=[decimal]0.06; E=[decimal]0.18; D=[decimal]0.08; P=[decimal]0.31
}
$ids = @('R','C','M','S','B','E','D','P')

function Source-Id([string]$id) {
    if ($id -eq 'C') { return 'P' }
    return $id
}

function Weighted-PerShare([hashtable]$equityById, [decimal]$shareCount) {
    $weightedEquity = [decimal]0
    foreach ($id in $ids) {
        $equity = [decimal]$equityById[$id]
        if ($equity -lt [decimal]0) { $equity = [decimal]0 }
        $weightedEquity += $probability[$id] * $equity
    }
    return $weightedEquity / $shareCount
}

function Value-EquityAtRate([string]$id, [decimal]$rate) {
    $src = Source-Id $id
    if ($id -eq 'R') { return [decimal]-17553.621 }
    $rows = @($audit[$src].Rows)
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $rows) {
        $factor *= ([decimal]1 + $rate)
        $pv += [decimal]$row.OwnerCash / $factor
    }
    if ($id -ne 'D') {
        $terminal = ([decimal]$rows[9].OwnerCash * ([decimal]1 + $compareG)) / ($rate - $compareG)
        $pv += $terminal / $factor
    }
    return $pv + $nonOperatingAudit
}

function Value-EquityAtHorizon([string]$id, [int]$horizon) {
    $src = Source-Id $id
    if ($id -eq 'R') { return [decimal]-17553.621 }
    $rows = @($audit[$src].Rows)
    $factor = [decimal]1
    $pv = [decimal]0
    for ($i=0; $i -lt $horizon; $i++) {
        $factor *= ([decimal]1 + $compareR)
        $pv += [decimal]$rows[$i].OwnerCash / $factor
    }
    if ($id -ne 'D') {
        $terminal = ([decimal]$rows[$horizon-1].OwnerCash * ([decimal]1 + $compareG)) / ($compareR - $compareG)
        $pv += $terminal / $factor
    }
    return $pv + $nonOperatingAudit
}

function Value-EquityTerminalMultiple([string]$id, [decimal]$multiple) {
    $src = Source-Id $id
    if ($id -eq 'R') { return [decimal]-17553.621 }
    $rows = @($audit[$src].Rows)
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $rows) {
        $factor *= ([decimal]1 + $compareR)
        $pv += [decimal]$row.OwnerCash / $factor
    }
    if ($id -ne 'D') {
        $pv += ($multiple * [decimal]$rows[9].OwnerCash) / $factor
    }
    return $pv + $nonOperatingAudit
}

function Value-EquityTerminalRonicAtHurdle([string]$id) {
    $src = Source-Id $id
    if ($id -eq 'R') { return [decimal]-17553.621 }
    $a = $audit[$src]
    $rows = @($a.Rows)
    if ($id -eq 'D') { return [decimal]$a.Equity }
    $p10 = $rows[9]
    $targetReinvestment = $compareG * [decimal]$a.NOPAT / $compareR
    $targetOwnerCash = [decimal]$p10.CommonNI - $targetReinvestment
    $targetTerminal = ($targetOwnerCash * ([decimal]1 + $compareG)) / ($compareR - $compareG)
    return [decimal]$a.PV + ($targetTerminal * [decimal]$p10.DF) + $nonOperatingAudit
}

# Corrected base equity by outcome.
$baseEquity = @{}
foreach ($id in $ids) {
    if ($id -eq 'R') { $baseEquity[$id] = [decimal]-17553.621 }
    else {
        $src = Source-Id $id
        $baseEquity[$id] = [decimal]$audit[$src].Equity
    }
}
$base = Weighted-PerShare $baseEquity $compareShares

# One-convention-at-a-time outside-method diagnostics.
$rate12Equity=@{}; $rate89Equity=@{}; $horizon5Equity=@{}; $multiple22Equity=@{}; $ronicEquity=@{}
foreach ($id in $ids) {
    $rate12Equity[$id] = Value-EquityAtRate $id ([decimal]0.12)
    $rate89Equity[$id] = Value-EquityAtRate $id ([decimal]0.089)
    $horizon5Equity[$id] = Value-EquityAtHorizon $id 5
    $multiple22Equity[$id] = Value-EquityTerminalMultiple $id ([decimal]22)
    $ronicEquity[$id] = Value-EquityTerminalRonicAtHurdle $id
}
$rate12 = Weighted-PerShare $rate12Equity $compareShares
$rate89 = Weighted-PerShare $rate89Equity $compareShares
$horizon5 = Weighted-PerShare $horizon5Equity $compareShares
$multiple22 = Weighted-PerShare $multiple22Equity $compareShares
$ronicAtHurdle = Weighted-PerShare $ronicEquity $compareShares
$legalShareValue = Weighted-PerShare $baseEquity $legalShares
$outsideShareValue = Weighted-PerShare $baseEquity $outsideShares

# Matching-period consensus comparison. MarketScreener's quarterly table is
# used directly through Q2 2028. Because Q4 2028 is absent, its FY2028 annual
# forecast is converted to a rolling period by scaling Q4 2027 at FY2028/FY2027.
$stubFraction = [decimal]63/[decimal]92
$consensusP1Revenue = $stubFraction*[decimal]28803 + [decimal]26224 + [decimal]29970 + [decimal]31028 + ([decimal]1-$stubFraction)*[decimal]32756
$consensusP1Ni = $stubFraction*[decimal]925 + [decimal]1122 + [decimal]907 + [decimal]1074 + ([decimal]1-$stubFraction)*[decimal]1271
$impliedQ428Revenue = [decimal]32756 * ([decimal]145354/[decimal]121678)
$impliedQ428Ni = [decimal]1271 * ([decimal]8004/[decimal]5326)
$consensusP2Revenue = [decimal]145354 + $stubFraction*([decimal]32756-$impliedQ428Revenue)
$consensusP2Ni = [decimal]8004 + $stubFraction*([decimal]1271-$impliedQ428Ni)

$modelP1Revenue=[decimal]0; $modelP1Ni=[decimal]0; $modelP2Revenue=[decimal]0; $modelP2Ni=[decimal]0
foreach ($id in $ids) {
    $src = Source-Id $id
    $rows = @($audit[$src].Rows)
    $modelP1Revenue += $probability[$id] * [decimal]$rows[0].Revenue
    $modelP1Ni += $probability[$id] * [decimal]$rows[0].CommonNI
    $modelP2Revenue += $probability[$id] * [decimal]$rows[1].Revenue
    $modelP2Ni += $probability[$id] * [decimal]$rows[1].CommonNI
}

# Bound the value impact of the two consensus NI gaps: flow each difference
# one-for-one into owner cash for P1/P2 only, with no terminal or reinvestment
# effect. This is a diagnostic bound, not an applied forecast.
$factor1 = [decimal]1 + $compareR
$factor2 = $factor1 * $factor1
$consensusNiGapEffect = (($consensusP1Ni-$modelP1Ni)/$factor1 + ($consensusP2Ni-$modelP2Ni)/$factor2) / $compareShares

"KNOWN_TEST=$([decimal]2+[decimal]3)"
"BASE=$base"
"RATE_12=$rate12 EFFECT=$($rate12-$base)"
"RATE_8_9=$rate89 EFFECT=$($rate89-$base)"
"HORIZON_5=$horizon5 EFFECT=$($horizon5-$base)"
"TERMINAL_22X_P10_OCF=$multiple22 EFFECT=$($multiple22-$base)"
"TERMINAL_RONIC_EQUALS_R=$ronicAtHurdle EFFECT=$($ronicAtHurdle-$base)"
"SHARES_3952_757946=$legalShareValue EFFECT=$($legalShareValue-$base)"
"SHARES_3790=$outsideShareValue EFFECT=$($outsideShareValue-$base)"
"MODEL_P1|Revenue=$modelP1Revenue|NI=$modelP1Ni|EPS=$($modelP1Ni/$compareShares)"
"CONSENSUS_P1|Revenue=$consensusP1Revenue|NI=$consensusP1Ni|EPS_REBASED=$($consensusP1Ni/$compareShares)"
"MODEL_P2|Revenue=$modelP2Revenue|NI=$modelP2Ni|EPS=$($modelP2Ni/$compareShares)"
"CONSENSUS_P2|Revenue=$consensusP2Revenue|NI=$consensusP2Ni|EPS_REBASED=$($consensusP2Ni/$compareShares)|IMPLIED_Q4_2028_REVENUE=$impliedQ428Revenue|IMPLIED_Q4_2028_NI=$impliedQ428Ni"
"CONSENSUS_NI_GAP_P1_P2_ONLY_EFFECT=$consensusNiGapEffect"
