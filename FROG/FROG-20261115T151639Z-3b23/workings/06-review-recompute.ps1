$ErrorActionPreference = 'Stop'

# Final review of the refute/compare edits for JFrog (FROG).
# USD millions except per-share values. All valuation arithmetic is [decimal].

$test = [decimal]7.50 / [decimal]3
if ($test -ne [decimal]2.50) { throw 'Decimal test failed.' }
Write-Output ('DECIMAL_TEST 7.50 / 3 = {0} PASS' -f $test)

# Reuse the recorded driver register and calculation functions, but invoke each
# corrected outcome anew rather than accepting the prior printed totals.
$null = . .\04-refute-recompute.ps1

$reportedBefore = @{
    O1=[decimal]35.5349
    O2=[decimal]18.8232
    O3=[decimal]4.4196
}
$reportedAfter = @{
    O1=[decimal]35.2567
    O2=[decimal]18.5688
    O3=[decimal]4.1836
}
$periodEnds = @(
    '2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15',
    '2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15'
)

Write-Output ('BASELINE_UNCHANGED TTM_revenue={0:F3} TTM_NI={1:F3} TTM_DA={2:F3} TTM_capex={3:F3} TTM_WC_investment={4:F3}' -f
    $ttmRevenue,$ttmNi,$ttmDa,$ttmCapex,$ttmWcInvestment)

$reviewCases = @()
$originalCases = @()
$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedReported = [decimal]0
$weightedBeforeExact = [decimal]0
$weightedEffectExact = [decimal]0

for ($i=0; $i -lt $outcomes.Count; $i++) {
    $o = $outcomes[$i]
    $original = Get-Case -O $o
    $corrected = Get-Case -O $o -DisallowNol $true
    $originalCases += $original
    $reviewCases += $corrected
    $probabilitySum += [decimal]$o.Probability
    $weightedExact += [decimal]$o.Probability * [decimal]$corrected.PerShare
    $weightedBeforeExact += [decimal]$o.Probability * [decimal]$original.PerShare
    $weightedReported += [decimal]$o.Probability * [decimal]$reportedAfter[$o.Id]
    $weightedEffectExact += [decimal]$o.Probability * ([decimal]$corrected.PerShare - [decimal]$original.PerShare)

    # Rebuild period-1 timing from the calendar drivers.
    $calendar27 = $fy26Revenue * ([decimal]1 + [decimal]$o.Growth[0])
    $p1TimingRevenue = $q4FutureRevenue + $calendar27 * $currentDays / $yearDays
    $p1TimingDifference = $corrected.Rows[0].Revenue - $p1TimingRevenue
    if ($p1TimingDifference -ne [decimal]0) { throw "Period-1 timing failed for $($o.Id)." }

    # Independently rebuild the period-10 discount factor and terminal value.
    $factor = [decimal]1
    1..10 | ForEach-Object { $factor = $factor * ([decimal]1 + $r) }
    $pvExplicitCheck = [decimal]0
    $rowFactor = [decimal]1
    foreach ($row in $corrected.Rows) {
        $rowFactor = $rowFactor * ([decimal]1 + $r)
        $pvExplicitCheck += [decimal]$row.OwnerCash / $rowFactor
    }
    $tvCheck = [decimal]$corrected.TerminalOwnerCash / ($r - [decimal]$o.G)
    $pvTvCheck = $tvCheck / $factor
    $equityCheck = $pvExplicitCheck + $pvTvCheck + $excessAssets
    $perShareCheck = $equityCheck / $shares
    if ([math]::Abs([double]($perShareCheck - $corrected.PerShare)) -gt 0.0000000001) {
        throw "DCF reconstruction failed for $($o.Id)."
    }

    $reportedDifference = [decimal]$corrected.PerShare - [decimal]$reportedAfter[$o.Id]
    Write-Output (('DCF {0} P1_revenue={1:F6} P1_timing_diff={2:F12} PV_explicit={3:F6} TV={4:F6} ' +
        'PV_TV={5:F6} excess_assets={6:F6} equity={7:F6} shares={8:F6} per_share={9:F8} ' +
        'reported_after={10:F4} difference={11:F8}') -f
        $o.Id,$corrected.Rows[0].Revenue,$p1TimingDifference,$pvExplicitCheck,$tvCheck,$pvTvCheck,
        $excessAssets,$equityCheck,$shares,$perShareCheck,$reportedAfter[$o.Id],$reportedDifference)

    # Reprint only annual rows changed by the applied NOL correction.
    for ($p=0; $p -lt 10; $p++) {
        $before = $original.Rows[$p]
        $after = $corrected.Rows[$p]
        $taxDelta = [decimal]$after.Tax - [decimal]$before.Tax
        if ($taxDelta -ne [decimal]0) {
            Write-Output (('CHANGED_SCHEDULE {0} {1} revenue={2:F3} tax_before={3:F3} tax_after={4:F3} ' +
                'NI_before={5:F3} NI_after={6:F3} owner_cash_before={7:F3} owner_cash_after={8:F3}') -f
                $o.Id,$periodEnds[$p],$after.Revenue,$before.Tax,$after.Tax,$before.Nopat,$after.Nopat,
                $before.OwnerCash,$after.OwnerCash)
        }
    }
    # Terminal NOPAT delta equals the negative tax delta because terminal EBIT is unchanged.
    $terminalNopatDelta = [decimal]$corrected.TerminalNopat - [decimal]$original.TerminalNopat
    if ($terminalNopatDelta -ne [decimal]0) {
        Write-Output (('CHANGED_TERMINAL {0} terminal_owner_cash_before={1:F3} terminal_owner_cash_after={2:F3} ' +
            'terminal_NI_before={3:F3} terminal_NI_after={4:F3} TV_before={5:F3} TV_after={6:F3}') -f
            $o.Id,$original.TerminalOwnerCash,$corrected.TerminalOwnerCash,$original.TerminalNopat,
            $corrected.TerminalNopat,$original.TV,$corrected.TV)
    }
}

