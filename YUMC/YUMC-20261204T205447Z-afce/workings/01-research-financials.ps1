$ErrorActionPreference = 'Stop'

# U.S. dollars in millions. Columns are FY25, FY24, FY23, 9M26, 9M25.
$Rows = [ordered]@{
    Revenue = @(11797, 11303, 10978, 9886, 8974)
    OperatingProfit = @(1290, 1162, 1106, 1246, 1103)
    ConsolidatedNetIncome = @(1004, 980, 901, 930, 851)
    ParentNetIncome = @(929, 911, 827, 864, 789)
    DepreciationAmortization = @(448, 476, 453, 358, 333)
    CashCapex = @(626, 705, 710, 417, 385)
    ShareBasedCompensation = @(42, 41, 64, 33, 32)
    ReceivablesCashFlow = @(-11, -9, -6, -19, -5)
    InventoryCashFlow = @(-14, 8, -19, 22, 25)
    PrepaidAndVatCashFlow = @(-51, -27, -35, 69, -19)
    PayablesCashFlow = @(-33, -3, 84, 21, -9)
    EquityInvestments = @(14, 0, 20, 0, 14)
    BoughtIntangibles = @(0, 0, 0, 1202, 0)
    BuyoutsOfMinorities = @(8, 0, 0, 0, 8)
    AcquisitionHoldback = @(0, 0, 3, 0, 0)
    OperatingCashFlow = @(1466, 1419, 1473, 1481, 1341)
    NetInterestIncome = @(92, 129, 169, 35, 74)
    InvestmentGainLoss = @(-24, 40, -49, -12, -25)
    NetClosureAndImpairments = @(37, 39, 29, 16, 22)
    MinorityDividends = @(75, 80, 77, 63, 31)
    NewOperatingLeaseROUBeforeAdjustments = @(355, 400, 451, 191, 219)
}
$FxCnyPerUsd = [decimal]'6.7050'
$CashAndDeposits = @(535, 1132, 670)
[decimal]$Borrowings = 1549
[decimal]$FinanceLeases = 53
[decimal]$BorrowingRate = '0.018'
[decimal]$LeaseRate = '0.038'
[decimal]$AnnualOperatingProfit = 1433
$Repurchases = @(@(617, '12.4'), @(1242, '31.3'), @(1136, '24.7'), @(778, '16.6'))
[decimal]$December3IssuedShares = 335881114
# December 4 HKEX Next Day Disclosure Return, section I.B, items 1–59.
$PendingRepurchases = @(
    23400, 23600, 23600, 23900, 24100, 24300, 24150, 24250, 24250, 24350, 24800, 24350, 24450, 24400, 25100,
    25200, 25000, 24600, 24600, 6750, 23800, 23300, 23400, 23200, 23400, 22300, 23500, 24000, 24000, 23700,
    23500, 23300, 23600, 22800, 21950, 500, 300, 1250, 21550, 21700, 21600, 21800, 21700, 21900, 35600,
    35250, 35150, 35250, 35450, 35550, 35250, 34900, 34750, 34900, 34600, 34300, 34950, 39900, 112381
)
[decimal]$SeptemberAwardDilution = 1000000
$BuildCostCnyMillions = @('1.3', '1.0')
[decimal]$PizzaPurchase = 1200
[decimal]$Pizza2025Revenue = 2324
[decimal]$PizzaMarginBenefit = '0.028'
[datetime]$PizzaFundingDate = '2026-08-07'
$CompanyUnitsAndSales = @(
    @{ Brand = 'KFC'; Beginning = 10187; Ending = 11032; Sales = 8717; RestaurantCost = 7203 },
    @{ Brand = 'Pizza Hut'; Beginning = 3525; Ending = 3830; Sales = 2282; RestaurantCost = 1990 }
)
[decimal]$Fy2023OperatingProfit = 1106
[decimal]$Fy2023SpecialShareAwards = 15
$Fy2023TemporaryBenefits = @(11, 7, 44)
$HistoricalMargins = @(
    @{ Year = 2019; Revenue = 8776; GAAP = 901; Adjusted = 912 },
    @{ Year = 2020; Revenue = 8263; GAAP = 961; Adjusted = 732 },
    @{ Year = 2021; Revenue = 9853; GAAP = 1386; Adjusted = 766 },
    @{ Year = 2022; Revenue = 9569; GAAP = 629; Adjusted = 633 },
    @{ Year = 2023; Revenue = 10978; GAAP = 1106; Adjusted = 1121 }
)
# Original CNY amounts are billions except purchase and ticket data as labeled.
$CnyTranslations = [ordered]@{
    'NBS catering 2020, bn' = '3952.7'
    'NBS catering 2022, bn' = '4394.1'
    'NBS catering 2023, bn' = '5289.0'
    'NBS catering 2025, bn' = '5798.2'
    'Yum China 10-K catering comparator 2025, bn' = '5756'
    'CIC QSR GMV 2025, bn' = '1402.6'
    'CIC QSR GMV 2030, bn' = '2069.0'
    'Luckin Q3 2026 revenue, bn' = '17.8915'
    'DPC 2023 ticket' = '86.8'
    'DPC 2024 ticket' = '82.1'
    'USDA spending benchmark' = '34.7'
    'December 2036 average market order assumption' = '39'
}
[decimal]$FirstTwoYearsCapex = 705 + 626
[decimal]$CurrentYearCapexLow = 600
[decimal]$CurrentYearCapexHigh = 700

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3' -or
    (([decimal]100 + [decimal]75) - [decimal]65) -ne 110) {
    throw 'Decimal calculation check failed.'
}
Write-Output 'Decimal checks passed. Values are FY25 + 9M26 - 9M25 for TTM.'
foreach ($row in $Rows.GetEnumerator()) {
    $v = $row.Value
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    '{0}: {1} | {2} | {3} | {4} [9M inputs {5}, {6}]' -f $row.Key, $ttm, $v[0], $v[1], $v[2], $v[3], $v[4]
}
$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$Rows.ReceivablesCashFlow[$i] + [decimal]$Rows.InventoryCashFlow[$i] +
      [decimal]$Rows.PrepaidAndVatCashFlow[$i] + [decimal]$Rows.PayablesCashFlow[$i])
}
'Net working capital investment: {0} | {1} | {2} | {3} [9M inputs {4}, {5}]' -f
    ($workingCapital[0] + $workingCapital[3] - $workingCapital[4]),
    $workingCapital[0], $workingCapital[1], $workingCapital[2], $workingCapital[3], $workingCapital[4]
