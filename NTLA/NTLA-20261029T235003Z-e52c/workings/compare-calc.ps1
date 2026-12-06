$ErrorActionPreference = 'Stop'

# Compare-stage calculations. Amounts are USD millions except shares, rates,
# per-share figures and patient starts. This imports the independently checked
# Refute model and suppresses its printed report.
. .\refute-calc.ps1 | Out-Null

function Show-Decimal {
    param([string]$Label, [decimal]$Value, [string]$Format = 'N6')
    "{0}={1}" -f $Label, $Value.ToString($Format)
}

# S&P Global consensus as displayed by Simply Wall St on 2026-10-29. The
# calendar-fiscal estimates are apportioned by actual days to the model's
# rolling twelve-month periods. P1 has 63 days of FY26 and 302 days of FY27;
# P2 has 63 days of FY27 and 303 days of leap-year FY28.
$consensusFy26Ni = [decimal]-420
$consensusFy27Ni = [decimal]-374
$consensusFy28Ni = [decimal]-233
$consensusP1Ni = ($consensusFy26Ni * [decimal]63 / [decimal]365) + ($consensusFy27Ni * [decimal]302 / [decimal]365)
$consensusP2Ni = ($consensusFy27Ni * [decimal]63 / [decimal]366) + ($consensusFy28Ni * [decimal]303 / [decimal]366)
$consensusP1EpsOnModelShares = $consensusP1Ni / $sharesModel
$consensusP2EpsOnModelShares = $consensusP2Ni / $sharesModel

# Representative-path net income. O4 has the same pre-transfer operating NI as
# O2 in P1-P2; O5 and O6 use their stated decline schedules. Probability-
# weighted amounts are diagnostics, not a statistical forecast.
$modelP1Ni = (
    [decimal]0.27 * $correctedSet.O1.Ni[0] +
    [decimal]0.32 * $correctedSet.O2.Ni[0] +
    [decimal]0.08 * $correctedSet.O3.Ni[0] +
    [decimal]0.12 * $correctedSet.O2.Ni[0] +
    [decimal]0.12 * $o5.Ni[0] +
    [decimal]0.09 * $o6.Ni[0]
)
$modelP2Ni = (
    [decimal]0.27 * $correctedSet.O1.Ni[1] +
    [decimal]0.32 * $correctedSet.O2.Ni[1] +
    [decimal]0.08 * $correctedSet.O3.Ni[1] +
    [decimal]0.12 * $correctedSet.O2.Ni[1] +
    [decimal]0.12 * $o5.Ni[1] +
    [decimal]0.09 * $o6.Ni[1]
)
$modelP1Eps = $modelP1Ni / $sharesModel
$modelP2Eps = $modelP2Ni / $sharesModel

