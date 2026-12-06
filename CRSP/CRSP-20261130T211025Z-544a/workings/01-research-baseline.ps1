# Financial statement inputs are USD thousands, with outlays entered as positive
# values except where the source cash flow rows use cash-contribution signs.
# Array order: FY2025, FY2024, FY2023, 9M2026, 9M2025.
# CRISPR Therapeutics AG FY2025 10-K pp. F-4 and F-6, and Q3 2026 10-Q pp. 3 and 6.
$ErrorActionPreference = 'Stop'
$financials = [ordered]@{
    Revenue                          = [decimal[]]@(3510, 37314, 371206, 24308, 2646)
    CollaborationRevenue             = [decimal[]]@(0, 35000, 370000, 23323, 0)
    GrantRevenue                     = [decimal[]]@(3510, 2314, 1206, 985, 2646)
    OperatingIncome                  = [decimal[]]@(-664571, -466566, -222538, -377562, -509807)
    NetIncome                        = [decimal[]]@(-581599, -366252, -153610, -325522, -450986)
    OtherIncome                      = [decimal[]]@(86606, 103901, 71816, 53913, 61841)
    ResearchAndDevelopment           = [decimal[]]@(284806, 310236, 387332, 207614, 201280)
    AcquiredResearchExpense          = [decimal[]]@(96253, 0, 0, 14148, 96253)
    GeneralAndAdministrative         = [decimal[]]@(73542, 72977, 76162, 52603, 55143)
    NetCollaborationExpense          = [decimal[]]@(213480, 120667, 130250, 127505, 159777)
    DepreciationAndAmortization      = [decimal[]]@(19479, 19259, 19837, 12837, 13818)
    StockBasedCompensation           = [decimal[]]@(72499, 86567, 81028, 51601, 54423)
    ReceivablesCashContribution      = [decimal[]]@(25000, 175000, -200000, 0, 25000)
    PrepaidsCashContribution         = [decimal[]]@(3337, 5285, 23219, -5267, -515)
    PayablesAndAccrualsContribution  = [decimal[]]@(44894, -27283, -20247, 2294, 40473)
    DeferredRevenueCashContribution  = [decimal[]]@(-397, -1949, 5794, -13225, -2550)
    LeaseNetCashFlowAdjustment       = [decimal[]]@(-5210, -4407, -2461, -4740, -3867)
    OtherLiabilitiesCashContribution = [decimal[]]@(4258, 9624, 110, 3980, -9296)
    OperatingCashFlow                = [decimal[]]@(-345014, -142774, -260375, -282079, -252461)
    CashCapex                        = [decimal[]]@(914, 1901, 9470, 1566, 397)
    CashAcquiredResearch             = [decimal[]]@(25000, 0, 2500, 1648, 25000)
    EquityInvestmentsPurchased       = [decimal[]]@(9700, 23183, 0, 22843, 9700)
    AcquiredResearchShareConsideration = [decimal[]]@(71253, 0, 0, 0, 71253)
    # 10-K Note 9 and 10-Q Note 7. Accrual expense, per disclosed rounded amounts.
    LicensorDisputeExpense           = [decimal[]]@(13000, 0, 0, 3800, 0)
}

# September 30, 2026 balance sheet, notes 3 and 8, and October 30 share count
# from the 10-Q cover. Options, restricted shares and ESPP are September 30.
$cash = [decimal]192027
$currentMarketableSecurities = [decimal]2080521
$longTermMarketableSecurities = [decimal]4021
$restrictedCashTotal = [decimal]8006
$debtFace = [decimal]600000
$debtBook = [decimal]586934
$debtFair = [decimal]629868
$debtGrossCoupon = [decimal]0.017308
$noteSharesPerThousand = [decimal]13.0617
$leaseCurrent = [decimal]18680
$leaseLongTerm = [decimal]174213
$sharesOutstanding = [decimal]97000813
$quarterEndSharesOutstanding = [decimal]96855526
$options = [decimal]6647199
$weightedAverageStrike = [decimal]56.07
$restrictedShares = [decimal]1976199
$esppShares = [decimal]5179

