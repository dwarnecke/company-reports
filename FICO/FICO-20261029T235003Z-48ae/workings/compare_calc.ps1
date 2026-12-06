. .\refute_calc.ps1 | Out-Null

# Compare-stage calculations. Values are USD millions except per-share amounts.
$rateBridge = [decimal]0.1189
$weightedBase = [decimal]0
$weightedRate = [decimal]0
$weightedGrowth = [decimal]0
$operatingProbability = [decimal]0
$p1GAAP = [decimal]0
$p2GAAP = [decimal]0
$p1Adjusted = [decimal]0
$p2Adjusted = [decimal]0
$p1Revenue = [decimal]0
$p5Revenue = [decimal]0

foreach ($scenario in $scenarios) {
    $baseValue = Get-Value $scenario 'final' $r
    $rateValue = Get-Value $scenario 'final' $rateBridge

    $originalGrowth = $scenario.G
    $scenario.G = [decimal]0.025
    $growthValue = Get-Value $scenario 'final' $r
    $scenario.G = $originalGrowth

    $weightedBase += $scenario.P * $baseValue.PerShare
    $weightedRate += $scenario.P * $rateValue.PerShare
    $weightedGrowth += $scenario.P * $growthValue.PerShare

    $operatingProbability += $scenario.P
    $p1GAAP += $scenario.P * $baseValue.Rows[0].NI
    $p2GAAP += $scenario.P * $baseValue.Rows[1].NI
    $p1Adjusted += $scenario.P * ($baseValue.Rows[0].NI + ($baseValue.Rows[0].Revenue * $scenario.SBC[0] * ([decimal]1 - [decimal]0.245)))
    $p2Adjusted += $scenario.P * ($baseValue.Rows[1].NI + ($baseValue.Rows[1].Revenue * $scenario.SBC[1] * ([decimal]1 - [decimal]0.25)))
    $p1Revenue += $scenario.P * $baseValue.Rows[0].Revenue
    $p5Revenue += $scenario.P * $baseValue.Rows[4].Revenue

    "BRIDGE_OUTCOME|{0}|Base={1:F6}|Rate1189={2:F6}|RateEffect={3:F6}|Growth250={4:F6}|GrowthEffect={5:F6}" -f $scenario.Id,$baseValue.PerShare,$rateValue.PerShare,($rateValue.PerShare-$baseValue.PerShare),$growthValue.PerShare,($growthValue.PerShare-$baseValue.PerShare)
}

# O5 is zero under every compare convention.
"BRIDGE_WEIGHTED|Base={0:F6}|Rate1189={1:F6}|RateEffect={2:F6}|Growth250={3:F6}|GrowthEffect={4:F6}" -f $weightedBase,$weightedRate,($weightedRate-$weightedBase),$weightedGrowth,($weightedGrowth-$weightedBase)

$p1GAAP = $p1GAAP / $operatingProbability
$p2GAAP = $p2GAAP / $operatingProbability
$p1Adjusted = $p1Adjusted / $operatingProbability
$p2Adjusted = $p2Adjusted / $operatingProbability
$p1Revenue = $p1Revenue / $operatingProbability
$p5Revenue = $p5Revenue / $operatingProbability

$consensus27EPS = [decimal]48.71
$consensus28EPS = [decimal]56.65
$consensus27NI = $consensus27EPS * $shares
$consensus28NI = $consensus28EPS * $shares

"CONSENSUS_COMPARE|OperatingProbability={0:F2}|P1GAAPNI={1:F3}|P1GAAPEPS={2:F3}|P1SBCOnlyAdjustedNI={3:F3}|P1SBCOnlyAdjustedEPS={4:F3}|FY27ConsensusDerivedNI={5:F3}|FY27ConsensusEPS={6:F3}|P2GAAPNI={7:F3}|P2GAAPEPS={8:F3}|P2SBCOnlyAdjustedNI={9:F3}|P2SBCOnlyAdjustedEPS={10:F3}|FY28ConsensusDerivedNI={11:F3}|FY28ConsensusEPS={12:F3}" -f $operatingProbability,$p1GAAP,($p1GAAP/$shares),$p1Adjusted,($p1Adjusted/$shares),$consensus27NI,$consensus27EPS,$p2GAAP,($p2GAAP/$shares),$p2Adjusted,($p2Adjusted/$shares),$consensus28NI,$consensus28EPS

# Five years from the FY2026 guidance base to P5; repeated multiplication avoids Pow.
$revenueRatio = $p5Revenue / [decimal]2530
$low = [decimal]-0.5
$high = [decimal]0.5
1..120 | ForEach-Object {
    $mid = ($low + $high) / [decimal]2
    $factor = [decimal]1
    1..5 | ForEach-Object { $factor = $factor * ([decimal]1 + $mid) }
    if ($factor -lt $revenueRatio) { $low = $mid } else { $high = $mid }
}
$weightedRevenueCAGR = ($low + $high) / [decimal]2
"REVENUE_COMPARE|FY26Base=2530.000|P1={0:F3}|P5={1:F3}|FiveYearCAGR={2:P4}" -f $p1Revenue,$p5Revenue,$weightedRevenueCAGR

# Formula sanity check required by the policy.
$known = ([decimal]100 / ([decimal]1 + [decimal]0.10))
"CHECK|100DiscountedOneYearAt10Percent={0:F6}" -f $known
