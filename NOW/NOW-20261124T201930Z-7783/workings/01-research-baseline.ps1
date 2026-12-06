# ServiceNow (NOW) research-stage baseline calculations
# Valuation date: 2026-11-24
# Units: USD millions, except per-share data and share counts (millions of shares).
# Sources: ServiceNow 2025 Form 10-K and 2026 Q3 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known calculation check required by the common policy.
$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) {
    throw 'Decimal arithmetic check failed.'
}

function Get-Ttm {
    param(
        [decimal]$Fiscal2025,
        [decimal]$NineMonths2026,
        [decimal]$NineMonths2025
    )
    return $Fiscal2025 + $NineMonths2026 - $NineMonths2025
}

function Get-WorkingCapitalInvestment {
    param(
        [decimal]$AccountsReceivableCashEffect,
        [decimal]$DeferredCommissionsCashEffect,
        [decimal]$PrepaidsAndOtherCashEffect,
        [decimal]$AccountsPayableCashEffect,
        [decimal]$DeferredRevenueCashEffect,
        [decimal]$AccruedAndOtherCashEffect
    )
    # A positive result is an investment/use of cash. A negative result is a release/source.
    $cashEffect = $AccountsReceivableCashEffect +
        $DeferredCommissionsCashEffect +
        $PrepaidsAndOtherCashEffect +
        $AccountsPayableCashEffect +
        $DeferredRevenueCashEffect +
        $AccruedAndOtherCashEffect
    return -$cashEffect
}

# Fiscal-year inputs from the 2025 Form 10-K.
$fy2025 = [ordered]@{
    SubscriptionRevenue = [decimal]12883
    ProfessionalServicesAndOtherRevenue = [decimal]395
    Revenue = [decimal]13278
    OperatingIncome = [decimal]1824
    NetIncome = [decimal]1748
    DepreciationAndAmortization = [decimal]738
    CapitalExpenditures = [decimal]868
    StockBasedCompensationExpense = [decimal]1955
    OperatingCashFlow = [decimal]5444
    ResearchAndDevelopmentExpense = [decimal]2960
    BusinessCombinationCashOutflow = [decimal]1084
    PurchasedIntangiblesCashOutflow = [decimal]43
    StrategicInvestmentPurchases = [decimal]1056
    AccountsReceivableCashEffect = [decimal]-312
    DeferredCommissionsCashEffect = [decimal]-758
    PrepaidsAndOtherCashEffect = [decimal]-384
    AccountsPayableCashEffect = [decimal]55
    DeferredRevenueCashEffect = [decimal]1179
    AccruedAndOtherCashEffect = [decimal]249
}

$fy2024 = [ordered]@{
    SubscriptionRevenue = [decimal]10646
    ProfessionalServicesAndOtherRevenue = [decimal]338
    Revenue = [decimal]10984
    OperatingIncome = [decimal]1364
    NetIncome = [decimal]1425
    DepreciationAndAmortization = [decimal]564
    CapitalExpenditures = [decimal]852
    StockBasedCompensationExpense = [decimal]1746
    OperatingCashFlow = [decimal]4267
    ResearchAndDevelopmentExpense = [decimal]2543
    BusinessCombinationCashOutflow = [decimal]113
    PurchasedIntangiblesCashOutflow = [decimal]40
    StrategicInvestmentPurchases = [decimal]181
    AccountsReceivableCashEffect = [decimal]-254
    DeferredCommissionsCashEffect = [decimal]-713
    PrepaidsAndOtherCashEffect = [decimal]-332
    AccountsPayableCashEffect = [decimal]-52
    DeferredRevenueCashEffect = [decimal]1179
    AccruedAndOtherCashEffect = [decimal]107
}

$fy2023 = [ordered]@{
    SubscriptionRevenue = [decimal]8680
    ProfessionalServicesAndOtherRevenue = [decimal]291
    Revenue = [decimal]8971
    OperatingIncome = [decimal]762
    NetIncome = [decimal]1731
    DepreciationAndAmortization = [decimal]562
    CapitalExpenditures = [decimal]694
    StockBasedCompensationExpense = [decimal]1604
    OperatingCashFlow = [decimal]3398
    ResearchAndDevelopmentExpense = [decimal]2124
    BusinessCombinationCashOutflow = [decimal]279
    PurchasedIntangiblesCashOutflow = [decimal]3
    StrategicInvestmentPurchases = [decimal]75
    AccountsReceivableCashEffect = [decimal]-300
    DeferredCommissionsCashEffect = [decimal]-717
    PrepaidsAndOtherCashEffect = [decimal]-203
    AccountsPayableCashEffect = [decimal]-142
    DeferredRevenueCashEffect = [decimal]1085
    AccruedAndOtherCashEffect = [decimal]176
}

