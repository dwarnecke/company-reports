# Sandisk weigh-stage outcome sizing and probability checks
# Currency inputs are USD millions. Margin and growth inputs are percentages.

$ErrorActionPreference = 'Stop'

# Required known-value decimal arithmetic check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic self-test failed" }
Write-Output "Decimal arithmetic self-test: 2 + 3 = $known (PASS)"

# Filed TTM owner-cash bridge from the research stage.
$ttmRevenue = [decimal]28971
$ttmNetIncome = [decimal]19422
$ttmDA = [decimal]156
$ttmPPECapex = [decimal]181
$ttmWorkingCapitalInvestment = [decimal]1809
$ttmOtherReinvestment = [decimal]433       # net Flash Ventures note funding
$ttmNetBorrowingReported = [decimal](-1400)
$ttmNanyaGain = [decimal]1321

$ttmReportedOwnerCash = $ttmNetIncome + $ttmDA - $ttmPPECapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowingReported
$ttmNormalizedStartingOwnerCash = ($ttmNetIncome - $ttmNanyaGain) + $ttmDA - $ttmPPECapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + [decimal]0
$ttmNormalizedStartingMargin = [decimal]100 * $ttmNormalizedStartingOwnerCash / $ttmRevenue

Write-Output ""
Write-Output "TTM owner-cash checks (USD millions)"
Write-Output ("Reported subtotal: NI {0} + D&A {1} - PP&E capex {2} - WC investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f $ttmNetIncome,$ttmDA,$ttmPPECapex,$ttmWorkingCapitalInvestment,$ttmOtherReinvestment,$ttmNetBorrowingReported,$ttmReportedOwnerCash)
Write-Output ("Normalized starting check: (NI {0} - full Nanya gain {1}) + D&A {2} - PP&E capex {3} - WC investment {4} - other reinvestment {5} + normalized net borrowing 0 = {6}; margin = {7:N2}%" -f $ttmNetIncome,$ttmNanyaGain,$ttmDA,$ttmPPECapex,$ttmWorkingCapitalInvestment,$ttmOtherReinvestment,$ttmNormalizedStartingOwnerCash,$ttmNormalizedStartingMargin)
Write-Output "The full pretax Nanya gain is removed from after-tax net income as a conservative check because its exact TTM tax effect is not disclosed; this is not a forecast."

# Company projections used only as anchors, not adopted wholesale.
$q2RevenueLow = [decimal]12200
$q2RevenueHigh = [decimal]12600
$q2RevenueMid = ($q2RevenueLow + $q2RevenueHigh) / [decimal]2
$q2GAAPGrossMarginMid = ([decimal]84.4 + [decimal]85.4) / [decimal]2
$q2GAAPOpexMid = ([decimal]677 + [decimal]745) / [decimal]2
$q2ImpliedGAAPOperatingIncome = $q2RevenueMid * $q2GAAPGrossMarginMid / [decimal]100 - $q2GAAPOpexMid
$q2ImpliedGAAPOperatingMargin = [decimal]100 * $q2ImpliedGAAPOperatingIncome / $q2RevenueMid
$q2AnnualizedRevenueMid = $q2RevenueMid * [decimal]4
$investorDayRevenueGrowthMid = ([decimal]15 + [decimal]19) / [decimal]2
$investorDayGrossMargin = [decimal]80
$investorDayOperatingMargin = [decimal]75
$investorDayAdjustedFCFMargin = [decimal]50

Write-Output ""
Write-Output "Company projection anchors"
Write-Output ("Q2 FY2027 revenue midpoint {0}; simple annualized scale check {1} (not an annual forecast)" -f $q2RevenueMid,$q2AnnualizedRevenueMid)
Write-Output ("Q2 FY2027 midpoint implied GAAP operating income {0:N1}; operating margin {1:N2}%" -f $q2ImpliedGAAPOperatingIncome,$q2ImpliedGAAPOperatingMargin)
Write-Output ("Investor Day FY2028-FY2030 model: revenue growth midpoint {0:N1}% (range interpreted as 15%-19%), gross margin {1}%, operating margin {2}%, adjusted FCF margin {3}%" -f $investorDayRevenueGrowthMid,$investorDayGrossMargin,$investorDayOperatingMargin,$investorDayAdjustedFCFMargin)

# Contract scale and protection checks from the latest filing and company deck.
$minimumContractedRevenueAtFloor = [decimal]93900
$remainingPerformanceObligations = [decimal]88900
$rpoNextTwelveMonthsPercent = [decimal]20
$rpoNextTwelveMonths = $remainingPerformanceObligations * $rpoNextTwelveMonthsPercent / [decimal]100
$deckFinancialGuarantees = [decimal]16500
$filingThirdPartyCollateral = [decimal]12800
$filingRefundableDeposits = [decimal]1597
$deckGuaranteeToMinimumRevenue = [decimal]100 * $deckFinancialGuarantees / $minimumContractedRevenueAtFloor
$filingCollateralToRPO = [decimal]100 * $filingThirdPartyCollateral / $remainingPerformanceObligations

Write-Output ""
Write-Output "NBM scale checks (USD millions)"
Write-Output ("RPO expected in next 12 months: {0} * {1}% = {2}" -f $remainingPerformanceObligations,$rpoNextTwelveMonthsPercent,$rpoNextTwelveMonths)
Write-Output ("Deck financial guarantees / minimum contracted revenue at floor pricing: {0} / {1} = {2:N2}%" -f $deckFinancialGuarantees,$minimumContractedRevenueAtFloor,$deckGuaranteeToMinimumRevenue)
Write-Output ("Filed third-party collateral / filed RPO: {0} / {1} = {2:N2}%" -f $filingThirdPartyCollateral,$remainingPerformanceObligations,$filingCollateralToRPO)
Write-Output ("The deck's {0} of total guarantees does not reconcile solely to filed third-party collateral {1} plus refundable deposits {2}; do not add these categories without contract-level detail." -f $deckFinancialGuarantees,$filingThirdPartyCollateral,$filingRefundableDeposits)

# Unconditional probabilities were set outcome by outcome from the evidence.
$probabilities = [ordered]@{
    O1 = [decimal]0.10  # HBF Platform
    O2 = [decimal]0.40  # Contracted Reset
    O3 = [decimal]0.35  # Capacity Rebalance
    O4 = [decimal]0.10  # Contract Unwind
    O5 = [decimal]0.05  # Execution Fracture
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw "Probabilities do not sum to one" }

Write-Output ""
Write-Output "Outcome probabilities"
foreach ($id in $probabilities.Keys) { Write-Output ("{0}: {1:P2}" -f $id,$probabilities[$id]) }
Write-Output ("Sum: {0:N12}" -f $probabilitySum)

# Representative owner-cash margin bridges for the economic sizing in the report.
# These are judgments anchored to the sourced company model, history and investment
# commitments. SBC remains inside net income. Net borrowing is set to zero so that
# operating paths are comparable; financing differences are disclosed separately.
$bridges = @(
    [ordered]@{ID='O1'; Name='HBF Platform'; Period='FY2028-FY2030 representative'; NetIncomeMargin=[decimal]65.5; DA=[decimal]1.0; PPECapex=[decimal]1.5; WCInvestment=[decimal]3.0; OtherReinvestment=[decimal]13.5; NetBorrowing=[decimal]0; RevenueMetric='annual growth'; RevenueLow=[decimal]18; RevenueHigh=[decimal]22},
    [ordered]@{ID='O2'; Name='Contracted Reset'; Period='FY2028-FY2030 representative'; NetIncomeMargin=[decimal]62.0; DA=[decimal]1.0; PPECapex=[decimal]1.0; WCInvestment=[decimal]3.0; OtherReinvestment=[decimal]11.5; NetBorrowing=[decimal]0; RevenueMetric='annual growth'; RevenueLow=[decimal]15; RevenueHigh=[decimal]19},
    [ordered]@{ID='O3'; Name='Capacity Rebalance'; Period='FY2028-FY2030 representative'; NetIncomeMargin=[decimal]40.0; DA=[decimal]1.5; PPECapex=[decimal]2.0; WCInvestment=[decimal]3.0; OtherReinvestment=[decimal]11.5; NetBorrowing=[decimal]0; RevenueMetric='annual growth'; RevenueLow=[decimal]5; RevenueHigh=[decimal]12},
    [ordered]@{ID='O4'; Name='Contract Unwind'; Period='trough year representative'; NetIncomeMargin=[decimal](-2.0); DA=[decimal]2.0; PPECapex=[decimal]2.0; WCInvestment=[decimal](-4.0); OtherReinvestment=[decimal]4.5; NetBorrowing=[decimal]0; RevenueMetric='peak-to-trough change'; RevenueLow=[decimal](-45); RevenueHigh=[decimal](-25)},
    [ordered]@{ID='O5'; Name='Execution Fracture'; Period='impairment year representative'; NetIncomeMargin=[decimal]5.0; DA=[decimal]2.0; PPECapex=[decimal]2.0; WCInvestment=[decimal](-2.0); OtherReinvestment=[decimal]4.5; NetBorrowing=[decimal]0; RevenueMetric='pre-fracture to impaired run-rate change'; RevenueLow=[decimal](-30); RevenueHigh=[decimal](-15)}
)

Write-Output ""
Write-Output "Representative owner-cash bridges (% of revenue)"
foreach ($b in $bridges) {
    $ownerCashMargin = $b.NetIncomeMargin + $b.DA - $b.PPECapex - $b.WCInvestment - $b.OtherReinvestment + $b.NetBorrowing
    Write-Output ("{0} {1} ({2}): NI {3:N1} + D&A {4:N1} - PP&E capex {5:N1} - WC investment {6:N1} - other reinvestment {7:N1} + net borrowing {8:N1} = owner cash {9:N1}; {10} {11:N1}% to {12:N1}%" -f $b.ID,$b.Name,$b.Period,$b.NetIncomeMargin,$b.DA,$b.PPECapex,$b.WCInvestment,$b.OtherReinvestment,$b.NetBorrowing,$ownerCashMargin,$b.RevenueMetric,$b.RevenueLow,$b.RevenueHigh)
}

# Probability-weighted representative margin is a cross-check, not a DCF input.
$weightedRepresentativeMargin = [decimal]0
foreach ($b in $bridges) {
    $margin = $b.NetIncomeMargin + $b.DA - $b.PPECapex - $b.WCInvestment - $b.OtherReinvestment + $b.NetBorrowing
    $weightedRepresentativeMargin += $probabilities[$b.ID] * $margin
}
Write-Output ("Probability-weighted representative owner-cash margin cross-check (mixes different timing, not a forecast schedule): {0:N2}%" -f $weightedRepresentativeMargin)
