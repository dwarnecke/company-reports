# QXO weigh-stage calculations
# All dollars are USD millions. Percent inputs are percentages of revenue.

$valuationDate = Get-Date

# Primary-source anchors
[decimal]$combined2025Revenue = 18088.7
[decimal]$combined2025AdjustedEbitda = 2129.6
[decimal]$q3Revenue = 4895
[decimal]$q3AdjustedEbitda = 557
[decimal]$q3NetLoss = -123
[decimal]$q3PreferredDividends = 66
[decimal]$q3DepreciationAndAmortization = 371
[decimal]$q3Capex = 57
[decimal]$grossDebt = 9100
[decimal]$cashAndEquivalents = 528
[decimal]$q3InterestExpense = 163
[decimal]$q3UnusedBridgeFeeInsideInterest = 15
[decimal]$beaconNetPurchasePrice = 10644
[decimal]$kodiakNetPurchasePrice = 2225
[decimal]$topBuildNetPurchasePrice = 14355
[decimal]$goodwill = 14536
[decimal]$intangibles = 10767
[decimal]$totalAssets = 34470

# Q3 working-capital cash-flow lines derived as 9M 2026 less 6M 2026.
[decimal]$q3AccountsReceivableCashChange = -503 - (-441)
[decimal]$q3InventoryCashChange = -317 - (-367)
[decimal]$q3VendorRebatesCashChange = -151 - (-97)
[decimal]$q3IncomeTaxReceivableCashChange = 17 - (-4)
[decimal]$q3PrepaidsCashChange = -29 - (-49)
[decimal]$q3PayablesAndAccrualsCashChange = 473 - 712
[decimal]$q3OtherOperatingCashChange = -91 - (-70)

# Non-recurring Q3 items used only for the diagnostic normalization.
# Transformation cost is not added back because it is identified reinvestment.
[decimal]$q3Restructuring = 9
[decimal]$q3Transaction = 40
[decimal]$q3InventoryFairValue = 17
[decimal]$q3UnusedBridgeFee = 15
[decimal]$normalizationTaxRate = 0.263

# Outcome inputs. These are judgments for the later model, not company guidance.
# Owner cash follows: normalized NI attributable to common + D&A - capex
# - working-capital investment - other reinvestment - acquisitions + net borrowing.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Tuck-in compounder'; Probability=[decimal]0.15; Revenue=[decimal]32500
        AdjEbitdaPct=[decimal]16.9; SbcPct=[decimal]0.7; DaPct=[decimal]6.0
        InterestPct=[decimal]1.3; CashTaxPct=[decimal]2.2; PreferredPct=[decimal]0.2
        CapexPct=[decimal]1.3; WcInvestmentPct=[decimal]0.5; OtherReinvestmentPct=[decimal]0.2
        AcquisitionReinvestmentPct=[decimal]8.0; NetBorrowingPct=[decimal]1.0
    },
    [pscustomobject]@{
        ID='O2'; Name='Deleveraging integrator'; Probability=[decimal]0.42; Revenue=[decimal]22500
        AdjEbitdaPct=[decimal]14.0; SbcPct=[decimal]0.7; DaPct=[decimal]5.7
        InterestPct=[decimal]1.6; CashTaxPct=[decimal]1.5; PreferredPct=[decimal]0.5
        CapexPct=[decimal]1.2; WcInvestmentPct=[decimal]0.3; OtherReinvestmentPct=[decimal]0.2
        AcquisitionReinvestmentPct=[decimal]0.0; NetBorrowingPct=[decimal](-1.5)
    },
    [pscustomobject]@{
        ID='O3'; Name='Standalone portfolio'; Probability=[decimal]0.28; Revenue=[decimal]20500
        AdjEbitdaPct=[decimal]11.5; SbcPct=[decimal]0.8; DaPct=[decimal]6.0
        InterestPct=[decimal]2.8; CashTaxPct=[decimal]0.5; PreferredPct=[decimal]1.1
        CapexPct=[decimal]1.1; WcInvestmentPct=[decimal]0.1; OtherReinvestmentPct=[decimal]0.3
        AcquisitionReinvestmentPct=[decimal]0.0; NetBorrowingPct=[decimal](-0.3)
    },
    [pscustomobject]@{
        ID='O4'; Name='Integration erosion'; Probability=[decimal]0.12; Revenue=[decimal]18000
        AdjEbitdaPct=[decimal]8.5; SbcPct=[decimal]1.0; DaPct=[decimal]6.2
        InterestPct=[decimal]3.4; CashTaxPct=[decimal]0.0; PreferredPct=[decimal]1.3
        CapexPct=[decimal]1.0; WcInvestmentPct=[decimal](-0.2); OtherReinvestmentPct=[decimal]0.6
        AcquisitionReinvestmentPct=[decimal]0.0; NetBorrowingPct=[decimal]0.5
    },
    [pscustomobject]@{
        ID='O5'; Name='Leveraged recap'; Probability=[decimal]0.03; Revenue=[decimal]15000
        AdjEbitdaPct=[decimal]5.0; SbcPct=[decimal]0.8; DaPct=[decimal]6.5
        InterestPct=[decimal]4.2; CashTaxPct=[decimal]0.0; PreferredPct=[decimal]1.6
        CapexPct=[decimal]0.8; WcInvestmentPct=[decimal](-0.5); OtherReinvestmentPct=[decimal]0.5
        AcquisitionReinvestmentPct=[decimal]0.0; NetBorrowingPct=[decimal]0.0
    }
)

