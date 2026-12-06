$ErrorActionPreference = 'Stop'

# Sourced inputs in USD millions. Annual = 2025, 2024, 2023.
# YTD = first 39 weeks of FY2026, FY2025. Expenses and uses are positive
# except the cash-flow statement's signed movements in assets and liabilities.
$annual = [ordered]@{
    Revenue = @(7291, 7307, 7429)
    GrossProfit = @(3189, 3234, 3236)
    OperatingIncome = @(1126, 1266, 1285)
    NetIncome = @(649, 798, 878)
    Interest = @(276, 312, 345)
    Depreciation = @(254, 282, 269)
    Capex = @(237, 226, 298)
    ReceivablesCash = @(25, 18, 2)
    InventoryCash = @(37, -26, -2)
    PayablesAccrualsCash = @(111, -50, -109)
    IncomeTaxesPayableCash = @(-57, -23, 34)
    OtherAssetsLiabilitiesCash = @(-3, -12, -7)
    StockComp = @(31, 40, 43)
    OperatingCash = @(1102, 886, 954)
    NoncoreAssetProceeds = @(9, 0, 0)
    EastonProceeds = @(0, 40, 0)
    OtherInvestingCash = @(1, 24, 12)
}
$ytd = @{
    Revenue = @(4469, 4567)
    GrossProfit = @(1917, 1945)
    OperatingIncome = @(555, 527)
    NetIncome = @(339, 246)
    Interest = @(190, 208)
    Depreciation = @(177, 191)
    Capex = @(155, 174)
    ReceivablesCash = @(3, 36)
    InventoryCash = @(-582, -516)
    PayablesAccrualsCash = @(475, 390)
    IncomeTaxesPayableCash = @(-86, -124)
    OtherAssetsLiabilitiesCash = @(-44, -23)
    StockComp = @(17, 25)
    OperatingCash = @(251, 225)
    NoncoreAssetProceeds = @(8, 9)
    EastonProceeds = @(0, 0)
    OtherInvestingCash = @(1, -2)
}
$ytdAdjustedOperatingIncome = @(497, 542)
$ytdAdjustedNetIncome = @(242, 254)
$annualAdjustedOperatingIncome = [decimal]1156
$annualAdjustedNetIncome = [decimal]669
$tariffRefundOperating = [decimal]80
$tariffRefundCashAndInterest = [decimal]85
$interchangeCash = [decimal]88
$tariffTaxRate = [decimal]0.25
$q3BasicSharesAtCoverInMillions = [decimal]197.824759
$q3IncrementalAwardsInMillions = [decimal]1
$debtCarrying = [decimal]3367
$cash = [decimal]318
$creditAvailable = [decimal]741
$debtPrincipal = @(444, 232, 844, 284, 802, 575, 201)
$repurchaseInputs = @(
    @{ Year = 'FY2024'; Cost = 400; Shares = 10.425 },
    @{ Year = 'FY2025'; Cost = 400; Shares = 15.072 },
    @{ Year = 'YTD2026'; Cost = 60; Shares = 3.414 }
)
# Capital excluding operating lease assets/liabilities, with rent in EBIT.
$operatingAssets = @(@(180,699,106,1127,628,165), @(205,734,114,1127,628,165))
$operatingLiabilities = @(@(465,579), @(338,584))

$decimalCheck = [decimal]100 * [decimal]1.05 * [decimal]1.05
if ($decimalCheck -ne [decimal]110.25) { throw 'Decimal arithmetic check failed.' }
$ttm = @{}
foreach ($line in $annual.Keys) {
    $ttm[$line] = [decimal]$annual[$line][0] + [decimal]$ytd[$line][0] - [decimal]$ytd[$line][1]
    '{0,-28} {1,7} {2,7} {3,7} {4,7}' -f $line, $ttm[$line], $annual[$line][0], $annual[$line][1], $annual[$line][2]
}

$ttmWorkingCapital = -($ttm.ReceivablesCash + $ttm.InventoryCash + $ttm.PayablesAccrualsCash)
'Working-capital investment, TTM and fiscal years: {0}' -f $ttmWorkingCapital
for ($i = 0; $i -lt 3; $i++) {
    -([decimal]$annual.ReceivablesCash[$i] + [decimal]$annual.InventoryCash[$i] + [decimal]$annual.PayablesAccrualsCash[$i])
}
$adjustedTtmEbit = $annualAdjustedOperatingIncome + [decimal]$ytdAdjustedOperatingIncome[0] - [decimal]$ytdAdjustedOperatingIncome[1]
$normalizedTtmEbit = $adjustedTtmEbit - $tariffRefundOperating
$adjustedTtmNetIncome = $annualAdjustedNetIncome + [decimal]$ytdAdjustedNetIncome[0] - [decimal]$ytdAdjustedNetIncome[1]
$normalizedTtmNetIncome = $adjustedTtmNetIncome - $tariffRefundCashAndInterest * (1 - $tariffTaxRate)
'TTM company-adjusted / normalized EBIT: {0} / {1}' -f $adjustedTtmEbit, $normalizedTtmEbit
'TTM company-adjusted / normalized net income: {0} / {1}' -f $adjustedTtmNetIncome, $normalizedTtmNetIncome
'TTM cash from operations excluding both cash recoveries, before any associated taxes: {0}' -f ($ttm.OperatingCash - $interchangeCash - $tariffRefundCashAndInterest)
'FY2025 and current normalized operating margin: {0:P2} / {1:P2}' -f ($annualAdjustedOperatingIncome / [decimal]$annual.Revenue[0]), ($normalizedTtmEbit / $ttm.Revenue)
'TTM reported and normalized EBIT / interest: {0:N2}x / {1:N2}x' -f ($ttm.OperatingIncome / $ttm.Interest), ($normalizedTtmEbit / $ttm.Interest)
'Current diluted proxy, million shares: {0:N2}' -f ($q3BasicSharesAtCoverInMillions + $q3IncrementalAwardsInMillions)
'Notes principal / carrying net debt / cash plus unused revolving credit: {0} / {1} / {2}' -f (($debtPrincipal | Measure-Object -Sum).Sum), ($debtCarrying - $cash), ($cash + $creditAvailable)
foreach ($item in $repurchaseInputs) {
    '{0} buyback price: {1:N2}' -f $item.Year, ([decimal]$item.Cost / [decimal]$item.Shares)
}
$averageCapital = [decimal]0
for ($i = 0; $i -lt 2; $i++) {
    foreach ($asset in $operatingAssets[$i]) { $averageCapital += [decimal]$asset / 2 }
    foreach ($liability in $operatingLiabilities[$i]) { $averageCapital -= [decimal]$liability / 2 }
}
'FY2025 average operating capital and adjusted NOPAT proxy return: {0} / {1:P1}' -f $averageCapital, ($annualAdjustedOperatingIncome * (1 - $tariffTaxRate) / $averageCapital)

