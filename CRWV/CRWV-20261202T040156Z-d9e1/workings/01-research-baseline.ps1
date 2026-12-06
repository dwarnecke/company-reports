# CoreWeave, Inc. Baseline in USD millions unless stated otherwise.
# Sources: FY2025 Form 10-K (Statements of Operations and Cash Flows, Notes 1, 4, 5),
# Q3 2026 Form 10-Q (same statements, Notes 1, 2, 5, 8, 10, 12, 13),
# FY2025 and Q3 2026 earnings presentations (Capital Expenditures Calculation).
# Each input series is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$series = [ordered]@{
    Revenue                         = [decimal[]](5131, 1915, 229, 8314, 3559)
    CostOfRevenue                   = [decimal[]](1453, 493, 69, 2778, 944)
    TechnologyAndInfrastructure     = [decimal[]](2929, 961, 131, 4805, 1978)
    EBIT                            = [decimal[]](-46, 324, -14, 14, 44)
    NetIncome                       = [decimal[]](-1167, -863, -594, -2075, -715)
    NetInterestExpense              = [decimal[]](1229, 361, 28, 2022, 841)
    DepreciationAndAmortization     = [decimal[]](2454, 863, 103, 4429, 1633)
    StockCompensationExpense        = [decimal[]](630, 31, 15, 478, 473)
    ExpensedResearchAndDevelopment  = [decimal[]](352, 56, 21, 375, 243)
    CashPropertyEquipmentPurchases  = [decimal[]](10309, 8702, 2943, 23558, 6249)
    NoncashPPELiabilitiesDisclosed  = [decimal[]](11151, 893, 482, 11833, 4837)
    OperatingLeaseROUAdditions      = [decimal[]](5836, 2222, 481, 10865, 2323)
    FinanceLeaseROUAdditions        = [decimal[]](343, 142, 0, 432, 0)
    AccountsReceivableCashEffect    = [decimal[]](-2749, -280, -162, -1134, -1253)
    PrepaidAndOtherAssetsCashEffect = [decimal[]](-784, -514, -139, -1053, -516)
    PayablesAndAccrualsCashEffect   = [decimal[]](253, 511, 27, 613, 333)
    DeferredRevenueCashEffect       = [decimal[]](4174, 2049, 1986, 3492, 1402)
    LeaseLiabilityCashEffect        = [decimal[]](-262, -88, -9, -295, -181)
    OperatingCashFlow               = [decimal[]](3058, 2749, 1833, 5638, 1499)
    CashInterestNetOfCapitalized    = [decimal[]](869, 184, 0, 1339, 557)
    CapitalizedInterest             = [decimal[]](182, 159, 41, 230, 98)
    CashAcquisitionsNetAsFiled      = [decimal[]](108, 0, 0, 0, 56)
    CapitalizedSBCDisclosed         = [decimal[]](59, 7, 2, 56, 43)
    FairValueGainLoss               = [decimal[]](27, -756, -534, 0, 27)
}
$managementCapex = [decimal[]](14886, 8335, 30650, 6645) # FY25, FY24, 9M26, 9M25
$grossPPEAdditions = [decimal[]](21061, 9279, 30613, 10354)
$balance = [ordered]@{
    Cash             = [decimal[]](4122, 3127, 1361, 217.147)
    Securities       = [decimal[]](62, 34, 0, 0)
    RestrictedCash   = [decimal[]](2282, 1003, 674, 262.928)
    DebtCarrying     = [decimal[]](46873, 21373, 7926, 1523.254)
    CurrentDebt      = [decimal[]](10572, 6708, 2468, 171.865)
    NetPPE           = [decimal[]](56778, 30557, 11915, 3483.990)
    OperatingLeaseROU = [decimal[]](18922, 8231, 2590, 461.966)
    OpLeaseLiability = [decimal[]](18697, 8195, 2602, 472.442)
    FinLeaseLiability = [decimal[]](649, 254, 92, 4.044)
}
$totalDebtPrincipal = [decimal]47505
$debtMaturities = [decimal[]](2433, 10974, 5479, 4727, 4247, 19645)
$facilityAvailability = [decimal]5653
$revolverAvailability = [decimal]754
$classA = [decimal]465847732
$classB = [decimal]90277992
$optionsMillions = [decimal]23
$rsuAndRsaMillions = [decimal]31
$rsuMillions = [decimal]30
$warrantsMillions = [decimal]4
$optionStrike = [decimal]1.85
$warrantStrike = [decimal]1.5495
$convertibleSharesMillions = [decimal]100
$priorYearCommonMillions = [decimal]502
$preIpoSplitRatio = [decimal]20
$buyback2023SharesPreSplit = [decimal]224155
$buyback2023PricePreSplit = [decimal]143
$buyback2024SharesPreSplit = [decimal]105245
$buyback2024CashDollars = [decimal]1470000
$rpo = [decimal]132300
$rpoPercent = [decimal[]](0.36, 0.38, 0.26)
$quarterRevenue = [decimal]3661
$quarterEBIT = [decimal]207
$quarterInterest = [decimal]846
$quarterCostOfRevenue = [decimal]1183
$quarterTechnologyAndInfrastructure = [decimal]2025
$quarterActivePowerMW = [decimal]1700
$priorQuarterRevenue = [decimal]1365
$priorQuarterEBIT = [decimal]52
$ipoCatchUpSBC = [decimal]177
$weightsBiasesDealCosts = [decimal]29
$interestExpense2025 = [decimal]1229
$nineMonthCashVIE = [decimal]960
$nineMonthStrategicInvestments = [decimal]173
$fy2022 = [ordered]@{
    Revenue = [decimal]15.830; EBIT = [decimal]-22.880; NetIncome = [decimal]-31.055
    DepreciationAndAmortization = [decimal]11.695; SBC = [decimal]1.490
    CashCapex = [decimal]72.404; OperatingCashFlow = [decimal]0.910
    Receivables = [decimal]-1.893; PrepaidCurrent = [decimal]-1.047
    OtherNoncurrentAssets = [decimal]0.087; Payables = [decimal]1.404
    DeferredRevenue = [decimal]9.354
}

