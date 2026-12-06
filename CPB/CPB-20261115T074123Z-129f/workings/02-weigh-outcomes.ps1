# CPB Stage 02: Weigh-stage arithmetic
# All monetary inputs are USD millions. Percentages are decimal fractions.

$revenue2026 = [decimal]9744
$commonNetIncome2026 = [decimal]394
$da2026 = [decimal]413
$capex2026 = [decimal]361
$workingCapitalInvestment2026 = [decimal]205
$otherReinvestment2026 = [decimal]3
$netBorrowing2026 = [decimal]95

$reportedOwnerCash2026 = $commonNetIncome2026 + $da2026 - $capex2026 - $workingCapitalInvestment2026 - $otherReinvestment2026 + $netBorrowing2026
$preFinancingOwnerCash2026 = $reportedOwnerCash2026 - $netBorrowing2026

$adjustedEps2026 = [decimal]2.17
$weightedDilutedShares2026 = [decimal]300
$companyAdjustedCommonIncome2026 = $adjustedEps2026 * $weightedDilutedShares2026
$companyAdjustedPreFinancingCashDiagnostic = $companyAdjustedCommonIncome2026 + $da2026 - $capex2026 - $workingCapitalInvestment2026 - $otherReinvestment2026

$revenueGrowthLow2027 = [decimal]-0.04
$revenueGrowthHigh2027 = [decimal]-0.02
$revenueGrowthMid2027 = ($revenueGrowthLow2027 + $revenueGrowthHigh2027) / [decimal]2
$revenueLow2027 = $revenue2026 * ([decimal]1 + $revenueGrowthLow2027)
$revenueHigh2027 = $revenue2026 * ([decimal]1 + $revenueGrowthHigh2027)
$revenueMid2027 = $revenue2026 * ([decimal]1 + $revenueGrowthMid2027)

$adjustedEbit2026 = [decimal]1181
$adjustedEbitDeclineLow2027 = [decimal]-0.12
$adjustedEbitDeclineHigh2027 = [decimal]-0.07
$adjustedEbitLow2027 = $adjustedEbit2026 * ([decimal]1 + $adjustedEbitDeclineLow2027)
$adjustedEbitHigh2027 = $adjustedEbit2026 * ([decimal]1 + $adjustedEbitDeclineHigh2027)
$adjustedEbitMid2027 = ($adjustedEbitLow2027 + $adjustedEbitHigh2027) / [decimal]2

$guidedEpsLow2027 = [decimal]1.65
$guidedEpsHigh2027 = [decimal]1.80
$guidedDilutedShares2027 = [decimal]308
$guidedAdjustedCommonIncomeLow2027 = $guidedEpsLow2027 * $guidedDilutedShares2027
$guidedAdjustedCommonIncomeHigh2027 = $guidedEpsHigh2027 * $guidedDilutedShares2027

$totalSavingsTarget = [decimal]500
$legacySavingsInsideTarget = [decimal]150
$incrementalSavingsTarget = $totalSavingsTarget - $legacySavingsInsideTarget
$annualDividendCashReduction = [decimal]170
$hybridPrincipal = [decimal]300
$hybridNetProceeds = [decimal]296
$hybridCoupon = [decimal]0.085
$march2027SeniorCoupon = [decimal]0.052
$march2027SeniorMaturity = [decimal]500

"BASELINE OWNER-CASH DIAGNOSTICS"
"Reported owner cash = {0:N0}; margin = {1:P2}" -f $reportedOwnerCash2026,($reportedOwnerCash2026/$revenue2026)
"Pre-financing owner cash = {0:N0}; margin = {1:P2}" -f $preFinancingOwnerCash2026,($preFinancingOwnerCash2026/$revenue2026)
"Company-adjusted common income diagnostic = adjusted EPS {0:N2} x diluted shares {1:N0} = {2:N0}" -f $adjustedEps2026,$weightedDilutedShares2026,$companyAdjustedCommonIncome2026
"Company-adjusted pre-financing cash diagnostic = {0:N0}; margin = {1:P2}" -f $companyAdjustedPreFinancingCashDiagnostic,($companyAdjustedPreFinancingCashDiagnostic/$revenue2026)

