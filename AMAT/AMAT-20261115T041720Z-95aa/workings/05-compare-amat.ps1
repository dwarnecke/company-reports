$ErrorActionPreference = 'Stop'

# AMAT compare-stage calculations.
# USD millions except per-share amounts. Period 1 ends 2027-11-14,
# period 2 ends 2028-11-14, and period 3 ends 2029-11-14.

function F2([decimal]$x) { $x.ToString('0.00') }
function F4([decimal]$x) { $x.ToString('0.0000') }

# Required decimal-arithmetic check.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal test failed' }

# Import the corrected Refute schedules while suppressing their printed report.
$refuteOutput = . "$PSScriptRoot\04-refute-amat.ps1"
if ($corrected.Count -ne 5) { throw 'Corrected Refute schedules were not loaded' }

# Consensus inputs. Annual forecasts are S&P Global Market Intelligence data
# displayed by StockAnalysis on 2026-11-13. The current-quarter stub is the
# normalized consensus displayed by Yahoo Finance on 2026-11-14. QDD Research's
# FY2029 consensus supplies only the final 14-day stub of period 2.
$consFY27Revenue = [decimal]47870
$consFY28Revenue = [decimal]57830
$consFY27EPS = [decimal]'19.19'
$consFY28EPS = [decimal]'24.71'
$consFY29Revenue = [decimal]65824
$consFY29EPS = [decimal]'29.55'
$consQ1FY27Revenue = [decimal]11080
$consQ1FY27EPS = [decimal]'4.35'
$modelShares = [decimal]798

# Date alignment to the 2026-11-14 valuation date. Twenty days of the 98-day
# Q1 FY2027 had elapsed, while period 1 includes 14 days after FY2027. For the
# latter, use 14/91 of an average FY2028 quarter. Period 2 removes that same
# FY2028 stub and adds 14/91 of an average FY2029 quarter.
$elapsed = [decimal]20
$q1Days = [decimal]98
$nextStub = [decimal]14
$normalQuarter = [decimal]91

$consFY27NIRebased = $consFY27EPS * $modelShares
$consFY28NIRebased = $consFY28EPS * $modelShares
$consFY29NIRebased = $consFY29EPS * $modelShares
$consQ1FY27NIRebased = $consQ1FY27EPS * $modelShares

$consP1Revenue = $consFY27Revenue - ($elapsed / $q1Days) * $consQ1FY27Revenue +
    ($nextStub / $normalQuarter) * ($consFY28Revenue / [decimal]4)
$consP1NI = $consFY27NIRebased - ($elapsed / $q1Days) * $consQ1FY27NIRebased +
    ($nextStub / $normalQuarter) * ($consFY28NIRebased / [decimal]4)
$consP1EPS = $consP1NI / $modelShares
$consP2Revenue = $consFY28Revenue - ($nextStub / $normalQuarter) * ($consFY28Revenue / [decimal]4) +
    ($nextStub / $normalQuarter) * ($consFY29Revenue / [decimal]4)
$consP2NI = $consFY28NIRebased - ($nextStub / $normalQuarter) * ($consFY28NIRebased / [decimal]4) +
    ($nextStub / $normalQuarter) * ($consFY29NIRebased / [decimal]4)
$consP2EPS = $consP2NI / $modelShares

# Probability-weighted corrected model schedules and highest-probability W2.
$weighted = @()
for ($period = 0; $period -lt 3; $period++) {
    [decimal]$rev = 0
    [decimal]$ni = 0
    foreach ($outcome in $corrected) {
        $rev += $outcome.P * $outcome.Rows[$period].Rev
        $ni += $outcome.P * $outcome.Rows[$period].NI
    }
    $weighted += [pscustomobject]@{
        Period = $period + 1
        Revenue = $rev
        NI = $ni
        EPS = $ni / $modelShares
    }
}
$w1 = $corrected | Where-Object ID -eq 'W1'
$w2 = $corrected | Where-Object ID -eq 'W2'

