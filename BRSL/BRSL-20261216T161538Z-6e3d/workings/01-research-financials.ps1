$ErrorActionPreference = 'Stop'

# USD millions. Order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
# FY2025 20-F, F-5 and F-7; September 2026 6-K, statements of operations and cash flows.
$lines = [ordered]@{
    Revenue = @(2511, 2512, 2529, 1778, 1843)
    PretaxIncome = @(299, 521, 488, 225, 180)
    NetInterest = @(172, 206, 207, 143, 130)
    FXLoss = @(124, -52, 44, -17, 132)
    OtherNonOperatingExpense = @(39, 16, 13, 14, 23)
    NetIncomeContinuing = @(135, 271, 265, 164, 43)
    NetIncomeContinuingParent = @(-1, 117, 116, 91, -62)
    NetIncomeTotal = @(287, 508, 307, 164, 195)
    NetIncomeTotalParent = @(147, 348, 156, 91, 86)
    DepreciationAndAmortization = @(221, 204, 215, 170, 163)
    LicenseAmortization = @(223, 198, 199, 300, 154)
    Capex = @(316, 149, 147, 313, 239)
    ReceivablesCashFlow = @(-14, -85, -55, 46, -4)
    InventoryCashFlow = @(1, -5, -21, -8, -4)
    PayablesCashFlow = @(89, 106, 54, -48, 44)
    OtherAssetLiabilityCashFlow = @(-22, 26, 63, -32, 48)
    StockCompensation = @(15, 38, 34, 20, 15)
    UpfrontLottoFees = @(926, 0, 0, 1675, 579)
    SPInvestment = @(53, 0, 0, 0, 0)
    RDExpense = @(47, 43, 36, 43, 33)
    OperatingCashFlow = @(-193, 709, 888, -1101, 29)
}
$cash = [decimal]538
$debtPrincipal = [decimal]4421
$fy25Q4AdjustedEbitda = [decimal]304
$nineMonths26AdjustedEbitda = [decimal]861
$fy25ServiceCost = [decimal]1116
$fy25ServiceRevenue = [decimal]2360
$fy25ProductCost = [decimal]128
$fy25ProductRevenue = [decimal]151
$quarterDiluted = [decimal]185
$quarterBasic = [decimal]184
$septemberBasic = [decimal]182
$subsequentRepurchases = [decimal]'1.5'

$test = [decimal]'1.10' * [decimal]'1.10'
if ($test -ne [decimal]'1.21') { throw 'Decimal arithmetic check failed.' }
"Decimal check: $test"

$lines['OperatingIncome'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.PretaxIncome[$i] + $lines.NetInterest[$i] + $lines.FXLoss[$i] + $lines.OtherNonOperatingExpense[$i]
}
$lines['TradeWorkingCapitalInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$lines.ReceivablesCashFlow[$i] + $lines.InventoryCashFlow[$i] + $lines.PayablesCashFlow[$i])
}
$lines['BroadWorkingCapitalInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.TradeWorkingCapitalInvestment[$i] - $lines.OtherAssetLiabilityCashFlow[$i]
}
$lines['OCFBeforeLottoFees'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.OperatingCashFlow[$i] + $lines.UpfrontLottoFees[$i]
}
$lines['ContractRevenueBeforeLicenseAmortization'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$lines.Revenue[$i] + $lines.LicenseAmortization[$i]
}
$results = [ordered]@{}
foreach ($item in $lines.Keys) {
    $v = $lines[$item]
    $results[$item] = [decimal]$v[0] + $v[3] - $v[4]
    '{0,-43} {1,8} {2,8} {3,8} {4,8} {5,8} {6,8}' -f $item, $results[$item], $v[0], $v[1], $v[2], $v[3], $v[4]
}
'Principal less unrestricted cash: {0}' -f ($debtPrincipal - $cash)
'EBIT / net interest: {0:N2}x' -f ($results.OperatingIncome / $results.NetInterest)
'Adjusted EBITDA / net interest: {0:N2}x' -f (($fy25Q4AdjustedEbitda + $nineMonths26AdjustedEbitda) / $results.NetInterest)
'Illustrative valuation-date diluted shares (millions): {0:N1}' -f ($septemberBasic - $subsequentRepurchases + $quarterDiluted - $quarterBasic)
'ASR per share: {0:N2}' -f ([decimal]250 / [decimal]'15.2')
'Program through November 4 per share: {0:N2}' -f (([decimal]500 - 168 + 15) / ([decimal]'21.4' + [decimal]'1.5'))
'FY25 OCF before Lotto cash fee, less capex: {0}' -f ([decimal]$lines.OCFBeforeLottoFees[0] - $lines.Capex[0])
'LTM OCF before Lotto cash fee, less capex: {0}' -f ($results.OCFBeforeLottoFees - $results.Capex)
'FY25 service cost / service revenue: {0:P1}' -f ($fy25ServiceCost / $fy25ServiceRevenue)
'FY25 service cost / service revenue before licence amortization: {0:P1}' -f ($fy25ServiceCost / ($fy25ServiceRevenue + $lines.LicenseAmortization[0]))
'FY25 product cost / product revenue: {0:P1}' -f ($fy25ProductCost / $fy25ProductRevenue)
