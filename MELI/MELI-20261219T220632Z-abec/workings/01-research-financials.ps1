Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions. Columns are FY25, FY24, FY23, 9M26, 9M25.
$filed = [ordered]@{
    Revenue = 28893, 20777, 15107, 29764, 20134
    OperatingIncome = 3201, 2631, 2207, 1970, 2312
    NetIncome = 1997, 1911, 987, 1331, 1438
    DepreciationAmortization = 818, 617, 524, 844, 580
    Capex = 1327, 860, 509, 1215, 900
    BroadCapex = 1343, 860, 509, 1215, 916
    ReceivablesUse = 1508, 2687, 1413, 2173, 1103
    InventoryUse = 235, 113, 69, 444, 187
    OtherAssetsUse = 491, 308, 55, 434, 234
    PayablesSource = 1487, 1595, 1225, 1612, 718
    OtherLiabilitiesSource = 145, 75, 80, -33, 256
    CustomerFundsSource = 5341, 3605, 1502, 3816, 2607
    CardPayablesSource = 1592, 1213, 693, 1648, 766
    OperatingLeaseLiabilitiesUse = 408, 189, 168, 403, 276
    LoanDeployment = 6659, 4688, 2047, 6212, 4586
    LossProvision = 3091, 1858, 1050, 3862, 2108
    CashRetentionAccrual = 303, 261, 167, 235, 252
    ReportedEquityRestrictedShareLine = 1, 0, 1, 0, 1
    AcquisitionCash = 0, 6, 0, 0, 0
    OperatingCashFlow = 12116, 7918, 5140, 8687, 6907
    AdjustedFreeCashFlow = 1481, 1215, 1439, 443, 718
    NonOperatingInterestAndOtherLoss = 160, 165, 174, 185, 110
    BuybackCash = 1, 1, 356, 1, 1
    GMV = 65037, 51467, 44749, 63694, 45131
    TotalPaymentVolume = 277823, 196660, 146738, 296939, 194129
    AcquiringVolume = 188105, 142200, 115953, 188351, 132394
    Items = 2429, 1787, 1404, 2384, 1677
    CommerceRevenue = 16294, 12159, 8201, 16771, 11316
    FintechRevenue = 12599, 8618, 6906, 12993, 8818
    CreditRevenue = 5858, 3600, 2546, 6710, 4007
}
[long]$latestBasic = 50696802
[long]$quarterDiluted = 50697106
[long]$quarterBasic = 50696994
[decimal]$currentDebt = 6909
[decimal]$longTermDebt = 6281
[decimal]$cash = 4162
[decimal]$availableAssets = 8126
[decimal]$revolver = 400
[decimal]$segBrazil = 2075
[decimal]$segBrazilPrior = 2286
[decimal]$segMexico = 1171
[decimal]$segArgentina = 2481
[decimal]$segOthers = 176
[decimal]$corporateCosts = 2702
[decimal]$buybackShares2023 = 278917
[decimal]$buybackFX2023 = 386
[decimal]$bookEquity2023 = 3071
[decimal]$bookEquity2024 = 4351
[decimal]$bookEquity2025 = 6748
[decimal]$bookEquitySeptember2025 = 6218
[decimal]$bookEquitySeptember2026 = 8200

$ttm = @{}
foreach ($name in $filed.Keys) {
    $series = $filed[$name]
    $ttm[$name] = [decimal]$series[0] + [decimal]$series[3] - [decimal]$series[4]
    if ($name -ne 'CreditRevenue') {
        '{0}: TTM {1}, FY25 {2}, FY24 {3}, FY23 {4}' -f $name, $ttm[$name], $series[0], $series[1], $series[2]
    }
}
$workingCapital = foreach ($index in 0..4) {
    [decimal]$filed.ReceivablesUse[$index] + [decimal]$filed.InventoryUse[$index] +
        [decimal]$filed.OtherAssetsUse[$index] - [decimal]$filed.PayablesSource[$index] -
        [decimal]$filed.OtherLiabilitiesSource[$index]
}
'Working-capital cash use proxy, before customer funds, cards and leases: {0}, {1}, {2}, {3}' -f ($workingCapital[0] + $workingCapital[3] - $workingCapital[4]), $workingCapital[0], $workingCapital[1], $workingCapital[2]
'TTM operating margin: {0:P2}' -f ($ttm.OperatingIncome / $ttm.Revenue)
'FY25, FY24, FY23 operating margin: {0:P2}, {1:P2}, {2:P2}' -f ([decimal]3201/28893), ([decimal]2631/20777), ([decimal]2207/15107)
'TTM, FY25, FY24, FY23 EBIT / below-EBIT interest and other financial losses: {0:F2}x, {1:F2}x, {2:F2}x, {3:F2}x' -f ($ttm.OperatingIncome / $ttm.NonOperatingInterestAndOtherLoss), ([decimal]3201/160), ([decimal]2631/165), ([decimal]2207/174)
'Point-in-time diluted proxy: {0}' -f ($latestBasic + $quarterDiluted - $quarterBasic)
'Debt {0}; cash + revolver {1}; issuer available assets + revolver {2}' -f ($currentDebt + $longTermDebt), ($cash + $revolver), ($availableAssets + $revolver)
'Segment bridge: {0}; YoY change in Brazil direct contribution: {1}' -f ($segBrazil + $segMexico + $segArgentina + $segOthers - $corporateCosts), ($segBrazil - $segBrazilPrior)
'FY25 GMV per item: {0:F2}; commerce revenue per item: {1:F2}; commerce revenue / GMV: {2:P2}' -f ([decimal]$filed.GMV[0] / $filed.Items[0]), ([decimal]$filed.CommerceRevenue[0] / $filed.Items[0]), ([decimal]$filed.CommerceRevenue[0] / $filed.GMV[0])
'TTM GMV per item: {0:F2}; commerce revenue per item: {1:F2}' -f ($ttm.GMV / $ttm.Items), ($ttm.CommerceRevenue / $ttm.Items)
'TTM credit revenue: {0}' -f $ttm.CreditRevenue
'FY23 buyback reported cash/share {0:F0}; before allocation, including reported related FX/share {1:F0}' -f ([decimal]$filed.BuybackCash[2] * 1000000 / $buybackShares2023), (([decimal]$filed.BuybackCash[2] + $buybackFX2023) * 1000000 / $buybackShares2023)
'TTM, FY25, FY24 net income / average equity: {0:P1}, {1:P1}, {2:P1}' -f ($ttm.NetIncome / (($bookEquitySeptember2025 + $bookEquitySeptember2026) / 2)), ([decimal]$filed.NetIncome[0] / (($bookEquity2024 + $bookEquity2025) / 2)), ([decimal]$filed.NetIncome[1] / (($bookEquity2023 + $bookEquity2024) / 2))
