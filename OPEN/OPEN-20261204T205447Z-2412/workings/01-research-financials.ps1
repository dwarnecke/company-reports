$annual = [ordered]@{
    Revenue = 4371, 5153, 6946
    GrossProfit = 350, 433, 487
    OperatingIncome = -287, -320, -386
    NetIncome = -1300, -392, -275
    DepreciationAndAmortization = 44, 48, 65
    CashCapex = 12, 25, 37
    CashFlowFromInventory = 1172, -449, 2613
    CashFlowFromEscrow = 2, 3, 21
    CashFlowFromOtherAssets = -9, -10, -19
    CashFlowFromPayables = -7, 31, -38
    NetMortgageInventoryInvestment = 0, 0, -1
    StockCompensation = 159, 114, 126
    CapitalizedStockCompensation = 4, 15, 23
    CashAcquisitions = 0, 0, 0
    PrivateEquityPurchases = 6, 0, 0
    InventoryWriteDown = 57, 57, 65
    RestructuringExpense = 10, 17, 14
    DebtExtinguishmentIncome = -924, -2, 216
    InterestExpense = 131, 133, 211
    OperatingCashFlow = 1049, -595, 2344
    HomesSold = 11791, 13593, 18708
}
# Nine months ended September 30, 2026 and September 30, 2025.
$interim = @{
    Revenue = 2625, 3635
    GrossProfit = 196, 293
    OperatingIncome = -490, -137
    NetIncome = -553, -204
    DepreciationAndAmortization = 24, 33
    CashCapex = 13, 9
    CashFlowFromInventory = -1703, 1054
    CashFlowFromEscrow = -10, -3
    CashFlowFromOtherAssets = 38, -15
    CashFlowFromPayables = -26, 4
    NetMortgageInventoryInvestment = 1, 0
    StockCompensation = 347, 54
    CapitalizedStockCompensation = 6, 3
    CashAcquisitions = 10, 0
    PrivateEquityPurchases = 5, 6
    InventoryWriteDown = 76, 48
    RestructuringExpense = 3, 10
    DebtExtinguishmentIncome = -1, 9
    InterestExpense = 90, 103
    OperatingCashFlow = -1796, 979
    HomesSold = 6988, 9813
}
$downturn = [ordered]@{
    Revenue = 15567, 8021, 2583
    OperatingIncome = -931, -568, -186
    NetIncome = -1353, -662, -253
    DepreciationAndAmortization = 83, 47, 39
    CashCapex = 37, 33, 17
    CashFlowFromInventory = 896, -5656, 834
    CashFlowFromEscrow = 54, -83, 12
    CashFlowFromOtherAssets = 37, -52, 3
    CashFlowFromPayables = -25, 76, -4
    StockCompensation = 171, 536, 38
    CashAcquisitions = 10, 33, 0
    PurchasedIntangibles = 0, 1, 0
    PrivateEquityPurchases = 25, 15, 0
    InventoryWriteDown = 737, 56, 8
}
$check = [decimal]100 + [decimal]75 - [decimal]60
if ($check -ne [decimal]115) { throw 'The trailing-period arithmetic check failed.' }

$trailing = @{}
foreach ($line in $annual.Keys) {
    $trailing[$line] = [decimal]$annual[$line][0] + [decimal]$interim[$line][0] - [decimal]$interim[$line][1]
    '{0}, {1}, {2}, {3}, {4}' -f $line, $trailing[$line], $annual[$line][0], $annual[$line][1], $annual[$line][2]
}

$trailingWorkingCapital = -($trailing.CashFlowFromInventory + $trailing.CashFlowFromEscrow + $trailing.CashFlowFromOtherAssets + $trailing.CashFlowFromPayables)
"Trailing core working capital investment: $trailingWorkingCapital"
for ($year = 0; $year -lt 3; $year++) {
    $investment = -([decimal]$annual.CashFlowFromInventory[$year] + [decimal]$annual.CashFlowFromEscrow[$year] + [decimal]$annual.CashFlowFromOtherAssets[$year] + [decimal]$annual.CashFlowFromPayables[$year])
    'FY {0} core working capital investment: {1}' -f (2025 - $year), $investment
}
'Trailing EBIT / interest: {0:N2}x' -f ($trailing.OperatingIncome / $trailing.InterestExpense)
for ($year = 0; $year -lt 3; $year++) {
    $investment = -([decimal]$downturn.CashFlowFromInventory[$year] + [decimal]$downturn.CashFlowFromEscrow[$year] + [decimal]$downturn.CashFlowFromOtherAssets[$year] + [decimal]$downturn.CashFlowFromPayables[$year])
    'FY {0} core working capital investment: {1}' -f (2022 - $year), $investment
}
