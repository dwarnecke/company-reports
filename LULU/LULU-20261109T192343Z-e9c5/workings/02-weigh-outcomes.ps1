# LULU Stage 02 (Weigh) calculation record
# Monetary inputs are USD millions. Inputs are sourced in the accompanying report.

$valuationDate = [datetime]'2026-11-09'

# Trailing-twelve-month baseline from FY2025 + H1 2026 - H1 2025.
[decimal]$ttmRevenue = 11102.600 + 4887.234 - 4895.879
[decimal]$ttmNetIncome = 1579.183 + 524.271 - 685.477
[decimal]$ttmDA = 496.228 + 277.667 - 234.244
[decimal]$ttmCapex = 680.802 + 277.056 - 330.161
[decimal]$ttmWorkingCapitalInvestment = 25.261 + 129.817 - 377.031

# Q2 2026 tariff-refund benefit: $0.86 diluted EPS x 112.919m diluted shares.
[decimal]$refundEps = 0.86
[decimal]$q2DilutedShares = 112.919
[decimal]$refundAfterTax = $refundEps * $q2DilutedShares

# Normalization judgment for sizing outcomes: remove the non-recurring refund and
# set the unusually favorable TTM working-capital release to zero.
[decimal]$normalizedWorkingCapitalInvestment = 0
[decimal]$normalizedNetIncome = $ttmNetIncome - $refundAfterTax
[decimal]$normalizedOwnerCash = $normalizedNetIncome + $ttmDA - $ttmCapex - $normalizedWorkingCapitalInvestment
[decimal]$normalizedOwnerCashMargin = $normalizedOwnerCash / $ttmRevenue

# International mix evidence.
[decimal]$fy2021Revenue = 6256.617
[decimal]$fy2021China = 434.261
[decimal]$fy2021Row = 522.450
[decimal]$fy2025Revenue = 11102.600
[decimal]$fy2025China = 1754.799
[decimal]$fy2025Row = 1500.757
[decimal]$ttmAmericas = 7652.251
[decimal]$ttmChina = 1879.290
[decimal]$ttmRow = 1562.414
[decimal]$fy2021InternationalShare = ($fy2021China + $fy2021Row) / $fy2021Revenue
[decimal]$fy2025InternationalShare = ($fy2025China + $fy2025Row) / $fy2025Revenue
[decimal]$ttmInternationalShare = ($ttmChina + $ttmRow) / ($ttmAmericas + $ttmChina + $ttmRow)

# Power of Three x2 target comparison with current FY2026 guidance midpoint.
[decimal]$fy2026Target = 12500
[decimal]$fy2026GuidanceLow = 10350
[decimal]$fy2026GuidanceHigh = 10500
[decimal]$fy2026GuidanceMid = ($fy2026GuidanceLow + $fy2026GuidanceHigh) / 2
[decimal]$targetShortfall = ($fy2026Target - $fy2026GuidanceMid) / $fy2026Target

# Subjective unconditional probabilities selected from the evidence, not rescaled.
[decimal]$pProductRenewal = 0.30
[decimal]$pInternationalPivot = 0.42
[decimal]$pManagedRetreat = 0.26
[decimal]$pFinancialRestructuring = 0.02
[decimal]$probabilitySum = $pProductRenewal + $pInternationalPivot + $pManagedRetreat + $pFinancialRestructuring
[decimal]$tolerance = 0.000000001

# Conditional branches implied by the unconditional judgments.
[decimal]$pRenewalGivenSolvent = $pProductRenewal / (1 - $pFinancialRestructuring)
[decimal]$pPivotGivenSolventAndNoRenewal = $pInternationalPivot / (1 - $pFinancialRestructuring - $pProductRenewal)
[decimal]$pRetreatGivenSolventAndNoRenewal = $pManagedRetreat / (1 - $pFinancialRestructuring - $pProductRenewal)

# Known arithmetic test required by the calculation policy.
[decimal]$known = [decimal]'1.2' + [decimal]'2.3'
if ($known -ne [decimal]'3.5') { throw 'Decimal arithmetic test failed.' }
if ([math]::Abs([double]($probabilitySum - 1)) -gt [double]$tolerance) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

Write-Output ("Known decimal test: 1.2 + 2.3 = {0:N1}" -f $known)
Write-Output ("Valuation date: {0:yyyy-MM-dd}" -f $valuationDate)
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    Write-Output ("P{0} end: {1:yyyy-MM-dd}" -f $_, $periodEnd)
}
Write-Output ("TTM revenue: {0:N3}" -f $ttmRevenue)
Write-Output ("TTM reported NI: {0:N3}" -f $ttmNetIncome)
Write-Output ("After-tax tariff refund estimate: {0:N5}" -f $refundAfterTax)
Write-Output ("Normalized NI: {0:N5}" -f $normalizedNetIncome)
Write-Output ("Normalized owner cash: {0:N5}" -f $normalizedOwnerCash)
Write-Output ("Normalized owner-cash margin: {0:P4}" -f $normalizedOwnerCashMargin)
Write-Output ("FY2021 international share: {0:P4}" -f $fy2021InternationalShare)
Write-Output ("FY2025 international share: {0:P4}" -f $fy2025InternationalShare)
Write-Output ("TTM international share: {0:P4}" -f $ttmInternationalShare)
Write-Output ("FY2026 guidance midpoint: {0:N1}" -f $fy2026GuidanceMid)
Write-Output ("Guidance midpoint below USD 12.5bn target: {0:P4}" -f $targetShortfall)
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
Write-Output ("P(Product renewal | no restructuring): {0:P4}" -f $pRenewalGivenSolvent)
Write-Output ("P(International pivot | no restructuring, no renewal): {0:P4}" -f $pPivotGivenSolventAndNoRenewal)
Write-Output ("P(Managed retreat | no restructuring, no renewal): {0:P4}" -f $pRetreatGivenSolventAndNoRenewal)