# Vertex 2025 10-K, Items 7 and 8 and Notes B and R. Q3 2026 10-Q, Notes B
# and N. Array order: FY2025, FY2024, 9M2026, 9M2025, Q3 2026, Q3 2025, Q2 2026.
# These inputs are USD millions. The final quarterly sales input is from Q2 10-Q.
$casgevySales = [decimal[]]@(115.8, 10.0, 218.5, 61.5, 99.2, 16.9, 76.4)
$casgevyCommercialLossShare = [decimal[]]@(146.8, 73.5, 68.7, 109.6, 23.8, 43.3)
$casgevyRnDShare = [decimal[]]@(62.2, 31.6, 43.7, 45.4, 13.2, 14.3)
$casgevySignedShare = [decimal]0.40
$casgevyFY25Infusions = [decimal]64
$casgevyFY25Collections = [decimal]147
$casgevyFY25Q4Infusions = [decimal]30

# Bridge a flow using the full prior year plus the new stub minus the old stub.
function Get-TrailingValue([decimal[]]$Values) {
    return ($Values[0] + $Values[3] - $Values[4])
}

if ((Get-TrailingValue ([decimal[]]@(100, 0, 0, 40, 30))) -ne [decimal]110) {
    throw 'Known-answer test failed: 100 + 40 - 30 must be 110.'
}
'Known-answer test passed: 100 + 40 - 30 = 110.'

$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025'
for ($i = 0; $i -lt $periods.Count; $i++) {
    $revenue = $financials.CollaborationRevenue[$i] + $financials.GrantRevenue[$i]
    $expenses = $financials.ResearchAndDevelopment[$i] + $financials.AcquiredResearchExpense[$i] +
        $financials.GeneralAndAdministrative[$i] + $financials.NetCollaborationExpense[$i]
    if ($revenue -ne $financials.Revenue[$i] -or ($revenue - $expenses) -ne $financials.OperatingIncome[$i]) {
        throw "Revenue or operating income does not reconcile for $($periods[$i])."
    }
}

$financials.WorkingCapitalInvestment = [decimal[]]@(0, 0, 0, 0, 0)
$financials.OperatingCashFlowAfterCapexAndAcquiredResearch = [decimal[]]@(0, 0, 0, 0, 0)
$financials.AdjustedOperatingIncomeIllustration = [decimal[]]@(0, 0, 0, 0, 0)
for ($i = 0; $i -lt $periods.Count; $i++) {
    $financials.WorkingCapitalInvestment[$i] = -($financials.ReceivablesCashContribution[$i] +
        $financials.PrepaidsCashContribution[$i] + $financials.PayablesAndAccrualsContribution[$i] +
        $financials.DeferredRevenueCashContribution[$i])
    $financials.OperatingCashFlowAfterCapexAndAcquiredResearch[$i] = $financials.OperatingCashFlow[$i] -
        $financials.CashCapex[$i] - $financials.CashAcquiredResearch[$i]
    $financials.AdjustedOperatingIncomeIllustration[$i] = $financials.OperatingIncome[$i] -
        $financials.CollaborationRevenue[$i] + $financials.AcquiredResearchExpense[$i] +
        $financials.LicensorDisputeExpense[$i]
}

'USD millions. Positive capex, acquired research and working capital investment denote uses of cash.'
$unitsPerMillion = [decimal]1000
$financials.GetEnumerator() | ForEach-Object {
    $values = $_.Value
    [pscustomobject]@{
        Line = $_.Key
        TTM = (Get-TrailingValue $values) / $unitsPerMillion
        FY2025 = $values[0] / $unitsPerMillion
        FY2024 = $values[1] / $unitsPerMillion
        FY2023 = $values[2] / $unitsPerMillion
        NineMonths2026 = $values[3] / $unitsPerMillion
        NineMonths2025 = $values[4] / $unitsPerMillion
    }
} | Format-Table -AutoSize | Out-String -Width 180

