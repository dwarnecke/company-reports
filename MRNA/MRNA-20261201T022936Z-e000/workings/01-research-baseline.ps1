$ErrorActionPreference = 'Stop'

# Financial statement inputs are USD millions. Expenses and investing outlays are positive.
# Source: Moderna 2025 Form 10-K, pp. 103 and 107, and September 2026 Form 10-Q,
# statements of operations and cash flows and MD&A interest-expense tables.
$statements = [ordered]@{
    FY2025 = @(1944, 1818, 126, 868, 3132, 1018, -3074, -2822, 215, 192, 483, 0, 10, 0, -1873, 10)
    FY2024 = @(3236, 3109, 127, 1464, 4543, 1174, -3945, -3561, 189, 1051, 429, 0, 0, 0, -3004, 24)
    FY2023 = @(6848, 6671, 177, 4693, 4845, 1549, -4239, -4714, 621, 707, 305, 85, 0, 23, -3118, 39)
    YTD2026 = @(1847, 1719, 128, 1366, 1883, 671, -2073, -1963, 190, 146, 351, 0, 74, 0, -2715, 52)
    YTD2025 = @(1266, 1172, 94, 416, 2357, 710, -2217, -1996, 148, 153, 370, 0, 10, 0, -2803, 2)
    FY2022 = @(19263, 18435, 828, 5416, 3295, 1132, 9420, 8362, 348, 400, 226, 0, 0, 40, 4981, 25)
    FY2021 = @(18471, 17675, 796, 2617, 1991, 567, 13296, 12202, 232, 284, 142, 0, 0, 30, 13620, 14)
}
# FY2021-23 cash-flow source: original 2023 Form 10-K p. 109. FY2021-23 interest
# inputs are cash paid, as shown in the supplemental cash-flow disclosure.
# Six reported cash-flow changes in order: receivables, prepaids/other assets,
# inventory, payables, accrued liabilities and deferred revenue. Excludes income
# taxes payable, lease lines and the general other-liabilities line.
$workingCapital = [ordered]@{
    FY2025 = @(156, 153, -34, -92, -2, 41)
    FY2024 = @(534, 145, 83, -69, -385, -439)
    FY2023 = @(493, 974, 747, 13, -340, -2060)
    YTD2026 = @(-1184, -28, -159, -32, 35, 160)
    YTD2025 = @(-703, -84, -213, -114, -196, 108)
    FY2022 = @(1790, -1699, 492, 240, 612, -4157)
    FY2021 = @(-1784, -489, -1394, 204, 989, 2824)
}
$fieldNames = @('Revenue', 'Net product sales', 'Other revenue', 'Cost of sales', 'R&D', 'SG&A', 'Operating income', 'Net income', 'D&A', 'Cash PP&E capex', 'SBC', 'Business acquisitions (net)', 'Purchased intangibles', 'Equity / convertible investments', 'Operating cash flow', 'Interest expense / paid')
$cash = [decimal]1195
$currentInvestments = [decimal]3976
$noncurrentInvestments = [decimal]2805
$termLoan = [decimal]600
$convertiblePrincipal = [decimal]3000
$financeLeases = [decimal]27
$termLoanRate = [decimal]0.0923
$termLoanMarginReduction = [decimal]0.0075 # November 9, 2026 Amendment No. 1.
$convertSharesPerThousand = [decimal]4.7487
$conversionStrike = [decimal]210.58
$cappedCallCap = [decimal]392.62
$valuationDatePrice = [decimal]243.80 # Market-data observation via Stock Analysis/S&P, regular close.
$commonShares = [decimal]404.620975
$awardDilutionProxy = [decimal]24 # Q3 2026 reported incremental award shares, in millions.
$shareCountFY2023 = [decimal]382
$oneOffExpense = [decimal]876
$settlementAmortization = [decimal]14
$settlementIntangible = [decimal]74
$blackstonePriorEstimateBenefit = [decimal]33
$fy2025GrossSales = [decimal]3304
$fy2024GrossSales = [decimal]4517
$ytd2026GrossSales = [decimal]3069
$ytd2025GrossSales = [decimal]2251
$fy2025CovidSales = [decimal]1810
$ytd2026CovidSales = [decimal]1680
$ytd2025CovidSales = [decimal]1168
$fy2025RsvSales = [decimal]8
$ytd2026RsvSales = [decimal]39
$ytd2025RsvSales = [decimal]4
$ytd2026NetProductSalesEurope = [decimal]569
$ytd2025NetProductSalesEurope = [decimal]16
$ytd2026NetProductSalesUS = [decimal]914
$ytd2025NetProductSalesUS = [decimal]901
$ytd2026NetProductSalesOther = [decimal]236
$ytd2025NetProductSalesOther = [decimal]255
$convertibleIssuanceCosts = [decimal]43
$cappedCallPremium = [decimal]329