function PctAmount([decimal]$revenue, [decimal]$pct) {
    return $revenue * $pct / 100
}

Write-Output ('Valuation date: {0:yyyy-MM-dd HH:mm:ss zzz}' -f $valuationDate)

# Required arithmetic smoke test.
[decimal]$test = [decimal]0.1 + [decimal]0.2
Write-Output ('Decimal test 0.1 + 0.2 = {0}; pass={1}' -f $test, ($test -eq [decimal]0.3))

$combined2025Margin = $combined2025AdjustedEbitda / $combined2025Revenue * 100
$totalNetPurchasePrice = $beaconNetPurchasePrice + $kodiakNetPurchasePrice + $topBuildNetPurchasePrice
$purchasePriceToCombinedEbitda = $totalNetPurchasePrice / $combined2025AdjustedEbitda
$goodwillAndIntangiblesPct = ($goodwill + $intangibles) / $totalAssets * 100
$q3AnnualRevenue = $q3Revenue * 4
$q3AnnualAdjustedEbitda = $q3AdjustedEbitda * 4
$q3AdjustedEbitdaMargin = $q3AdjustedEbitda / $q3Revenue * 100
Write-Output ('2025 combined adjusted EBITDA margin: {0:N4}%' -f $combined2025Margin)
Write-Output ('Three acquisition net purchase prices: ${0:N1}; / 2025 combined adjusted EBITDA = {1:N4}x; goodwill + intangibles / assets = {2:N4}%' -f $totalNetPurchasePrice, $purchasePriceToCombinedEbitda, $goodwillAndIntangiblesPct)
Write-Output ('Q3 annualized revenue: ${0:N1}; adjusted EBITDA: ${1:N1}; margin: {2:N4}%' -f $q3AnnualRevenue, $q3AnnualAdjustedEbitda, $q3AdjustedEbitdaMargin)
$grossLeverage = $grossDebt / $q3AnnualAdjustedEbitda
$netLeverage = ($grossDebt - $cashAndEquivalents) / $q3AnnualAdjustedEbitda
$annualizedCashInterestBeforeBridgeFee = ($q3InterestExpense - $q3UnusedBridgeFeeInsideInterest) * 4
$annualizedPreferredDividends = $q3PreferredDividends * 4
$fixedClaimCoverage = $q3AnnualAdjustedEbitda / ($annualizedCashInterestBeforeBridgeFee + $annualizedPreferredDividends)
Write-Output ('Q3 annualized gross leverage: {0:N4}x; net leverage: {1:N4}x; adjusted EBITDA / (annualized interest ex-bridge fee + preferred dividends): {2:N4}x' -f $grossLeverage, $netLeverage, $fixedClaimCoverage)

$q3WcCashChange = $q3AccountsReceivableCashChange + $q3InventoryCashChange +
    $q3VendorRebatesCashChange + $q3IncomeTaxReceivableCashChange +
    $q3PrepaidsCashChange + $q3PayablesAndAccrualsCashChange + $q3OtherOperatingCashChange
