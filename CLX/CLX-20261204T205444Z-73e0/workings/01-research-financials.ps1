$ErrorActionPreference = 'Stop'

# USD millions. Period order is FY26, FY25, FY24, September 2026 quarter,
# September 2025 quarter. Cash-flow inputs carry statement signs.
$inputs = [ordered]@{
    Sales        = @(6720, 7104, 7093, 1905, 1429)
    GrossProfit  = @(2844, 3213, 3048, 770, 596)
    SellingAdmin = @(1066, 1124, 1167, 290, 277)
    Advertising  = @(749, 770, 832, 190, 166)
    Research     = @(116, 121, 126, 29, 28)
    DisposalLoss = @(0, 118, 240, 0, 0)
    PensionCharge = @(0, 0, 171, 0, 0)
    Pretax       = @(791, 1078, 398, 207, 107)
    NetIncome    = @(601, 824, 292, 173, 82)
    ParentIncome = @(587, 810, 280, 170, 80)
    Interest     = @(130, 88, 90, 52, 23)
    DepAmort     = @(247, 219, 235, 74, 56)
    SBC          = @(48, 81, 74, 9, 10)
    Capex        = @(207, 220, 212, 38, 36)
    ReceivableCF = @(151, -145, -34, 42, 118)
    InventoryCF  = @(-71, 63, 55, -4, -55)
    PrepaidCF    = @(2, -9, 25, -44, -41)
    PayablesCF   = @(38, -124, -140, -68, -40)
    CFO          = @(612, 981, 695, 143, 93)
    Acquisitions = @(2104, 0, 0, 0, 0)
    GladBuyout   = @(476, 0, 0, 0, 0)
    DisposalCash = @(0, 128, 17, 0, 0)
    Buybacks     = @(256, 332, 0, 0, 129)
    AdjustedEBIT = @(1030, 1316, 1045, 284, 160)
}

$commonShares = [decimal]121147396
$averageBasic = [decimal]121619000
$averageDiluted = [decimal]122027000
$shortDebt = [decimal]1175
$currentLongDebt = [decimal]1
$longDebt = [decimal]3982
$cash = [decimal]184
$committedCredit = [decimal]1964
$afterTaxProfit = @([decimal]775, [decimal]1027, [decimal]841)
$averageCapital = @([decimal]4202, [decimal]3009, [decimal]2978)
$fy26ProFormaRevenue = [decimal]7331
$fy25ProFormaRevenue = [decimal]7882
$fy26GojoIncluded = [decimal]211
$fy19Sales = [decimal]6214
$lastQuarterInterest = [decimal]52
$buybackCosts = @([decimal]254, [decimal]332)
$buybackShares = @([decimal]'2.157', [decimal]'2.260')
$dilutedFY24 = [decimal]'124.804'
$dilutedFY26 = [decimal]'122.132'
$gojoValueAfterTaxBenefits = [decimal]1920
$gojoPurchaseAccounting = [decimal]2147
$transactionEbitdaMultiple = [decimal]'11.9'
$installedDispensers = [decimal]20
$gojoAnnualRevenue = [decimal]800
$gojoB2BRevenueFraction = [decimal]'0.80'
$gladInterestPurchased = [decimal]'0.20'
$segmentProfit = [ordered]@{
    HealthWellness = @([decimal]2697, [decimal]2697, [decimal]678, [decimal]840)
    Household = @([decimal]1787, [decimal]2001, [decimal]192, [decimal]325)
    Lifestyle = @([decimal]1123, [decimal]1303, [decimal]208, [decimal]290)
    International = @([decimal]1113, [decimal]1065, [decimal]113, [decimal]110)
}
$peerSalesEnds = [ordered]@{
    PGFabricHomeCare = @([decimal]22080, [decimal]30314)
    ChurchDwight = @([decimal]'4357.7', [decimal]'6203.2')
}

function Get-Ttm([decimal[]]$Values) {
    $Values[0] + $Values[3] - $Values[4]
}

if ((Get-Ttm @(100, 98, 97, 30, 20)) -ne [decimal]110) {
    throw 'Quarter replacement check failed.'
}

$annual = [ordered]@{}
foreach ($key in $inputs.Keys) {
    $annual[$key] = [decimal[]]$inputs[$key]
}

