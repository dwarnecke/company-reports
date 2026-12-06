# Stage 05 (Compare): rebase outside consensus to the valuation-date periods and
# compare it with the refute-corrected model. All currency values are $ millions.

$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

# Outside consensus inputs (MarketScreener, accessed 2026-11-15).
# Annual amounts are GAAP sales/net income; quarterly inputs are its displayed
# estimates. Q4 is the annual residual so that quarterly and annual series agree.
$consensusFY2026Revenue = RD '6484'
$consensusFY2026NI = RD '-456.9'
$actual9M2026Revenue = RD '4418.374'
$actual9M2026NI = RD '-515.260'

$consensusFY2027Revenue = RD '7548'
$consensusFY2027NI = RD '234.1'
$consensus2027Q1toQ3Revenue = (RD '1828') + (RD '1688') + (RD '1611')
$consensus2027Q1toQ3NI = (RD '-0.5676') + (RD '66.62') + (RD '-182.8')

$consensusFY2028Revenue = RD '8478'
$consensusFY2028NI = RD '606.6'
$consensus2028Q1toQ3Revenue = (RD '2007') + (RD '1873') + (RD '1931')
$consensus2028Q1toQ3NI = (RD '127.7') + (RD '130.9') + (RD '3.312')

$half = RD '0.5'
$q42026Revenue = $consensusFY2026Revenue - $actual9M2026Revenue
$q42026NI = $consensusFY2026NI - $actual9M2026NI
$q42027Revenue = $consensusFY2027Revenue - $consensus2027Q1toQ3Revenue
$q42027NI = $consensusFY2027NI - $consensus2027Q1toQ3NI
$q42028Revenue = $consensusFY2028Revenue - $consensus2028Q1toQ3Revenue
$q42028NI = $consensusFY2028NI - $consensus2028Q1toQ3NI

# Periods end one and two years after the 2026-11-15 valuation date. Half-quarter
# weights are a transparent midpoint convention; 15 November is 46/92 days into Q4.
$consensusP1Revenue = $half*$q42026Revenue + $consensus2027Q1toQ3Revenue + $half*$q42027Revenue
$consensusP1NI = $half*$q42026NI + $consensus2027Q1toQ3NI + $half*$q42027NI
$consensusP2Revenue = $half*$q42027Revenue + $consensus2028Q1toQ3Revenue + $half*$q42028Revenue
$consensusP2NI = $half*$q42027NI + $consensus2028Q1toQ3NI + $half*$q42028NI

# Primary-evidence seasonality correction. The prior model spread FY2027 guidance
# evenly over 365 days. DraftKings says Q4 is historically highest and expects the
# pattern to continue. Use FY2026 midpoint's implied Q4 share for FY2027 rather than
# importing the outside quarterly consensus.
$guidedFY2026Revenue = RD '6450'
$guidedFY2027Revenue = RD '7550'
$guidedQ42026Revenue = $guidedFY2026Revenue - $actual9M2026Revenue
$guidedQ4Share = $guidedQ42026Revenue / $guidedFY2026Revenue
$seasonalP1Revenue = $half*$guidedQ42026Revenue + $guidedFY2027Revenue*((RD '1')-$half*$guidedQ4Share)

$compareCorrected = @()
$compareWeightedValue = RD '0'
foreach ($spec in $scenarioInputs) {
    $p1Override = if ($spec.ID -in @('O1','O2')) { $seasonalP1Revenue } else { RD '-1' }
    $costPath = if ($spec.ID -in @('O1','O2','O3','O4')) { $normalizedCosts } else { $zeroCosts }
    $rebuilt = RefBuild $spec $costPath $p1Override
    $compareCorrected += [pscustomobject]@{ID=$spec.ID; Probability=$spec.Probability; Result=$rebuilt}
    $compareWeightedValue += $spec.Probability*$rebuilt.PerShare
}
$compareWeightedValue += (RD '0.01')*$refO6.PerShare

