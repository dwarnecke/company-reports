$ErrorActionPreference = 'Stop'

# All filing inputs below are USD thousands, except the share bridge, which is in shares.
# Period order is FY2025, nine months FY2026, nine months FY2025, FY2024, FY2023.
# Sources: Synopsys FY2025 10-K, Item 8, and July 2026 10-Q, Part I, Item 1.
$filingInputs = [ordered]@{
    Revenue = @(7054178, 7161605, 4799318, 6127436, 5318014)
    TimeBasedProducts = @(3489609, 2899957, 2548928, 3224299, 3016256)
    UpfrontProducts = @(2010602, 1953005, 1395204, 1802222, 1400125)
    MaintenanceAndService = @(1553967, 2308643, 855186, 1100915, 901633)
    OperatingIncome = @(914927, 680963, 793534, 1355711, 1273239)
    NetIncomeConsolidated = @(1333251, 627290, 884798, 2235810, 1218125)
    NetIncomeAttributed = @(1332220, 627863, 883524, 2263380, 1229888)
    ContinuingNetIncomeAttributed = @(1336120, 627863, 887424, 1441710, 1227045)
    DepreciationAndAmortization = @(660430, 1362021, 211307, 295065, 247120)
    AcquiredIntangiblesAmortization = @(504383, 1210292, 99193, 124234, 54576)
    CapitalExpenditures = @(169454, 156089, 134908, 139500, 189618)
    StockBasedCompensation = @(893294, 712631, 655909, 692316, 563292)
    ContinuingStockBasedCompensation = @(893294, 712631, 655909, 657935, 513094)
    RAndDExpense = @(2479338, 2134849, 1732496, 2082360, 1849935)
    AccountsReceivableCashEffect = @(-174140, 165337, -27989, -103460, -178432)
    InventoryCashEffect = @(-22517, -133944, -34068, -51449, -123752)
    PrepaidAndOtherCurrentCashEffect = @(66918, -70709, 120348, -410432, -106396)
    PayablesAndAccrualsCashEffect = @(-13487, 90610, 31384, 187564, 170496)
    DeferredRevenueCashEffect = @(235261, 116166, -19932, 8641, -113435)
    OtherLongTermAssetsCashEffect = @(-481376, -125304, -427793, -168255, -100618)
    ContractCostAmortization = @(53237, 70835, 38920, 73587, 82190)
    AcquisitionsNetOfCashAcquired = @(16681257, 0, 16681257, 156947, 297692)
    CapitalizedSoftwareDevelopment = @(0, 0, 0, 0, 2204)
    StrategicInvestmentPurchases = @(4100, 1402, 4086, 1293, 435)
    DivestitureProceedsNetOfCashDivested = @(746550, 440022, 142546, 1446578, 0)
    OperatingCashFlow = @(1518608, 2298603, 878870, 1407029, 1703274)
    Restructuring = @(0, 236340, 0, 0, 53091)
    AcquisitionDivestitureOperatingAdjustments = @(254755, 62091, 218680, 138733, 13831)
    DeferredCompensationOperatingAdjustment = @(65492, 41471, 42949, 85446, 20196)
    InterestExpense = @(446729, 429313, 251977, 36829, 2703)
    DesignAutomationRevenue = @(5302340, 5826565, 3454617, 4221122, 3775288)
    DesignAutomationAdjustedOperatingIncome = @(2213526, 2641618, 1447181, 1631885, 1413926)
    DesignIPRevenue = @(1751838, 1335040, 1344701, 1906314, 1542726)
    DesignIPAdjustedOperatingIncome = @(419325, 302170, 363084, 730174, 514101)
}

