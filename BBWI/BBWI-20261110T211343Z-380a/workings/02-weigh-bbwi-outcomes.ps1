# BBWI weigh-stage calculations. Monetary amounts are USD millions unless stated.
# Sources and judgments are identified in the stage report; this script reproduces
# the arithmetic used to anchor (but not value) the outcome paths.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known arithmetic check required by the analytical policy.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic check failed" }

# Valuation date and 12-month period endpoints.
$valuationDate = [datetime]'2026-11-10'

# TTM policy bridge from FY2025 + current YTD - prior-year YTD.
$revenue = [decimal]7209
$netIncome = [decimal]781
$da = [decimal]246
$capex = [decimal]242
$wcInvestmentReported = [decimal]-196 # Negative investment is a cash release.
$netBorrowingReported = [decimal]-289  # Debt repayments exceed new debt.
$otherReinvestment = [decimal]0

$ownerCashRaw = $netIncome + $da - $capex - $wcInvestmentReported - $otherReinvestment + $netBorrowingReported
$ownerCashRawMargin = $ownerCashRaw / $revenue
$ownerCashBeforeNetBorrowing = $ownerCashRaw - $netBorrowingReported

# Approximate normalization used only as a starting anchor, not an outcome forecast.
$positivePretaxOneOffs = [decimal]88 + [decimal]85 + [decimal]11
$negativePretaxOneOffs = [decimal]32 + [decimal]8
$netPretaxUplift = $positivePretaxOneOffs - $negativePretaxOneOffs
$taxRate = [decimal]0.268
$afterTaxPretaxUplift = $netPretaxUplift * ([decimal]1 - $taxRate)
$discreteTaxBenefit = [decimal]62
$normalizedNetIncome = $netIncome - $afterTaxPretaxUplift - $discreteTaxBenefit

# Range: no normalized WC release to the $78 release after removing supplier-finance growth.
$wcInvestmentNormalizedLow = [decimal]0
$wcInvestmentNormalizedHigh = [decimal]-78
$normalizedNetBorrowing = [decimal]0
$normalizedOwnerCashLow = $normalizedNetIncome + $da - $capex - $wcInvestmentNormalizedLow - $otherReinvestment + $normalizedNetBorrowing
$normalizedOwnerCashHigh = $normalizedNetIncome + $da - $capex - $wcInvestmentNormalizedHigh - $otherReinvestment + $normalizedNetBorrowing
$normalizedOwnerCashMarginLow = $normalizedOwnerCashLow / $revenue
$normalizedOwnerCashMarginHigh = $normalizedOwnerCashHigh / $revenue

# Current company sales guidance, derived from FY2025 revenue.
$fy2025Revenue = [decimal]7291
$guideSalesLow = $fy2025Revenue * ([decimal]1 - [decimal]0.040)
$guideSalesHigh = $fy2025Revenue * ([decimal]1 - [decimal]0.025)

# Known balance-sheet position after the August note redemption and known dividends.
$augustCash = [decimal]794
$redemptionCash = [decimal]253
$septemberDividend = [decimal]40
$novemberDividend = [decimal]40.329
$knownOutflowCash = $augustCash - $redemptionCash - $septemberDividend - $novemberDividend
$proFormaDebtPrincipal = [decimal]3382
$knownOutflowNetDebt = $proFormaDebtPrincipal - $knownOutflowCash

# Unconditional subjective outcome probabilities.
$probabilities = [ordered]@{
    O1 = [decimal]0.27 # Brand Renewal
    O2 = [decimal]0.18 # Channel Migration
    O3 = [decimal]0.36 # Managed Plateau
    O4 = [decimal]0.16 # Brand Impairment
    O5 = [decimal]0.03 # Financial Restructuring
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

Write-Output ("Known decimal check: 10 / 4 = {0:N1}" -f $known)
Write-Output ("Valuation date: {0:yyyy-MM-dd}" -f $valuationDate)
1..10 | ForEach-Object {
    $endDate = $valuationDate.AddYears($_)
    Write-Output ("P{0} endpoint: {1:yyyy-MM-dd}" -f $_, $endDate)
}

Write-Output ""
Write-Output "TTM owner-cash bridge"
Write-Output ("Net income {0:N3} + D&A {1:N3} - capex {2:N3} - WC investment ({3:N3}) - other reinvestment {4:N3} + net borrowing ({5:N3}) = {6:N3}" -f $netIncome,$da,$capex,$wcInvestmentReported,$otherReinvestment,$netBorrowingReported,$ownerCashRaw)
Write-Output ("Raw owner-cash margin: {0:P3}" -f $ownerCashRawMargin)
Write-Output ("Owner cash before net borrowing: {0:N3}" -f $ownerCashBeforeNetBorrowing)
Write-Output ("Pretax one-off uplift: {0:N3}; after tax at {1:P1}: {2:N3}" -f $netPretaxUplift,$taxRate,$afterTaxPretaxUplift)
Write-Output ("Approximate normalized net income: {0:N3}" -f $normalizedNetIncome)
Write-Output ("Approximate normalized owner cash, zero WC release: {0:N3} ({1:P3})" -f $normalizedOwnerCashLow,$normalizedOwnerCashMarginLow)
Write-Output ("Approximate normalized owner cash, 78 WC release: {0:N3} ({1:P3})" -f $normalizedOwnerCashHigh,$normalizedOwnerCashMarginHigh)

Write-Output ""
Write-Output ("FY2026 company sales-guidance range: {0:N3} to {1:N3}" -f $guideSalesLow,$guideSalesHigh)
Write-Output ("Known-outflow cash proxy: {0:N3}" -f $knownOutflowCash)
Write-Output ("Pro-forma debt principal: {0:N3}; corresponding net debt proxy: {1:N3}" -f $proFormaDebtPrincipal,$knownOutflowNetDebt)

Write-Output ""
Write-Output "Outcome probabilities"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:P2}" -f $entry.Key,$entry.Value)
}
Write-Output ("Probability sum: {0:N12}" -f $probabilitySum)
