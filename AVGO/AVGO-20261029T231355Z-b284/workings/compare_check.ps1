$ErrorActionPreference = 'Stop'

# Compare-stage calculations. Monetary amounts are USD billions unless stated.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Load the corrected Refute-stage model and suppress its report output.
$modelOutput = . .\model.ps1

function F6($x) { '{0:F6}' -f ([decimal]$x) }
function F2($x) { '{0:F2}' -f ([decimal]$x) }

# Probability-weighted P1/P2 GAAP statements.
"TEST|2+3|$known"
foreach ($period in 0,1) {
    $rev = [decimal]0
    $ni = [decimal]0
    $eps = [decimal]0
    $amort = [decimal]0
    $sbc = [decimal]0
    foreach ($result in $results) {
        $p = [decimal]$result.Config.Probability
        $row = $result.Rows[$period]
        $rev += $p * [decimal]$row.Revenue
        $ni += $p * [decimal]$row.NI
        $eps += $p * ([decimal]$row.NI / $shares)
        $amort += $p * [decimal]$row.Amort
        $sbc += $p * [decimal]$row.SBC
    }
    "MODEL|P$($period+1)|Revenue|$(F6 $rev)|GAAP_NI|$(F6 $ni)|GAAP_EPS|$(F6 $eps)|Amort|$(F6 $amort)|SBC|$(F6 $sbc)"
}

# Matched GAAP consensus from MarketScreener, fiscal years ending within days of P1/P2.
$consensus = @(
    @{P=1; Revenue=[decimal]174.227; NI=[decimal]79.156; EPS=[decimal]16.50},
    @{P=2; Revenue=[decimal]272.365; NI=[decimal]134.356; EPS=[decimal]27.10}
)
foreach ($x in $consensus) {
    $period = [int]$x.P - 1
    $rev = [decimal]0; $ni = [decimal]0; $eps = [decimal]0
    foreach ($result in $results) {
        $p = [decimal]$result.Config.Probability
        $row = $result.Rows[$period]
        $rev += $p * [decimal]$row.Revenue
        $ni += $p * [decimal]$row.NI
        $eps += $p * ([decimal]$row.NI / $shares)
    }
    $revDiff = $rev - [decimal]$x.Revenue
    $niDiff = $ni - [decimal]$x.NI
    $epsDiff = $eps - [decimal]$x.EPS
    "CONSENSUS_GAP|P$($x.P)|Revenue|$(F6 $revDiff)|Pct|$(F6 ($revDiff/[decimal]$x.Revenue))|NI|$(F6 $niDiff)|Pct|$(F6 ($niDiff/[decimal]$x.NI))|EPS|$(F6 $epsDiff)|Pct|$(F6 ($epsDiff/[decimal]$x.EPS))"
}

function Value-AtRate($result, [decimal]$rate) {
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $result.Rows) {
        $factor *= ([decimal]1 + $rate)
        $pv += [decimal]$row.OCF / $factor
    }
    if ($result.Config.Id -ne 'O6') {
        $pv += ([decimal]$result.TerminalOCF / ($rate - [decimal]$result.Config.G)) / $factor
    }
    $equity = $pv + $excessCash
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $shares
}

function Value-AtTerminalRONIC($result, [decimal]$targetRonic) {
    if ($result.Config.Id -eq 'O6') { return [decimal]0 }
    $g = [decimal]$result.Config.G
    $terminalNI = [decimal]$result.TerminalOCF + [decimal]$result.TermDeltaIC
    $targetReinvestment = ($g / $targetRonic) * [decimal]$result.TermNOPAT
    $targetOCF = $terminalNI - $targetReinvestment
    $tv = $targetOCF / ($r - $g)
    $equity = [decimal]$result.PVFlows + $tv / [decimal]$result.Rows[9].DF + $excessCash
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $shares
}

