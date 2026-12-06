# LULU research-stage baseline calculations
# Units: USD millions except shares, per-share data, percentages, and store counts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the common policy.
[decimal]$knownA = 1.20
[decimal]$knownB = 2.30
[decimal]$knownExpected = 3.50
[decimal]$knownActual = $knownA + $knownB
if ($knownActual -ne $knownExpected) {
    throw "Decimal check failed: expected $knownExpected, got $knownActual"
}

# Reported income-statement and cash-flow inputs.
$fy2025 = [ordered]@{
    Revenue = [decimal]11102.600
    COGS = [decimal]4818.468
    OperatingIncome = [decimal]2210.615
    NetIncome = [decimal]1579.183
    CFO = [decimal]1602.477
    DA = [decimal]496.228
    Capex = [decimal]680.802
    SBC = [decimal]62.203
    AcquisitionCash = [decimal]0.000
    OtherInvesting = [decimal]8.521
    OtherNonCurrentAssetCashOutflow = [decimal]70.351
}
$fy2024 = [ordered]@{
    Revenue = [decimal]10588.126
    COGS = [decimal]4317.315
    OperatingIncome = [decimal]2505.697
    NetIncome = [decimal]1814.616
    CFO = [decimal]2272.713
    DA = [decimal]446.524
    Capex = [decimal]689.232
    SBC = [decimal]90.011
    AcquisitionCash = [decimal]154.146
    OtherInvesting = [decimal]5.009
    OtherNonCurrentAssetCashOutflow = [decimal]73.205
}
$fy2023 = [ordered]@{
    Revenue = [decimal]9619.278
    COGS = [decimal]4009.873
    OperatingIncome = [decimal]2132.676
    NetIncome = [decimal]1550.190
    CFO = [decimal]2296.164
    DA = [decimal]379.384
    Capex = [decimal]651.865
    SBC = [decimal]93.560
    AcquisitionCash = [decimal]0.000
    OtherInvesting = [decimal]0.658
    OtherNonCurrentAssetCashOutflow = [decimal]53.280
}
$h1fy2026 = [ordered]@{
    Revenue = [decimal]4887.234
    COGS = [decimal]2086.538
    OperatingIncome = [decimal]730.599
    NetIncome = [decimal]524.271
    CFO = [decimal]589.278
    DA = [decimal]277.667
    Capex = [decimal]277.056
    SBC = [decimal]50.275
    AcquisitionCash = [decimal]0.000
    OtherInvesting = [decimal]1.939
    OtherNonCurrentAssetCashOutflow = [decimal]40.626
}
$h1fy2025 = [ordered]@{
    Revenue = [decimal]4895.879
    COGS = [decimal]2035.551
    OperatingIncome = [decimal]962.439
    NetIncome = [decimal]685.477
    CFO = [decimal]209.722
    DA = [decimal]234.244
    Capex = [decimal]330.161
    SBC = [decimal]21.247
    AcquisitionCash = [decimal]0.000
    OtherInvesting = [decimal]3.250
    OtherNonCurrentAssetCashOutflow = [decimal]33.330
}

