$ErrorActionPreference = 'Stop'

# Load the independently rebuilt, lease-adjusted Refute schedules and functions.
# Capturing the emitted text keeps this file's output limited to Compare workings.
$discard = . .\refute_calc.ps1

function CDec([string]$x) { return [decimal]$x }
function CF2([decimal]$x) { return ('{0:N2}' -f $x) }
function CF3([decimal]$x) { return ('{0:N3}' -f $x) }

# Required decimal/repeated-multiplication smoke test: 1.10^2 = 1.21.
$smoke = CDec '1'
1..2 | ForEach-Object { $smoke = $smoke * ((CDec '1') + (CDec '.10')) }
"SMOKE|$smoke"

function Corrected-Weighted-AtRate([decimal]$rate) {
    $savedRate = $script:r
    $script:r = $rate
    $weighted = CDec '0'
    foreach ($o in $outcomes) {
        $central = Audit-Outcome $o $false $false $false $false
        $lease = Lease-Reinvestment-PV $o $central $false
        $per = $central.Floor - ($lease.PV / $shares)
        if ($per -lt 0) { $per = CDec '0' }
        $weighted += $o.Prob * $per
    }
    $script:r = $savedRate
    return $weighted
}

function Corrected-Weighted-AtUniformGrowth([decimal]$growth) {
    $savedGrowth = @{}
    foreach ($o in $outcomes) {
        $savedGrowth[$o.ID] = $o.G
        if (-not $o.Resolution) { $o.G = $growth }
    }
    $weighted = CDec '0'
    foreach ($o in $outcomes) {
        $central = Audit-Outcome $o $false $false $false $false
        $lease = Lease-Reinvestment-PV $o $central $false
        $per = $central.Floor - ($lease.PV / $shares)
        if ($per -lt 0) { $per = CDec '0' }
        $weighted += $o.Prob * $per
    }
    foreach ($o in $outcomes) { $o.G = $savedGrowth[$o.ID] }
    return $weighted
}

$centralWeighted = CDec '0'
foreach ($o in $outcomes) { $centralWeighted += $o.Prob * $audit[$o.ID].Corrected }

# Rolling-period consensus.  P1 is the remaining 63/92 of 4Q26, all of
# 1Q-3Q27, and 29/92 of 4Q27. P2 is the remaining 63/92 of 4Q27 plus
# 302/365 of FY2028. These are linearly prorated diagnostics, not forecasts.
$consensusP1EPS = ((CDec '63')/(CDec '92'))*(CDec '5.96') +
    (CDec '6.19') + (CDec '6.44') + (CDec '6.60') +
    ((CDec '29')/(CDec '92'))*(CDec '6.68')
$consensusP2EPS = ((CDec '63')/(CDec '92'))*(CDec '6.68') +
    ((CDec '302')/(CDec '365'))*(CDec '27.49')
$consensusP1NI = $consensusP1EPS * $shares
$consensusP2NI = $consensusP2EPS * $shares

$weightedP1NI = CDec '0'; $weightedP2NI = CDec '0'
foreach ($o in $outcomes) {
    $weightedP1NI += $o.Prob * $audit[$o.ID].Central.Rows[0].NI
    $weightedP2NI += $o.Prob * $audit[$o.ID].Central.Rows[1].NI
}
$o2P1NI = $audit['O2'].Central.Rows[0].NI
$o2P2NI = $audit['O2'].Central.Rows[1].NI

"CONSENSUS|P1_EPS=$(CF3 $consensusP1EPS)|P1_NI=$(CF3 $consensusP1NI)|P2_EPS=$(CF3 $consensusP2EPS)|P2_NI=$(CF3 $consensusP2NI)"
"MODEL_COMPOSITE|P1_EPS=$(CF3 ($weightedP1NI/$shares))|P1_NI=$(CF3 $weightedP1NI)|P2_EPS=$(CF3 ($weightedP2NI/$shares))|P2_NI=$(CF3 $weightedP2NI)"
"MODEL_O2|P1_EPS=$(CF3 ($o2P1NI/$shares))|P1_NI=$(CF3 $o2P1NI)|P2_EPS=$(CF3 ($o2P2NI/$shares))|P2_NI=$(CF3 $o2P2NI)"
"GAPS_O2|P1_EPS=$(CF3 (($o2P1NI/$shares)-$consensusP1EPS))|P1_NI=$(CF3 ($o2P1NI-$consensusP1NI))|P2_EPS=$(CF3 (($o2P2NI/$shares)-$consensusP2EPS))|P2_NI=$(CF3 ($o2P2NI-$consensusP2NI))"
$discount1 = (CDec '1') / ((CDec '1') + $r)
$discount2 = $discount1 / ((CDec '1') + $r)
$twoYearConsensusReceipt = (($consensusP1NI-$o2P1NI)*$discount1 + ($consensusP2NI-$o2P2NI)*$discount2) / $shares
"CONSENSUS_TWO_YEAR_RECEIPT_DIAGNOSTIC|$(CF3 $twoYearConsensusReceipt)"

$rate950 = Corrected-Weighted-AtRate (CDec '.0950')
$rate993 = Corrected-Weighted-AtRate (CDec '.0993')
$rate900 = Corrected-Weighted-AtRate (CDec '.0900')
$rate938 = Corrected-Weighted-AtRate (CDec '.0938')
$growth300 = Corrected-Weighted-AtUniformGrowth (CDec '.030')
$growth250 = Corrected-Weighted-AtUniformGrowth (CDec '.025')
$shares2646 = $centralWeighted * $shares / (CDec '2.646')

"CENTRAL|$(CF3 $centralWeighted)"
"BRIDGE|MORNINGSTAR_RATE_9.50=$(CF3 $rate950)|DELTA=$(CF3 ($rate950-$centralWeighted))"
"BRIDGE|HENRY_RATE_9.93=$(CF3 $rate993)|DELTA=$(CF3 ($rate993-$centralWeighted))"
"BRIDGE|HENRY_G_3.00=$(CF3 $growth300)|DELTA=$(CF3 ($growth300-$centralWeighted))"
"BRIDGE|HENRY_SHARES_2.646=$(CF3 $shares2646)|DELTA=$(CF3 ($shares2646-$centralWeighted))"
"BRIDGE|TREFIS_RATE_9.00=$(CF3 $rate900)|DELTA=$(CF3 ($rate900-$centralWeighted))"
"BRIDGE|TREFIS_G_2.50=$(CF3 $growth250)|DELTA=$(CF3 ($growth250-$centralWeighted))"
"BRIDGE|FUNDAMENTALYTICS_RATE_9.38=$(CF3 $rate938)|DELTA=$(CF3 ($rate938-$centralWeighted))"
"HENRY_INTERNAL|AVERAGE_301.21_330.41=$(CF3 (((CDec '301.21')+(CDec '330.41'))/(CDec '2')))|797_DIV_2.646=$(CF3 ((CDec '797.0')/(CDec '2.646')))"

$prob = CDec '0'
foreach ($o in $outcomes) { $prob += $o.Prob }
"CHECK|PROB=$(CF3 $prob)"
