# RKLB Stage 02 (Weigh): probability, period, and owner-cash checks
# Monetary inputs are USD thousands unless stated otherwise.

$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic sanity check.
[decimal]$sanity = [decimal]10 / [decimal]4
if ($sanity -ne [decimal]2.5) { throw "Decimal sanity check failed." }

# Valuation-date periods: ten successive twelve-month periods, not fiscal years.
[datetime]$valuationDate = [datetime]'2026-11-09'

# Outcome probabilities are subjective judgments selected from the evidence.
# They are inputs, not empirical frequencies and are not rescaled below.
$probabilities = [ordered]@{
    O1_IntegratedPlatform    = [decimal]'0.34'
    O2_OrganicLaunchPrime   = [decimal]'0.08'
    O3_NetworkIntegrator    = [decimal]'0.46'
    O4_AerospaceRetrenchment = [decimal]'0.09'
    O5_FinancialRestructuring = [decimal]'0.03'
}

[decimal]$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
[decimal]$tolerance = [decimal]'0.000000001'
[decimal]$probabilityError = $probabilitySum - [decimal]1
if ($probabilityError -lt [decimal]0) { $probabilityError = -$probabilityError }
if ($probabilityError -gt $tolerance) {
    throw "Outcome probabilities do not sum to one within 1e-9."
}

[decimal]$closeNonDistress = $probabilities.O1_IntegratedPlatform + $probabilities.O3_NetworkIntegrator
[decimal]$noCloseNonDistress = $probabilities.O2_OrganicLaunchPrime + $probabilities.O4_AerospaceRetrenchment
[decimal]$repeatService = $probabilities.O1_IntegratedPlatform + $probabilities.O2_OrganicLaunchPrime
[decimal]$impairedService = $probabilities.O3_NetworkIntegrator + $probabilities.O4_AerospaceRetrenchment
[decimal]$repeatGivenCloseNonDistress = $probabilities.O1_IntegratedPlatform / $closeNonDistress
[decimal]$repeatGivenNoCloseNonDistress = $probabilities.O2_OrganicLaunchPrime / $noCloseNonDistress

# Iridium 2025 owner-cash bridge. Inputs: 2025 Form 10-K statements of
# operations and cash flows, pp. 58-62 / cash-flow table and Note 6.
[decimal]$irdmRevenue2025 = 871659
[decimal]$irdmNetIncome2025 = 114372
[decimal]$irdmDA2025 = 210207
[decimal]$irdmCapex2025 = 100280

# Cash-flow-statement effects of current operating assets and liabilities.
# A negative sum is a cash use; working-capital investment is its opposite.
[decimal]$irdmARCashEffect2025 = 5577
[decimal]$irdmInventoryCashEffect2025 = 4706
[decimal]$irdmPrepaidsCashEffect2025 = 7368
[decimal]$irdmAPCashEffect2025 = -4705
[decimal]$irdmAccruedCashEffect2025 = -12173
[decimal]$irdmDeferredRevenueCashEffect2025 = -10238
[decimal]$irdmCurrentWCCashEffect2025 = (
    $irdmARCashEffect2025 +
    $irdmInventoryCashEffect2025 +
    $irdmPrepaidsCashEffect2025 +
    $irdmAPCashEffect2025 +
    $irdmAccruedCashEffect2025 +
    $irdmDeferredRevenueCashEffect2025
)
[decimal]$irdmWCInvestment2025 = -$irdmCurrentWCCashEffect2025

# 2025 revolver draw and repayment net to zero; Term Loan repayment was $33.024m.
[decimal]$irdmNewDebt2025 = 50000
[decimal]$irdmDebtRepayments2025 = 83024
[decimal]$irdmNetBorrowing2025 = $irdmNewDebt2025 - $irdmDebtRepayments2025
[decimal]$irdmOtherReinvestment2025 = 0
[decimal]$irdmOwnerCash2025 = (
    $irdmNetIncome2025 +
    $irdmDA2025 -
    $irdmCapex2025 -
    $irdmWCInvestment2025 -
    $irdmOtherReinvestment2025 +
    $irdmNetBorrowing2025
)
[decimal]$irdmOwnerCashMargin2025 = $irdmOwnerCash2025 / $irdmRevenue2025