# Cash-flow-statement signs: asset increases are negative; liability increases are positive.
# Narrow operating working capital excludes tax balances, leases, derivatives, and non-current assets.
$wcFy2025 = [ordered]@{
    AccountsReceivable = [decimal]-65.755
    Inventory = [decimal]-188.710
    PrepaidsAndOtherCurrentAssets = [decimal]47.779
    AccountsPayable = [decimal]45.856
    AccruedLiabilities = [decimal]98.421
    AccruedCompensation = [decimal]-24.737
    GiftCards = [decimal]41.253
    OtherOperatingLiabilities = [decimal]20.632
}
$wcFy2024 = [ordered]@{
    AccountsReceivable = [decimal]1.626
    Inventory = [decimal]-156.085
    PrepaidsAndOtherCurrentAssets = [decimal]-71.789
    AccountsPayable = [decimal]-57.044
    AccruedLiabilities = [decimal]193.139
    AccruedCompensation = [decimal]-112.110
    GiftCards = [decimal]42.410
    OtherOperatingLiabilities = [decimal]2.488
}
$wcFy2023 = [ordered]@{
    AccountsReceivable = [decimal]6.580
    Inventory = [decimal]66.584
    PrepaidsAndOtherCurrentAssets = [decimal]40.587
    AccountsPayable = [decimal]177.367
    AccruedLiabilities = [decimal]-71.734
    AccruedCompensation = [decimal]70.327
    GiftCards = [decimal]84.315
    OtherOperatingLiabilities = [decimal]12.230
}
$wcH1Fy2026 = [ordered]@{
    AccountsReceivable = [decimal]20.370
    Inventory = [decimal]-14.350
    PrepaidsAndOtherCurrentAssets = [decimal]16.308
    AccountsPayable = [decimal]21.715
    AccruedLiabilities = [decimal]-72.446
    AccruedCompensation = [decimal]-63.487
    GiftCards = [decimal]-37.628
    OtherOperatingLiabilities = [decimal]-0.299
}
$wcH1Fy2025 = [ordered]@{
    AccountsReceivable = [decimal]-15.929
    Inventory = [decimal]-237.903
    PrepaidsAndOtherCurrentAssets = [decimal]69.037
    AccountsPayable = [decimal]91.154
    AccruedLiabilities = [decimal]-131.640
    AccruedCompensation = [decimal]-61.249
    GiftCards = [decimal]-59.616
    OtherOperatingLiabilities = [decimal]-30.885
}

function Get-Sum([System.Collections.IDictionary]$items) {
    [decimal]$sum = 0
    foreach ($value in $items.Values) { $sum += [decimal]$value }
    return $sum
}

function Get-Ttm([string]$key) {
    return [decimal]$fy2025[$key] + [decimal]$h1fy2026[$key] - [decimal]$h1fy2025[$key]
}

# Positive value means cash invested; negative means a cash release.
[decimal]$wcInvestmentFy2025 = -(Get-Sum $wcFy2025)
[decimal]$wcInvestmentFy2024 = -(Get-Sum $wcFy2024)
[decimal]$wcInvestmentFy2023 = -(Get-Sum $wcFy2023)
[decimal]$wcInvestmentH1Fy2026 = -(Get-Sum $wcH1Fy2026)
[decimal]$wcInvestmentH1Fy2025 = -(Get-Sum $wcH1Fy2025)
[decimal]$wcInvestmentTtm = $wcInvestmentFy2025 + $wcInvestmentH1Fy2026 - $wcInvestmentH1Fy2025

# Share-count proxy as of the last disclosed actual count (August 28, 2026).
[decimal]$commonShares = 105.594064
[decimal]$exchangeableShares = 5.115961
[decimal]$latestQuarterIncrementalDilution = 0.021
[decimal]$economicBasicShares = $commonShares + $exchangeableShares
[decimal]$dilutedShareProxy = $economicBasicShares + $latestQuarterIncrementalDilution

# Store economics and broad-market reference calculations.
[decimal]$fy2025StoreRevenue = 5049.744
[decimal]$fy2024StoreRevenue = 5007.872
[decimal]$fy2025AvgStores = ([decimal]767 + [decimal]811) / [decimal]2
[decimal]$fy2024AvgStores = ([decimal]711 + [decimal]767) / [decimal]2
[decimal]$fy2025RevenuePerAvgStore = $fy2025StoreRevenue / $fy2025AvgStores
[decimal]$fy2024RevenuePerAvgStore = $fy2024StoreRevenue / $fy2024AvgStores
[decimal]$salesPerSqFt2025 = 1426
[decimal]$salesPerSqFt2024 = 1574
[decimal]$salesPerSqFtChange = ($salesPerSqFt2025 / $salesPerSqFt2024) - [decimal]1
[decimal]$usPceClothing2025 = 583.6
[decimal]$usPceClothing2024 = 553.0
[decimal]$usPceGrowth = ($usPceClothing2025 / $usPceClothing2024) - [decimal]1
[decimal]$directChannelShare2025 = ($fy2025StoreRevenue + [decimal]4918.697) / $fy2025.Revenue
[decimal]$fy2024ExtraWeekRevenue = 163.200
[decimal]$fy2025GrowthVsAdjustedFy2024 = ($fy2025.Revenue / ($fy2024.Revenue - $fy2024ExtraWeekRevenue)) - [decimal]1