# Adopted penetration correction. The explicit P1-P10 starts are retained:
# 4,560 total starts less the 900-start incident-demand allowance in P2-P10 is
# 3,660 catch-up patients, or 52.29% of the 7,000 treated pool. That is already
# centered on Intellia's own 54% blinded physician-survey result. The Refute
# model nevertheless treated the remaining pool through P17. Here P11 falls to
# the existing 100-start steady-state judgment instead. P11 includes the WC
# release from the transition; P12 is normalized at RONIC = r and capitalized.
function Get-Steady100TerminalAtP10 {
    param([hashtable]$Outcome)
    $haePrice = $Outcome.HaePrice10
    $attrPrice = $Outcome.AttrPrice10
    $prevNwc = $Outcome.Nwc[9]
    $flows = @()
    for ($j = 0; $j -lt 2; $j++) {
        $haePrice *= [decimal]1.02
        $attrPrice *= [decimal]1.02
        $attrStarts = if ($Outcome.Id -eq 'O1') { [decimal]1250 } else { [decimal]0 }
        $haeRevenue = [decimal]100 * $haePrice
        $attrRevenue = $attrStarts * $attrPrice
        $revenue = [decimal]10 + $haeRevenue + $attrRevenue
        $cogs = ($haeRevenue + $attrRevenue) * [decimal]0.12
        $rdRatioHere = [decimal]0.25
        $gaRatioHere = if ($Outcome.Id -eq 'O1') { [decimal]0.22 } else { [decimal]0.24 }
        $daHere = $revenue * [decimal]0.02
        $capexHere = $revenue * [decimal]0.03
        $ebitHere = $revenue - $cogs - ($revenue * $rdRatioHere) - ($revenue * $gaRatioHere) - ($revenue * [decimal]0.03) - $daHere
        $netIncomeHere = ($ebitHere - $interest) * ([decimal]1 - $taxRate)
        $nwcHere = $revenue * [decimal]0.05
        $deltaNwcHere = $nwcHere - $prevNwc
        if ($j -eq 0) {
            $otherHere = $revenue * [decimal]0.08
        } else {
            $requiredReinvestment = $ebitHere * ([decimal]1 - $taxRate) * $gCorrected / $r
            $otherHere = $requiredReinvestment - ($capexHere - $daHere + $deltaNwcHere)
            if ($otherHere -lt 0) { $otherHere = [decimal]0 }
        }
        $flowHere = $netIncomeHere + $daHere - $capexHere - $deltaNwcHere - $otherHere
        $flows += $flowHere
        $prevNwc = $nwcHere
    }
    $tvAtP11 = $flows[1] / ($r - $gCorrected)
    $terminalAtP10 = ($flows[0] + $tvAtP11) / ([decimal]1 + $r)
    return @{ TerminalAtP10 = $terminalAtP10; P11 = $flows[0]; P12 = $flows[1]; TvAtP11 = $tvAtP11 }
}

$compareRunoffO1 = Get-Steady100TerminalAtP10 -Outcome $correctedSet.O1
$compareRunoffO2 = Get-Steady100TerminalAtP10 -Outcome $correctedSet.O2
$compareSet = @{
    O1 = $correctedSet.O1
    O2 = $correctedSet.O2
    O3 = $correctedSet.O3
    T1 = $compareRunoffO1.TerminalAtP10
    T2 = $compareRunoffO2.TerminalAtP10
    T3 = $correctedSet.T3
}
$compareValues = Get-Values -Set $compareSet -Excess $p0Excess -Shares $sharesModel -CorrectO4

# Outside price-only diagnostic. Canaccord and Wolfe summaries both use a
# $2.0m net HAE price. This changes $1.5m to $2.0m while holding starts, the
# adopted penetration cap and all other inputs fixed; it is not adopted.
$twoMillionBase = New-Set -Nol $openingNolCorrected -Growth $gCorrected -HaeFactor ([decimal]4 / [decimal]3) -AttrFactor ([decimal]1)
$twoMillionRunoffO1 = Get-Steady100TerminalAtP10 -Outcome $twoMillionBase.O1
$twoMillionRunoffO2 = Get-Steady100TerminalAtP10 -Outcome $twoMillionBase.O2
$twoMillionHaeSet = @{
    O1 = $twoMillionBase.O1
    O2 = $twoMillionBase.O2
    O3 = $twoMillionBase.O3
    T1 = $twoMillionRunoffO1.TerminalAtP10
    T2 = $twoMillionRunoffO2.TerminalAtP10
    T3 = $twoMillionBase.T3
}
$twoMillionHaeValues = Get-Values -Set $twoMillionHaeSet -Excess $p0Excess -Shares $sharesModel -CorrectO4

# The automated Simply Wall St method says it divides by shares on issue. The
# latest filed cover count of 147.210m is substituted once for the model's gross
# 152.931m diluted target count. This is a convention diagnostic only.
$sharesOnIssueValues = Get-Values -Set $compareSet -Excess $p0Excess -Shares $sharesNoOptions -CorrectO4

