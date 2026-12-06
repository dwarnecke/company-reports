$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt, refute-corrected schedules. This prints the
# refute checks first and leaves $results and the model inputs in scope.
. .\refute.ps1

$knownCompare = [decimal]7 / [decimal]2
$outsideRate = [decimal]0.085
$outsideTerminalGrowth = [decimal]0.025
$outsideShares = [decimal]1041

function Get-WeightedValueAtRate([decimal]$rate) {
    $weighted = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $x = $results[$id]
        $a = $inputs[$id]
        $df = [decimal]1
        $pv = [decimal]0
        for ($i=0; $i -lt 10; $i++) {
            $df = $df * ([decimal]1 + $rate)
            $pv = $pv + ($x.Rows[$i][9] / $df)
        }
        # Hold the corrected model's P11 cash flow fixed: this changes only the
        # discount convention, not terminal reinvestment or economics.
        $terminalCash = ($x.Rows[9][9] * ([decimal]1 + $a.G)) - $x.ExtraTerminalReinvestment
        $pvTV = ($terminalCash / ($rate - $a.G)) / $df
        $value = ($pv + $pvTV + $excess) / $shares
        $weighted = $weighted + ($x.Probability * $value)
    }
    return $weighted
}

function Get-WeightedValueAtTerminalGrowth([decimal]$growth) {
    $weighted = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $x = $results[$id]
        # Fundamentalytics capitalizes final post-SBC cash flow directly. This
        # diagnostic changes that convention only and does not enforce RONIC.
        $terminalCash = $x.Rows[9][9] * ([decimal]1 + $growth)
        $pvTV = ($terminalCash / ($r - $growth)) / $x.Rows[9][11]
        $value = ($x.ExplicitPV + $pvTV + $excess) / $shares
        $weighted = $weighted + ($x.Probability * $value)
    }
    return $weighted
}

$weightedAtOutsideRate = Get-WeightedValueAtRate $outsideRate
$weightedAtOutsideGrowth = Get-WeightedValueAtTerminalGrowth $outsideTerminalGrowth
$weightedAtOutsideShares = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $outsideShareValue = ($results[$id].Corrected * $shares) / $outsideShares
    $weightedAtOutsideShares = $weightedAtOutsideShares + ($results[$id].Probability * $outsideShareValue)
}

$weightedNoMoat = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $weightedNoMoat = $weightedNoMoat + ($results[$id].Probability * $results[$id].NoMoatValue)
}

# Consensus is MarketScreener's projected GAAP net income and revenue table,
# retrieved 2026-10-29. P1 exactly follows the model's valuation-date timing.
$q4Remain = [decimal]63 / [decimal]92
$q4Slice = [decimal]29 / [decimal]92
$consP1Revenue = ($q4Remain * [decimal]4369) + [decimal]4506 + [decimal]4704 + [decimal]4861 + ($q4Slice * [decimal]5148)
$consP1NI = ($q4Remain * [decimal]426.4) + [decimal]517.7 + [decimal]480.5 + [decimal]636.1 + ($q4Slice * [decimal]694.6)

# The source publishes FY2028 and Q1/Q2 2028, but not Q3/Q4. Split H2 using
# the source's immediately preceding Q4/Q3 seasonality. This is a derived
# period-alignment estimate, not a published consensus figure.
$revenueH2_2028 = [decimal]22838 - [decimal]5279 - [decimal]5510
$revenueSeasonality = [decimal]5148 / [decimal]4861
$consQ3Revenue2028 = $revenueH2_2028 / ([decimal]1 + $revenueSeasonality)
$consQ4Revenue2028 = $revenueH2_2028 - $consQ3Revenue2028
$consP2Revenue = ($q4Remain * [decimal]5148) + [decimal]5279 + [decimal]5510 + $consQ3Revenue2028 + ($q4Slice * $consQ4Revenue2028)

$niH2_2028 = [decimal]3518 - [decimal]767.3 - [decimal]710.1
$niSeasonality = [decimal]694.6 / [decimal]636.1
$consQ3NI2028 = $niH2_2028 / ([decimal]1 + $niSeasonality)
$consQ4NI2028 = $niH2_2028 - $consQ3NI2028
$consP2NI = ($q4Remain * [decimal]694.6) + [decimal]767.3 + [decimal]710.1 + $consQ3NI2028 + ($q4Slice * $consQ4NI2028)