# Consensus-minus-W2 net-income gap decomposition. The model removes all
# interest/other income earned by separately valued assets. FY2026 reported
# interest/other income was 724, of which 292 was the net strategic-investment
# gain (296 unrealized gain less 4 realized loss), leaving a 432 annualized
# recurring-income proxy. Basis is after the W2 period tax rate. Scale is the
# revenue difference at the W2 modeled net margin; margin is the exact residual.
$underlyingOtherIncome = [decimal]724 - ([decimal]296 - [decimal]4)
$gaps = @()
$consensusRows = @(
    [pscustomobject]@{Period=1;Revenue=$consP1Revenue;NI=$consP1NI;EPS=$consP1EPS},
    [pscustomobject]@{Period=2;Revenue=$consP2Revenue;NI=$consP2NI;EPS=$consP2EPS}
)
foreach ($row in $consensusRows) {
    $index = $row.Period - 1
    $w2row = $w2.Rows[$index]
    [decimal]$taxRate = if ($row.Period -eq 1) { [decimal]'.130' } else { [decimal]'.135' }
    [decimal]$netIncomeGap = $row.NI - $w2row.NI
    [decimal]$basis = $underlyingOtherIncome * (1 - $taxRate)
    [decimal]$scale = ($row.Revenue - $w2row.Rev) * ($w2row.NI / $w2row.Rev)
    [decimal]$margin = $netIncomeGap - $basis - $scale
    if ([math]::Abs([double]($netIncomeGap - ($basis + $scale + $margin))) -gt 0.000001) {
        throw "Gap decomposition failed for period $($row.Period)"
    }
    $gaps += [pscustomobject]@{Period=$row.Period;Gap=$netIncomeGap;Basis=$basis;Scale=$scale;Margin=$margin}
}

# Morningstar diagnostics. Its November 13 note states $570 fair value, a 40%
# Applied growth path, revenue doubling around FY2029, and 19x FY2029 earnings.
# P3 is the closest model date to FY2029. This is a diagnostic only and is not
# substituted into the DCF.
[decimal]$weightedValue = 0
foreach ($outcome in $corrected) { $weightedValue += $outcome.P * $outcome.PS }
$weightedP3EPS = $weighted[2].EPS
$w1P3EPS = $w1.Rows[2].NI / $modelShares
$weightedAt19x = [decimal]19 * $weightedP3EPS
$w1At19x = [decimal]19 * $w1P3EPS
$morningstarFairValue = [decimal]570
$morningstarImpliedFY29EPS = $morningstarFairValue / [decimal]19
$morningstarImpliedNI = $morningstarImpliedFY29EPS * $modelShares
$w1P3NetMargin = $w1.Rows[2].NI / $w1.Rows[2].Rev
$impliedRevenueAtW1P3NetMargin = $morningstarImpliedNI / $w1P3NetMargin
$doubleFY26Revenue = [decimal]34446 * [decimal]2
$w1PathEffect = $w1.PS - $weightedValue
$weighted19xEffect = $weightedAt19x - $weightedValue
$w1MultipleEffectAfterPath = $w1At19x - $w1.PS
$unexplainedAfterW1Multiple = $morningstarFairValue - $w1At19x

