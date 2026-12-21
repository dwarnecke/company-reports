$ErrorActionPreference = 'Stop'

# Autodesk FY26 10-K, FY24 10-K and October 2026 10-Q. USD millions or millions of shares.
$annual = [ordered]@{
    Revenue = @(7206, 6131, 5497)
    EBIT = @(1578, 1354, 1128)
    NetIncome = @(1124, 1112, 906)
    DepreciationAmortizationAccretion = @(195, 180, 139)
    Capex = @(43, 40, 31)
    ResearchAndDevelopmentExpense = @(1643, 1485, 1373)
    StockCompensation = @(788, 683, 703)
    ReceivablesCashChange = @(-431, -132, 86)
    PrepaidsCashChange = @(-1051, -488, -256)
    PayablesCashChange = @(455, 238, 27)
    DeferredRevenueCashChange = @(555, -134, -316)
    ContractCostAmortization = @(536, 212, 140)
    CloudImplementationAmortization = @(43, 53, 42)
    PurchasedIntangibles = @(33, 62, 30)
    CashAcquisitions = @(0, 825, 70)
    Restructuring = @(216, 15, 0)
    ESPPCatchUpExpense = @(54, 0, 0)
    OperatingCashFlow = @(2452, 1607, 1313)
    CashRepurchases = @(1402, 852, 795)
}
$nineMonths = @{
    Revenue = @(6140, 5249); EBIT = @(1691, 1147); NetIncome = @(1546, 808)
    DepreciationAmortizationAccretion = @(190, 145); Capex = @(44, 26)
    ResearchAndDevelopmentExpense = @(1384, 1223)
    StockCompensation = @(525, 607); ReceivablesCashChange = @(520, 202)
    PrepaidsCashChange = @(-454, -819); PayablesCashChange = @(-342, 95)
    DeferredRevenueCashChange = @(-517, -286); ContractCostAmortization = @(520, 364)
    CloudImplementationAmortization = @(43, 31)
    PurchasedIntangibles = @(96, 27); CashAcquisitions = @(3584, 0)
    Restructuring = @(30, 116); OperatingCashFlow = @(1986, 1463)
    ESPPCatchUpExpense = @(0, 54)
    CashRepurchases = @(1251, 1071)
}
$basicCoverShares = 208
$quarterBasicAverage = 209
$quarterDilutedAverage = 210
$cash = 1677
$marketableSecurities = @(36, 188)
$revolver = 2000
$commercialPaper = 1000
$commercialPaperRate = 0.043
$notePrincipal = @(500, 500, 500, 1000, 500, 500)
$noteCoupon = @(0.0505, 0.0565, 0.0530, 0.0240, 0.0285, 0.0350)
$bookEquity = @(1145, 1855, 2621, 3045)
$grossDebtByYear = @(2300, 2300, 2300, 2500)
$normalizedTax = 0.21
$buybackStartShares = 215
$cashInterestFY26 = 76

$ttm = @{}
foreach ($line in $annual.Keys) {
    $ttm[$line] = $annual[$line][0] + $nineMonths[$line][0] - $nineMonths[$line][1]
    '{0,-33} {1,6:N0} {2,6:N0} {3,6:N0} {4,6:N0}' -f $line, $ttm[$line], $annual[$line][0], $annual[$line][1], $annual[$line][2]
}
$workingCapitalLines = @('ReceivablesCashChange','PrepaidsCashChange','PayablesCashChange','DeferredRevenueCashChange')
$workingCapitalTtm = -($workingCapitalLines | ForEach-Object { $ttm[$_] } | Measure-Object -Sum).Sum
$workingCapitalFy = for ($index = 0; $index -lt 3; $index++) {
    -($workingCapitalLines | ForEach-Object { $annual[$_][$index] } | Measure-Object -Sum).Sum
}
'Working capital investment, TTM/FY26/FY25/FY24: {0}, {1}' -f $workingCapitalTtm, ($workingCapitalFy -join ', ')
'Nine-month revenue growth: {0:P1}' -f ($nineMonths.Revenue[0] / $nineMonths.Revenue[1] - 1)
'FY24 to FY26 CAGR: {0:P1}' -f ([math]::Pow($annual.Revenue[0] / $annual.Revenue[2], 0.5) - 1)
'TTM GAAP EBIT margin: {0:P1}' -f ($ttm.EBIT / $ttm.Revenue)
'TTM CFO less capex and cash-flow SBC, before intangibles and M&A: {0:N0}' -f ($ttm.OperatingCashFlow - $ttm.Capex - $ttm.StockCompensation)
'Estimated point-in-time diluted shares (millions): {0}' -f ($basicCoverShares + $quarterDilutedAverage - $quarterBasicAverage)
'Basic share count change: {0:P1}' -f ($basicCoverShares / $buybackStartShares - 1)
'Payments for common-stock repurchases, FY24-FY26 plus 9M FY27: {0:N0}' -f (($annual.CashRepurchases | Measure-Object -Sum).Sum + $nineMonths.CashRepurchases[0])

$cashAndSecurities = $cash + ($marketableSecurities | Measure-Object -Sum).Sum
$debt = $commercialPaper + ($notePrincipal | Measure-Object -Sum).Sum
$interest = $commercialPaper * $commercialPaperRate
for ($index = 0; $index -lt $notePrincipal.Count; $index++) {
    $interest += $notePrincipal[$index] * $noteCoupon[$index]
}
'Cash and marketable securities: {0:N0}; debt principal: {1:N0}; net debt: {2:N0}' -f $cashAndSecurities, $debt, ($debt - $cashAndSecurities)
'Undrawn revolver net of CP: {0:N0}; liquidity including net availability: {1:N0}' -f ($revolver - $commercialPaper), ($cashAndSecurities + $revolver - $commercialPaper)
'Run-rate coupon interest: {0:N1}; EBIT coverage: {1:N1}x; FY26 EBIT/cash interest: {2:N1}x' -f $interest, ($ttm.EBIT / $interest), ($annual.EBIT[0] / $cashInterestFY26)
'Gross debt / (TTM EBIT + cash-flow D&A): {0:N2}x' -f ($debt / ($ttm.EBIT + $ttm.DepreciationAmortizationAccretion))
for ($index = 1; $index -le 3; $index++) {
    $averageCapital = ($bookEquity[$index] + $grossDebtByYear[$index] + $bookEquity[$index - 1] + $grossDebtByYear[$index - 1]) / 2
    $nopat = $annual.EBIT[3 - $index] * (1 - $normalizedTax)
    'FY{0} NOPAT / avg gross-debt-plus-equity: {1:P1}' -f (23 + $index), ($nopat / $averageCapital)
}
