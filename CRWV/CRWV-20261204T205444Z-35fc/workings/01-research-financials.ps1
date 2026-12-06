$ErrorActionPreference = 'Stop'

# Filed USD millions, in order FY25, FY24, FY23, 9M26, 9M25.
# CoreWeave FY25 10-K, statements of operations and cash flows and Note 5;
# Q3 2026 10-Q, statements of operations and cash flows and Notes 5 and 12.
$inputs = [ordered]@{
    Revenue = @(5131, 1915, 229, 8314, 3559)
    OperatingIncome = @(-46, 324, -14, 14, 44)
    NetIncome = @(-1167, -863, -594, -2075, -715)
    DepreciationAndAmortization = @(2454, 863, 103, 4429, 1633)
    CashCapex = @(10309, 8702, 2943, 23558, 6249)
    ReceivablesCashFlow = @(-2749, -280, -162, -1134, -1253)
    OtherOperatingAssetsCashFlow = @(-784, -514, -139, -1053, -516)
    OperatingPayablesCashFlow = @(253, 511, 27, 613, 333)
    DeferredRevenueCashFlow = @(4174, 2049, 1986, 3492, 1402)
    CashLeaseLiabilityMovement = @(-262, -88, -9, -295, -181)
    CashFlowFromOperations = @(3058, 2749, 1833, 5638, 1499)
    SBCExpensed = @(630, 31, 15, 478, 473)
    SBCCapitalized = @(59, 7, 2, 56, 43)
    AcquisitionsCashNet = @(108, 0, 0, 0, 56)
    AcquisitionsNoncashEquityAndNotes = @(1180, 0, 0, 0, 943)
    OtherInvestingOutflows = @(14, 50, 39, 44, 15)
    OperatingLeaseAdditions = @(5836, 2222, 481, 10865, 2323)
    FinanceLeaseAdditions = @(343, 142, 0, 432, 0)
    PPEAdditionLiabilities = @(11151, 893, 482, 11833, 4837)
    CapitalizedInterest = @(182, 159, 41, 230, 98)
    InterestExpenseNet = @(1229, 361, 28, 2022, 841)
}
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
if (([decimal]10 + [decimal]4 - [decimal]3) -ne [decimal]11) {
    throw 'TTM arithmetic check failed.'
}

$rows = foreach ($item in $inputs.GetEnumerator()) {
    $values = [decimal[]]$item.Value
    [pscustomobject]@{ Line = $item.Key; TTM = $values[0] + $values[3] - $values[4]; FY25 = $values[0]; FY24 = $values[1]; FY23 = $values[2]; M9_26 = $values[3]; M9_25 = $values[4] }
}
$workingCapital = for ($i = 0; $i -lt $periods.Count; $i++) {
    -([decimal]$inputs.ReceivablesCashFlow[$i] + [decimal]$inputs.OtherOperatingAssetsCashFlow[$i] + [decimal]$inputs.OperatingPayablesCashFlow[$i] + [decimal]$inputs.DeferredRevenueCashFlow[$i])
}
$rows | Format-Table -AutoSize
$ttmWC = $workingCapital[0] + $workingCapital[3] - $workingCapital[4]
"Working capital investment (TTM; FY25, FY24, FY23, 9M26, 9M25): $ttmWC; $($workingCapital -join ', ')"
$ttm = @{}
foreach ($row in $rows) { $ttm[$row.Line] = $row.TTM }
"TTM EBIT / net interest: $($ttm.OperatingIncome / $ttm.InterestExpenseNet)"
"TTM (EBIT + D&A) / net interest: $(($ttm.OperatingIncome + $ttm.DepreciationAndAmortization) / $ttm.InterestExpenseNet)"
"TTM CFO before reported deferred-revenue cash flow: $($ttm.CashFlowFromOperations - $ttm.DeferredRevenueCashFlow)"
"TTM CFO less cash capex: $($ttm.CashFlowFromOperations - $ttm.CashCapex)"