$basicSharesAugust24 = [decimal]191636646
$julyQuarterIncrementalDilution = [decimal]783000
$octoberInitialRepurchaseShares = [decimal]1735000
$julyCashAndShortTermInvestments = [decimal]3607669
$julyDebtPrincipal = [decimal]10110449
$julyDebtCarryingAmount = [decimal]10037360
$octoberRepurchaseCash = [decimal]1000000
$ansysRevenueFY2025 = [decimal]756600
$ansysIncrementalRevenueNineMonthsFY2026 = [decimal]2200000
$quarterRevenueFY2026 = [decimal]2476822
$quarterRevenueFY2025 = [decimal]1739737
$ansysIncrementalRevenueQuarterFY2026 = [decimal]622200
$proFormaRevenueFY2025 = [decimal]8920890
$proFormaRevenueFY2024 = [decimal]8450296
$proFormaRevenuePriorNineMonths = [decimal]6666029
$proFormaRevenuePriorQuarter = [decimal]2290354
$quarterEdaShareFY2026 = [decimal]'0.518'
$quarterEdaShareFY2025 = [decimal]'0.680'
$quarterAnsysShareFY2026 = [decimal]'0.287'
$edaShareFY2025 = [decimal]'0.620'
$edaShareNineMonthsFY2026 = [decimal]'0.495'
$edaShareNineMonthsFY2025 = [decimal]'0.674'
$ansysShareNineMonthsFY2026 = [decimal]'0.314'
$ansysShareNineMonthsFY2025 = [decimal]'0.019'
$reportedChinaRevenueFY2025 = [decimal]814324
$reportedChinaRevenueNineMonthsFY2026 = [decimal]706951
$reportedChinaRevenueNineMonthsFY2025 = [decimal]578742

# Additional cycle reference from Synopsys FY2024 10-K, Item 8, in USD thousands.
$fy2022Inputs = [ordered]@{
    Revenue = 4615714
    OperatingIncome = 1148714
    NetIncomeConsolidated = 978436
    NetIncomeAttributed = 984594
    ContinuingNetIncomeAttributed = 970225
    DepreciationAndAmortization = 228405
    CapitalExpenditures = 136589
    StockBasedCompensation = 459029
    RAndDExpense = 1589846
    AccountsReceivableCashEffect = -251390
    InventoryCashEffect = 1320
    PrepaidAndOtherCurrentCashEffect = -89983
    PayablesAndAccrualsCashEffect = -34066
    DeferredRevenueCashEffect = 414251
    OtherLongTermAssetsCashEffect = -15283
    AcquisitionsNetOfCashAcquired = 422374
    CapitalizedSoftwareDevelopment = 2493
    StrategicInvestmentPurchases = 7000
    OperatingCashFlow = 1738900
}

function Get-TrailingTwelveMonths([decimal]$fullYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fullYear + $currentYtd - $priorYtd
}

if ((Get-TrailingTwelveMonths 100 85 70) -ne [decimal]115) {
    throw 'Known trailing-twelve-month calculation failed.'
}

$filingInputs['WorkingCapitalInvestment'] = @(0) * 5
$filingInputs['WorkingCapitalAndOtherLongTermAssetsInvestment'] = @(0) * 5
$filingInputs['ReportedCashFlowLessCapex'] = @(0) * 5
$filingInputs['UnallocatedOperatingExpenses'] = @(0) * 5
for ($i = 0; $i -lt 5; $i++) {
    $workingCapitalCashEffect = [decimal]$filingInputs.AccountsReceivableCashEffect[$i]
    $workingCapitalCashEffect += [decimal]$filingInputs.InventoryCashEffect[$i]
    $workingCapitalCashEffect += [decimal]$filingInputs.PrepaidAndOtherCurrentCashEffect[$i]
    $workingCapitalCashEffect += [decimal]$filingInputs.PayablesAndAccrualsCashEffect[$i]
    $workingCapitalCashEffect += [decimal]$filingInputs.DeferredRevenueCashEffect[$i]
    $filingInputs.WorkingCapitalInvestment[$i] = -$workingCapitalCashEffect
    $filingInputs.WorkingCapitalAndOtherLongTermAssetsInvestment[$i] = -$workingCapitalCashEffect - [decimal]$filingInputs.OtherLongTermAssetsCashEffect[$i]
    $filingInputs.ReportedCashFlowLessCapex[$i] = [decimal]$filingInputs.OperatingCashFlow[$i] - [decimal]$filingInputs.CapitalExpenditures[$i]
    $filingInputs.UnallocatedOperatingExpenses[$i] = [decimal]$filingInputs.DesignAutomationAdjustedOperatingIncome[$i] + [decimal]$filingInputs.DesignIPAdjustedOperatingIncome[$i] - [decimal]$filingInputs.OperatingIncome[$i]

    $segmentRevenue = [decimal]$filingInputs.DesignAutomationRevenue[$i] + [decimal]$filingInputs.DesignIPRevenue[$i]
    if ($segmentRevenue -ne [decimal]$filingInputs.Revenue[$i]) {
        throw "Segment revenue does not reconcile in input column $i."
    }
    $unallocatedSum = [decimal]$filingInputs.AcquiredIntangiblesAmortization[$i] + [decimal]$filingInputs.ContinuingStockBasedCompensation[$i]
    $unallocatedSum += [decimal]$filingInputs.Restructuring[$i] + [decimal]$filingInputs.AcquisitionDivestitureOperatingAdjustments[$i] + [decimal]$filingInputs.DeferredCompensationOperatingAdjustment[$i]
    if ($unallocatedSum -ne $filingInputs.UnallocatedOperatingExpenses[$i]) {
        throw "Unallocated operating expenses do not reconcile in input column $i."
    }
}