""
"FY2027 GUIDANCE ENVELOPE"
"Revenue: low {0:N2}; midpoint {1:N2}; high {2:N2}" -f $revenueLow2027,$revenueMid2027,$revenueHigh2027
"Adjusted EBIT: low {0:N3}; midpoint {1:N3}; high {2:N3}" -f $adjustedEbitLow2027,$adjustedEbitMid2027,$adjustedEbitHigh2027
"Midpoint adjusted EBIT margin: {0:P2}" -f ($adjustedEbitMid2027/$revenueMid2027)
"Guided adjusted common income: low {0:N1}; high {1:N1}" -f $guidedAdjustedCommonIncomeLow2027,$guidedAdjustedCommonIncomeHigh2027
"Guided adjusted common-income margin envelope: {0:P2} to {1:P2}" -f ($guidedAdjustedCommonIncomeLow2027/$revenueHigh2027),($guidedAdjustedCommonIncomeHigh2027/$revenueLow2027)

""
"SAVINGS AND DELEVERAGING SCALE"
'$500m gross savings target / FY2026 revenue = {0:P2}' -f ($totalSavingsTarget/$revenue2026)
"Incremental savings inside target = 500 - 150 legacy = {0:N0}; / FY2026 revenue = {1:P2}" -f $incrementalSavingsTarget,($incrementalSavingsTarget/$revenue2026)
"Annual dividend cash reduction = {0:N0}; / FY2026 revenue = {1:P2}" -f $annualDividendCashReduction,($annualDividendCashReduction/$revenue2026)
"Hybrid annual cash interest at 8.5% = {0:N1}" -f ($hybridPrincipal*$hybridCoupon)
'Interest on an equal $300m at the 5.2% March 2027 note coupon = {0:N1}; incremental annual cash interest = {1:N1}' -f ($hybridPrincipal*$march2027SeniorCoupon),($hybridPrincipal*($hybridCoupon-$march2027SeniorCoupon))
'If all $296m net proceeds were applied to the $500m March 2027 maturity, the unmatched amount would be {0:N0}; actual allocation also permits commercial paper/general purposes and is not disclosed.' -f ($march2027SeniorMaturity-$hybridNetProceeds)

""
"OUTCOME OWNER-CASH MARGIN CHECKS"
$outcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Brand Renewal'; NetIncomeMargin=[decimal]0.080; DAMargin=[decimal]0.040; CapexMargin=[decimal]0.030; WCMargin=[decimal]0.004; OtherMargin=[decimal]0.002; NetBorrowingMargin=[decimal]-0.015; Probability=[decimal]0.28 },
    [pscustomobject]@{ Id='O2'; Name='Portfolio Reset'; NetIncomeMargin=[decimal]0.060; DAMargin=[decimal]0.042; CapexMargin=[decimal]0.032; WCMargin=[decimal]0.003; OtherMargin=[decimal]0.003; NetBorrowingMargin=[decimal]-0.012; Probability=[decimal]0.46 },
    [pscustomobject]@{ Id='O3'; Name='Elasticity Trap'; NetIncomeMargin=[decimal]0.030; DAMargin=[decimal]0.043; CapexMargin=[decimal]0.030; WCMargin=[decimal]0.000; OtherMargin=[decimal]0.008; NetBorrowingMargin=[decimal]0.000; Probability=[decimal]0.23 },
    [pscustomobject]@{ Id='O4'; Name='Funding Break'; NetIncomeMargin=[decimal]-0.030; DAMargin=[decimal]0.045; CapexMargin=[decimal]0.025; WCMargin=[decimal]-0.005; OtherMargin=[decimal]0.020; NetBorrowingMargin=[decimal]0.000; Probability=[decimal]0.03 }
)
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $ownerCashMargin = $outcome.NetIncomeMargin + $outcome.DAMargin - $outcome.CapexMargin - $outcome.WCMargin - $outcome.OtherMargin + $outcome.NetBorrowingMargin
    $probabilitySum += $outcome.Probability
    "{0} {1}: NI {2:P1} + D&A {3:P1} - capex {4:P1} - WC {5:P1} - other {6:P1} + net borrowing {7:P1} = owner cash {8:P1}; probability {9:P0}" -f $outcome.Id,$outcome.Name,$outcome.NetIncomeMargin,$outcome.DAMargin,$outcome.CapexMargin,$outcome.WCMargin,$outcome.OtherMargin,$outcome.NetBorrowingMargin,$ownerCashMargin,$outcome.Probability
}
"Probability sum = {0:N9}" -f $probabilitySum
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum exactly to 1." }