# Compare-corrected model series. O1 is the highest-probability outcome. O6 has a
# four-month P2 stub before the modeled restructuring and no later common earnings.
$o1P1 = $compareCorrected[0].Result.Rows[0]
$o1P2 = $compareCorrected[0].Result.Rows[1]
$modelP1Revenue = RD '0'; $modelP1NI = RD '0'
$modelP2Revenue = RD '0'; $modelP2NI = RD '0'
foreach ($outcome in $compareCorrected) {
    $modelP1Revenue += $outcome.Probability * $outcome.Result.Rows[0].Revenue
    $modelP1NI += $outcome.Probability * $outcome.Result.Rows[0].NI
    $modelP2Revenue += $outcome.Probability * $outcome.Result.Rows[1].Revenue
    $modelP2NI += $outcome.Probability * $outcome.Result.Rows[1].NI
}

# Reproduce O6 statement inputs from the refute working because RefO6 returns only
# cash flow/value. These are weighted at O6's 1% probability.
$o6P1Revenue = RD '6500'
$o6P1SBC = $o6P1Revenue * (RD '0.060')
$o6P1DA = $o6P1Revenue * (RD '0.050')
$o6P1Interest = $refDebt * (RD '0.0325')
$o6P1NI = (RD '0') - $o6P1SBC - $o6P1DA - $o6P1Interest
$o6P1NetInv = $o6P1Revenue * ((RD '0.006') - (RD '0.050') - (RD '0.010') + (RD '0.025') + (RD '0.020'))
$o6P1Borrow = $refL * $o6P1NetInv
$o6P2Revenue = (RD '5500') * (RD '0.3333333333333333333333333333')
$o6P2NI = $o6P2Revenue * ((RD '-0.040') - (RD '0.060') - (RD '0.050')) - (($refDebt + $o6P1Borrow) * (RD '0.060') * (RD '0.3333333333333333333333333333'))
$modelP1Revenue += (RD '0.01') * $o6P1Revenue
$modelP1NI += (RD '0.01') * $o6P1NI
$modelP2Revenue += (RD '0.01') * $o6P2Revenue
$modelP2NI += (RD '0.01') * $o6P2NI

# Gap decomposition: consensus minus O1. Scale applies O1's modeled GAAP net margin
# to the revenue gap. The residual is basis plus margin because the aggregator does
# not disclose the line-item assumptions needed to separate those two components.
$gapP1 = $consensusP1NI - $o1P1.NI
$scaleP1 = ($consensusP1Revenue - $o1P1.Revenue) * ($o1P1.NI / $o1P1.Revenue)
$basisAndMarginP1 = $gapP1 - $scaleP1
$gapP2 = $consensusP2NI - $o1P2.NI
$scaleP2 = ($consensusP2Revenue - $o1P2.Revenue) * ($o1P2.NI / $o1P2.Revenue)
$basisAndMarginP2 = $gapP2 - $scaleP2

# Diagnostic only: adopting the aggregator's basic-share denominator would violate
# the policy/primary-source diluted-share convention, but its signed value effect is
# reproducible.
$outsideBasicShares = RD '498.291'
$shareCountEffect = $compareWeightedValue * ($refShares / $outsideBasicShares) - $compareWeightedValue

# Outside-value convention diagnostics. Revalue the same corrected schedules; only
# the named rate or terminal-growth convention changes. No outside value is used.
function CompareWeightedRate([decimal]$rate) {
    $savedRate = $script:refR
    $script:refR = $rate
    $value = RD '0'
    $details = @()
    foreach ($spec in $scenarioInputs) {
        $p1Override = if ($spec.ID -in @('O1','O2')) { $seasonalP1Revenue } else { RD '-1' }
        $costPath = if ($spec.ID -in @('O1','O2','O3','O4')) { $normalizedCosts } else { $zeroCosts }
        $rebuilt = RefBuild $spec $costPath $p1Override
        $value += $spec.Probability * $rebuilt.PerShare
        $details += [pscustomobject]@{ID=$spec.ID; PerShare=$rebuilt.PerShare}
    }
    $rebuiltO6 = RefO6
    $value += (RD '0.01') * $rebuiltO6.PerShare
    $script:refR = $savedRate
    return [pscustomobject]@{Weighted=$value; Outcomes=$details}
}

