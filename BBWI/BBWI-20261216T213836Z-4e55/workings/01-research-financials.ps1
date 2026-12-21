$ErrorActionPreference = 'Stop'

# USD millions, ordered FY2025, FY2024, FY2023, 39 weeks 2026, 39 weeks 2025.
# FY2025 Form 10-K, Item 8 statements and Notes 1, 3 and 5.
# October 31, 2026 Form 10-Q, Part I Items 1 and 2.
$lines = [ordered]@{
    'Net sales' = [decimal[]](7291, 7307, 7429, 4469, 4567)
    'Operating income' = [decimal[]](1126, 1266, 1285, 555, 527)
    'Interest expense' = [decimal[]](276, 312, 345, 190, 208)
    'Net income' = [decimal[]](649, 798, 878, 339, 246)
    'D&A' = [decimal[]](254, 282, 269, 177, 191)
    'Cash capex' = [decimal[]](237, 226, 298, 155, 174)
    'SBC expense' = [decimal[]](31, 40, 43, 17, 25)
    'Receivables contribution' = [decimal[]](25, 18, 2, 3, 36)
    'Inventory contribution' = [decimal[]](37, -26, -2, -582, -516)
    'Payables, accruals and other contribution' = [decimal[]](111, -50, -109, 475, 390)
    'Income taxes payable contribution' = [decimal[]](-57, -23, 34, -86, -124)
    'Other assets and liabilities contribution' = [decimal[]](-3, -12, -7, -44, -23)
    'Noncore asset sale cash proceeds' = [decimal[]](9, 0, 0, 8, 9)
    'Easton sale cash proceeds' = [decimal[]](0, 40, 0, 0, 0)
    'Other investing cash flow, net inflow' = [decimal[]](1, 24, 12, 1, -2)
    'Cash from operations' = [decimal[]](1102, 886, 954, 251, 225)
}
$adjustedEbit = [decimal[]](1156, 1266, 1285, 497, 542)
$adjustedNetIncome = [decimal[]](669, 773, 0, 242, 254)
$interchangeCash = [decimal]88
$tariffRefundEbit = [decimal]80
$tariffRefundCash = [decimal]85
$refundTaxRate = [decimal]0.25
$testTrailingValues = [decimal[]](100, 0, 0, 30, 20)
$coverShares = [decimal]197824759
$dilutiveAwards = [decimal]1000000
$cashOctober = [decimal]318
$debtPrincipal = [decimal[]](444,232,844,284,802,575,201)
$debtCoupons = [decimal[]](0.0525,0.075,0.06625,0.0695,0.06875,0.0675,0.076)
$undrawnAbl = [decimal]741
$usSales = [decimal]6584
$activeMembers = [decimal]40
$storeSalesFY25 = [decimal]5582
$storeSalesFY24 = [decimal]5534
$fy25StoresStart = [decimal]1895
$fy25StoresEnd = [decimal]1927
$fy24StoresStart = [decimal]1850
$repurchasesFY25 = [decimal]400
$repurchasesFY24 = [decimal]400
$sharesBoughtFY25 = [decimal]15.072
$sharesBoughtFY24 = [decimal]10.425
$historicRevenue = [decimal[]](5405, 6434, 7882, 7560)
$historicEbit = [decimal[]](1040, 1604, 2009, 1376)
$fy25Debt = [decimal]3892
$fy24Debt = [decimal]3884
$fy25Equity = [decimal]-1279
$fy24Equity = [decimal]-1383
$fy25Cash = [decimal]953
$fy24Cash = [decimal]674
$fy25StoreYtd = [decimal]3529
$fy26StoreYtd = [decimal]3363
$fy25DirectYtd = [decimal]815
$fy26DirectYtd = [decimal]827
$fy25OtherYtd = [decimal]223
$fy26OtherYtd = [decimal]279
$fy25Direct = [decimal]1395
$fy25Other = [decimal]314
$fy25HolidaySales = [decimal]2724
# FY2021/2022 10-K published cash-flow contributions minus discontinued items where available.
$legacyReceivables = [decimal[]](31,38,-64,11)
$legacyInventories = [decimal[]](-40,3,-177,0)
$legacyPayables = [decimal[]](-93,166,-86,44)
$duringSpinDepreciation = [decimal[]](521,363)
$discontinuedDepreciation = [decimal[]](326,158)
$duringSpinSbc = [decimal[]](50,46)
$discontinuedSbc = [decimal[]](25,15)
$fy20ConsolidatedCapex = [decimal]228
$fy20DiscontinuedCapex = [decimal]127

