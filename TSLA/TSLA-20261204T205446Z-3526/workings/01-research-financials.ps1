$ErrorActionPreference = 'Stop'
[decimal]$check = [decimal]0.1 + [decimal]0.2
if ($check -ne [decimal]0.3) { throw 'Decimal check failed.' }

# USD millions. Columns are FY 2025, 2024, 2023, then September YTD 2026 and 2025.
$inputs = [ordered]@{
    Revenue = 94827, 97690, 96773, 78669, 69926
    OperatingIncome = 4355, 7076, 8891, 2057, 2946
    NetIncome = 3855, 7153, 14974, 2423, 2999
    CommonNetIncome = 3794, 7091, 14997, 2378, 2954
    DepreciationAmortizationImpairment = 6148, 5368, 4667, 5061, 4505
    CashCapex = 8527, 11342, 8899, 13014, 6134
    StockCompensation = 2825, 1999, 1812, 3346, 1871
    ResearchAndDevelopment = 6411, 4540, 3969, 7078, 4628
    CashFromOperations = 14747, 14923, 13256, 14897, 10934
    InterestExpense = 338, 350, 156, 263, 253
    AcquisitionCash = 0, 0, 64, 0, 0
    BoughtIntangiblesSeparatelyShown = 0, 0, 0, 7, 0
    NoncashSIAssetAcquisitionPatentAndTechnology = 0, 0, 0, 222, 0
    NetSpaceXInvestment = 0, 0, 0, 2002, 0
    AccountsReceivableCash = -261, -1083, -586, -188, -306
    InventoryCash = -630, 937, -1195, -1976, -416
    PrepaidAndOtherCash = -3181, -3273, -2652, -2846, -2280
    PayablesAccrualsAndOtherCash = 4376, 3588, 2605, 7332, 2979
    DeferredRevenueCash = 363, 502, 1532, 1746, 825
    OperatingLeaseVehicleInvestment = 25, 590, 1952, -300, -54
}
[decimal]$pointInTimeCommonMillions = 3952.757946
[decimal]$unearned2025GrantMillions = 423.743904
[decimal]$restricted2018AwardProxyMillions = 286.5
[decimal]$ordinaryAnd2018AwardIncrementMillions = 301
[decimal]$cashAndShortTermInvestments = 45447
[decimal]$debtAndFinanceLeases = 9523
[decimal]$fy2024Equity = 73617
[decimal]$fy2025Equity = 82807
[decimal]$fy2024Debt = 8213
[decimal]$fy2025Debt = 8376
[decimal]$fy2024Cash = 36563
[decimal]$fy2025Cash = 44059
[decimal]$normalizedTaxRate = 0.25

$inputs['WorkingCapitalInvestment'] = @(for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$inputs.AccountsReceivableCash[$i] +
      [decimal]$inputs.InventoryCash[$i] +
      [decimal]$inputs.PrepaidAndOtherCash[$i] +
      [decimal]$inputs.PayablesAccrualsAndOtherCash[$i] +
      [decimal]$inputs.DeferredRevenueCash[$i])
})

$trailing = @{}
$rows = foreach ($entry in $inputs.GetEnumerator()) {
    $values = $entry.Value
    $trailing[$entry.Key] = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    [pscustomobject]@{ Line = $entry.Key; TTM = $trailing[$entry.Key]; FY2025 = $values[0]
        FY2024 = $values[1]; FY2023 = $values[2]; YTD2026 = $values[3]; YTD2025 = $values[4] }
}
$rows | Format-Table -AutoSize
$capital2024 = $fy2024Equity + $fy2024Debt - $fy2024Cash
$capital2025 = $fy2025Equity + $fy2025Debt - $fy2025Cash
$averageCapital = ($capital2024 + $capital2025) / [decimal]2
[pscustomobject]@{
    TradingShareCountProxyMillions = $pointInTimeCommonMillions - $unearned2025GrantMillions -
        $restricted2018AwardProxyMillions + $ordinaryAnd2018AwardIncrementMillions
    NetCashBeforeRestrictedCashAndInvestments = $cashAndShortTermInvestments - $debtAndFinanceLeases
    InterestCoverageTTM = [decimal]::Round($trailing.OperatingIncome / $trailing.InterestExpense, 2)
    FY2025CashAfterNetCapex = [decimal]$inputs.CashFromOperations[0] - [decimal]$inputs.CashCapex[0]
    TTMCashAfterNetCapex = $trailing.CashFromOperations - $trailing.CashCapex
    AverageInvestedCapitalFY2025 = $averageCapital
    FY2025ApproxOperatingReturnPercent = [decimal]::Round([decimal]$inputs.OperatingIncome[0] *
        (1 - $normalizedTaxRate) / $averageCapital * 100, 2)
} | Format-List
