$ErrorActionPreference = 'Stop'

# Compare-stage diagnostics for JFrog (FROG).
# USD millions except EPS/per-share values. All arithmetic is [decimal].

$test = [decimal]7.50 / [decimal]3
if ($test -ne [decimal]2.50) { throw 'Decimal test failed.' }
Write-Output ('DECIMAL_TEST 7.50 / 3 = {0} PASS' -f $test)

# Reuse the independently recomputed, refute-corrected model. Capture its report output.
$null = . .\04-refute-recompute.ps1

# Run constants and exact period weights.
$runShares = [decimal]133.685092
$q4Weight = [decimal]46 / [decimal]92
$calendarStubWeight = [decimal]46 / [decimal]365
$calendarMainWeight = [decimal]319 / [decimal]365

# Accessible outside consensus inputs.
# Trefis (11/14/2026): Q4 2026 revenue $184m and adjusted EPS $0.29;
# Trefis/S&P-distributed consensus: FY2027 revenue $819.4m, adjusted EPS $1.34.
# QDD (11/13/2026): FY2028 revenue $963m, normalized EPS $1.59.
# Use $819.4m rather than QDD's rounded $818m for FY2027 because Trefis and
# StockAnalysis independently show the more precise S&P-distributed value.
$consensusQ4Revenue = [decimal]184.000
$consensusQ4AdjustedEps = [decimal]0.29
$consensusFy27Revenue = [decimal]819.400
$consensusFy27AdjustedEps = [decimal]1.34
$consensusFy28Revenue = [decimal]963.000
$consensusFy28AdjustedEps = [decimal]1.59

$consensusP1Revenue = $consensusQ4Revenue * $q4Weight + $consensusFy27Revenue * $calendarMainWeight
$consensusP1Eps = $consensusQ4AdjustedEps * $q4Weight + $consensusFy27AdjustedEps * $calendarMainWeight
$consensusP1Ni = $consensusP1Eps * $runShares
$consensusP2Revenue = $consensusFy27Revenue * $calendarStubWeight + $consensusFy28Revenue * $calendarMainWeight
$consensusP2Eps = $consensusFy27AdjustedEps * $calendarStubWeight + $consensusFy28AdjustedEps * $calendarMainWeight
$consensusP2Ni = $consensusP2Eps * $runShares

Write-Output ('CONSENSUS P1_revenue={0:F3} adjusted_NI_rebased={1:F3} adjusted_EPS_rebased={2:F4}' -f
    $consensusP1Revenue,$consensusP1Ni,$consensusP1Eps)
Write-Output ('CONSENSUS P2_revenue={0:F3} adjusted_NI_rebased={1:F3} adjusted_EPS_rebased={2:F4}' -f
    $consensusP2Revenue,$consensusP2Ni,$consensusP2Eps)

$weightedCalendar27 = [decimal]0
$weightedCalendar28 = [decimal]0
foreach ($o in $outcomes) {
    $calendar27 = [decimal]681.000 * ([decimal]1 + [decimal]$o.Growth[0])
    $calendar28 = $calendar27 * ([decimal]1 + [decimal]$o.Growth[1])
    $weightedCalendar27 += [decimal]$o.Probability * $calendar27
    $weightedCalendar28 += [decimal]$o.Probability * $calendar28
    Write-Output ('CALENDAR_MODEL {0} FY27_revenue={1:F3} FY28_revenue={2:F3}' -f $o.Id,$calendar27,$calendar28)
}
Write-Output ('CALENDAR_MODEL weighted FY27_revenue={0:F3} FY28_revenue={1:F3}' -f
    $weightedCalendar27,$weightedCalendar28)

# Refute-corrected model period 1 and period 2 rows (NOL disallowed).
$weightedRows = @()
for ($periodIndex=0; $periodIndex -lt 2; $periodIndex++) {
    $weightedRevenue = [decimal]0
    $weightedNi = [decimal]0
    for ($caseIndex=0; $caseIndex -lt $outcomes.Count; $caseIndex++) {
        $probability = [decimal]$outcomes[$caseIndex].Probability
        $row = $noNolCases[$caseIndex].Rows[$periodIndex]
        $weightedRevenue += $probability * [decimal]$row.Revenue
        $weightedNi += $probability * [decimal]$row.Nopat
    }
    $weightedRows += [pscustomobject]@{
        Period=$periodIndex + 1
        Revenue=$weightedRevenue
        NetIncome=$weightedNi
        EPS=$weightedNi / $runShares
    }
}

$o2Index = 1
$o2Rows = @()
for ($periodIndex=0; $periodIndex -lt 2; $periodIndex++) {
    $row = $noNolCases[$o2Index].Rows[$periodIndex]
    $o2Rows += [pscustomobject]@{
        Period=$periodIndex + 1
        Revenue=[decimal]$row.Revenue
        NetIncome=[decimal]$row.Nopat
        EPS=[decimal]$row.Nopat / $runShares
    }
}

foreach ($row in $weightedRows) {
    Write-Output ('MODEL_WEIGHTED P{0} revenue={1:F3} GAAP_NI={2:F3} EPS={3:F4}' -f
        $row.Period,$row.Revenue,$row.NetIncome,$row.EPS)
}
foreach ($row in $o2Rows) {
    Write-Output ('MODEL_O2 P{0} revenue={1:F3} GAAP_NI={2:F3} EPS={3:F4}' -f
        $row.Period,$row.Revenue,$row.NetIncome,$row.EPS)
}