[decimal]$liquidAssets = 0
foreach ($balance in $CashAndDeposits) { $liquidAssets += [decimal]$balance }
'Cash and deposits: {0}; net of bank debt and finance leases: {1}' -f $liquidAssets, ($liquidAssets - $Borrowings - $FinanceLeases)
'Annualized gross financial interest proxy: {0:N2}; operating profit coverage: {1:N1}x' -f
    ($Borrowings * $BorrowingRate + $FinanceLeases * $LeaseRate),
    ($AnnualOperatingProfit / ($Borrowings * $BorrowingRate + $FinanceLeases * $LeaseRate))
foreach ($row in $Repurchases) { 'Buyback dollars per share: {0:N2}' -f ([decimal]$row[0] / [decimal]$row[1]) }
foreach ($cost in $BuildCostCnyMillions) { 'Restaurant build cost USD: {0:N0}' -f ([decimal]$cost * 1000000 / $FxCnyPerUsd) }
'Pizza royalty saving proxy USD millions: {0:N1}; unlevered pre-tax yield: {1:P1}' -f
    ($Pizza2025Revenue * $PizzaMarginBenefit), ($Pizza2025Revenue * $PizzaMarginBenefit / $PizzaPurchase)
[decimal]$pending = 0
foreach ($buyback in $PendingRepurchases) { $pending += [decimal]$buyback }
'Pending buybacks: {0:N0}; economic basic: {1:N0}; diluted proxy: {2:N0}' -f
    $pending, ($December3IssuedShares - $pending), ($December3IssuedShares - $pending + $SeptemberAwardDilution)
'Bridge maturity assuming closing-date funding: {0:yyyy-MM-dd} initial / {1:yyyy-MM-dd} maximum' -f
    $PizzaFundingDate.AddDays(180), $PizzaFundingDate.AddDays(364)
foreach ($row in $CompanyUnitsAndSales) {
    $units = ([decimal]$row.Beginning + [decimal]$row.Ending) / 2
    '{0} 2025 per-average-company-unit sales/cost/profit in USD k: {1:N0}/{2:N0}/{3:N0}' -f
        $row.Brand, ([decimal]$row.Sales * 1000 / $units), ([decimal]$row.RestaurantCost * 1000 / $units),
        (([decimal]$row.Sales - [decimal]$row.RestaurantCost) * 1000 / $units)
}
[decimal]$temporaryBenefits = 0
foreach ($benefit in $Fy2023TemporaryBenefits) { $temporaryBenefits += [decimal]$benefit }
'FY23 OP excluding special PSU expense and temporary benefits: {0}' -f
    ($Fy2023OperatingProfit + $Fy2023SpecialShareAwards - $temporaryBenefits)
foreach ($row in $HistoricalMargins) {
    '{0} GAAP/adjusted operating margin: {1:P1}/{2:P1}' -f
        $row.Year, ([decimal]$row.GAAP / [decimal]$row.Revenue), ([decimal]$row.Adjusted / [decimal]$row.Revenue)
}
foreach ($row in $CnyTranslations.GetEnumerator()) {
    '{0}: CNY {1} / USD {2:N2}' -f $row.Key, $row.Value, ([decimal]$row.Value / $FxCnyPerUsd)
}
'2024-2026 capex implied by guidance: {0}-{1} USD millions' -f
    ($FirstTwoYearsCapex + $CurrentYearCapexLow), ($FirstTwoYearsCapex + $CurrentYearCapexHigh)
