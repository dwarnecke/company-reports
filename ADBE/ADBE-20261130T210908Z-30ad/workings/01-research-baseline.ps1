$ErrorActionPreference = 'Stop'

# USD millions unless identified as percentages or millions of shares.
# Array columns: FY2025, FY2024, FY2023, 9M FY2026, 9M FY2025.
# Adobe FY2025 Form 10-K pp. 48, 51 and FY2026 Q3 Form 10-Q pp. 4, 8.
$inputs = [ordered]@{
    Revenue = [decimal[]]@(23769, 21505, 19409, 19776, 17575)
    SubscriptionRevenue = [decimal[]]@(22904, 20521, 18284, 19196, 16915)
    SubscriptionCost = [decimal[]]@(2027, 1799, 1822, 1759, 1505)
    GrossProfit = [decimal[]]@(21218, 19147, 17055, 17634, 15673)
    ResearchAndDevelopment = [decimal[]]@(4294, 3944, 3473, 3596, 3196)
    OperatingIncome = [decimal[]]@(8706, 6741, 6650, 7010, 6445)
    PretaxIncome = [decimal[]]@(8734, 6931, 6799, 7017, 6470)
    IncomeTaxProvision = [decimal[]]@(1604, 1371, 1371, 1589, 1196)
    NetIncome = [decimal[]]@(7130, 5560, 5428, 5428, 5274)
    DepreciationAmortizationAccretion = [decimal[]]@(818, 857, 872, 582, 634)
    OtherIntangiblesAmortization = [decimal[]]@(310, 336, 375, 159, 248) # 10-K Note 8 and 10-Q Note 7
    StockBasedCompensation = [decimal[]]@(1942, 1833, 1718, 1582, 1453)
    TradeReceivablesCashEffect = [decimal[]]@(-275, 143, -159, 278, -25)
    PrepaidsAndOtherAssetsCashEffect = [decimal[]]@(-90, -616, -818, -497, -157)
    TradePayablesCashEffect = [decimal[]]@(64, 44, -49, 67, -23)
    AccruedExpensesAndOtherLiabilitiesCashEffect = [decimal[]]@(180, 196, 146, -196, -195)
    DeferredRevenueCashEffect = [decimal[]]@(771, 309, 536, 71, 275)
    IncomeTaxPayableCashEffectExcludedFromWorkingCapital = [decimal[]]@(-45, 68, -11, 3, -11)
    OperatingCashFlow = [decimal[]]@(10031, 8056, 7302, 7646, 6871)
    PropertyAndEquipmentPurchases = [decimal[]]@(179, 183, 360, 180, 145)
    AcquisitionsNetOfAcquiredCash = [decimal[]]@(17, 0, 0, 1560, 17)
    LongTermInvestmentsIntangiblesOtherPurchases = [decimal[]]@(134, 108, 53, 80, 216)
    RepurchasesCashPaid = [decimal[]]@(11281, 9500, 4400, 6821, 8807)
}
$workingCapitalLines = @(
    'TradeReceivablesCashEffect'
    'PrepaidsAndOtherAssetsCashEffect'
    'TradePayablesCashEffect'
    'AccruedExpensesAndOtherLiabilitiesCashEffect'
    'DeferredRevenueCashEffect'
)
$adjustmentsFY2024 = [decimal[]]@(1000, 78) # Figma fee and lease impairment
$adjustmentsTTM = [decimal[]]@(92, 70, 25) # Legal, goodwill, acquisition costs, Q3 10-Q Note 15
$cash = [decimal]4359
$shortTermInvestments = [decimal]1280
$operatingLeaseLiability = [decimal[]]@(89, 310)
$notePrincipal = [decimal[]]@(850, 500, 800, 750, 700, 1300, 750, 500)
$noteCurrentCarrying = [decimal]1349
$noteLongTermCarrying = [decimal]4766
$commercialPaperPrincipal = [decimal]250
$commercialPaperCarrying = [decimal]248
$outstandingOnSeptember18 = [decimal]389.2
$q3PotentialDilutiveShares = [decimal]0.5 # Form 10-Q Note 12
$q4ManagementDilutedShareAssumption = [decimal]389
$q3SubscriptionRev = [decimal[]]@(6582, 5791)
$q3SubscriptionCost = [decimal[]]@(633, 510)
$annualSegmentRevenue = [decimal[]]@(17649, 5864, 256)
$annualSegmentGrossProfit = [decimal[]]@(16808, 4239, 171)
$annualSegmentSubscription = [decimal[]]@(17389, 5409, 106)
$q3Arr = [decimal[]]@(27.50, 24.74)
$q3AiFirstArrLowerBound = [decimal]0.650
$customerGroupSubscription = [ordered]@{
    # FY2025, FY2024, FY2023, 9M FY2026, 9M FY2025
    CreativeAndMarketingProfessionals = [decimal[]]@(16303, 14749, 13425, 13577, 12058)
    BusinessProfessionalsAndConsumers = [decimal[]]@(6495, 5662, 4744, 5540, 4777)
}
$fy25Q3AndQ4Rpo = [decimal[]]@(20.44, 22.52)
$fy26Q3Rpo = [decimal]22.16
$fy26Q3CurrentRpoShare = [decimal]0.67