$annual.OperatingSubtotal = @(for ($period = 0; $period -lt 5; $period++) {
    $annual.GrossProfit[$period] - $annual.SellingAdmin[$period] -
        $annual.Advertising[$period] - $annual.Research[$period]
})
$annual.OperatingAfterSpecials = @(for ($period = 0; $period -lt 5; $period++) {
    $annual.OperatingSubtotal[$period] - $annual.DisposalLoss[$period] -
        $annual.PensionCharge[$period]
})
$annual.WorkingCapitalInvestment = @(for ($period = 0; $period -lt 5; $period++) {
    -($annual.ReceivableCF[$period] + $annual.InventoryCF[$period] +
        $annual.PrepaidCF[$period] + $annual.PayablesCF[$period])
})

'Line | TTM | FY26 | FY25 | FY24 | Sep-26 Q | Sep-25 Q'
foreach ($key in $annual.Keys) {
    $values = $annual[$key]
    "$key | $(Get-Ttm $values) | $($values -join ' | ')"
}

$ttmOperating = Get-Ttm $annual.OperatingSubtotal
$ttmInterest = Get-Ttm $annual.Interest
$ttmDepAmort = Get-Ttm $annual.DepAmort
$grossDebt = $shortDebt + $currentLongDebt + $longDebt
$netDebt = $grossDebt - $cash
"Gross debt: $grossDebt. Net debt: $netDebt. Unrestricted cash and unused firm revolvers: $($cash + $committedCredit)."
"TTM operating subtotal / interest: $([decimal]::Round($ttmOperating / $ttmInterest, 2))x"
"TTM operating subtotal plus D&A / interest: $([decimal]::Round(($ttmOperating + $ttmDepAmort) / $ttmInterest, 2))x"
"TTM net debt / (operating subtotal plus D&A): $([decimal]::Round($netDebt / ($ttmOperating + $ttmDepAmort), 2))x"
"Latest basic plus quarterly incremental dilution: $($commonShares + $averageDiluted - $averageBasic)"
"FY26 pro forma revenue relative to FY25: $([decimal]::Round(100 * ($fy26ProFormaRevenue / $fy25ProFormaRevenue - 1), 2))%"
"FY26 legacy reported sales: $($annual.Sales[0] - $fy26GojoIncluded)"
"FY26 vs FY19 reported total growth: $([decimal]::Round(100 * ($annual.Sales[0] / $fy19Sales - 1), 2))%"
for ($period = 0; $period -lt 3; $period++) {
    "FY$(26-$period) adjusted return on company capital employed: $([decimal]::Round(100 * $afterTaxProfit[$period] / $averageCapital[$period], 2))%"
}
"Annualized latest quarter interest: $($lastQuarterInterest * [decimal]4)."
"FY26/FY25 cash buyback price before excise: $([decimal]::Round($buybackCosts[0] / $buybackShares[0], 2)) / $([decimal]::Round($buybackCosts[1] / $buybackShares[1], 2))."
"FY24 to FY26 annual average diluted shares reduction: $($dilutedFY24 - $dilutedFY26) million, $([decimal]::Round(100 * (1 - $dilutedFY26 / $dilutedFY24), 2))%."
$impliedGojoEbitda = $gojoValueAfterTaxBenefits / $transactionEbitdaMultiple
"Implied GOJO EBITDA: $([decimal]::Round($impliedGojoEbitda, 2)), or $([decimal]::Round(100 * $impliedGojoEbitda / $gojoPurchaseAccounting, 2))% of purchase consideration."
"GOJO mixed B2B sales per installed dispenser, rough endpoints: $($gojoAnnualRevenue * $gojoB2BRevenueFraction / $installedDispensers) to $($gojoAnnualRevenue / $installedDispensers)."
"Glad implied venture value at pro-rata purchase price: $($annual.GladBuyout[0] / $gladInterestPurchased)."
"FY26/FY25 adjusted EBIT margins: $([decimal]::Round(100 * $annual.AdjustedEBIT[0] / $annual.Sales[0], 2))% / $([decimal]::Round(100 * $annual.AdjustedEBIT[1] / $annual.Sales[1], 2))%."
foreach ($segment in $segmentProfit.Keys) {
    $values = $segmentProfit[$segment]
    "$segment FY26/FY25 adjusted segment margin: $([decimal]::Round(100 * $values[2] / $values[0], 2))% / $([decimal]::Round(100 * $values[3] / $values[1], 2))%."
}
foreach ($peer in $peerSalesEnds.Keys) {
    $values = $peerSalesEnds[$peer]
    "$peer total sales growth over peer comparison window: $([decimal]::Round(100 * ($values[1] / $values[0] - 1), 2))%."
}