function CompareWeightedTerminalGrowth([decimal]$growth) {
    $value = RD '0'
    $details = @()
    foreach ($spec in $scenarioInputs) {
        $specOverride = $spec | Select-Object *
        $specOverride.G = $growth
        $p1Override = if ($spec.ID -in @('O1','O2')) { $seasonalP1Revenue } else { RD '-1' }
        $costPath = if ($spec.ID -in @('O1','O2','O3','O4')) { $normalizedCosts } else { $zeroCosts }
        $rebuilt = RefBuild $specOverride $costPath $p1Override
        $value += $spec.Probability * $rebuilt.PerShare
        $details += [pscustomobject]@{ID=$spec.ID; PerShare=$rebuilt.PerShare}
    }
    # O6 has no terminal value.
    return [pscustomobject]@{Weighted=$value; Outcomes=$details}
}

$simplyWallStRateValue = CompareWeightedRate (RD '0.0863')
$fundamentalyticsRateValue = CompareWeightedRate (RD '0.0850')
$fundamentalyticsGrowthValue = CompareWeightedTerminalGrowth (RD '0.0250')

if (((RD '12.5') * (RD '0.8')) -ne (RD '10.0')) { throw 'Decimal self-test failed' }
if ((($consensusP1NI - $o1P1.NI) - ($scaleP1 + $basisAndMarginP1)) -ne (RD '0')) { throw 'P1 gap does not add' }
if ((($consensusP2NI - $o1P2.NI) - ($scaleP2 + $basisAndMarginP2)) -ne (RD '0')) { throw 'P2 gap does not add' }

