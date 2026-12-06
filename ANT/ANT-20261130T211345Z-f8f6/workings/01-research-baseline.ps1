$ErrorActionPreference = 'Stop'

# Anthropic final IPO prospectus of November 18, 2026, F-7, F-12, and Notes 2, 6, 8 and 15.
# Input order: FY2023, FY2024, FY2025, 9M2025, 9M2026. All financial inputs are USD millions.
$inputs = [ordered]@{
    Revenue = @(41, 386, 4585, 2545, 33242)
    OperatingIncome = @(-551, -2980, -8060, -5224, -1260)
    NetIncome = @(-1531, -8309, -41965, -25107, -104039)
    ComputeInfrastructure = @(433, 2522, 7326, 4381, 18808)
    CostOfRevenue = @(26, 752, 2773, 1796, 4812)
    ResearchExpense = @(422, 2275, 6338, 3594, 19240)
    DepreciationAmortization = @(3, 21, 40, 24, 250)
    PropertyEquipmentPurchases = @(2, 15, 131, 111, 925)
    LeaseEquipmentPrepayments = @(0, 0, 54, 51, 1955)
    FinanceLeasePrincipal = @(0, 0, 0, 0, 88)
    NoncashFinanceLeaseAssetAdditions = @(0, 0, 0, 0, 1759)
    NoncashOperatingLeaseAssetAdditions = @(38, 8, 82, 24, 2700)
    OtherInvestingCashOutflow = @(0, 7, 23, 23, 248)
    DisclosedAcquisitionConsideration = @(0, 0, 171, 0, 589)
    EquityIssuedForAcquisitions = @(0, 0, 136, 0, 557)
    AcquiredIntangibleAmortization = @(0, 3, 13, 8, 50)
    CashFlowSbc = @(29, 192, 1158, 584, 3255)
    OperatingSbc = @(29, 192, 1165, 591, 3255)
    ReceivablesCashChange = @(-10, -90, -834, -500, -7076)
    PrepaidsOtherAssetsCashChange = @(-1253, -3190, 1771, 779, 1435)
    PayablesAccrualsOtherCashChange = @(84, 222, 2079, 1867, 4377)
    DeferredRevenueCashChange = @(7, 21, 241, 194, 1702)
    LeaseLiabilitiesCashChange = @(-1, 0, 13, 24, -11)
    OperatingCashFlow = @(-1627, -5692, -2637, -2024, 6569)
    BartzCharge = @(0, 0, 1500, 1500, 0)
    NoncashDonationCharge = @(0, 0, 541, 0, 2086)
    NotesDerivativesSafesFairValueLoss = @(1045, 5434, 34308, 20107, 94324)
    OtherMarkToMarketLoss = @(0, 0, 3, 0, 10277)
    CompanyAdjustedOperatingIncome = @(-522, -2788, -4854, -3133, 4081)
    CompanyAdjustedNetIncome = @(-457, -2683, -4455, -2911, 5591)
}

# Other operating inputs from MD&A and Note 3. These disclosures are rounded.
$nineMonthDisallowedRevenueShare = [decimal[]]@(0.05, 0.07)
$largeCustomerRevenue = [decimal]26100
$largeCustomerCountFloor = [decimal]11900
$otherCustomerCount = [decimal]40000000
$remainingPerformanceObligations = [decimal]13800
$nextTwelveMonthRpoShare = [decimal]0.75
$q2Revenue = [decimal]11555
$q3Revenue = [decimal]16956
$q2OperatingIncome = [decimal]974
$q3OperatingIncome = [decimal]-567
$q2ComputeInfrastructure = [decimal]5558
$q3ComputeInfrastructure = [decimal]9863

# Validate decimal arithmetic on a hand-worked roll-forward before computing the baseline.
if (([decimal]10.25 + [decimal]5.75 - [decimal]3.25) -ne [decimal]12.75) {
    throw 'Decimal roll-forward check failed.'
}