function Get-Trailing([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}

if ((Get-Trailing $testTrailingValues) -ne 110) {
    throw 'Trailing-period test failed.'
}

$workingCapital = [decimal[]]::new(5)
$freeCashFlow = [decimal[]]::new(5)
for ($period = 0; $period -lt $workingCapital.Length; $period++) {
    $workingCapital[$period] = -($lines['Receivables contribution'][$period] +
        $lines['Inventory contribution'][$period] + $lines['Payables, accruals and other contribution'][$period])
    $freeCashFlow[$period] = $lines['Cash from operations'][$period] - $lines['Cash capex'][$period]
}
$lines['Operating working-capital investment'] = $workingCapital
$lines['CFO less capex'] = $freeCashFlow

'| Line ($m) | TTM | FY2025 | FY2024 | FY2023 | 39w FY2026 | 39w FY2025 |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($name in $lines.Keys) {
    $value = $lines[$name]
    "| $name | $(Get-Trailing $value) | $($value[0]) | $($value[1]) | $($value[2]) | $($value[3]) | $($value[4]) |"
}
$cleanEbit = (Get-Trailing $adjustedEbit) - $tariffRefundEbit
$cleanNetIncome = (Get-Trailing $adjustedNetIncome) - $tariffRefundCash * (1 - $refundTaxRate)
$cleanFreeCashFlow = (Get-Trailing $freeCashFlow) - $interchangeCash - $tariffRefundCash
$trailingInterest = Get-Trailing $lines['Interest expense']
$principal = [decimal]0
$cashCoupons = [decimal]0
for ($issue = 0; $issue -lt $debtPrincipal.Length; $issue++) {
    $principal += $debtPrincipal[$issue]
    $cashCoupons += $debtPrincipal[$issue] * $debtCoupons[$issue]
}
"TTM issuer adjusted EBIT $((Get-Trailing $adjustedEbit)); normalized EBIT $cleanEbit; normalized net income $('{0:F2}' -f $cleanNetIncome)"
"TTM normalized EBIT after expensing transformation charges $($cleanEbit-45); CFO less capex before one-off cash receipts $cleanFreeCashFlow"
"Normalized EBIT margin $('{0:P2}' -f ($cleanEbit / (Get-Trailing $lines['Net sales']))); holiday share of FY2025 sales $('{0:P1}' -f ($fy25HolidaySales / $lines['Net sales'][0]))"
"TTM channel sales in millions: stores $($storeSalesFY25 + $fy26StoreYtd - $fy25StoreYtd), direct $($fy25Direct + $fy26DirectYtd - $fy25DirectYtd), international and other $($fy25Other + $fy26OtherYtd - $fy25OtherYtd)"
"Interest coverage reported $('{0:F2}' -f ((Get-Trailing $lines['Operating income']) / $trailingInterest)); normalized $('{0:F2}' -f ($cleanEbit / $trailingInterest)); current annual face coupons $('{0:F2}' -f $cashCoupons)"
"Debt principal $principal; net principal $($principal-$cashOctober); cash plus undrawn ABL $($cashOctober+$undrawnAbl); estimated diluted shares $($coverShares+$dilutiveAwards)"
"Store sales per average store FY2025 $('{0:F3}' -f ($storeSalesFY25 / (($fy25StoresStart + $fy25StoresEnd) / 2))); FY2024 $('{0:F3}' -f ($storeSalesFY24 / (($fy24StoresStart + $fy25StoresStart) / 2)))"
"U.S. sales divided by active U.S. loyalty members (upper-bound proxy): $('{0:F0}' -f ($usSales / $activeMembers))"
"Average paid FY2025 $('{0:F2}' -f ($repurchasesFY25/$sharesBoughtFY25)); FY2024 $('{0:F2}' -f ($repurchasesFY24/$sharesBoughtFY24))"
$fundedCapital = ($fy25Debt + $fy25Equity + $fy24Debt + $fy24Equity) / 2
$investedCapital = $fundedCapital - ($fy25Cash + $fy24Cash) / 2
$normalizedNopat = $adjustedEbit[0] * (1 - $refundTaxRate)
"FY2025 book operating return with all cash excluded $('{0:P1}' -f ($normalizedNopat / $investedCapital)); with cash retained $('{0:P1}' -f ($normalizedNopat / $fundedCapital))"
for ($period = 0; $period -lt $historicRevenue.Length; $period++) {
    $legacyWorkingCapital = -($legacyReceivables[$period] + $legacyInventories[$period] + $legacyPayables[$period])
    "FY$(2019+$period) operating margin $('{0:P2}' -f ($historicEbit[$period] / $historicRevenue[$period])), consolidated working capital $legacyWorkingCapital"
}
for ($period = 0; $period -lt $duringSpinDepreciation.Length; $period++) {
    "FY$(2020+$period) continuing D&A $($duringSpinDepreciation[$period] - $discontinuedDepreciation[$period]), continuing SBC $($duringSpinSbc[$period] - $discontinuedSbc[$period])"
}
"FY2020 continuing cash capex $($fy20ConsolidatedCapex - $fy20DiscontinuedCapex)"