Write-Output 'Known check: 100 + 85 - 70 = 115.'
Write-Output 'Historical baseline, USD million except where noted.'
$rows = foreach ($entry in $filingInputs.GetEnumerator()) {
    [decimal[]]$values = $entry.Value
    [pscustomobject]@{
        Line = $entry.Key
        TTM = (Get-TrailingTwelveMonths $values[0] $values[1] $values[2]) / 1000
        FY2025 = $values[0] / 1000
        FY2024 = $values[3] / 1000
        FY2023 = $values[4] / 1000
        NineMonthsFY2026 = $values[1] / 1000
        NineMonthsFY2025 = $values[2] / 1000
    }
}
$rows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

$fy2022WorkingCapitalCashEffect = [decimal]$fy2022Inputs.AccountsReceivableCashEffect + [decimal]$fy2022Inputs.InventoryCashEffect
$fy2022WorkingCapitalCashEffect += [decimal]$fy2022Inputs.PrepaidAndOtherCurrentCashEffect + [decimal]$fy2022Inputs.PayablesAndAccrualsCashEffect + [decimal]$fy2022Inputs.DeferredRevenueCashEffect
$fy2022Inputs['WorkingCapitalInvestment'] = -$fy2022WorkingCapitalCashEffect
$fy2022Inputs['WorkingCapitalAndOtherLongTermAssetsInvestment'] = -$fy2022WorkingCapitalCashEffect - [decimal]$fy2022Inputs.OtherLongTermAssetsCashEffect
Write-Output 'FY2022 supplemental history (USD million).'
$fy2022Rows = foreach ($entry in $fy2022Inputs.GetEnumerator()) {
    [pscustomobject]@{ Line = $entry.Key; FY2022 = [decimal]$entry.Value / 1000 }
}
$fy2022Rows | Format-Table -AutoSize | Out-String -Width 100 | Write-Output