$discountFactor = [decimal]1.10 * [decimal]1.10
if (([decimal]121 / $discountFactor) -ne [decimal]100) {
    throw 'Decimal discount-factor check failed.'
}

$results = [ordered]@{}
foreach ($period in $statements.Keys) {
    $figures = [ordered]@{}
    for ($index = 0; $index -lt $fieldNames.Count; $index++) {
        $figures[$fieldNames[$index]] = [decimal]$statements[$period][$index]
    }
    $investment = [decimal]0
    foreach ($reportedChange in $workingCapital[$period]) {
        $investment -= [decimal]$reportedChange
    }
    $figures['Operating working-capital investment'] = $investment
    $results[$period] = $figures
}

$trailing = [ordered]@{}
foreach ($field in $results.FY2025.Keys) {
    $trailing[$field] = $results.FY2025[$field] + $results.YTD2026[$field] - $results.YTD2025[$field]
}
$results['TTM'] = $trailing

Write-Output 'Decimal check: 121 / (1.10 * 1.10) = 100.'
foreach ($field in $trailing.Keys) {
    [pscustomobject]@{
        Line = $field
        TTM = $trailing[$field]
        FY2025 = $results.FY2025[$field]
        FY2024 = $results.FY2024[$field]
        FY2023 = $results.FY2023[$field]
        YTD2026 = $results.YTD2026[$field]
        YTD2025 = $results.YTD2025[$field]
        FY2022 = $results.FY2022[$field]
        FY2021 = $results.FY2021[$field]
    }
}

$trailingFreeCashFlow = $trailing['Operating cash flow'] - $trailing['Cash PP&E capex']
$grossLiquidAssets = $cash + $currentInvestments + $noncurrentInvestments
$grossDebt = $termLoan + $convertiblePrincipal
$fullConversionShares = $convertiblePrincipal * $convertSharesPerThousand / [decimal]1000
$settlementAdjustedEbit = $trailing['Operating income'] + $oneOffExpense
$historicFreeCashFlow = [decimal]0
$recentFreeCashFlow = [decimal]0
foreach ($period in @('FY2021', 'FY2022')) {
    $historicFreeCashFlow += $results[$period]['Operating cash flow'] - $results[$period]['Cash PP&E capex']
}
foreach ($period in @('FY2023', 'FY2024', 'FY2025')) {
    $recentFreeCashFlow += $results[$period]['Operating cash flow'] - $results[$period]['Cash PP&E capex']
}
$convertSpreadValue = $fullConversionShares * [decimal][math]::Max([decimal]0, ($valuationDatePrice - $conversionStrike))
$cappedCallIntrinsic = $fullConversionShares * [decimal][math]::Max([decimal]0, ([math]::Min($valuationDatePrice, $cappedCallCap) - $conversionStrike))