if (([decimal]100 / ([decimal]1.25 * [decimal]1.25)) -ne [decimal]64) {
    throw 'Decimal arithmetic check failed.'
}

$inputs['OperatingWorkingCapitalInvestment'] = [decimal[]]@(0, 0, 0, 0, 0)
foreach ($line in $workingCapitalLines) {
    for ($i = 0; $i -lt 5; $i++) {
        $inputs['OperatingWorkingCapitalInvestment'][$i] -= $inputs[$line][$i]
    }
}

$results = [ordered]@{}
foreach ($entry in $inputs.GetEnumerator()) {
    $values = $entry.Value
    $results[$entry.Key] = [decimal[]]@(($values[0] + $values[3] - $values[4]), $values[0], $values[1], $values[2])
}
$results['OperatingMarginPct'] = [decimal[]]@(0, 0, 0, 0)
$results['EffectiveTaxRatePct'] = [decimal[]]@(0, 0, 0, 0)
$results['SubscriptionGrossMarginPct'] = [decimal[]]@(0, 0, 0, 0)
$results['SubscriptionRevenuePct'] = [decimal[]]@(0, 0, 0, 0)
$results['OperatingCashFlowLessPropertyAndEquipment'] = [decimal[]]@(0, 0, 0, 0)
for ($i = 0; $i -lt 4; $i++) {
    $results['OperatingMarginPct'][$i] = 100 * $results.OperatingIncome[$i] / $results.Revenue[$i]
    $results['EffectiveTaxRatePct'][$i] = 100 * $results.IncomeTaxProvision[$i] / $results.PretaxIncome[$i]
    $results['SubscriptionGrossMarginPct'][$i] = 100 * (1 - $results.SubscriptionCost[$i] / $results.SubscriptionRevenue[$i])
    $results['SubscriptionRevenuePct'][$i] = 100 * $results.SubscriptionRevenue[$i] / $results.Revenue[$i]
    $results['OperatingCashFlowLessPropertyAndEquipment'][$i] = $results.OperatingCashFlow[$i] - $results.PropertyAndEquipmentPurchases[$i]
}

'USD millions unless labeled otherwise. Decimal arithmetic check: 64'
'Line | TTM | FY2025 | FY2024 | FY2023 | 9M FY2026 input | 9M FY2025 input'
foreach ($entry in $results.GetEnumerator()) {
    $formatted = foreach ($value in $entry.Value) { $value.ToString('0.##') }
    $nineMonthInputs = ''
    if ($inputs.Contains($entry.Key)) {
        $nineMonthInputs = ' | {0} | {1}' -f $inputs[$entry.Key][3], $inputs[$entry.Key][4]
    }
    '{0} | {1}{2}' -f $entry.Key, ($formatted -join ' | '), $nineMonthInputs
}