$periods = 'FY2023', 'FY2024', 'FY2025', 'NineMonths2025', 'NineMonths2026', 'TTM'
$data = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $values = [decimal[]]$inputs[$line]
    $trailing = $values[2] + $values[4] - $values[3]
    $data[$line] = $values + $trailing
}

$rows = foreach ($i in 0..5) {
    $revenue = $data.Revenue[$i]
    $cashCapex = $data.PropertyEquipmentPurchases[$i] + $data.LeaseEquipmentPrepayments[$i]
    $wcCashChange = $data.ReceivablesCashChange[$i] + $data.PrepaidsOtherAssetsCashChange[$i] +
        $data.PayablesAccrualsOtherCashChange[$i] + $data.DeferredRevenueCashChange[$i]
    $grossProfit = $revenue - $data.CostOfRevenue[$i]
    $opIncome = $data.OperatingIncome[$i]
    $result = [ordered]@{ Period = $periods[$i] }
    foreach ($line in $data.Keys) { $result[$line] = $data[$line][$i] }
    $result.CashCapexIncludingLeaseAndEquipmentPrepayments = $cashCapex
    $result.WorkingCapitalInvestmentExcludingLeases = -$wcCashChange
    $result.WorkingCapitalInvestmentIncludingLeaseChanges = -($wcCashChange + $data.LeaseLiabilitiesCashChange[$i])
    $result.GrossProfit = $grossProfit
    $result.GrossMarginPercent = [decimal]100 * $grossProfit / $revenue
    $result.ComputePercentOfRevenue = [decimal]100 * $data.ComputeInfrastructure[$i] / $revenue
    $result.OperatingMarginPercent = [decimal]100 * $opIncome / $revenue
    $result.OperatingIncomeExcludingBartz = $opIncome + $data.BartzCharge[$i]
    $result.OperatingCashLessCashCapex = $data.OperatingCashFlow[$i] - $cashCapex
    $result.OperatingCashLessCashCapexAndFinanceLeasePrincipal = $result.OperatingCashLessCashCapex - $data.FinanceLeasePrincipal[$i]
    [pscustomobject]$result
}

$rows | ConvertTo-Csv -NoTypeInformation
$ttmRevenue = $data.Revenue[5]
[pscustomobject][ordered]@{
    Fiscal2025GrowthPercent = [decimal]100 * ($data.Revenue[2] / $data.Revenue[1] - [decimal]1)
    NineMonthGrowthPercent = [decimal]100 * ($data.Revenue[4] / $data.Revenue[3] - [decimal]1)
    Q3SequentialGrowthPercent = [decimal]100 * ($q3Revenue / $q2Revenue - [decimal]1)
    Q2OperatingMarginPercent = [decimal]100 * $q2OperatingIncome / $q2Revenue
    Q3OperatingMarginPercent = [decimal]100 * $q3OperatingIncome / $q3Revenue
    Q2ComputePercentOfRevenue = [decimal]100 * $q2ComputeInfrastructure / $q2Revenue
    Q3ComputePercentOfRevenue = [decimal]100 * $q3ComputeInfrastructure / $q3Revenue
    NineMonthIdentifiedPolicyViolationRevenueLow = $data.Revenue[4] * $nineMonthDisallowedRevenueShare[0]
    NineMonthIdentifiedPolicyViolationRevenueHigh = $data.Revenue[4] * $nineMonthDisallowedRevenueShare[1]
    ApproximateUpperBoundLargeCustomerRevenuePerCustomerUsd = $largeCustomerRevenue * [decimal]1000000 / $largeCustomerCountFloor
    ApproximateOtherCustomerRevenuePerCustomerUsd = ($ttmRevenue - $largeCustomerRevenue) * [decimal]1000000 / $otherCustomerCount
    RpoExpectedWithinTwelveMonths = $remainingPerformanceObligations * $nextTwelveMonthRpoShare
} | Format-List