# Interim inputs from the 2026 Q3 Form 10-Q.
$nineMonths2026 = [ordered]@{
    SubscriptionRevenue = [decimal]11536
    ProfessionalServicesAndOtherRevenue = [decimal]327
    Revenue = [decimal]11863
    OperatingIncome = [decimal]1050
    NetIncome = [decimal]1044
    DepreciationAndAmortization = [decimal]1055
    CapitalExpenditures = [decimal]346
    StockBasedCompensationExpense = [decimal]1846
    OperatingCashFlow = [decimal]3096
    ResearchAndDevelopmentExpense = [decimal]2694
    BusinessCombinationCashOutflow = [decimal]9167
    PurchasedIntangiblesCashOutflow = [decimal]0
    StrategicInvestmentPurchases = [decimal]191
    AccountsReceivableCashEffect = [decimal]442
    DeferredCommissionsCashEffect = [decimal]-589
    PrepaidsAndOtherCashEffect = [decimal]-221
    AccountsPayableCashEffect = [decimal]81
    DeferredRevenueCashEffect = [decimal]-845
    AccruedAndOtherCashEffect = [decimal]-122
}

$nineMonths2025 = [ordered]@{
    SubscriptionRevenue = [decimal]9417
    ProfessionalServicesAndOtherRevenue = [decimal]293
    Revenue = [decimal]9710
    OperatingIncome = [decimal]1381
    NetIncome = [decimal]1347
    DepreciationAndAmortization = [decimal]526
    CapitalExpenditures = [decimal]630
    StockBasedCompensationExpense = [decimal]1461
    OperatingCashFlow = [decimal]3206
    ResearchAndDevelopmentExpense = [decimal]2187
    BusinessCombinationCashOutflow = [decimal]215
    PurchasedIntangiblesCashOutflow = [decimal]43
    StrategicInvestmentPurchases = [decimal]1020
    AccountsReceivableCashEffect = [decimal]740
    DeferredCommissionsCashEffect = [decimal]-462
    PrepaidsAndOtherCashEffect = [decimal]-199
    AccountsPayableCashEffect = [decimal]48
    DeferredRevenueCashEffect = [decimal]-713
    AccruedAndOtherCashEffect = [decimal]-211
}

$metricNames = @(
    'SubscriptionRevenue',
    'ProfessionalServicesAndOtherRevenue',
    'Revenue',
    'OperatingIncome',
    'NetIncome',
    'DepreciationAndAmortization',
    'CapitalExpenditures',
    'StockBasedCompensationExpense',
    'OperatingCashFlow',
    'ResearchAndDevelopmentExpense',
    'BusinessCombinationCashOutflow',
    'PurchasedIntangiblesCashOutflow',
    'StrategicInvestmentPurchases'
)

$ttm = [ordered]@{}
foreach ($metricName in $metricNames) {
    $ttm[$metricName] = Get-Ttm -Fiscal2025 $fy2025[$metricName] `
        -NineMonths2026 $nineMonths2026[$metricName] `
        -NineMonths2025 $nineMonths2025[$metricName]
}

$workingCapitalInvestment = [ordered]@{
    TTM = Get-WorkingCapitalInvestment `
        (Get-Ttm $fy2025.AccountsReceivableCashEffect $nineMonths2026.AccountsReceivableCashEffect $nineMonths2025.AccountsReceivableCashEffect) `
        (Get-Ttm $fy2025.DeferredCommissionsCashEffect $nineMonths2026.DeferredCommissionsCashEffect $nineMonths2025.DeferredCommissionsCashEffect) `
        (Get-Ttm $fy2025.PrepaidsAndOtherCashEffect $nineMonths2026.PrepaidsAndOtherCashEffect $nineMonths2025.PrepaidsAndOtherCashEffect) `
        (Get-Ttm $fy2025.AccountsPayableCashEffect $nineMonths2026.AccountsPayableCashEffect $nineMonths2025.AccountsPayableCashEffect) `
        (Get-Ttm $fy2025.DeferredRevenueCashEffect $nineMonths2026.DeferredRevenueCashEffect $nineMonths2025.DeferredRevenueCashEffect) `
        (Get-Ttm $fy2025.AccruedAndOtherCashEffect $nineMonths2026.AccruedAndOtherCashEffect $nineMonths2025.AccruedAndOtherCashEffect)
    FY2025 = Get-WorkingCapitalInvestment $fy2025.AccountsReceivableCashEffect $fy2025.DeferredCommissionsCashEffect $fy2025.PrepaidsAndOtherCashEffect $fy2025.AccountsPayableCashEffect $fy2025.DeferredRevenueCashEffect $fy2025.AccruedAndOtherCashEffect
    FY2024 = Get-WorkingCapitalInvestment $fy2024.AccountsReceivableCashEffect $fy2024.DeferredCommissionsCashEffect $fy2024.PrepaidsAndOtherCashEffect $fy2024.AccountsPayableCashEffect $fy2024.DeferredRevenueCashEffect $fy2024.AccruedAndOtherCashEffect
    FY2023 = Get-WorkingCapitalInvestment $fy2023.AccountsReceivableCashEffect $fy2023.DeferredCommissionsCashEffect $fy2023.PrepaidsAndOtherCashEffect $fy2023.AccountsPayableCashEffect $fy2023.DeferredRevenueCashEffect $fy2023.AccruedAndOtherCashEffect
}

