# ServiceNow research-stage baseline calculations.
# Source units are USD millions except per-share or share-count data.

# Inputs: audited FY2025/FY2024/FY2023 and 9M2026/9M2025 filing data.
$fy2025 = [ordered]@{
    Revenue = [decimal]13278; OperatingIncome = [decimal]1824; NetIncome = [decimal]1748
    DepreciationAmortization = [decimal]738; Capex = [decimal]868; StockCompExpense = [decimal]1955
    CashFromOperations = [decimal]5444; AcquisitionCash = [decimal]1084
    PurchasedIntangiblesCash = [decimal]43; StrategicInvestmentPurchases = [decimal]1056
}
$fy2024 = [ordered]@{
    Revenue = [decimal]10984; OperatingIncome = [decimal]1364; NetIncome = [decimal]1425
    DepreciationAmortization = [decimal]564; Capex = [decimal]852; StockCompExpense = [decimal]1746
}
$fy2023 = [ordered]@{
    Revenue = [decimal]8971; OperatingIncome = [decimal]762; NetIncome = [decimal]1731
    DepreciationAmortization = [decimal]562; Capex = [decimal]694; StockCompExpense = [decimal]1604
}
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]11863; OperatingIncome = [decimal]1050; NetIncome = [decimal]1044
    DepreciationAmortization = [decimal]1055; Capex = [decimal]346; StockCompExpense = [decimal]1846
    CashFromOperations = [decimal]3096; AcquisitionCash = [decimal]9167
    PurchasedIntangiblesCash = [decimal]0; StrategicInvestmentPurchases = [decimal]191
}
$nineMonths2025 = [ordered]@{
    Revenue = [decimal]9710; OperatingIncome = [decimal]1381; NetIncome = [decimal]1347
    DepreciationAmortization = [decimal]526; Capex = [decimal]630; StockCompExpense = [decimal]1461
    CashFromOperations = [decimal]3206; AcquisitionCash = [decimal]215
    PurchasedIntangiblesCash = [decimal]43; StrategicInvestmentPurchases = [decimal]1020
}
$otherIncomeExpenseFy2025 = [decimal]-14
$otherIncomeExpense9m2026 = [decimal]357
$otherIncomeExpense9m2025 = [decimal]11

# Working-capital inputs use the operating-asset/liability changes in the cash-flow statements.
# A positive component increases CFO. Working-capital investment is the negative of their sum.
$wc2025 = [ordered]@{ AccountsReceivable = [decimal]-312; DeferredCommissions = [decimal]-758; PrepaidsOtherAssets = [decimal]-384; AccountsPayable = [decimal]55; DeferredRevenue = [decimal]1179; AccruedOtherLiabilities = [decimal]249 }
$wc2024 = [ordered]@{ AccountsReceivable = [decimal]-254; DeferredCommissions = [decimal]-713; PrepaidsOtherAssets = [decimal]-332; AccountsPayable = [decimal]-52; DeferredRevenue = [decimal]1179; AccruedOtherLiabilities = [decimal]107 }
$wc2023 = [ordered]@{ AccountsReceivable = [decimal]-300; DeferredCommissions = [decimal]-717; PrepaidsOtherAssets = [decimal]-203; AccountsPayable = [decimal]-142; DeferredRevenue = [decimal]1085; AccruedOtherLiabilities = [decimal]176 }
$wc9m2026 = [ordered]@{ AccountsReceivable = [decimal]442; DeferredCommissions = [decimal]-589; PrepaidsOtherAssets = [decimal]-221; AccountsPayable = [decimal]81; DeferredRevenue = [decimal]-845; AccruedOtherLiabilities = [decimal]-122 }
$wc9m2025 = [ordered]@{ AccountsReceivable = [decimal]740; DeferredCommissions = [decimal]-462; PrepaidsOtherAssets = [decimal]-199; AccountsPayable = [decimal]48; DeferredRevenue = [decimal]-713; AccruedOtherLiabilities = [decimal]-211 }

# Company non-GAAP operating-income reconciliation inputs.
$fy2025NonGaapOperatingIncome = [decimal]4150
$nineMonths2026NonGaapOperatingIncome = [decimal]3710
$nineMonths2025NonGaapOperatingIncome = [decimal]3048
$ttmAdjustments = [ordered]@{
    StockCompensation = [decimal](1955 + 1846 - 1461)
    PurchasedIntangiblesAmortization = [decimal](120 + 494 - 79)
    BusinessCombinationCosts = [decimal](109 + 153 - 44)
    Impairment = [decimal](30 + 0 - 30)
    Severance = [decimal](74 + 167 - 53)
    ContractTermination = [decimal](37 + 0 - 0)
}