# Gap diagnostic against O2. The accessible consensus is adjusted; JFrog's Q3
# reconciliation shows that its adjusted basis adds back SBC and acquired-intangible
# amortization. Apply the Q3 disclosed tax-effect ratio to those add-backs. The model
# excludes excess-asset interest; add the Q3 annualized interest run rate after the
# model's 20% marginal tax. Future acquisition costs and tax credits are not forecast.
$q3Sbc = [decimal]41.793
$q3AcquisitionCosts = [decimal]1.366
$q3AcquiredAmortization = [decimal]3.021
$q3RdCredit = [decimal]3.612
$q3TaxEffects = [decimal]7.889
$q3AdjustmentBase = $q3Sbc + $q3AcquisitionCosts + $q3AcquiredAmortization - $q3RdCredit
$q3TaxEffectRate = $q3TaxEffects / $q3AdjustmentBase
$modelMarginalTax = [decimal]0.20
$annualizedInterestIncome = [decimal]8.091 * [decimal]4

$o2SbcPct = @([decimal]0.22,[decimal]0.20)
$p1AcquiredAmortization = [decimal]2.607 * $q4Weight + [decimal]10.117 * $calendarMainWeight
$p2AcquiredAmortization = [decimal]10.117 * $calendarStubWeight + [decimal]9.733 * $calendarMainWeight
$acquiredAmortization = @($p1AcquiredAmortization,$p2AcquiredAmortization)
$consensusRevenue = @($consensusP1Revenue,$consensusP2Revenue)
$consensusNi = @($consensusP1Ni,$consensusP2Ni)

for ($periodIndex=0; $periodIndex -lt 2; $periodIndex++) {
    $o2 = $o2Rows[$periodIndex]
    $modeledSbc = $o2.Revenue * $o2SbcPct[$periodIndex]
    $afterTaxSbc = $modeledSbc * ([decimal]1 - $q3TaxEffectRate)
    $afterTaxAmortization = $acquiredAmortization[$periodIndex] * ([decimal]1 - $q3TaxEffectRate)
    $afterTaxAddbacks = $afterTaxSbc + $afterTaxAmortization
    $afterTaxInvestmentIncome = $annualizedInterestIncome * ([decimal]1 - $modelMarginalTax)
    $basis = $afterTaxAddbacks + $afterTaxInvestmentIncome
    $scale = ($consensusRevenue[$periodIndex] - $o2.Revenue) * ($o2.NetIncome / $o2.Revenue)
    $gap = $consensusNi[$periodIndex] - $o2.NetIncome
    $marginResidual = $gap - $basis - $scale
    $check = $basis + $scale + $marginResidual - $gap
    if ([math]::Abs([double]$check) -gt 0.0000001) { throw 'Gap split failed.' }
    Write-Output (('GAP P{0} gap={1:F3} basis={2:F3} scale={3:F3} margin_residual={4:F3} ' +
        'after_tax_SBC={5:F3} after_tax_acquired_amort={6:F3} after_tax_interest={7:F3} q3_tax_effect_rate={8:P4} check={9:F12}') -f
        ($periodIndex+1),$gap,$basis,$scale,$marginResidual,$afterTaxSbc,$afterTaxAmortization,
        $afterTaxInvestmentIncome,$q3TaxEffectRate,$check)
}

# The published Trefis FY2027 non-GAAP NI and EPS use internally different share
# conventions. Rebase using EPS, per the stage instruction, and expose the mismatch.
$trefisPublishedFy27Ni = [decimal]157.800
$trefisRebasedFy27Ni = $consensusFy27AdjustedEps * $runShares
Write-Output ('TREFIS_SHARE_REBASE published_FY27_nonGAAP_NI={0:F3} EPS_x_run_shares={1:F3} difference={2:F3}' -f
    $trefisPublishedFy27Ni,$trefisRebasedFy27Ni,($trefisRebasedFy27Ni-$trefisPublishedFy27Ni))

# Outside fair-value diagnostic. Morningstar discloses no company-specific cash flows,
# hurdle, explicit horizon or terminal assumptions, so its statistical estimate cannot
# be convention-bridged one item at a time.
$morningstarQuantFairValue = [decimal]77.79
$refuteWeightedValue = [decimal]20.6982
Write-Output ('MORNINGSTAR_DIAGNOSTIC outside_value={0:F2} model_weighted={1:F4} unattributed_gap={2:F4} bridge=NOT_RECOMPUTABLE' -f
    $morningstarQuantFairValue,$refuteWeightedValue,($morningstarQuantFairValue-$refuteWeightedValue))

$trefisRoundedDebt = [decimal]100.000
Write-Output ('TREFIS_DEBT_DIAGNOSTIC rounded_debt={0:F3} mechanical_equity_effect_per_share={1:F4} status=REJECTED_BY_PRIMARY_BALANCE_SHEET' -f
    $trefisRoundedDebt,(-$trefisRoundedDebt/$runShares))

$probabilityCheck = [decimal]0
foreach ($o in $outcomes) { $probabilityCheck += [decimal]$o.Probability }
if ($probabilityCheck -ne [decimal]1) { throw 'Probability total failed.' }
Write-Output ('CHECK probability={0:F12} shares={1:F6}' -f $probabilityCheck,$runShares)
