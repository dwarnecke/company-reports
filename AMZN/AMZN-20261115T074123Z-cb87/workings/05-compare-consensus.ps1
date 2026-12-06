Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMZN compare-stage calculations. USD millions except per-share amounts.
# The corrected model is the refute-stage model; outside consensus is rebased
# to periods ending 15 November and to the run's fixed diluted share count.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic control failed.' }
$null = . "$PSScriptRoot\04-refute-model.ps1"

function DfAt([decimal]$rate,[int]$n) {
    $factor = [decimal]1
    1..$n | ForEach-Object { $factor *= ([decimal]1 + $rate) }
    $factor
}

# Outside annual consensus inputs (Tenet Investing, retrieved 2026-11-15,
# page updated 2026-11-14). FY2026 nine-month actuals come from Amazon's Q3
# Form 10-Q, so Period 1 includes only half of the still-future Q4 residual.
$consensus = @{
    Rev2026 = [decimal]829200
    Rev2027 = [decimal]962100
    Rev2028 = [decimal]1127500
    Ni2026  = [decimal]139200
    Ni2027  = [decimal]119600
    Ni2028  = [decimal]152800
}
$actual9m = @{ Rev = [decimal]584069; NI = [decimal]113587 }

$consP1Rev = ($consensus.Rev2026 - $actual9m.Rev) / [decimal]2 + $consensus.Rev2027 * ([decimal]319 / [decimal]365)
$consP1NI  = ($consensus.Ni2026  - $actual9m.NI)  / [decimal]2 + $consensus.Ni2027  * ([decimal]319 / [decimal]365)
$consP2Rev = $consensus.Rev2027 * ([decimal]46 / [decimal]365) + $consensus.Rev2028 * ([decimal]319 / [decimal]365)
$consP2NI  = $consensus.Ni2027  * ([decimal]46 / [decimal]365) + $consensus.Ni2028  * ([decimal]319 / [decimal]365)

$models = @()
foreach ($case in $cases) { $models += Run-Case $case $true $true $true $false }
$o2 = $models | Where-Object Id -eq 'O2'

