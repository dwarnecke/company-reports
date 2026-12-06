$ErrorActionPreference = 'Stop'

# USD millions unless noted. Columns are FY25, FY24, FY23, 9M26, 9M25.
# FY25 10-K income/cash flow statements and Note 15, Q3 2026 10-Q equivalents.
$series = [ordered]@{
    'Net revenue' = 33172, 31797, 29771, 25619, 24496
    'Operating income' = 6065, 5325, 5028, 4317, 4554
    'Net income' = 5233, 4147, 4246, 3290, 3796
    'D&A' = 963, 1032, 1072, 735, 729
    'Cash capex' = 852, 683, 623, 600, 658
    'SBC expense' = 1084, 1293, 1530, 846, 851
    'SBC cash flow add-back' = 1002, 1230, 1475, 767, 792
    'Capitalized SBC' = 134, 109, 52, 90, 101
    'Restructuring and other' = 331, 438, -84, 442, 251
    'Operating cash flow' = 6416, 7450, 4843, 4709, 4032
    'Free cash flow as CFO less capex' = 5564, 6767, 4220, 4109, 3374
}
$otherOperatingCashFlow = @(
    ,@(144, -493, 4, 599)
    ,@(85, -393, 83, 798)
    ,@(-114, -116, 7, 97)
    ,@(124, 178, -53, -37)
    ,@(11, -371, -6, -119)
)
$heldForSaleOriginations = 36730, 24498, 11470, 36426, 24040
$heldForSaleProceeds = 35414, 24352, 10795, 35558, 23160
$investingOriginations = 20190, 21807, 25198, 12322, 15904
$investingProceeds = 19688, 20272, 26660, 11662, 15945
$revenue = $series['Net revenue']
$ebit = $series['Operating income']
$transactionExpense = 15987
$transactionLosses = 1337
$creditLosses = 383
$paymentVolumeMillions = 1790000
$paymentCountMillions = 25400
$lastBasicSharesMillions = [decimal]830.658298
$quarterDilutionMillions = [decimal]9
$interestExpense = 441, 375, 330
$cashInterest = 406, 230, 210
$bookEquity = 20256, 20417
$end2023BasicSharesMillions = [decimal]1072
$q3TtmQuarterVolumes = 475135, 463955, 486448, 487138
$q3TtmQuarterCounts = 6754, 6475, 6750, 6796
$adyenRevenue = 1996.1d, 2364.2d
$adyenVolumes = 1285900, 1394300
$happyReturnsNetGain = [decimal]339
$testOrder = [decimal]100
$publishedBrandedFee = 0.0349d, 0.49d
$publishedExpandedFee = 0.0289d, 0.29d
$publishedStripeFee = 0.029d, 0.30d

if (([decimal]100 * [decimal]1.05 * [decimal]1.05) -ne [decimal]110.25) {
    throw 'Decimal arithmetic check failed.'
}

$series['Non-credit operating working-capital investment proxy'] = foreach ($period in $otherOperatingCashFlow) {
    $cashRelease = [decimal]0
    foreach ($item in $period) { $cashRelease += [decimal]$item }
    -$cashRelease
}
$series['Held-for-sale net loan originations'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$heldForSaleOriginations[$i] - [decimal]$heldForSaleProceeds[$i]
}
$series['Investing cash flow net loan originations'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$investingOriginations[$i] - [decimal]$investingProceeds[$i]
}

'| Line | TTM Sep 2026 | FY25 | FY24 | FY23 |'
'|---|---:|---:|---:|---:|'
foreach ($entry in $series.GetEnumerator()) {
    $v = $entry.Value
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $entry.Key, $ttm, $v[0], $v[1], $v[2]
}
$ttmEbit = [decimal]$ebit[0] + [decimal]$ebit[3] - [decimal]$ebit[4]
$ttmRevenue = [decimal]$revenue[0] + [decimal]$revenue[3] - [decimal]$revenue[4]
'TTM operating margin: {0:P2}' -f ($ttmEbit / $ttmRevenue)
'FY25 and FY24 operating margins: {0:P2}, {1:P2}' -f ([decimal]$ebit[0] / $revenue[0]), ([decimal]$ebit[1] / $revenue[1])
'FY23 operating income excluding Happy Returns gain: {0:N0}' -f ([decimal]$ebit[2] - $happyReturnsNetGain)
'FY25 revenue per transaction (USD): {0:N2}' -f ([decimal]$revenue[0] / [decimal]$paymentCountMillions)
'FY25 transaction expense plus losses per transaction (USD): {0:N2}' -f (([decimal]$transactionExpense + $transactionLosses + $creditLosses) / [decimal]$paymentCountMillions)
'FY25 revenue / TPV: {0:P2}' -f ([decimal]$revenue[0] / [decimal]$paymentVolumeMillions)
'FY25 operating income per transaction (USD): {0:N2}' -f ([decimal]$ebit[0] / [decimal]$paymentCountMillions)
'Diluted share proxy (millions): {0:N3}' -f ($lastBasicSharesMillions + $quarterDilutionMillions)
'TTM coverage on interest expense: {0:N2}' -f ($ttmEbit / ([decimal]$interestExpense[0] + $interestExpense[1] - $interestExpense[2]))
'TTM coverage on interest paid: {0:N2}' -f ($ttmEbit / ([decimal]$cashInterest[0] + $cashInterest[1] - $cashInterest[2]))
'FY25 ROE on average book equity: {0:P2}' -f ([decimal]$series['Net income'][0] / (([decimal]$bookEquity[0] + $bookEquity[1]) / 2))
'Change in outstanding shares from year end 2023: {0:P2}' -f ($lastBasicSharesMillions / $end2023BasicSharesMillions - 1)
$ttmVolume = [decimal]0
foreach ($volume in $q3TtmQuarterVolumes) { $ttmVolume += $volume }
$ttmCount = [decimal]0
foreach ($count in $q3TtmQuarterCounts) { $ttmCount += $count }
'TTM TPV USD millions: {0:N0}' -f $ttmVolume
'TTM payment count millions: {0:N0}' -f $ttmCount
'TTM average gross payment USD: {0:N2}' -f ($ttmVolume / $ttmCount)
'Adyen net yield, FY24 and FY25 in bp: {0:N2}, {1:N2}' -f ($adyenRevenue[0] / $adyenVolumes[0] * 10000), ($adyenRevenue[1] / $adyenVolumes[1] * 10000)
'USD list fee on a USD 100 order, PayPal branded / PayPal Expanded / Stripe domestic cards: {0:N2}, {1:N2}, {2:N2}' -f ($testOrder * $publishedBrandedFee[0] + $publishedBrandedFee[1]), ($testOrder * $publishedExpandedFee[0] + $publishedExpandedFee[1]), ($testOrder * $publishedStripeFee[0] + $publishedStripeFee[1])