# Iridium TTM revenue bridge through September 2026. This is used only as a
# scale anchor; 2026 net income contains a $101.626m equity-method gain and the
# Aireon acquisition introduces non-cash debt, so no normalized TTM owner-cash
# figure is asserted here.
[decimal]$irdmRevenue9M2026 = 690027
[decimal]$irdmRevenue9M2025 = 658719
[decimal]$irdmRevenueTTM = $irdmRevenue2025 + $irdmRevenue9M2026 - $irdmRevenue9M2025

# Iridium management's extended forecast in the merger S-4/A, pp. 79-80.
# This is unlevered FCF (not policy owner cash) and is calculated only to show
# the disclosed constellation-capex cycle; it is not adopted as an assumption.
$irdmMgmtForecast = @(
    [pscustomobject]@{ Year = 2027; Revenue = [decimal]1039; UnleveredFCF = [decimal]395 }
    [pscustomobject]@{ Year = 2030; Revenue = [decimal]1242; UnleveredFCF = [decimal]529 }
    [pscustomobject]@{ Year = 2031; Revenue = [decimal]1323; UnleveredFCF = [decimal](-21) }
    [pscustomobject]@{ Year = 2035; Revenue = [decimal]1594; UnleveredFCF = [decimal]135 }
)

# Judgmental cycle-average owner-cash-margin ranges for P6-P10. The definition
# is normalized net income attributable to common + D&A - capex - working-
# capital investment - other identified reinvestment + net borrowing. SBC stays
# expensed. Refinancing proceeds and repayments must be modeled in their actual
# periods rather than treated as recurring margin.
$marginRanges = @(
    [pscustomobject]@{ ID = 'O1'; Low = [decimal]'0.03'; High = [decimal]'0.09' }
    [pscustomobject]@{ ID = 'O2'; Low = [decimal]'0.05'; High = [decimal]'0.11' }
    [pscustomobject]@{ ID = 'O3'; Low = [decimal]'0.01'; High = [decimal]'0.07' }
    [pscustomobject]@{ ID = 'O4'; Low = [decimal]'0.00'; High = [decimal]'0.06' }
)
foreach ($range in $marginRanges) {
    if ($range.Low -gt $range.High) { throw "Invalid owner-cash-margin range for $($range.ID)." }
}

# Rocket Lab TTM reported owner-cash bridge through September 2026. This is a
# starting-line diagnostic, not normalized: reported net income contains the
# identified one-offs catalogued in Stage 01. Other reinvestment is cash paid
# for business combinations in the TTM period. Net borrowing is cash debt
# issuance less cash repayments (including finance-lease principal).
[decimal]$rklbRevenueTTM = 881900
[decimal]$rklbReportedNetIncomeTTM = -226879
[decimal]$rklbDATTM = 72395
[decimal]$rklbCapexTTM = 133839
[decimal]$rklbWCInvestmentTTM = 108018
[decimal]$rklbOtherReinvestmentTTM = 44271
[decimal]$rklbNetBorrowingFY2025 = 26716 - 87920 - 268
[decimal]$rklbNetBorrowing9M2026 = -232
[decimal]$rklbNetBorrowing9M2025 = 26716 - 15103 - 197
[decimal]$rklbNetBorrowingTTM = $rklbNetBorrowingFY2025 + $rklbNetBorrowing9M2026 - $rklbNetBorrowing9M2025
[decimal]$rklbReportedOwnerCashTTM = (
    $rklbReportedNetIncomeTTM +
    $rklbDATTM -
    $rklbCapexTTM -
    $rklbWCInvestmentTTM -
    $rklbOtherReinvestmentTTM +
    $rklbNetBorrowingTTM
)
[decimal]$rklbReportedOwnerCashMarginTTM = $rklbReportedOwnerCashTTM / $rklbRevenueTTM

