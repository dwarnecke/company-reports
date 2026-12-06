# AMD weigh-stage reproducible checks
# All monetary inputs are USD millions unless stated otherwise.

$ValuationDate = [datetime]'2026-11-11'

# TTM baseline carried from 01-research-baseline.ps1.
$Revenue = [decimal]45436
$NetIncome = [decimal]7619
$DA = [decimal]3046
$Capex = [decimal]2075
$WorkingCapitalInvestment = [decimal]4164
$Acquisitions = [decimal]173
$LongTermInvestments = [decimal]1152
$NetBorrowing = [decimal]3851
$StartingDilutedShares = [decimal]1665.087251
$MaximumCustomerWarrantShares = [decimal]320

# Diagnostic earnings normalization. These are deliberately entered separately
# because warrant loss, investment gain, and acquisition costs are pre-tax while
# the discontinued loss and discrete SBC tax benefit are after-tax. Accordingly,
# this is an upper-level diagnostic, not a tax-exact normalized earnings figure.
$WarrantRemeasurementLoss = [decimal]1097
$LongTermInvestmentGains = [decimal]897
$DiscontinuedOperationsLoss = [decimal]106
$DiscreteSbcTaxBenefit = [decimal]918
$AcquiredAndOtherOperatingCosts = [decimal]203

$NormalizedNetIncomeDiagnostic = $NetIncome + $WarrantRemeasurementLoss - $LongTermInvestmentGains + $DiscontinuedOperationsLoss - $DiscreteSbcTaxBenefit + $AcquiredAndOtherOperatingCosts
$OtherReinvestment = $Acquisitions + $LongTermInvestments
$OwnerCashPreFinancingReported = $NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment
$OwnerCashPostFinancingReported = $OwnerCashPreFinancingReported + $NetBorrowing
$OwnerCashPreFinancingNormalized = $NormalizedNetIncomeDiagnostic + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment
$OwnerCashPostFinancingNormalized = $OwnerCashPreFinancingNormalized + $NetBorrowing

# Observable material-damage threshold for the partition: 10% of TTM revenue.
$MaterialDamageThresholdPct = [decimal]0.10
$MaterialDamageThreshold = $Revenue * $MaterialDamageThresholdPct

# Subjective unconditional probabilities fixed from primary evidence in the report.
$Probabilities = [ordered]@{
    O1 = [decimal]0.30
    O2 = [decimal]0.37
    O3 = [decimal]0.21
    O4 = [decimal]0.10
    O5 = [decimal]0.02
}
$ProbabilitySum = [decimal]0
foreach ($p in $Probabilities.Values) { $ProbabilitySum += $p }
$ProbabilityError = $ProbabilitySum - [decimal]1
if ($ProbabilityError -lt [decimal]0) { $ProbabilityError = -$ProbabilityError }

Write-Output 'AMD WEIGH-STAGE CHECKS'
Write-Output ("Valuation date: {0:yyyy-MM-dd}" -f $ValuationDate)
Write-Output ''
Write-Output 'TTM OWNER-CASH BRIDGE'
Write-Output ("Revenue: {0:N0}" -f $Revenue)
Write-Output ("Normalized net income diagnostic: {0:N0}" -f $NormalizedNetIncomeDiagnostic)
Write-Output ("Other reinvestment (acquisitions + long-term investments): {0:N0}" -f $OtherReinvestment)
Write-Output ("Reported pre-financing owner cash: {0:N0}; margin: {1:P3}" -f $OwnerCashPreFinancingReported, ($OwnerCashPreFinancingReported / $Revenue))
Write-Output ("Reported policy owner cash after net borrowing: {0:N0}; margin: {1:P3}" -f $OwnerCashPostFinancingReported, ($OwnerCashPostFinancingReported / $Revenue))
Write-Output ("Normalized diagnostic pre-financing owner cash: {0:N0}; margin: {1:P3}" -f $OwnerCashPreFinancingNormalized, ($OwnerCashPreFinancingNormalized / $Revenue))
Write-Output ("Normalized diagnostic policy owner cash after net borrowing: {0:N0}; margin: {1:P3}" -f $OwnerCashPostFinancingNormalized, ($OwnerCashPostFinancingNormalized / $Revenue))
Write-Output ("Material commitment-damage threshold (10% of TTM revenue): {0:N1}" -f $MaterialDamageThreshold)
Write-Output ("Maximum customer-warrant shares / starting diluted shares: {0:P3}" -f ($MaximumCustomerWarrantShares / $StartingDilutedShares))
Write-Output ''
Write-Output 'PERIOD END DATES'
foreach ($period in 1..10) {
    $periodEnd = $ValuationDate.AddYears($period).AddDays(-1)
    Write-Output ("P{0}: {1:yyyy-MM-dd}" -f $period, $periodEnd)
}
Write-Output ''
Write-Output 'PROBABILITY CHECK'
foreach ($entry in $Probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:F9}" -f $entry.Key, $entry.Value)
}
Write-Output ("Sum: {0:F9}; absolute error from 1: {1:F12}" -f $ProbabilitySum, $ProbabilityError)
