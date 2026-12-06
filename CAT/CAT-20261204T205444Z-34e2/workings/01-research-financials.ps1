# Amounts in USD millions. Latest five columns are FY25, FY24, FY23, 9M26 and 9M25.
# Sources: CAT 2025 10-K Statements 1 and 5 and Note 3, and CAT 3Q26 10-Q Statements 1 and 5 and Note 4.
$financialInputs = [ordered]@{
    Revenue = @(67589, 64809, 67060, 58640, 48456)
    OperatingProfit = @(11151, 13072, 12966, 11594, 8491)
    CommonNetIncome = @(8884, 10792, 10335, 9429, 6482)
    DepreciationAmortization = @(2262, 2153, 2144, 1826, 1664)
    NonLeaseCapex = @(2821, 1988, 1597, 2012, 1923)
    LeaseCapex = @(1465, 1227, 1495, 1214, 1021)
    PPEDisposalProceeds = @(708, 722, 781, 773, 544)
    StockCompensation = @(242, 223, 208, 227, 202)
    InvestmentAndAcquisitions = @(47, 34, 75, 893, 26)
    ExpensedResearch = @(2148, 2107, 2108, 1749, 1586)
    OperatingCashFlow = @(11739, 12035, 12885, 10593, 8148)
    FinanceOriginations = @(15329, 15409, 15161, 13123, 10964)
    FinanceCollections = @(13515, 13608, 14034, 12149, 9890)
    FinanceSales = @(71, 83, 63, 56, 26)
}
# Signed cash flow changes in receivables, inventories, payables, accruals, wages, advances, other assets, other liabilities.
$workingCapitalInputs = @(
    @(-2138, -1477, 1179, 438, 187, 1933, -176, -294),
    @(-160, -414, -282, 191, -363, 370, -97, -104),
    @(-437, -364, -754, 796, 486, 80, -95, 439),
    @(-3761, -4118, 1752, 354, 107, 4002, -251, 237),
    @(-788, -2015, 1086, 51, -296, 1649, -138, -355)
)
[decimal]$testCash = 1.21
[decimal]$testFactor = 1.10
if ($testCash / ($testFactor * $testFactor) -ne [decimal]1) {
    throw 'Known calculation failed.'
}
$workingCapital = foreach ($period in $workingCapitalInputs) {
    [decimal]$sum = 0
    foreach ($amount in $period) {
        $sum += [decimal]$amount
    }
    -$sum
}
$financialInputs['WorkingCapitalInvestment'] = @($workingCapital)
$financialInputs['GrossCapex'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$financialInputs.NonLeaseCapex[$i] + [decimal]$financialInputs.LeaseCapex[$i]
})
$financialInputs['NetFinanceReceivableInvestment'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$financialInputs.FinanceOriginations[$i] - [decimal]$financialInputs.FinanceCollections[$i] - [decimal]$financialInputs.FinanceSales[$i]
})
$financialInputs.GetEnumerator() | ForEach-Object {
    [decimal[]]$values = $_.Value
    [pscustomobject]@{
        Line = $_.Key
        TTM = $values[0] + $values[3] - $values[4]
        FY25 = $values[0]
        FY24 = $values[1]
        FY23 = $values[2]
        NineMonths26 = $values[3]
        NineMonths25 = $values[4]
    }
} | Format-Table -AutoSize