$fy24Adjusted = $results.OperatingIncome[2] + $adjustmentsFY2024[0] + $adjustmentsFY2024[1]
$ttmAdjusted = $results.OperatingIncome[0] + $adjustmentsTTM[0] + $adjustmentsTTM[1] + $adjustmentsTTM[2]
$grossDebtPar = $commercialPaperPrincipal
foreach ($principal in $notePrincipal) { $grossDebtPar += $principal }
$carryingDebt = $noteCurrentCarrying + $noteLongTermCarrying + $commercialPaperCarrying
'FY2024 operating income plus identified fee and impairment, before offsets: {0}' -f $fy24Adjusted
'FY2024 operating cash flow plus Figma fee: {0}' -f ($results.OperatingCashFlow[2] + $adjustmentsFY2024[0])
'FY2024 net income plus nondeductible Figma fee: {0}' -f ($results.NetIncome[2] + $adjustmentsFY2024[0])
'TTM operating income plus disclosed FY2026 legal, impairment and deal costs: {0}' -f $ttmAdjusted
'TTM margin on the preceding basis: {0:0.00}%' -f (100 * $ttmAdjusted / $results.Revenue[0])
'Cash plus short-term investments: {0}' -f ($cash + $shortTermInvestments)
'Debt principal / carrying value / net principal after cash and short-term investments: {0} / {1} / {2}' -f $grossDebtPar, $carryingDebt, ($grossDebtPar - $cash - $shortTermInvestments)
'Operating lease liabilities: {0}' -f ($operatingLeaseLiability[0] + $operatingLeaseLiability[1])
'Diluted share corroboration, millions. September cover count plus Q3 observed dilution: {0}. Q4 management average assumption: {1}' -f ($outstandingOnSeptember18 + $q3PotentialDilutiveShares), $q4ManagementDilutedShareAssumption
'Q3 subscription gross margin, FY2026 / FY2025: {0:0.00}% / {1:0.00}%' -f (100 * (1 - $q3SubscriptionCost[0] / $q3SubscriptionRev[0])), (100 * (1 - $q3SubscriptionCost[1] / $q3SubscriptionRev[1]))
'FY2025 segment gross margins (legacy reporting):'
for ($i = 0; $i -lt $annualSegmentRevenue.Count; $i++) {
    '  Gross margin {0:0.00}%, subscription share {1:0.00}%' -f (100 * $annualSegmentGrossProfit[$i] / $annualSegmentRevenue[$i]), (100 * $annualSegmentSubscription[$i] / $annualSegmentRevenue[$i])
}
'Q3 Adobe ARR growth, at company comparison currency rates: {0:0.00}%' -f (100 * ($q3Arr[0] / $q3Arr[1] - 1))
'Q3 Adobe AI-first ARR share, lower bound using disclosed amounts: {0:0.00}%' -f (100 * $q3AiFirstArrLowerBound / $q3Arr[0])
foreach ($entry in $customerGroupSubscription.GetEnumerator()) {
    $values = $entry.Value
    $ttm = $values[0] + $values[3] - $values[4]
    '{0}: TTM subscription revenue {1}; 9M year-over-year growth {2:0.00}%' -f $entry.Key, $ttm, (100 * ($values[3] / $values[4] - 1))
}
'Q3 RPO growth year over year / change from FY2025 close: {0:0.00}% / {1:0.00}%' -f (100 * ($fy26Q3Rpo / $fy25Q3AndQ4Rpo[0] - 1)), (100 * ($fy26Q3Rpo / $fy25Q3AndQ4Rpo[1] - 1))
'Approximate Q3 FY2026 current RPO, USD billions: {0:0.00}' -f ($fy26Q3Rpo * $fy26Q3CurrentRpoShare)