$liquidity = $cash + $currentMarketableSecurities + $longTermMarketableSecurities
$awardProxy = $sharesOutstanding + $restrictedShares + $esppShares
$quarterEndAwardProxy = $quarterEndSharesOutstanding + $restrictedShares + $esppShares
$convertShares = $debtFace * $noteSharesPerThousand
[pscustomobject]@{
    CashAndMarketableSecuritiesUSDMillions = $liquidity / $unitsPerMillion
    RestrictedCashUSDMillions = $restrictedCashTotal / $unitsPerMillion
    DebtFaceUSDMillions = $debtFace / $unitsPerMillion
    DebtCarryingUSDMillions = $debtBook / $unitsPerMillion
    DebtFairValueUSDMillions = $debtFair / $unitsPerMillion
    GrossAnnualCouponUSDMillions = $debtFace * $debtGrossCoupon / $unitsPerMillion
    NetLiquidityAtFaceUSDMillions = ($liquidity - $debtFace) / $unitsPerMillion
    NetLiquidityAtDebtFairValueUSDMillions = ($liquidity - $debtFair) / $unitsPerMillion
    OperatingLeaseLiabilitiesUSDMillions = ($leaseCurrent + $leaseLongTerm) / $unitsPerMillion
    BasicShareCount = $sharesOutstanding
    QuarterEndBasicShareCount = $quarterEndSharesOutstanding
    QuarterEndShareCountIncludingRestrictedStockAndESPP = $quarterEndAwardProxy
    LatestBasicPlusQuarterEndRestrictedStockAndESPP = $awardProxy
    OutstandingOptions = $options
    WeightedAverageOptionStrikeUSD = $weightedAverageStrike
    QuarterEndGrossShareCountWithAllReportedEmployeeAwards = $quarterEndAwardProxy + $options
    InitialSharesAtFullNoteConversion = $convertShares
    QuarterEndShareCountWithRestrictedStockESPPAndConversion = $quarterEndAwardProxy + $convertShares
    QuarterEndGrossShareCountWithAllReportedEmployeeAwardsAndConversion = $quarterEndAwardProxy + $options + $convertShares
} | Format-List | Out-String -Width 160

$vertexPeriods = 'FY2025', 'FY2024', '9M2026', '9M2025', 'Q3 2026', 'Q3 2025'
$vertexResults = for ($i = 0; $i -lt $vertexPeriods.Count; $i++) {
    [pscustomobject]@{
        Period = $vertexPeriods[$i]
        CasgevyNetSalesUSDMillions = $casgevySales[$i]
        CrisprCommercialLossShareUSDMillions = $casgevyCommercialLossShare[$i]
        CrisprDevelopmentShareUSDMillions = $casgevyRnDShare[$i]
        ImpliedAdjustedCommercialCostsUSDMillions = $casgevySales[$i] +
            $casgevyCommercialLossShare[$i] / $casgevySignedShare
    }
}
$vertexResults | Format-Table -AutoSize | Out-String -Width 180

[pscustomobject]@{
    CasgevyTTMSalesUSDMillions = $casgevySales[0] + $casgevySales[2] - $casgevySales[3]
    CasgevyNineMonthSalesGrowthPercent = ($casgevySales[2] / $casgevySales[3] - 1) * 100
    CasgevyQ3SalesGrowthPercent = ($casgevySales[4] / $casgevySales[5] - 1) * 100
    CasgevyQ3SequentialSalesGrowthPercent = ($casgevySales[4] / $casgevySales[6] - 1) * 100
    CasgevyFY25NetSalesPerInfusionUSDMillions = $casgevySales[0] / $casgevyFY25Infusions
    CasgevyFY25Q4NetSalesPerInfusionUSDMillions = ($casgevySales[0] - $casgevySales[3]) / $casgevyFY25Q4Infusions
    CasgevyFY25Collections = $casgevyFY25Collections
} | Format-List | Out-String -Width 160