function Value-WithTwentyYearHorizon($result) {
    if ($result.Config.Id -eq 'O6') { return [decimal]0 }
    $g = [decimal]$result.Config.G
    $factor = [decimal]$result.Rows[9].DF
    $pv = [decimal]$result.PVFlows
    $cash = [decimal]$result.TerminalOCF
    for ($year=11; $year -le 20; $year++) {
        $factor *= ([decimal]1 + $r)
        $pv += $cash / $factor
        $cash *= ([decimal]1 + $g)
    }
    $tv20 = $cash / ($r - $g)
    $equity = $pv + $tv20 / $factor + $excessCash
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $shares
}

$baseWeighted = [decimal]0
$rateWeighted = [decimal]0
$ronicWeighted = [decimal]0
$horizonWeighted = [decimal]0
$shareWeighted = [decimal]0
$morningstarShares = [decimal]4.863
foreach ($result in $results) {
    $p = [decimal]$result.Config.Probability
    $base = [decimal]$result.PerShare
    $rateV = Value-AtRate $result ([decimal]0.090)
    $ronicV = Value-AtTerminalRONIC $result ([decimal]0.50)
    $horizonV = Value-WithTwentyYearHorizon $result
    $shareV = [decimal]$result.Equity / $morningstarShares
    $baseWeighted += $p * $base
    $rateWeighted += $p * $rateV
    $ronicWeighted += $p * $ronicV
    $horizonWeighted += $p * $horizonV
    $shareWeighted += $p * $shareV
    "BRIDGE_OUTCOME|$($result.Config.Id)|Base|$(F6 $base)|Rate9|$(F6 $rateV)|RONIC50|$(F6 $ronicV)|Horizon20|$(F6 $horizonV)|Shares4863|$(F6 $shareV)"
}
"BRIDGE_WEIGHTED|Base|$(F6 $baseWeighted)|Rate9|$(F6 $rateWeighted)|Effect|$(F6 ($rateWeighted-$baseWeighted))|RONIC50|$(F6 $ronicWeighted)|Effect|$(F6 ($ronicWeighted-$baseWeighted))|Horizon20|$(F6 $horizonWeighted)|Effect|$(F6 ($horizonWeighted-$baseWeighted))|Shares4863|$(F6 $shareWeighted)|Effect|$(F6 ($shareWeighted-$baseWeighted))"

$probability = [decimal]0
foreach ($result in $results) { $probability += [decimal]$result.Config.Probability }
"CHECK|Probability|$probability|BaseWeighted|$(F6 $baseWeighted)"

# Other outside-forecast diagnostics, aligned to the nearest model period.
$ifast = @(
    @{P=1; Revenue=[decimal]157.460; NI=[decimal]72.016},
    @{P=2; Revenue=[decimal]178.798; NI=[decimal]82.890}
)
foreach ($x in $ifast) {
    $period = [int]$x.P - 1
    $rev = [decimal]0; $ni = [decimal]0
    foreach ($result in $results) {
        $p = [decimal]$result.Config.Probability
        $row = $result.Rows[$period]
        $rev += $p * [decimal]$row.Revenue
        $ni += $p * [decimal]$row.NI
    }
    "IFAST_GAP|P$($x.P)|Revenue|$(F6 ($rev-[decimal]$x.Revenue))|Pct|$(F6 (($rev-[decimal]$x.Revenue)/[decimal]$x.Revenue))|NI|$(F6 ($ni-[decimal]$x.NI))|Pct|$(F6 (($ni-[decimal]$x.NI)/[decimal]$x.NI))"
}
$morningstarFairValue = [decimal]480
"OUTSIDE_VALUE_GAP|Morningstar|$(F6 ($morningstarFairValue-$baseWeighted))"
$companyQ4Guidance = [decimal]34.8
$businessQuantQ4 = [decimal]36.45
"Q4_REVENUE_GAP|BusinessQuantMinusGuidance|$(F6 ($businessQuantQ4-$companyQ4Guidance))|PctOfGuidance|$(F6 (($businessQuantQ4-$companyQ4Guidance)/$companyQ4Guidance))"