foreach ($period in 1..2) {
    $idx = $period - 1
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($model in $models) {
        $weightedRevenue += $model.P * $model.Rows[$idx].Rev
        $weightedNI += $model.P * $model.Rows[$idx].NI
    }
    $consRevenue = if ($period -eq 1) { $consP1Rev } else { $consP2Rev }
    $consNI = if ($period -eq 1) { $consP1NI } else { $consP2NI }
    $o2Revenue = $o2.Rows[$idx].Rev
    $o2NI = $o2.Rows[$idx].NI
    $gap = $consNI - $o2NI
    $scale = ($consRevenue - $o2Revenue) * ($o2NI / $o2Revenue)
    # The outside panel does not publish an earnings-definition bridge.  This
    # residual is therefore conditional on a zero basis adjustment and is not
    # evidence that the balance is an operating-margin difference.
    $conditionalMarginResidual = $gap - $scale
    Write-Output ("CONSENSUS|P{0}|Revenue={1}|NI={2}|EPSFixedShares={3}|WeightedRevenue={4}|WeightedNI={5}|WeightedEPS={6}|O2Revenue={7}|O2NI={8}|O2EPS={9}|Gap={10}|Scale={11}|ConditionalMarginResidual={12}" -f `
        $period,$consRevenue,$consNI,($consNI/$shares),$weightedRevenue,$weightedNI,($weightedNI/$shares),$o2Revenue,$o2NI,($o2NI/$shares),$gap,$scale,$conditionalMarginResidual)
}

function RevalueFixedCash([object]$model,[object]$case,[decimal]$rate,[decimal]$terminalCash,[decimal]$shareCount) {
    $pvExplicit = [decimal]0
    foreach ($row in $model.Rows) { $pvExplicit += $row.Cash / (DfAt $rate $row.N) }
    $pvTerminal = ($terminalCash / ($rate - $g)) / (DfAt $rate 10)
    ($pvExplicit + $pvTerminal + $case.Assets) / $shareCount
}

$weightedBase = [decimal]0
$weightedRate9 = [decimal]0
$weightedTerminalRonicR = [decimal]0
$weightedShares11 = [decimal]0
foreach ($model in $models) {
    $case = $cases | Where-Object Id -eq $model.Id
    $weightedBase += $model.P * $model.Value

    # Morningstar's disclosed 9.0% cost of equity is the comparable rate for
    # this FCFE model. Cash flows are held fixed; only discounting changes.
    $rate9Value = RevalueFixedCash $model $case ([decimal]0.09) $model.TermCash $shares
    $weightedRate9 += $model.P * $rate9Value

    # Diagnostic toward Morningstar's no-excess-return perpetuity convention:
    # require terminal reinvestment to earn the run's equity hurdle r. This is
    # an FCFE-aligned approximation, not a substitution of its 8.3% WACC.
    $last = $model.Rows[-1]
    $terminalNopatIncrease = $model.Ronic * $model.TermNet
    $requiredNetInvestment = $terminalNopatIncrease / $r
    $terminalNI = $model.TermCash + ([decimal]1 - $L) * $model.TermNet
    $noExcessTerminalCash = $terminalNI - ([decimal]1 - $L) * $requiredNetInvestment
    $ronicRValue = RevalueFixedCash $model $case $r $noExcessTerminalCash $shares
    $weightedTerminalRonicR += $model.P * $ronicRValue

    $shares11Value = RevalueFixedCash $model $case $r $model.TermCash ([decimal]11000)
    $weightedShares11 += $model.P * $shares11Value

    Write-Output ("BRIDGE_CASE|{0}|Base={1}|Rate9={2}|RateEffect={3}|TerminalRonicR={4}|TerminalRonicEffect={5}|Shares11={6}|SharesEffect={7}|TerminalDeltaNOPAT={8}|RequiredNetInvestment={9}" -f `
        $model.Id,$model.Value,$rate9Value,($rate9Value-$model.Value),$ronicRValue,($ronicRValue-$model.Value),$shares11Value,($shares11Value-$model.Value),$terminalNopatIncrease,$requiredNetInvestment)
}
Write-Output ("BRIDGE_WEIGHTED|Base={0}|Rate9={1}|RateEffect={2}|TerminalRonicR={3}|TerminalRonicEffect={4}|Shares11={5}|SharesEffect={6}" -f `
    $weightedBase,$weightedRate9,($weightedRate9-$weightedBase),$weightedTerminalRonicR,($weightedTerminalRonicR-$weightedBase),$weightedShares11,($weightedShares11-$weightedBase))

# Unapplied outside-discrepancy sensitivity. A news relay of an inaccessible
# JPMorgan note reports calendar-2027/2028 capex of $395bn/$476bn. Rebase those
# amounts to the run's periods, hold revenue, depreciation and all later capex
# fixed, retain L-funded investment, and include the incremental debt interest.
# This isolates the quoted spending path; it is not a coherent replacement case.
$jpmCalendar2027Capex = [decimal]395000
$jpmCalendar2028Capex = [decimal]476000
$jpmPeriod1Capex = ([decimal]220000 - [decimal]175670) / [decimal]2 + $jpmCalendar2027Capex * ([decimal]319 / [decimal]365)
$jpmPeriod2Capex = $jpmCalendar2027Capex * ([decimal]46 / [decimal]365) + $jpmCalendar2028Capex * ([decimal]319 / [decimal]365)
$jpmWeightedEffect = [decimal]0
foreach ($model in $models) {
    $extraDebt = [decimal]0
    $pvDelta = [decimal]0
    foreach ($row in $model.Rows) {
        $index = [int]$row.N - 1
        $niReduction = $extraDebt * $interest[$index] * ([decimal]1 - $tax)
        $targetCapex = if ($row.N -eq 1) { $jpmPeriod1Capex } elseif ($row.N -eq 2) { $jpmPeriod2Capex } else { $row.Cap }
        $deltaCapex = $targetCapex - $row.Cap
        $deltaCash = -$niReduction - ([decimal]1 - $L) * $deltaCapex
        $pvDelta += $deltaCash / (DfAt $r $row.N)
        $extraDebt += $L * $deltaCapex
    }
    $terminalNiReduction = $extraDebt * $interest[9] * ([decimal]1 - $tax)
    $pvTerminalDelta = (-$terminalNiReduction / ($r - $g)) / (DfAt $r 10)
    $perShareEffect = ($pvDelta + $pvTerminalDelta) / $shares
    $jpmWeightedEffect += $model.P * $perShareEffect
    Write-Output ("JPM_CAPEX|{0}|P1Target={1}|P2Target={2}|P1Base={3}|P2Base={4}|Effect={5}|ExtraDebtAfterP2={6}" -f `
        $model.Id,$jpmPeriod1Capex,$jpmPeriod2Capex,$model.Rows[0].Cap,$model.Rows[1].Cap,$perShareEffect,($L*(($jpmPeriod1Capex-$model.Rows[0].Cap)+($jpmPeriod2Capex-$model.Rows[1].Cap))))
}
Write-Output ("JPM_CAPEX_WEIGHTED|Effect={0}" -f $jpmWeightedEffect)

# Outside fair-value differences are labels only, not model effects.
Write-Output ("OUTSIDE_VALUE_GAPS|Morningstar280MinusModel={0}|FPI166.54MinusModel={1}|InvestMoat330MinusModel={2}" -f `
    ([decimal]280-$weightedBase),([decimal]166.54-$weightedBase),([decimal]330-$weightedBase))