$q3WcInvestment = -$q3WcCashChange
$q3CommonNetIncome = $q3NetLoss - $q3PreferredDividends
$q3ReportedOwnerCashBeforeFinancing = $q3CommonNetIncome + $q3DepreciationAndAmortization - $q3Capex - $q3WcInvestment
$q3NormalizingPretax = $q3Restructuring + $q3Transaction + $q3InventoryFairValue + $q3UnusedBridgeFee
$q3NormalizingAfterTax = $q3NormalizingPretax * (1 - $normalizationTaxRate)
$q3NormalizedOwnerCashBeforeFinancing = $q3ReportedOwnerCashBeforeFinancing + $q3NormalizingAfterTax
Write-Output ('Q3 working-capital cash change: ${0:N1}; investment: ${1:N1}' -f $q3WcCashChange, $q3WcInvestment)
Write-Output ('Q3 reported owner cash before acquisitions/net borrowing: ${0:N1} ({1:N4}% of sales)' -f $q3ReportedOwnerCashBeforeFinancing, ($q3ReportedOwnerCashBeforeFinancing / $q3Revenue * 100))
Write-Output ('Q3 diagnostic normalized owner cash before acquisitions/net borrowing: ${0:N1} ({1:N4}% of sales)' -f $q3NormalizedOwnerCashBeforeFinancing, ($q3NormalizedOwnerCashBeforeFinancing / $q3Revenue * 100))

$probabilitySum = [decimal]0
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    [decimal]$normalizedCommonNiPct = $o.AdjEbitdaPct - $o.SbcPct - $o.DaPct -
        $o.InterestPct - $o.CashTaxPct - $o.PreferredPct
    [decimal]$ownerCashPct = $normalizedCommonNiPct + $o.DaPct - $o.CapexPct -
        $o.WcInvestmentPct - $o.OtherReinvestmentPct - $o.AcquisitionReinvestmentPct +
        $o.NetBorrowingPct
    [decimal]$ownerCashBeforeAcqAndBorrowingPct = $normalizedCommonNiPct + $o.DaPct -
        $o.CapexPct - $o.WcInvestmentPct - $o.OtherReinvestmentPct
    [decimal]$adjEbitda = PctAmount $o.Revenue $o.AdjEbitdaPct
    [decimal]$normalizedCommonNi = PctAmount $o.Revenue $normalizedCommonNiPct
    [decimal]$ownerCash = PctAmount $o.Revenue $ownerCashPct
    [decimal]$acquisitionReinvestment = PctAmount $o.Revenue $o.AcquisitionReinvestmentPct
    [decimal]$netBorrowing = PctAmount $o.Revenue $o.NetBorrowingPct
    Write-Output ('{0} {1}: p={2:N2}; revenue=${3:N1}; adj EBITDA=${4:N1} ({5:N2}%); normalized common NI=${6:N1} ({7:N2}%); owner cash before acquisitions/net borrowing={8:N2}%; acquisition reinvestment=${9:N1}; net borrowing=${10:N1}; policy owner cash=${11:N1} ({12:N2}%)' -f
        $o.ID, $o.Name, $o.Probability, $o.Revenue, $adjEbitda, $o.AdjEbitdaPct,
        $normalizedCommonNi, $normalizedCommonNiPct, $ownerCashBeforeAcqAndBorrowingPct,
        $acquisitionReinvestment, $netBorrowing, $ownerCash, $ownerCashPct)
}

Write-Output ('Probability sum: {0:N10}; within 1e-9={1}' -f $probabilitySum, ([math]::Abs([double]($probabilitySum - 1)) -le 1e-9))

# O1 acquisition-pool check against management's "single-digit EBITDA multiple" statement.
$o1 = $outcomes | Where-Object { $_.ID -eq 'O1' }
[decimal]$o1AnnualAcquisitionReinvestment = PctAmount $o1.Revenue $o1.AcquisitionReinvestmentPct
[decimal]$o1FourYearAcquisitionPool = $o1AnnualAcquisitionReinvestment * 4
[decimal]$managementAcquisitionEbitdaTarget = 1500
[decimal]$o1ImpliedAcquisitionMultiple = $o1FourYearAcquisitionPool / $managementAcquisitionEbitdaTarget
Write-Output ('O1 four-year acquisition pool: ${0:N1}; / $1,500 target acquisition EBITDA = {1:N4}x' -f $o1FourYearAcquisitionPool, $o1ImpliedAcquisitionMultiple)