# Model HAE adoption markers for direct comparison with outside patient-share
# assumptions. Management described a market mix of 70% LTP / 30% on-demand.
$startsThroughP7 = [decimal]0
for ($i = 0; $i -lt 7; $i++) { $startsThroughP7 += $hae[$i] }
$treatedPool = [decimal]7000
$ltpPool = $treatedPool * [decimal]0.70
$canaccordCumulativeLtp = $ltpPool * [decimal]0.42
$modelShareAllThroughP7 = $startsThroughP7 / $treatedPool
$modelShareLtpThroughP7 = $startsThroughP7 / $ltpPool
$modelFirstTenStarts = [decimal]0
for ($i = 0; $i -lt 10; $i++) { $modelFirstTenStarts += $hae[$i] }
$incidentStartsP2P10 = [decimal]9 * [decimal]100
$impliedCatchupStarts = $modelFirstTenStarts - $incidentStartsP2P10
$impliedCatchupShare = $impliedCatchupStarts / $treatedPool
$surveyCatchupPatients = $treatedPool * [decimal]0.54
$modelFirstTenHaeRevenue = [decimal]0
for ($i = 0; $i -lt 10; $i++) { $modelFirstTenHaeRevenue += $correctedSet.O2.HaeRevenue[$i] }
$runoffO2 = Get-RunoffTerminalAtP10 -Outcome $correctedSet.O2 -Growth $gCorrected

# Published outside fair-value gaps are shown as diagnostics only and never
# inserted into the DCF.
$morningstarFairValue = [decimal]27
$simplyWallStFairValue = [decimal]288.15
$wolfeHaeDcf = [decimal]4
$morningstarGap = $morningstarFairValue - $compareValues.Weighted
$simplyWallStGap = $simplyWallStFairValue - $compareValues.Weighted
$wolfeO2Gap = $wolfeHaeDcf - $compareValues.O2
$wolfeWeightedSubstitution = [decimal]0.32 * $wolfeO2Gap

Show-Decimal 'DECIMAL_TEST' ([decimal]2 + [decimal]3) 'N0'
Show-Decimal 'CONSENSUS_P1_NI' $consensusP1Ni 'N6'
Show-Decimal 'CONSENSUS_P1_EPS_MODEL_SHARES' $consensusP1EpsOnModelShares 'N6'
Show-Decimal 'MODEL_WEIGHTED_P1_NI' $modelP1Ni 'N6'
Show-Decimal 'MODEL_WEIGHTED_P1_EPS' $modelP1Eps 'N6'
Show-Decimal 'MODEL_MINUS_CONSENSUS_P1_NI' ($modelP1Ni - $consensusP1Ni) 'N6'
Show-Decimal 'MODEL_MINUS_CONSENSUS_P1_EPS' ($modelP1Eps - $consensusP1EpsOnModelShares) 'N6'
Show-Decimal 'CONSENSUS_P2_NI' $consensusP2Ni 'N6'
Show-Decimal 'CONSENSUS_P2_EPS_MODEL_SHARES' $consensusP2EpsOnModelShares 'N6'
Show-Decimal 'MODEL_WEIGHTED_P2_NI' $modelP2Ni 'N6'
Show-Decimal 'MODEL_WEIGHTED_P2_EPS' $modelP2Eps 'N6'
Show-Decimal 'MODEL_MINUS_CONSENSUS_P2_NI' ($modelP2Ni - $consensusP2Ni) 'N6'
Show-Decimal 'MODEL_MINUS_CONSENSUS_P2_EPS' ($modelP2Eps - $consensusP2EpsOnModelShares) 'N6'

for ($i = 0; $i -lt 2; $i++) {
    "P{0}_PATH_NI O1={1:N6};O2={2:N6};O3={3:N6};O4={4:N6};O5={5:N6};O6={6:N6}" -f (
        $i + 1), $correctedSet.O1.Ni[$i], $correctedSet.O2.Ni[$i],
        $correctedSet.O3.Ni[$i], $correctedSet.O2.Ni[$i], $o5.Ni[$i], $o6.Ni[$i]
}
for ($i = 0; $i -lt 2; $i++) {
    "P{0}_PATH_EPS O1={1:N6};O2={2:N6};O3={3:N6};O4={4:N6};O5={5:N6};O6={6:N6}" -f (
        $i + 1), ($correctedSet.O1.Ni[$i] / $sharesModel),
        ($correctedSet.O2.Ni[$i] / $sharesModel),
        ($correctedSet.O3.Ni[$i] / $sharesModel),
        ($correctedSet.O2.Ni[$i] / $sharesModel),
        ($o5.Ni[$i] / $sharesModel), ($o6.Ni[$i] / $sharesModel)
}