Write-Output "Decimal test: 10 / 4 = $known"
Write-Output "Shares used to rebase consensus: $modelShares million"
Write-Output ""
Write-Output "Consensus inputs and date-aligned results:"
Write-Output ("FY27 revenue={0}; FY27 EPS={1}; FY27 rebased NI={2}" -f (F2 $consFY27Revenue),(F2 $consFY27EPS),(F2 $consFY27NIRebased))
Write-Output ("FY28 revenue={0}; FY28 EPS={1}; FY28 rebased NI={2}" -f (F2 $consFY28Revenue),(F2 $consFY28EPS),(F2 $consFY28NIRebased))
Write-Output ("FY29 revenue={0}; FY29 EPS={1}; FY29 rebased NI={2}" -f (F2 $consFY29Revenue),(F2 $consFY29EPS),(F2 $consFY29NIRebased))
Write-Output ("Q1 FY27 revenue={0}; Q1 FY27 EPS={1}; Q1 rebased NI={2}" -f (F2 $consQ1FY27Revenue),(F2 $consQ1FY27EPS),(F2 $consQ1FY27NIRebased))
Write-Output ("P1 consensus revenue={0}; NI={1}; EPS={2}" -f (F2 $consP1Revenue),(F2 $consP1NI),(F2 $consP1EPS))
Write-Output ("P2 consensus revenue={0}; NI={1}; EPS={2}" -f (F2 $consP2Revenue),(F2 $consP2NI),(F2 $consP2EPS))
Write-Output ""
Write-Output "Corrected model comparisons:"
for ($period = 0; $period -lt 2; $period++) {
    $w = $weighted[$period]
    $b = $w2.Rows[$period]
    Write-Output ("P{0} weighted revenue={1}; NI={2}; EPS={3}" -f ($period+1),(F2 $w.Revenue),(F2 $w.NI),(F2 $w.EPS))
    Write-Output ("P{0} W2 revenue={1}; NI={2}; EPS={3}" -f ($period+1),(F2 $b.Rev),(F2 $b.NI),(F2 ($b.NI/$modelShares)))
}
Write-Output ""
Write-Output "Consensus minus W2 net-income gap decomposition:"
foreach ($gapRow in $gaps) {
    Write-Output ("P{0} gap={1}; basis={2}; scale={3}; margin={4}; check={5}" -f $gapRow.Period,(F2 $gapRow.Gap),(F2 $gapRow.Basis),(F2 $gapRow.Scale),(F2 $gapRow.Margin),(F2 ($gapRow.Basis+$gapRow.Scale+$gapRow.Margin)))
}
Write-Output ""
Write-Output "Morningstar diagnostics:"
Write-Output ("Weighted corrected DCF={0}; W1 DCF={1}; W1 path effect={2}" -f (F2 $weightedValue),(F2 $w1.PS),(F2 $w1PathEffect))
Write-Output ("P3 weighted EPS={0}; 19x={1}; effect vs weighted DCF={2}" -f (F2 $weightedP3EPS),(F2 $weightedAt19x),(F2 $weighted19xEffect))
Write-Output ("P3 W1 EPS={0}; 19x={1}; effect after W1-path DCF={2}" -f (F2 $w1P3EPS),(F2 $w1At19x),(F2 $w1MultipleEffectAfterPath))
Write-Output ("Morningstar FV={0}; implied FY29 EPS at 19x={1}; residual after W1 19x={2}" -f (F2 $morningstarFairValue),(F2 $morningstarImpliedFY29EPS),(F2 $unexplainedAfterW1Multiple))
Write-Output ("W1 P3 revenue={0}; NI={1}; net margin={2}%; doubled FY26 revenue={3}" -f (F2 $w1.Rows[2].Rev),(F2 $w1.Rows[2].NI),(F2 ([decimal]100*$w1P3NetMargin)),(F2 $doubleFY26Revenue))
Write-Output ("Morningstar-implied NI at 19x={0}; revenue at W1 P3 net margin={1}" -f (F2 $morningstarImpliedNI),(F2 $impliedRevenueAtW1P3NetMargin))
Write-Output ""
Write-Output "Outcome and probability checks:"
[decimal]$probability = 0
foreach ($outcome in $corrected) {
    $probability += $outcome.P
    Write-Output ("{0}: probability={1}; value={2}" -f $outcome.ID,(F4 $outcome.P),(F2 $outcome.PS))
}
if ([math]::Abs([double]($probability - [decimal]1)) -gt 0.000000001) { throw 'Probability total failed' }
Write-Output ("Probability total={0}; weighted value={1}" -f (F4 $probability),(F2 $weightedValue))
