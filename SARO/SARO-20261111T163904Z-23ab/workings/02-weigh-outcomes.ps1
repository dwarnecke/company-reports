# StandardAero weigh-stage calculations
# USD millions unless otherwise stated. All inputs are stated here so later
# stages can change them without retyping the arithmetic.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Research-stage TTM baseline at 2026-09-30
[decimal]$ttmRevenue = 6384.019
[decimal]$ttmOwnerCash = 238.978
[decimal]$ttmIntangibleInvestment = 180.998
[decimal]$ttmAcquisitionInvestment = 33.142
[decimal]$ttmNetBorrowing = 134.616

# Working-capital cash effects (negative means a use of cash)
[decimal]$fy2025WcCashEffect = -162.500
[decimal]$nineMonth2025WcCashEffect = -367.931

# 2026 OEM licence evidence and reference ES margin
[decimal]$licenceCost = 180.000
[decimal]$licenceRunRateEarnings = 30.000
[decimal]$referenceEsMargin = 0.140
[decimal]$ttmAdjustedEbitda = 867.700
[decimal]$leap2030RevenueTarget = 1000.000

# Financing judgment for the announced 350 accelerated repurchase: 250 of
# revolver borrowing and 100 of cash/cash generation. The report treats 0-350
# as the evidence-bounded sensitivity because the company did not disclose the split.
[decimal]$asrNetBorrowingJudgment = 250.000
[decimal]$o1P1OperatingOwnerCashMargin = 0.0500
[decimal]$o2P1OperatingOwnerCashMargin = 0.0375
[decimal]$o3P1OperatingOwnerCashMargin = 0.0150

# Subjective outcome probabilities. These are judgments, not calculations.
$probabilities = [ordered]@{
    'O1 Platform flywheel'     = [decimal]0.33
    'O2 Mixed-fleet carry'     = [decimal]0.47
    'O3 OEM squeeze'           = [decimal]0.17
    'O4 Creditor control'      = [decimal]0.03
}

# Reference revenue paths use midpoint growth assumptions for sizing only.
# They are not DCF schedules; the ranges and mechanisms are stated in the report.
$paths = [ordered]@{
    'O1 Platform flywheel' = @(
        [decimal]0.08, [decimal]0.08, [decimal]0.08, [decimal]0.08,
        [decimal]0.06, [decimal]0.06, [decimal]0.06, [decimal]0.06,
        [decimal]0.06, [decimal]0.06
    )
    'O2 Mixed-fleet carry' = @(
        [decimal]0.05, [decimal]0.05, [decimal]0.05, [decimal]0.05,
        [decimal]0.035, [decimal]0.035, [decimal]0.035, [decimal]0.035,
        [decimal]0.035, [decimal]0.035
    )
    'O3 OEM squeeze' = @(
        [decimal]0.03, [decimal]0.00, [decimal]-0.02, [decimal]-0.02,
        [decimal]0.01, [decimal]0.01, [decimal]0.01, [decimal]0.01,
        [decimal]0.01, [decimal]0.01
    )
}

# Decimal arithmetic sanity check required by the analytical policy.
[decimal]$sanity = [decimal]100 / [decimal]4
Write-Output "SANITY: 100 / 4 = $sanity"

[decimal]$baselineOwnerCashMargin = $ttmOwnerCash / $ttmRevenue
[decimal]$ownerCashBeforeLicenceAndAcquisitions = $ttmOwnerCash + $ttmIntangibleInvestment + $ttmAcquisitionInvestment
[decimal]$ownerCashBeforeLicenceAndAcqMargin = $ownerCashBeforeLicenceAndAcquisitions / $ttmRevenue
[decimal]$operatingOwnerCashBeforeOtherReinvestmentAndBorrowing = $ttmOwnerCash + $ttmIntangibleInvestment + $ttmAcquisitionInvestment - $ttmNetBorrowing
[decimal]$operatingOwnerCashBeforeOtherReinvestmentAndBorrowingMargin = $operatingOwnerCashBeforeOtherReinvestmentAndBorrowing / $ttmRevenue
[decimal]$q42025WcRelease = $fy2025WcCashEffect - $nineMonth2025WcCashEffect
[decimal]$impliedLicenceRevenue = $licenceRunRateEarnings / $referenceEsMargin
[decimal]$licenceEarningsOnCost = $licenceRunRateEarnings / $licenceCost
[decimal]$licenceShareOfTtmAdjustedEbitda = $licenceRunRateEarnings / $ttmAdjustedEbitda
[decimal]$leapTargetShareOfTtmRevenue = $leap2030RevenueTarget / $ttmRevenue