$dilutedShareProxy = $basicSharesAugust24 - $octoberInitialRepurchaseShares + $julyQuarterIncrementalDilution
$julyNetPrincipalDebt = $julyDebtPrincipal - $julyCashAndShortTermInvestments
$julyNetCarryingDebt = $julyDebtCarryingAmount - $julyCashAndShortTermInvestments
$asrOnlyNetPrincipalDebt = $julyNetPrincipalDebt + $octoberRepurchaseCash
$asrOnlyNetCarryingDebt = $julyNetCarryingDebt + $octoberRepurchaseCash
$legacyAutomationGrowth = ([decimal]$filingInputs.DesignAutomationRevenue[0] - $ansysRevenueFY2025) / [decimal]$filingInputs.DesignAutomationRevenue[3] - 1
$nineMonthGrowthAfterAnsysContribution = ([decimal]$filingInputs.Revenue[1] - $ansysIncrementalRevenueNineMonthsFY2026) / [decimal]$filingInputs.Revenue[2] - 1
$quarterGrowthAfterAnsysContribution = ($quarterRevenueFY2026 - $ansysIncrementalRevenueQuarterFY2026) / $quarterRevenueFY2025 - 1
$proFormaFY2025Growth = $proFormaRevenueFY2025 / $proFormaRevenueFY2024 - 1
$nineMonthGrowthVersusProForma = [decimal]$filingInputs.Revenue[1] / $proFormaRevenuePriorNineMonths - 1
$quarterGrowthVersusProForma = $quarterRevenueFY2026 / $proFormaRevenuePriorQuarter - 1
$quarterEdaGrowth = ($quarterRevenueFY2026 * $quarterEdaShareFY2026) / ($quarterRevenueFY2025 * $quarterEdaShareFY2025) - 1
$quarterAnsysRevenue = $quarterRevenueFY2026 * $quarterAnsysShareFY2026
$trailingEdaRevenue = Get-TrailingTwelveMonths `
    ($filingInputs.Revenue[0] * $edaShareFY2025) `
    ($filingInputs.Revenue[1] * $edaShareNineMonthsFY2026) `
    ($filingInputs.Revenue[2] * $edaShareNineMonthsFY2025)
$trailingAnsysRevenue = Get-TrailingTwelveMonths `
    $ansysRevenueFY2025 `
    ($filingInputs.Revenue[1] * $ansysShareNineMonthsFY2026) `
    ($filingInputs.Revenue[2] * $ansysShareNineMonthsFY2025)
$trailingRevenue = Get-TrailingTwelveMonths $filingInputs.Revenue[0] $filingInputs.Revenue[1] $filingInputs.Revenue[2]
$trailingChinaRevenue = Get-TrailingTwelveMonths $reportedChinaRevenueFY2025 $reportedChinaRevenueNineMonthsFY2026 $reportedChinaRevenueNineMonthsFY2025
Write-Output ('August actual shares, October initial ASR and latest quarter equity-award dilution proxy (million): {0:F6}' -f ($dilutedShareProxy / 1000000))
Write-Output ('July net debt, principal and carrying amount (USD million): {0:F3}, {1:F3}' -f ($julyNetPrincipalDebt / 1000), ($julyNetCarryingDebt / 1000))
Write-Output ('July net debt adjusted for October ASR cash only, principal and carrying amount (USD million): {0:F3}, {1:F3}' -f ($asrOnlyNetPrincipalDebt / 1000), ($asrOnlyNetCarryingDebt / 1000))
Write-Output ('FY2025 Design Automation growth after deducting reported Ansys revenue: {0:P2}' -f $legacyAutomationGrowth)
Write-Output ('Nine-month consolidated growth after deducting rounded incremental Ansys contribution: {0:P2}' -f $nineMonthGrowthAfterAnsysContribution)
Write-Output ('Latest quarter consolidated growth after deducting incremental Ansys contribution: {0:P2}' -f $quarterGrowthAfterAnsysContribution)
Write-Output ('Combined FY2025 versus combined FY2024 pro forma revenue growth: {0:P2}' -f $proFormaFY2025Growth)
Write-Output ('Latest nine months and quarter versus prior-year pro forma revenue growth: {0:P2}, {1:P2}' -f $nineMonthGrowthVersusProForma, $quarterGrowthVersusProForma)
Write-Output ('Latest-quarter EDA growth and Ansys revenue (USD million) from rounded product-group percentages: {0:P2}, {1:F1}' -f $quarterEdaGrowth, ($quarterAnsysRevenue / 1000))
Write-Output ('Trailing EDA and Ansys product-group revenue, estimated from the filings (USD million): {0:F1}, {1:F1}' -f ($trailingEdaRevenue / 1000), ($trailingAnsysRevenue / 1000))
Write-Output ('Trailing China revenue (USD million) and share: {0:F3}, {1:P2}' -f ($trailingChinaRevenue / 1000), ($trailingChinaRevenue / $trailingRevenue))