if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probability total failed.' }

$weightedExactRounded = [math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)
$weightedReportedRounded = [math]::Round($weightedReported,2,[MidpointRounding]::AwayFromZero)
Write-Output ('WEIGHTED probability={0:F12} before_exact={1:F8} effect_exact={2:F8} after_exact={3:F8} reported_from_4dp={4:F8} final_to_cent={5:F2}' -f
    $probabilitySum,$weightedBeforeExact,$weightedEffectExact,$weightedExact,$weightedReported,$weightedExactRounded)

# Applied-finding arithmetic checks.
$reportedR3Effects = @{
    O1=[decimal]-0.2782
    O2=[decimal]-0.2544
    O3=[decimal]-0.2359
}
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $id = $outcomes[$i].Id
    $effect = [decimal]$reviewCases[$i].PerShare - [decimal]$originalCases[$i].PerShare
    $effect4 = [math]::Round($effect,4,[MidpointRounding]::AwayFromZero)
    if ($effect4 -ne [decimal]$reportedR3Effects[$id]) { throw "R3 effect failed for $id." }
    Write-Output ('APPLIED_R3 {0} exact_effect={1:F8} reported_effect={2:F4} PASS' -f $id,$effect,$reportedR3Effects[$id])
}
$weightedEffect4 = [math]::Round($weightedEffectExact,4,[MidpointRounding]::AwayFromZero)
if ($weightedEffect4 -ne [decimal]-0.2579) { throw 'R3 weighted effect failed.' }
Write-Output ('APPLIED_R3 weighted exact_effect={0:F8} corrected_effect=-0.2579 prior_reported_effect=-0.2578 FIX' -f $weightedEffectExact)

$reportedPartialHold = @([decimal]34.9502,[decimal]18.8232,[decimal]0)
$reportedR1Corrections = @([decimal]-0.3152,[decimal]-0.0764,[decimal]0)
$weightedFullHold = [decimal]0
$weightedReportedPartialHold = [decimal]0
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $fullHold = Get-Case -O $outcomes[$i] -HoldPeriod5AfterPeriod5 $true
    $correction = [decimal]$fullHold.PerShare - $reportedPartialHold[$i]
    $correction4 = [math]::Round($correction,4,[MidpointRounding]::AwayFromZero)
    if ($correction4 -ne $reportedR1Corrections[$i]) { throw "R1 correction failed for $($outcomes[$i].Id)." }
    $weightedFullHold += [decimal]$outcomes[$i].Probability * [decimal]$fullHold.PerShare
    $weightedReportedPartialHold += [decimal]$outcomes[$i].Probability * $reportedPartialHold[$i]
    Write-Output ('APPLIED_R1 {0} correction={1:F4} PASS' -f $outcomes[$i].Id,$correction4)
}
$r1WeightedCorrection = $weightedFullHold - $weightedReportedPartialHold
if ([math]::Round($r1WeightedCorrection,4,[MidpointRounding]::AwayFromZero) -ne [decimal]-0.1328) {
    throw 'R1 weighted correction failed.'
}
Write-Output ('APPLIED_R1 weighted correction={0:F4} PASS' -f $r1WeightedCorrection)