"TWO_MILLION_HAE O1={0:N6};O2={1:N6};O3={2:N6};O4={3:N6};Weighted={4:N6}" -f $twoMillionHaeValues.O1,$twoMillionHaeValues.O2,$twoMillionHaeValues.O3,$twoMillionHaeValues.O4,$twoMillionHaeValues.Weighted
"ADOPTED_VALUES O1={0:N6};O2={1:N6};O3={2:N6};O4={3:N6};O5={4:N6};O6={5:N6};Weighted={6:N6}" -f $compareValues.O1,$compareValues.O2,$compareValues.O3,$compareValues.O4,$compareValues.O5,$compareValues.O6,$compareValues.Weighted
"ADOPTED_EFFECT O1={0:N6};O2={1:N6};Weighted={2:N6}" -f ($compareValues.O1-$correctedValues.O1),($compareValues.O2-$correctedValues.O2),($compareValues.Weighted-$correctedValues.Weighted)
"ADOPTED_TERMINAL O1_P11={0:N6};O1_P12={1:N6};O1_TermP10={2:N6};O2_P11={3:N6};O2_P12={4:N6};O2_TermP10={5:N6}" -f $compareRunoffO1.P11,$compareRunoffO1.P12,$compareRunoffO1.TerminalAtP10,$compareRunoffO2.P11,$compareRunoffO2.P12,$compareRunoffO2.TerminalAtP10
"TWO_MILLION_HAE_EFFECT O1={0:N6};O2={1:N6};O3={2:N6};O4={3:N6};Weighted={4:N6}" -f ($twoMillionHaeValues.O1-$compareValues.O1),($twoMillionHaeValues.O2-$compareValues.O2),($twoMillionHaeValues.O3-$compareValues.O3),($twoMillionHaeValues.O4-$compareValues.O4),($twoMillionHaeValues.Weighted-$compareValues.Weighted)
"SHARES_ON_ISSUE_EFFECT O1={0:N6};O2={1:N6};O3={2:N6};O4={3:N6};Weighted={4:N6}" -f ($sharesOnIssueValues.O1-$compareValues.O1),($sharesOnIssueValues.O2-$compareValues.O2),($sharesOnIssueValues.O3-$compareValues.O3),($sharesOnIssueValues.O4-$compareValues.O4),($sharesOnIssueValues.Weighted-$compareValues.Weighted)
"ADOPTION P1_P7_starts={0:N0};share_all={1:P6};share_LTP={2:P6};Canaccord_42pct_LTP={3:N0};P1_P10_starts={4:N0};incident_P2_P10={5:N0};implied_catchup={6:N0};implied_catchup_share={7:P6};survey_54pct={8:N0};P1_P10_HAE_revenue={9:N3}" -f $startsThroughP7,$modelShareAllThroughP7,$modelShareLtpThroughP7,$canaccordCumulativeLtp,$modelFirstTenStarts,$incidentStartsP2P10,$impliedCatchupStarts,$impliedCatchupShare,$surveyCatchupPatients,$modelFirstTenHaeRevenue
"OUTSIDE_GAPS Morningstar={0:N6};SimplyWallSt={1:N6};Wolfe_O2={2:N6};Wolfe_weighted_O2_substitution={3:N6}" -f $morningstarGap,$simplyWallStGap,$wolfeO2Gap,$wolfeWeightedSubstitution
Show-Decimal 'PROBABILITY_SUM' ([decimal]0.27 + [decimal]0.32 + [decimal]0.08 + [decimal]0.12 + [decimal]0.12 + [decimal]0.09) 'N12'