[pscustomobject]@{
    TtmOperatingMarginPercent = $trailing['Operating income'] / $trailing['Revenue'] * [decimal]100
    TtmCashFlowAfterPpe = $trailingFreeCashFlow
    TtmCashFlowAfterPpeAndPurchasedIntangibles = $trailingFreeCashFlow - $trailing['Purchased intangibles']
    TtmCashFlowAfterPpeAndSettlementRemoval = $trailingFreeCashFlow + $oneOffExpense
    TtmCashFlowAfterPpeAndIntangiblesAndSettlementRemoval = $trailingFreeCashFlow - $trailing['Purchased intangibles'] + $oneOffExpense + $settlementIntangible
    TtmEbitRemovingSettlementCharge = $settlementAdjustedEbit
    TtmEbitRemovingAllSettlementCosts = $settlementAdjustedEbit + $settlementAmortization
    TtmEbitRemovingSettlementChargeAndPriorEstimateBenefit = $settlementAdjustedEbit - $blackstonePriorEstimateBenefit
    TtmInterestCoverage = $trailing['Operating income'] / $trailing['Interest expense / paid']
    TermLoanIndicativeAnnualCashInterest = $termLoan * $termLoanRate
    TermLoanAnnualCashInterestAtPriorReferenceRate = $termLoan * ($termLoanRate - $termLoanMarginReduction)
    TermLoanAnnualSavingsAtSameReferenceRate = $termLoan * $termLoanMarginReduction
    CurrentCashAndInvestments = $cash + $currentInvestments
    CashAndAllInvestments = $grossLiquidAssets
    DebtPrincipal = $grossDebt
    CashAndInvestmentsLessDebtPrincipal = $grossLiquidAssets - $grossDebt
    CashAndInvestmentsLessDebtAndFinanceLeases = $grossLiquidAssets - $grossDebt - $financeLeases
    BasicSharesMillion = $commonShares
    AwardDilutedProxySharesMillion = $commonShares + $awardDilutionProxy
    InitialGrossConversionSharesMillion = $fullConversionShares
    FullShareConversionBeforeCappedCallsMillion = $commonShares + $awardDilutionProxy + $fullConversionShares
    ConvertSpreadAtObservedPrice = $convertSpreadValue
    CappedCallIntrinsicAtObservedPrice = $cappedCallIntrinsic
    NetIncrementAbovePrincipalInSharesMillion = ($convertSpreadValue - $cappedCallIntrinsic) / $valuationDatePrice
    NoteCashProceedsAfterCostsAndCappedCalls = $convertiblePrincipal - $convertibleIssuanceCosts - $cappedCallPremium
    ShareCountGrowthSinceFY2023Percent = ($commonShares / $shareCountFY2023 - [decimal]1) * [decimal]100
    ProductProvisionFY2025Percent = ([decimal]1 - $results.FY2025['Net product sales'] / $fy2025GrossSales) * [decimal]100
    ProductProvisionFY2024Percent = ([decimal]1 - $results.FY2024['Net product sales'] / $fy2024GrossSales) * [decimal]100
    ProductProvisionYTD2026Percent = ([decimal]1 - $results.YTD2026['Net product sales'] / $ytd2026GrossSales) * [decimal]100
    ProductProvisionYTD2025Percent = ([decimal]1 - $results.YTD2025['Net product sales'] / $ytd2025GrossSales) * [decimal]100
    TtmCovidSales = $fy2025CovidSales + $ytd2026CovidSales - $ytd2025CovidSales
    TtmRsvSales = $fy2025RsvSales + $ytd2026RsvSales - $ytd2025RsvSales
    TtmCovidShareOfRevenuePercent = ($fy2025CovidSales + $ytd2026CovidSales - $ytd2025CovidSales) / $trailing['Revenue'] * [decimal]100
    YtdNetProductSalesGrowthEurope = $ytd2026NetProductSalesEurope - $ytd2025NetProductSalesEurope
    YtdNetProductSalesGrowthUS = $ytd2026NetProductSalesUS - $ytd2025NetProductSalesUS
    YtdNetProductSalesGrowthOther = $ytd2026NetProductSalesOther - $ytd2025NetProductSalesOther
    FY2021Through2022CashFlowAfterPpe = $historicFreeCashFlow
    FY2023Through2025CashFlowAfterPpe = $recentFreeCashFlow
} | Format-List