$ttmWorkingCapitalComponents = [ordered]@{
    AccountsReceivable = Get-Ttm $fy2025.AccountsReceivableCashEffect $nineMonths2026.AccountsReceivableCashEffect $nineMonths2025.AccountsReceivableCashEffect
    DeferredCommissions = Get-Ttm $fy2025.DeferredCommissionsCashEffect $nineMonths2026.DeferredCommissionsCashEffect $nineMonths2025.DeferredCommissionsCashEffect
    PrepaidsAndOther = Get-Ttm $fy2025.PrepaidsAndOtherCashEffect $nineMonths2026.PrepaidsAndOtherCashEffect $nineMonths2025.PrepaidsAndOtherCashEffect
    AccountsPayable = Get-Ttm $fy2025.AccountsPayableCashEffect $nineMonths2026.AccountsPayableCashEffect $nineMonths2025.AccountsPayableCashEffect
    DeferredRevenue = Get-Ttm $fy2025.DeferredRevenueCashEffect $nineMonths2026.DeferredRevenueCashEffect $nineMonths2025.DeferredRevenueCashEffect
    AccruedAndOther = Get-Ttm $fy2025.AccruedAndOtherCashEffect $nineMonths2026.AccruedAndOtherCashEffect $nineMonths2025.AccruedAndOtherCashEffect
}

$grossDebt = [decimal]2100 + [decimal]1500 + [decimal]750 + [decimal]600 + [decimal]650 + [decimal]1250 + [decimal]750
$cashAndMarketableSecurities = [decimal]2393 + [decimal]2214 + [decimal]2354
$netDebt = $grossDebt - $cashAndMarketableSecurities
$fy2025CustomerCount = [decimal]8700
$fy2025RevenuePerCustomer = $fy2025.Revenue / $fy2025CustomerCount
$fy2025SubscriptionRevenueMix = $fy2025.SubscriptionRevenue / $fy2025.Revenue
$ttmOperatingMargin = $ttm.OperatingIncome / $ttm.Revenue
$ttmStockBasedCompensationAsPercentOfRevenue = $ttm.StockBasedCompensationExpense / $ttm.Revenue
$ttmKnownPurchaseConsideration = [decimal]7637 + [decimal]1237 + [decimal]612 + [decimal]2407

$ttmOneOffBridge = [ordered]@{
    GAAPOperatingIncome = $ttm.OperatingIncome
    StockBasedCompensation = [decimal]2340
    PurchasedIntangibleAmortization = [decimal]535
    BusinessCombinationAndRelatedCosts = [decimal]218
    Severance = [decimal]188
    ContractTermination = [decimal]37
}
$ttmNonGaapOperatingIncome = [decimal]0
foreach ($value in $ttmOneOffBridge.Values) {
    $ttmNonGaapOperatingIncome += $value
}

Write-Output "Decimal check: 2 + 3 = $knownCheck"
Write-Output 'TTM calculation: FY2025 + nine months 2026 - nine months 2025'
foreach ($metricName in $metricNames) {
    Write-Output ("{0}: {1:N0}" -f $metricName, $ttm[$metricName])
}
Write-Output 'Working-capital investment (positive = use of cash; negative = source of cash):'
foreach ($period in $workingCapitalInvestment.Keys) {
    Write-Output ("{0}: {1:N0}" -f $period, $workingCapitalInvestment[$period])
}
Write-Output 'TTM working-capital cash-flow components:'
foreach ($component in $ttmWorkingCapitalComponents.Keys) {
    Write-Output ("{0}: {1:N0}" -f $component, $ttmWorkingCapitalComponents[$component])
}
Write-Output ("Gross debt: {0:N0}" -f $grossDebt)
Write-Output ("Cash and marketable securities: {0:N0}" -f $cashAndMarketableSecurities)
Write-Output ("Net debt: {0:N0}" -f $netDebt)
Write-Output ("FY2025 crude revenue per year-end customer: {0:N3}" -f $fy2025RevenuePerCustomer)
Write-Output ("FY2025 subscription revenue mix: {0:P1}" -f $fy2025SubscriptionRevenueMix)
Write-Output ("TTM GAAP operating margin: {0:P1}" -f $ttmOperatingMargin)
Write-Output ("TTM stock-based compensation as percent of revenue: {0:P1}" -f $ttmStockBasedCompensationAsPercentOfRevenue)
Write-Output ("TTM known acquisition purchase consideration: {0:N0}" -f $ttmKnownPurchaseConsideration)
Write-Output ("TTM company-defined non-GAAP operating-income bridge: {0:N0}" -f $ttmNonGaapOperatingIncome)