Write-Output "Decimal sanity check: 10 / 4 = $sanity"
Write-Output ""
Write-Output "Rolling twelve-month periods from valuation date"
1..10 | ForEach-Object {
    $endDate = $valuationDate.AddYears($_).ToString('yyyy-MM-dd')
    Write-Output ("P{0}: ends {1}" -f $_, $endDate)
}

Write-Output ""
Write-Output "Outcome probability checks"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ("Sum: {0:N12}; absolute error from 1: {1:N12}" -f $probabilitySum, $probabilityError)
Write-Output ("Non-distress Iridium-close outcomes: {0:P2}" -f $closeNonDistress)
Write-Output ("Non-distress no-close outcomes: {0:P2}" -f $noCloseNonDistress)
Write-Output ("Repeat-service outcomes: {0:P2}" -f $repeatService)
Write-Output ("Impaired-service outcomes: {0:P2}" -f $impairedService)
Write-Output ("Repeat service conditional on close and no distress: {0:P2}" -f $repeatGivenCloseNonDistress)
Write-Output ("Repeat service conditional on no close and no distress: {0:P2}" -f $repeatGivenNoCloseNonDistress)

Write-Output ""
Write-Output "Rocket Lab TTM reported owner-cash bridge (USD thousands; before normalization)"
Write-Output ("Revenue: {0:N0}" -f $rklbRevenueTTM)
Write-Output ("Reported net income attributable to common: {0:N0}" -f $rklbReportedNetIncomeTTM)
Write-Output ("+ D&A: {0:N0}" -f $rklbDATTM)
Write-Output ("- capex: {0:N0}" -f $rklbCapexTTM)
Write-Output ("- working-capital investment: {0:N0}" -f $rklbWCInvestmentTTM)
Write-Output ("- other identified reinvestment: {0:N0}" -f $rklbOtherReinvestmentTTM)
Write-Output ("+ net borrowing: {0:N0}" -f $rklbNetBorrowingTTM)
Write-Output ("Reported owner cash: {0:N0}" -f $rklbReportedOwnerCashTTM)
Write-Output ("Reported owner-cash margin: {0:P4}" -f $rklbReportedOwnerCashMarginTTM)

Write-Output ""
Write-Output "Iridium 2025 policy owner-cash bridge (USD thousands)"
Write-Output ("Revenue: {0:N0}" -f $irdmRevenue2025)
Write-Output ("Net income attributable to common: {0:N0}" -f $irdmNetIncome2025)
Write-Output ("+ D&A: {0:N0}" -f $irdmDA2025)
Write-Output ("- capex: {0:N0}" -f $irdmCapex2025)
Write-Output ("- working-capital investment: {0:N0}" -f $irdmWCInvestment2025)
Write-Output ("- other identified reinvestment: {0:N0}" -f $irdmOtherReinvestment2025)
Write-Output ("+ net borrowing: {0:N0}" -f $irdmNetBorrowing2025)
Write-Output ("Owner cash: {0:N0}" -f $irdmOwnerCash2025)
Write-Output ("Owner-cash margin: {0:P4}" -f $irdmOwnerCashMargin2025)
Write-Output ("TTM revenue through 2026-09-30: {0:N0}" -f $irdmRevenueTTM)

Write-Output ""
Write-Output "Iridium merger-material unlevered FCF margins (not owner cash; not adopted)"
foreach ($row in $irdmMgmtForecast) {
    [decimal]$margin = $row.UnleveredFCF / $row.Revenue
    Write-Output ("{0}: revenue {1:N0}, unlevered FCF {2:N0}, margin {3:P2}" -f $row.Year, $row.Revenue, $row.UnleveredFCF, $margin)
}

Write-Output ""
Write-Output "P6-P10 cycle-average owner-cash-margin judgment ranges"
foreach ($range in $marginRanges) {
    Write-Output ("{0}: {1:P0} to {2:P0}" -f $range.ID, $range.Low, $range.High)
}