# Segment, category, and channel inputs for FY2025/FY2024.
$segmentRevenue2025 = [ordered]@{
    Americas = [decimal]7847.044
    ChinaMainland = [decimal]1754.799
    RestOfWorld = [decimal]1500.757
}
$segmentRevenue2024 = [ordered]@{
    Americas = [decimal]7928.156
    ChinaMainland = [decimal]1361.337
    RestOfWorld = [decimal]1298.633
}
$segmentOperatingIncome2025 = [ordered]@{
    Americas = [decimal]2560.658
    ChinaMainland = [decimal]701.123
    RestOfWorld = [decimal]345.901
    Corporate = [decimal]-1397.067
}
$categoryRevenue2025 = [ordered]@{
    Womens = [decimal]6995.365
    Mens = [decimal]2663.986
    AccessoriesAndOther = [decimal]1443.249
}
$categoryRevenue2024 = [ordered]@{
    Womens = [decimal]6692.630
    Mens = [decimal]2558.380
    AccessoriesAndOther = [decimal]1337.116
}
$channelRevenue2025 = [ordered]@{
    CompanyStores = [decimal]5049.744
    Ecommerce = [decimal]4918.697
    Other = [decimal]1134.159
}
$channelRevenue2024 = [ordered]@{
    CompanyStores = [decimal]5007.872
    Ecommerce = [decimal]4570.446
    Other = [decimal]1009.808
}

# Quantified normalization bridges. These are analytical judgments, not company non-GAAP measures.
[decimal]$fy2023StudioPretaxCharge = 98.210
[decimal]$fy2023StudioAfterTaxCharge = 72.125
[decimal]$fy2025ExecutiveTransitionPretax = 15.200
[decimal]$fy2025ProxyContestPretax = 5.100
[decimal]$fy2025TaxRate = 0.295
[decimal]$ttmIeeppaRefundOperatingBenefit = 134.500
[decimal]$ttmIeeppaRefundDilutedEpsBenefit = 0.86
[decimal]$q2fy2026DilutedShares = 112.919
[decimal]$ttmIeeppaRefundAfterTaxBenefit = $ttmIeeppaRefundDilutedEpsBenefit * $q2fy2026DilutedShares
[decimal]$fy2025SpecialCostsAfterTax = ($fy2025ExecutiveTransitionPretax + $fy2025ProxyContestPretax) * ([decimal]1 - $fy2025TaxRate)
[decimal]$normalizedTtmOperatingIncome = (Get-Ttm 'OperatingIncome') - $ttmIeeppaRefundOperatingBenefit + $fy2025ExecutiveTransitionPretax + $fy2025ProxyContestPretax
[decimal]$normalizedTtmNetIncome = (Get-Ttm 'NetIncome') - $ttmIeeppaRefundAfterTaxBenefit + $fy2025SpecialCostsAfterTax
[decimal]$ttmCfoLessCapex = (Get-Ttm 'CFO') - (Get-Ttm 'Capex')