Write-Output 'ARITHMETIC SELF-TEST: 12.5 * 0.8 = 10.0, passed'
Write-Output ('CONSENSUS INPUT | FY2026 revenue {0}; NI {1}; actual 9M revenue {2}; NI {3}' -f (RMoney $consensusFY2026Revenue),(RMoney $consensusFY2026NI),(RMoney $actual9M2026Revenue),(RMoney $actual9M2026NI))
Write-Output ('CONSENSUS INPUT | FY2027 revenue {0}; NI {1}; Q1-Q3 revenue {2}; NI {3}; residual Q4 revenue {4}; NI {5}' -f (RMoney $consensusFY2027Revenue),(RMoney $consensusFY2027NI),(RMoney $consensus2027Q1toQ3Revenue),(RMoney $consensus2027Q1toQ3NI),(RMoney $q42027Revenue),(RMoney $q42027NI))
Write-Output ('CONSENSUS INPUT | FY2028 revenue {0}; NI {1}; Q1-Q3 revenue {2}; NI {3}; residual Q4 revenue {4}; NI {5}' -f (RMoney $consensusFY2028Revenue),(RMoney $consensusFY2028NI),(RMoney $consensus2028Q1toQ3Revenue),(RMoney $consensus2028Q1toQ3NI),(RMoney $q42028Revenue),(RMoney $q42028NI))
Write-Output ('SEASONALITY CORRECTION | FY2026 midpoint Q4 revenue {0}; Q4 share {1}; old linear P1 {2}; corrected P1 {3}; difference {4}' -f (RMoney $guidedQ42026Revenue),(RPercent $guidedQ4Share),(RMoney $refGuideMid),(RMoney $seasonalP1Revenue),(RMoney ($seasonalP1Revenue-$refGuideMid)))
Write-Output 'OUTCOME | REFUTE VALUE | COMPARE-CORRECTED VALUE | SEASONALITY EFFECT'
for ($i=0; $i -lt $compareCorrected.Count; $i++) { Write-Output ('{0} | {1} | {2} | {3}' -f $compareCorrected[$i].ID,(RMoney $corrected[$i].Result.PerShare),(RMoney $compareCorrected[$i].Result.PerShare),(RMoney ($compareCorrected[$i].Result.PerShare-$corrected[$i].Result.PerShare))) }
Write-Output ('WEIGHTED | {0} | {1} | {2}' -f (RMoney $weightedCorrected),(RMoney $compareWeightedValue),(RMoney ($compareWeightedValue-$weightedCorrected)))
Write-Output 'PERIOD | SERIES | REVENUE | NET INCOME | EPS ON 545.378090 SHARES'
Write-Output ('P1 | Consensus | {0} | {1} | {2}' -f (RMoney $consensusP1Revenue),(RMoney $consensusP1NI),(RMoney ($consensusP1NI/$refShares)))
Write-Output ('P1 | Probability-weighted model | {0} | {1} | {2}' -f (RMoney $modelP1Revenue),(RMoney $modelP1NI),(RMoney ($modelP1NI/$refShares)))
Write-Output ('P1 | O1 highest probability | {0} | {1} | {2}' -f (RMoney $o1P1.Revenue),(RMoney $o1P1.NI),(RMoney ($o1P1.NI/$refShares)))
Write-Output ('P2 | Consensus | {0} | {1} | {2}' -f (RMoney $consensusP2Revenue),(RMoney $consensusP2NI),(RMoney ($consensusP2NI/$refShares)))
Write-Output ('P2 | Probability-weighted model | {0} | {1} | {2}' -f (RMoney $modelP2Revenue),(RMoney $modelP2NI),(RMoney ($modelP2NI/$refShares)))
Write-Output ('P2 | O1 highest probability | {0} | {1} | {2}' -f (RMoney $o1P2.Revenue),(RMoney $o1P2.NI),(RMoney ($o1P2.NI/$refShares)))
Write-Output 'PERIOD | CONSENSUS LESS O1 NI | SCALE | BASIS PLUS MARGIN RESIDUAL'
Write-Output ('P1 | {0} | {1} | {2}' -f (RMoney $gapP1),(RMoney $scaleP1),(RMoney $basisAndMarginP1))
Write-Output ('P2 | {0} | {1} | {2}' -f (RMoney $gapP2),(RMoney $scaleP2),(RMoney $basisAndMarginP2))
Write-Output ('SHARE COUNT DIAGNOSTIC | model diluted {0}; outside basic {1}; weighted value effect if adopted {2}' -f (RMoney $refShares),(RMoney $outsideBasicShares),(RMoney $shareCountEffect))
Write-Output 'SHARE COUNT EFFECT | OUTCOME | EFFECT IF 498.291 BASIC SHARES REPLACED 545.378090 DILUTED SHARES'
foreach ($outcome in $compareCorrected) {
    $effect = $outcome.Result.PerShare * ($refShares / $outsideBasicShares) - $outcome.Result.PerShare
    Write-Output ('{0} | {1}' -f $outcome.ID,(RMoney $effect))
}
Write-Output ('O6 | {0}' -f (RMoney (RD '0')))
Write-Output ('BRIDGE | Simply Wall St community rate 8.63% only | value {0} | effect {1}' -f (RMoney $simplyWallStRateValue.Weighted),(RMoney ($simplyWallStRateValue.Weighted-$compareWeightedValue)))
for ($i=0; $i -lt $simplyWallStRateValue.Outcomes.Count; $i++) { Write-Output ('BRIDGE DETAIL | rate 8.63% | {0} | effect {1}' -f $simplyWallStRateValue.Outcomes[$i].ID,(RMoney ($simplyWallStRateValue.Outcomes[$i].PerShare-$compareCorrected[$i].Result.PerShare))) }
Write-Output ('BRIDGE | Fundamentalytics rate 8.50% only | value {0} | effect {1}' -f (RMoney $fundamentalyticsRateValue.Weighted),(RMoney ($fundamentalyticsRateValue.Weighted-$compareWeightedValue)))
for ($i=0; $i -lt $fundamentalyticsRateValue.Outcomes.Count; $i++) { Write-Output ('BRIDGE DETAIL | rate 8.50% | {0} | effect {1}' -f $fundamentalyticsRateValue.Outcomes[$i].ID,(RMoney ($fundamentalyticsRateValue.Outcomes[$i].PerShare-$compareCorrected[$i].Result.PerShare))) }
Write-Output ('BRIDGE | Fundamentalytics terminal growth 2.50% only | value {0} | effect {1}' -f (RMoney $fundamentalyticsGrowthValue.Weighted),(RMoney ($fundamentalyticsGrowthValue.Weighted-$compareWeightedValue)))
for ($i=0; $i -lt $fundamentalyticsGrowthValue.Outcomes.Count; $i++) { Write-Output ('BRIDGE DETAIL | growth 2.50% | {0} | effect {1}' -f $fundamentalyticsGrowthValue.Outcomes[$i].ID,(RMoney ($fundamentalyticsGrowthValue.Outcomes[$i].PerShare-$compareCorrected[$i].Result.PerShare))) }