Write-Output ""
Write-Output "BASELINE AND EVIDENCE CHECKS"
Write-Output ("TTM owner-cash margin = {0:N3}% ({1:N3} / {2:N3})" -f ($baselineOwnerCashMargin * 100), $ttmOwnerCash, $ttmRevenue)
Write-Output ("TTM owner cash before licence/intangible and acquisition spending = {0:N3}; margin={1:N3}% (diagnostic, not normalization)" -f $ownerCashBeforeLicenceAndAcquisitions, ($ownerCashBeforeLicenceAndAcqMargin * 100))
Write-Output ("TTM owner cash before licence/acquisition spending and net borrowing = {0:N3}; margin={1:N3}% (diagnostic)" -f $operatingOwnerCashBeforeOtherReinvestmentAndBorrowing, ($operatingOwnerCashBeforeOtherReinvestmentAndBorrowingMargin * 100))
Write-Output ("Q4 2025 working-capital release = {0:N3} (FY cash effect {1:N3} less 9M cash effect {2:N3})" -f $q42025WcRelease, $fy2025WcCashEffect, $nineMonth2025WcCashEffect)
Write-Output ("Licence revenue implied by 30 earnings at 14.0% ES margin = {0:N3}" -f $impliedLicenceRevenue)
Write-Output ("Licence run-rate earnings / 180 cost = {0:N3}% (not a cash ROIC)" -f ($licenceEarningsOnCost * 100))
Write-Output ("Licence run-rate earnings / TTM adjusted EBITDA = {0:N3}%" -f ($licenceShareOfTtmAdjustedEbitda * 100))
Write-Output ("LEAP 2030 revenue target / TTM revenue = {0:N3}%" -f ($leapTargetShareOfTtmRevenue * 100))

[decimal]$o1P1Revenue = $ttmRevenue * [decimal]1.08
[decimal]$o2P1Revenue = $ttmRevenue * [decimal]1.05
[decimal]$o3P1Revenue = $ttmRevenue * [decimal]1.03
Write-Output ("O1 P1 policy owner-cash margin incl. 250 net borrowing = {0:N3}%" -f ((($o1P1Revenue * $o1P1OperatingOwnerCashMargin + $asrNetBorrowingJudgment) / $o1P1Revenue) * 100))
Write-Output ("O2 P1 policy owner-cash margin incl. 250 net borrowing = {0:N3}%" -f ((($o2P1Revenue * $o2P1OperatingOwnerCashMargin + $asrNetBorrowingJudgment) / $o2P1Revenue) * 100))
Write-Output ("O3 P1 policy owner-cash margin incl. 250 net borrowing = {0:N3}%" -f ((($o3P1Revenue * $o3P1OperatingOwnerCashMargin + $asrNetBorrowingJudgment) / $o3P1Revenue) * 100))

[decimal]$probabilitySum = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probabilitySum += $entry.Value
    Write-Output ("Probability: {0} = {1:N2}%" -f $entry.Key, ($entry.Value * 100))
}
Write-Output ("Probability sum = {0:N10}" -f $probabilitySum)
if ($probabilitySum -ne [decimal]1) {
    throw "Outcome probabilities do not sum exactly to one."
}
[decimal]$noCreditorControl = [decimal]1 - $probabilities['O4 Creditor control']
[decimal]$noDistressOrSqueeze = [decimal]1 - $probabilities['O4 Creditor control'] - $probabilities['O3 OEM squeeze']
Write-Output ("Conditional P(O3 | no O4) = {0:N3}%" -f (($probabilities['O3 OEM squeeze'] / $noCreditorControl) * 100))
Write-Output ("Conditional P(O1 | no O4 or O3) = {0:N3}%" -f (($probabilities['O1 Platform flywheel'] / $noDistressOrSqueeze) * 100))
Write-Output ("Conditional P(O2 | no O4 or O3) = {0:N3}%" -f (($probabilities['O2 Mixed-fleet carry'] / $noDistressOrSqueeze) * 100))

Write-Output ""
Write-Output "REFERENCE REVENUE PATHS (midpoint sizing, not DCF schedules)"
foreach ($path in $paths.GetEnumerator()) {
    [decimal]$revenue = $ttmRevenue
    [decimal]$period4Revenue = 0
    for ($i = 0; $i -lt $path.Value.Count; $i++) {
        $revenue = $revenue * ([decimal]1 + $path.Value[$i])
        if ($i -eq 3) { $period4Revenue = $revenue }
    }
    Write-Output ("{0}: P4 revenue={1:N3}; P10 revenue={2:N3}" -f $path.Key, $period4Revenue, $revenue)
}