$ErrorActionPreference = 'Stop'
$discountDenominator = [decimal]1
foreach ($year in 1..2) {
    $discountDenominator *= [decimal]1.10
}
if (([decimal]121 / $discountDenominator) -ne [decimal]100) {
    throw 'Decimal check failed.'
}

$periods = 'TTM', 'FY2025', 'FY2024', 'FY2023'
$results = foreach ($period in $periods) {
    $row = [ordered]@{ Period = $period }
    foreach ($name in $series.Keys) {
        $amount = $series[$name]
        $row[$name] = switch ($period) {
            TTM    { $amount[0] + $amount[3] - $amount[4] }
            FY2025 { $amount[0] }
            FY2024 { $amount[1] }
            FY2023 { $amount[2] }
        }
    }
    $coreWorkingCapital = $row.AccountsReceivableCashEffect +
        $row.PrepaidAndOtherAssetsCashEffect + $row.PayablesAndAccrualsCashEffect
    $row.WorkingCapitalInvestmentExDeferredRevenue = -$coreWorkingCapital
    $row.WorkingCapitalInvestmentInclDeferredRevenue =
        -($coreWorkingCapital + $row.DeferredRevenueCashEffect)
    $row.CashFlowLessCashCapex = $row.OperatingCashFlow - $row.CashPropertyEquipmentPurchases
    $row.CashFlowLessDefRevChangeAndCapex =
        $row.CashFlowLessCashCapex - $row.DeferredRevenueCashEffect
    $row.EBITMarginPct = [decimal]100 * $row.EBIT / $row.Revenue
    $row.EBITInterestCoverage = $row.EBIT / $row.NetInterestExpense
    $row.EBITDAInterestCoverage =
        ($row.EBIT + $row.DepreciationAndAmortization) / $row.NetInterestExpense
    $index = [array]::IndexOf($periods, $period)
    foreach ($name in $balance.Keys) {
        $row[$name] = $balance[$name][$index]
    }
    $operatingAssets = $row.NetPPE + $row.OperatingLeaseROU
    $row.EBITToEndingPPEAndOperatingROUPct = [decimal]100 * $row.EBIT / $operatingAssets
    $row.SalesToEndingPPEAndOperatingROU = $row.Revenue / $operatingAssets
    [pscustomobject]$row
}
foreach ($name in $results[0].PSObject.Properties.Name) {
    $values = foreach ($result in $results) {
        if ($name -eq 'Period') { $result.Period }
        else { '{0:0.###}' -f $result.$name }
    }
    '{0,-48} {1,10} {2,10} {3,10} {4,10}' -f $name, $values[0], $values[1], $values[2], $values[3]
}