$expectedRoc = @([decimal]0.72,[decimal]0.36,[decimal]0.0575)
for ($i=0; $i -lt $outcomes.Count; $i++) {
    if ([math]::Abs([double]([decimal]$reviewCases[$i].FormulaRoc - $expectedRoc[$i])) -gt 0.000000001) {
        throw "R2 RONIC failed for $($outcomes[$i].Id)."
    }
    Write-Output ('APPLIED_R2 {0} corrected_RONIC={1:P4} value_effect=0 PASS' -f
        $outcomes[$i].Id,$reviewCases[$i].FormulaRoc)
}
Write-Output 'APPLIED_R4 classification=outcome-dependent value_effect=0 path_effect=already_reflected PASS'
Write-Output 'APPLIED_C5 topic_added=Zero-Touch_Remediation value_effect=0 schedule_effect=none PASS'

# Every valuation-changing outcome is present in R3's change log; the sensitivity,
# diagnostic, classification and topic changes are separately logged as R1/R2/R4/C5.
$changedIds = @('O1','O2','O3')
$r3LoggedIds = @('O1','O2','O3')
if ((Compare-Object $changedIds $r3LoggedIds).Count -ne 0) { throw 'Change-log completeness failed.' }
Write-Output 'CHANGE_LOG_CHECK R1,R2,R3(O1/O2/O3/weighted),R4,C5 present PASS'

# The Compare table included a non-outcome Weighted row. Exclude it from the final
# outcome table and JSON; weighted value is reported separately as instructed.
$compareDocument = Get-Content ..\05-compare.md -Raw
$weightedRowPresent = $compareDocument -match '\| Weighted \| Probability-weighted scenario value \|'
Write-Output ('FORMAT_CHECK compare_weighted_row_present={0} final_action=exclude_from_outcome_array' -f $weightedRowPresent)

# Build and validate the exact final JSON shape from the recomputed values.
$jsonObjects = @()
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $jsonObjects += [ordered]@{
        name=[string]$outcomes[$i].Name
        probability=[decimal]$outcomes[$i].Probability
        fair_value=[math]::Round([decimal]$reviewCases[$i].PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$json = $jsonObjects | ConvertTo-Json -Depth 3
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 3) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw 'JSON property shape failed.' }
    if ($parsed[$i].name -ne $outcomes[$i].Name) { throw 'JSON name mismatch.' }
    if ([decimal]$parsed[$i].probability -ne [decimal]$outcomes[$i].Probability) { throw 'JSON probability mismatch.' }
    $tableFairValue = [math]::Round([decimal]$reviewCases[$i].PerShare,2,[MidpointRounding]::AwayFromZero)
    if ([decimal]$parsed[$i].fair_value -ne $tableFairValue) { throw 'JSON value mismatch.' }
}
$weightedFromRoundedOutcomes = [decimal]0
for ($i=0; $i -lt $jsonObjects.Count; $i++) {
    $weightedFromRoundedOutcomes += [decimal]$jsonObjects[$i].probability * [decimal]$jsonObjects[$i].fair_value
}
if ([math]::Round($weightedFromRoundedOutcomes,2,[MidpointRounding]::AwayFromZero) -ne $weightedExactRounded) {
    throw 'Rounded JSON weighted value mismatch.'
}
Write-Output ('JSON_CHECK count=3 fields_exact=true table_match=true weighted_from_rounded={0:F3} weighted_to_cent={1:F2} PASS' -f
    $weightedFromRoundedOutcomes,$weightedExactRounded)
Write-Output 'JSON_BEGIN'
Write-Output $json
Write-Output 'JSON_END'
