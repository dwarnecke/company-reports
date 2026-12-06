$ErrorActionPreference = 'Stop'

# USD millions. Full-year data: final information statement, F-5 and F-8.
# Interim data: September 2026 Form 10-Q, pp. 4 and 7.
$lines = [ordered]@{
    Sales                  = @(17404, 15445, 13790, 13518, 12896)
    CostOfSales            = @(11341, 9943, 8507, 8592, 8152)
    Research               = @(677, 567, 506, 586, 520)
    Administration         = @(1670, 1426, 1213, 1757, 1189)
    NetIncome              = @(2722, 2849, 2914, 1635, 2292)
    AttributableNetIncome  = @(2687, 2817, 2886, 1606, 2265)
    Depreciation           = @(275, 246, 226, 214, 204)
    Amortization           = @(137, 100, 76, 141, 99)
    StockCompensation      = @(83, 74, 73, 89, 62)
    CapitalExpenditures    = @(504, 488, 387, 428, 372)
    Acquisitions           = @(0, 2130, 0, 0, 0)
    OtherInvestments       = @(1, 15, 0, 5, 1)
    OperatingCashFlow      = @(3705, 2538, 2984, 1014, 1864)
    ReceivablesUse         = @(118, 254, 193, 231, 390)
    InventoryUse           = @(390, 557, 508, 323, 262)
    ContractAssetsUse      = @(149, 141, -59, 95, 76)
    PayablesUse            = @(-196, -282, -524, -23, 57)
    ContractLiabilitiesUse = @(-268, 75, 157, -14, -4)
    OtherAssetsUse         = @(31, 160, 0, 185, -78)
    OtherLiabilitiesUse    = @(-581, -438, -108, 143, -59)
    CommercialAftermarket  = @(7661, 7146, 6303, 6123, 5822)
    CommercialOE           = @(2594, 2161, 2419, 2026, 1914)
    DefenseAndSpace        = @(7149, 6138, 5068, 5369, 5160)
    SegmentProfit          = @(4085, 3708, 3775, 3251, 3257)
}
$basicShares = [decimal]317031836
$distributedShares = [decimal]316939750
$quarterDilutionMillions = [decimal]0.7
$principal = [decimal]16005
$cash = [decimal]1558
$quarterNetInterestExpense = [decimal]187
$flexjetRevenue = [decimal]312
$flexjetProfit = [decimal]373
$q3TariffBenefit = [decimal]50
$productSales2025 = [decimal]9985
$productCosts2025 = [decimal]7550
$serviceSales2025 = [decimal]7419
$serviceCosts2025 = [decimal]3791
$governmentSales2025 = [decimal]4604
$testFactor = [decimal]1
foreach ($period in 1..2) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne [decimal]100) { throw 'Decimal check failed.' }
'Decimal check: 121 discounted for two periods at 10% = 100'

$lines.OperatingSubtotal = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.Sales[$i] - $lines.CostOfSales[$i] - $lines.Research[$i] - $lines.Administration[$i]
})
$lines.DepreciationAndAmortization = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.Depreciation[$i] + $lines.Amortization[$i]
})
$lines.CoreWorkingCapitalUse = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.ReceivablesUse[$i] + $lines.InventoryUse[$i] + $lines.ContractAssetsUse[$i] +
        $lines.PayablesUse[$i] + $lines.ContractLiabilitiesUse[$i]
})
$lines.AllCashFlowAssetLiabilityUse = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.CoreWorkingCapitalUse[$i] + $lines.OtherAssetsUse[$i] + $lines.OtherLiabilitiesUse[$i]
})
'Line | LTM | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025'
foreach ($entry in $lines.GetEnumerator()) {
    $v = $entry.Value
    $ltm = [decimal]$v[0] + $v[3] - $v[4]
    "$($entry.Key) | $ltm | $($v -join ' | ')"
}
$ltmSales = [decimal]$lines.Sales[0] + $lines.Sales[3] - $lines.Sales[4]
$ltmOperating = [decimal]$lines.OperatingSubtotal[0] + $lines.OperatingSubtotal[3] - $lines.OperatingSubtotal[4]
$ltmSegmentProfit = [decimal]$lines.SegmentProfit[0] + $lines.SegmentProfit[3] - $lines.SegmentProfit[4]
$normalizedSales = $ltmSales + $flexjetRevenue
$commercialSalesLtm = $flexjetRevenue
foreach ($channel in @($lines.CommercialAftermarket, $lines.CommercialOE)) {
    $commercialSalesLtm += [decimal]$channel[0] + $channel[3] - $channel[4]
}
$annualizedInterest = $quarterNetInterestExpense * 4
'Normalized LTM sales: {0:N0}m' -f $normalizedSales
'Normalized commercial LTM sales and mix: {0:N0}m / {1:P1}' -f $commercialSalesLtm, ($commercialSalesLtm / $normalizedSales)
'FY2025 gross margins, product and service: {0:P1} / {1:P1}' -f (1 - $productCosts2025 / $productSales2025), (1 - $serviceCosts2025 / $serviceSales2025)
'FY2025 US government share of sales: {0:P1}' -f ($governmentSales2025 / $lines.Sales[0])
'LTM segment profit, excluding Flexjet and Q3 tariff benefit: {0:N0}m' -f ($ltmSegmentProfit + $flexjetProfit - $q3TariffBenefit)
'Latest principal less cash: {0:N0}m' -f ($principal - $cash)
'Annualized Q3 net interest: {0:N0}m' -f $annualizedInterest
'LTM operating subtotal / annualized net interest: {0:N2}x' -f ($ltmOperating / $annualizedInterest)
'Share growth from distribution: {0:N0}' -f ($basicShares - $distributedShares)
'Latest diluted share proxy: {0:N3}m' -f ($basicShares / 1000000 + $quarterDilutionMillions)