$modelP1Revenue = [decimal]0
$modelP2Revenue = [decimal]0
$modelP1NI = [decimal]0
$modelP2NI = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $p = $results[$id].Probability
    $modelP1Revenue = $modelP1Revenue + ($p * $results[$id].Rows[0][0])
    $modelP2Revenue = $modelP2Revenue + ($p * $results[$id].Rows[1][0])
    $modelP1NI = $modelP1NI + ($p * $results[$id].Rows[0][3])
    $modelP2NI = $modelP2NI + ($p * $results[$id].Rows[1][3])
}
$modelP1Revenue = $modelP1Revenue + ([decimal]0.01 * [decimal]13400)
$modelP2Revenue = $modelP2Revenue + ([decimal]0.01 * [decimal]8200)
$modelP1NI = $modelP1NI + ([decimal]0.01 * [decimal]-1690)
$modelP2NI = $modelP2NI + ([decimal]0.01 * [decimal]-2550)

"COMPARE known decimal test=$knownCompare"
"COMPARE refute-corrected weighted=$('{0:0.000000}' -f $correctedWeighted)"
"BRIDGE rate 8.50% weighted=$('{0:0.000000}' -f $weightedAtOutsideRate) effect=$('{0:+0.000000;-0.000000;0.000000}' -f ($weightedAtOutsideRate-$correctedWeighted))"
"BRIDGE outside terminal 2.50% direct-capitalization weighted=$('{0:0.000000}' -f $weightedAtOutsideGrowth) effect=$('{0:+0.000000;-0.000000;0.000000}' -f ($weightedAtOutsideGrowth-$correctedWeighted))"
"BRIDGE shares 1041m weighted=$('{0:0.000000}' -f $weightedAtOutsideShares) effect=$('{0:+0.000000;-0.000000;0.000000}' -f ($weightedAtOutsideShares-$correctedWeighted))"
"SENSITIVITY no structural moat O1/O2 weighted=$('{0:0.000000}' -f $weightedNoMoat) effect=$('{0:+0.000000;-0.000000;0.000000}' -f ($weightedNoMoat-$correctedWeighted))"
foreach ($id in @('O1','O2','O3','O4')) {
    "NO_MOAT $id corrected=$('{0:0.000000}' -f $results[$id].Corrected) no_moat=$('{0:0.000000}' -f $results[$id].NoMoatValue) effect=$('{0:+0.000000;-0.000000;0.000000}' -f ($results[$id].NoMoatValue-$results[$id].Corrected))"
}
"CONSENSUS P1 revenue=$('{0:0.000}' -f $consP1Revenue) NI=$('{0:0.000}' -f $consP1NI) EPS_on_1050=$('{0:0.0000}' -f ($consP1NI/$shares))"
"MODEL P1 weighted revenue=$('{0:0.000}' -f $modelP1Revenue) NI=$('{0:0.000}' -f $modelP1NI) EPS_on_1050=$('{0:0.0000}' -f ($modelP1NI/$shares)) revenue_gap=$('{0:0.00%}' -f ($modelP1Revenue/$consP1Revenue-[decimal]1)) NI_gap=$('{0:0.00%}' -f ($modelP1NI/$consP1NI-[decimal]1))"
"CONSENSUS P2 derived revenue=$('{0:0.000}' -f $consP2Revenue) NI=$('{0:0.000}' -f $consP2NI) EPS_on_1050=$('{0:0.0000}' -f ($consP2NI/$shares)) q3NI=$('{0:0.000}' -f $consQ3NI2028) q4NI=$('{0:0.000}' -f $consQ4NI2028)"
"MODEL P2 weighted revenue=$('{0:0.000}' -f $modelP2Revenue) NI=$('{0:0.000}' -f $modelP2NI) EPS_on_1050=$('{0:0.0000}' -f ($modelP2NI/$shares)) revenue_gap=$('{0:0.00%}' -f ($modelP2Revenue/$consP2Revenue-[decimal]1)) NI_gap=$('{0:0.00%}' -f ($modelP2NI/$consP2NI-[decimal]1))"
foreach ($id in @('O1','O2','O3','O4')) {
    $p1ni=$results[$id].Rows[0][3]
    $p2ni=$results[$id].Rows[1][3]
    "OUTCOME $id P1_NI=$('{0:0.000}' -f $p1ni) P1_EPS=$('{0:0.0000}' -f ($p1ni/$shares)) P2_NI=$('{0:0.000}' -f $p2ni) P2_EPS=$('{0:0.0000}' -f ($p2ni/$shares))"
}
"OUTCOME O5 P1_NI=-1690 P1_EPS=$('{0:0.0000}' -f ([decimal]-1690/$shares)) P2_NI=-2550 P2_EPS=$('{0:0.0000}' -f ([decimal]-2550/$shares))"