Write-Output "Known decimal check: $knownA + $knownB = $knownActual (PASS)"
Write-Output ""
Write-Output "Baseline (USD millions; WC investment positive=use, negative=release)"
Write-Output ("{0,-34} {1,12} {2,12} {3,12} {4,12}" -f 'Line','TTM','FY2025','FY2024','FY2023')
foreach ($key in @('Revenue','COGS','OperatingIncome','NetIncome','CFO','DA','Capex','SBC','AcquisitionCash','OtherInvesting','OtherNonCurrentAssetCashOutflow')) {
    Write-Output ("{0,-34} {1,12:N3} {2,12:N3} {3,12:N3} {4,12:N3}" -f $key,(Get-Ttm $key),$fy2025[$key],$fy2024[$key],$fy2023[$key])
}
Write-Output ("{0,-34} {1,12:N3} {2,12:N3} {3,12:N3} {4,12:N3}" -f 'NarrowWorkingCapitalInvestment',$wcInvestmentTtm,$wcInvestmentFy2025,$wcInvestmentFy2024,$wcInvestmentFy2023)
Write-Output ""
Write-Output ("Economic basic shares at 2026-08-28: {0:N3} million" -f $economicBasicShares)
Write-Output ("Diluted share proxy: {0:N3} million" -f $dilutedShareProxy)
Write-Output ('FY2025 company-store revenue / average store: ${0:N3} million' -f $fy2025RevenuePerAvgStore)
Write-Output ('FY2024 company-store revenue / average store: ${0:N3} million' -f $fy2024RevenuePerAvgStore)
Write-Output ("Sales/sq.ft. change FY2025 vs FY2024: {0:P1}" -f $salesPerSqFtChange)
Write-Output ("U.S. PCE clothing/footwear/related-services growth 2025: {0:P1}" -f $usPceGrowth)
Write-Output ("FY2025 stores plus e-commerce share of revenue: {0:P1}" -f $directChannelShare2025)
Write-Output ("FY2025 revenue growth vs FY2024 excluding disclosed 53rd week: {0:P1}" -f $fy2025GrowthVsAdjustedFy2024)
Write-Output ""
Write-Output "FY2025 segment revenue growth and operating margins"
foreach ($segment in @('Americas','ChinaMainland','RestOfWorld')) {
    [decimal]$growth = ($segmentRevenue2025[$segment] / $segmentRevenue2024[$segment]) - [decimal]1
    [decimal]$margin = $segmentOperatingIncome2025[$segment] / $segmentRevenue2025[$segment]
    Write-Output ("{0,-18} revenue growth {1,8:P1}; segment operating margin {2,8:P1}" -f $segment,$growth,$margin)
}
Write-Output ""
Write-Output "FY2025 category and channel growth"
foreach ($category in @('Womens','Mens','AccessoriesAndOther')) {
    [decimal]$growth = ($categoryRevenue2025[$category] / $categoryRevenue2024[$category]) - [decimal]1
    Write-Output ("Category {0,-22} {1,8:P1}" -f $category,$growth)
}
foreach ($channel in @('CompanyStores','Ecommerce','Other')) {
    [decimal]$growth = ($channelRevenue2025[$channel] / $channelRevenue2024[$channel]) - [decimal]1
    Write-Output ("Channel  {0,-22} {1,8:P1}" -f $channel,$growth)
}
Write-Output ""
Write-Output ("Reported TTM operating margin: {0:P1}" -f ((Get-Ttm 'OperatingIncome') / (Get-Ttm 'Revenue')))
Write-Output ("Reported TTM gross margin: {0:P1}" -f (((Get-Ttm 'Revenue') - (Get-Ttm 'COGS')) / (Get-Ttm 'Revenue')))
Write-Output ('TTM CFO less capex: ${0:N3} million' -f $ttmCfoLessCapex)
Write-Output ('Judgment-normalized TTM operating income: ${0:N3} million' -f $normalizedTtmOperatingIncome)
Write-Output ('Judgment-normalized TTM net income: ${0:N3} million' -f $normalizedTtmNetIncome)
Write-Output ('FY2023 operating income excluding Studio charges: ${0:N3} million' -f ($fy2023.OperatingIncome + $fy2023StudioPretaxCharge))
Write-Output ('FY2023 net income excluding Studio charges: ${0:N3} million' -f ($fy2023.NetIncome + $fy2023StudioAfterTaxCharge))