$fy2022.WorkingCapitalInvestmentInclDeferredRevenue = -($fy2022.Receivables +
    $fy2022.PrepaidCurrent + $fy2022.OtherNoncurrentAssets + $fy2022.Payables + $fy2022.DeferredRevenue)
$fy2022
$basicSharesMillions = ($classA + $classB) / [decimal]1000000
$grossShareProxy = $basicSharesMillions + $optionsMillions + $rsuAndRsaMillions + $warrantsMillions
$maturityTotal = [decimal]0
foreach ($amount in $debtMaturities) { $maturityTotal += $amount }
if ($maturityTotal -ne $totalDebtPrincipal) { throw 'Debt maturity total differs from principal.' }
[pscustomobject][ordered]@{
    ManagementCapexTTM = $managementCapex[0] + $managementCapex[2] - $managementCapex[3]
    GrossPPEAdditionsTTM = $grossPPEAdditions[0] + $grossPPEAdditions[2] - $grossPPEAdditions[3]
    BasicSharesMillions = $basicSharesMillions
    ShareGrowthFromFY2025Pct = [decimal]100 * ($basicSharesMillions / $priorYearCommonMillions - 1)
    GrossSharesBeforeConvertiblesMillions = $grossShareProxy
    GrossSharesIfRSAsAlreadyInBasicMillions =
        $basicSharesMillions + $optionsMillions + $rsuMillions + $warrantsMillions
    GrossSharesWithConvertiblesMillions = $grossShareProxy + $convertibleSharesMillions
    GrossOptionAndWarrantProceeds = $optionsMillions * $optionStrike + $warrantsMillions * $warrantStrike
    Buyback2023SplitAdjustedShares = $buyback2023SharesPreSplit * $preIpoSplitRatio
    Buyback2023SplitAdjustedPrice = $buyback2023PricePreSplit / $preIpoSplitRatio
    Buyback2024SplitAdjustedShares = $buyback2024SharesPreSplit * $preIpoSplitRatio
    Buyback2024SplitAdjustedPrice = $buyback2024CashDollars / ($buyback2024SharesPreSplit * $preIpoSplitRatio)
    CashPlusSecurities = $balance.Cash[0] + $balance.Securities[0]
    CashPlusSecuritiesAndRevolver = $balance.Cash[0] + $balance.Securities[0] + $revolverAvailability
    ReportedLiquidity = $balance.Cash[0] + $balance.Securities[0] + $facilityAvailability
    FacilityAvailabilityExRevolver = $facilityAvailability - $revolverAvailability
    PrincipalNetOfCashAndSecurities = $totalDebtPrincipal - $balance.Cash[0] - $balance.Securities[0]
    RPOByReportingWindow = ($rpoPercent | ForEach-Object { $rpo * $_ }) -join ', '
    QuarterEBITCoverage = $quarterEBIT / $quarterInterest
    Q3EBITMarginPct = [decimal]100 * $quarterEBIT / $quarterRevenue
    PriorQ3EBITMarginPct = [decimal]100 * $priorQuarterEBIT / $priorQuarterRevenue
    AnnualizedQuarterRevenuePerEndMW = 4 * $quarterRevenue / $quarterActivePowerMW
    AnnualizedQuarterCostOfRevenuePerEndMW = 4 * $quarterCostOfRevenue / $quarterActivePowerMW
    AnnualizedQuarterTechAndInfrastructurePerEndMW =
        4 * $quarterTechnologyAndInfrastructure / $quarterActivePowerMW
    FY2025EBITBeforeIdentifiedIPOAndDealCosts = $series.EBIT[0] + $ipoCatchUpSBC + $weightsBiasesDealCosts
    FY2025EBITCoverageBeforeIdentifiedIPOAndDealCosts =
        ($series.EBIT[0] + $ipoCatchUpSBC + $weightsBiasesDealCosts) / $interestExpense2025
    NineMonthCashJVAndStrategicInvestments = $nineMonthCashVIE + $nineMonthStrategicInvestments
} | Format-List