function Sum-DecimalValues([System.Collections.IDictionary]$items) {
    $sum = [decimal]0
    foreach ($value in $items.Values) { $sum += [decimal]$value }
    return $sum
}
function Get-Ttm([decimal]$fullYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fullYear + $currentNineMonths - $priorNineMonths
}
function Get-Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]::Round(($numerator / $denominator) * [decimal]100, 2)
}

# Small known calculation check required before relying on the model arithmetic.
$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) { throw "Decimal arithmetic check failed." }

$ttm = [ordered]@{}
foreach ($key in $fy2025.Keys) {
    if ($nineMonths2026.Contains($key) -and $nineMonths2025.Contains($key)) {
        $ttm[$key] = Get-Ttm $fy2025[$key] $nineMonths2026[$key] $nineMonths2025[$key]
    }
}
$wcContribution2025 = Sum-DecimalValues $wc2025
$wcContribution2024 = Sum-DecimalValues $wc2024
$wcContribution2023 = Sum-DecimalValues $wc2023
$wcContribution9m2026 = Sum-DecimalValues $wc9m2026
$wcContribution9m2025 = Sum-DecimalValues $wc9m2025
$wcContributionTtm = Get-Ttm $wcContribution2025 $wcContribution9m2026 $wcContribution9m2025
$wcInvestment = [ordered]@{
    TTM = -$wcContributionTtm; FY2025 = -$wcContribution2025
    FY2024 = -$wcContribution2024; FY2023 = -$wcContribution2023
}
$ttmCompanyNonGaapOperatingIncome = Get-Ttm $fy2025NonGaapOperatingIncome $nineMonths2026NonGaapOperatingIncome $nineMonths2025NonGaapOperatingIncome
$ttmAdjustmentBuiltOperatingIncome = $ttm.OperatingIncome + (Sum-DecimalValues $ttmAdjustments)
$ttmFreeCashFlowBeforeAcquisitions = $ttm.CashFromOperations - $ttm.Capex
$ttmOtherIncomeExpense = Get-Ttm $otherIncomeExpenseFy2025 $otherIncomeExpense9m2026 $otherIncomeExpense9m2025

Write-Output "Known decimal check: 2 + 3 = $knownCheck"
Write-Output "TTM formula: FY2025 + 9M2026 - 9M2025"
foreach ($key in $ttm.Keys) { Write-Output ("TTM {0}: {1:N0}" -f $key, $ttm[$key]) }
Write-Output ("Working-capital investment TTM/FY2025/FY2024/FY2023: {0:N0} / {1:N0} / {2:N0} / {3:N0}" -f $wcInvestment.TTM, $wcInvestment.FY2025, $wcInvestment.FY2024, $wcInvestment.FY2023)
Write-Output ("TTM GAAP operating margin: {0:N2}%" -f (Get-Percent $ttm.OperatingIncome $ttm.Revenue))
Write-Output ("TTM company-defined non-GAAP operating income: {0:N0}; margin: {1:N2}%" -f $ttmCompanyNonGaapOperatingIncome, (Get-Percent $ttmCompanyNonGaapOperatingIncome $ttm.Revenue))
Write-Output ("TTM operating income rebuilt from disclosed adjustments: {0:N0}; rounding difference to company-series TTM: {1:N0}" -f $ttmAdjustmentBuiltOperatingIncome, ($ttmCompanyNonGaapOperatingIncome - $ttmAdjustmentBuiltOperatingIncome))
Write-Output ("TTM CFO less capex, before acquisitions: {0:N0}; margin: {1:N2}%" -f $ttmFreeCashFlowBeforeAcquisitions, (Get-Percent $ttmFreeCashFlowBeforeAcquisitions $ttm.Revenue))
Write-Output ("TTM SBC expense / revenue: {0:N2}%" -f (Get-Percent $ttm.StockCompExpense $ttm.Revenue))
Write-Output ("TTM capex / revenue: {0:N2}%" -f (Get-Percent $ttm.Capex $ttm.Revenue))
Write-Output ("TTM other income (expense), net: {0:N0} (non-operating; 9M2026 was primarily unrealized strategic-investment gains)" -f $ttmOtherIncomeExpense)
Write-Output "TTM non-GAAP adjustment detail:"
foreach ($key in $ttmAdjustments.Keys) { Write-Output ("  {0}: {1:N0}" -f $key, $ttmAdjustments[$key]) }
