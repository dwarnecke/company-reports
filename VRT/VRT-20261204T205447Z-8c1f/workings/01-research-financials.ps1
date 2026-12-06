$ErrorActionPreference = 'Stop'

# USD millions. Vertiv FY2025 Form 10-K and September 2026 Form 10-Q.
# Each series is FY2025, FY2024, FY2023, nine months 2026, nine months 2025.
$financials = [ordered]@{
    Revenue = [decimal[]]@(10229.9, 8011.8, 6863.2, 10236.6, 7349.9)
    ProductSales = [decimal[]]@(8390.6, 6393.5, 5406.1, 8419.6, 6030.1)
    ServiceSales = [decimal[]]@(1839.3, 1618.3, 1457.1, 1817.0, 1319.8)
    OperatingProfit = [decimal[]]@(1829.7, 1367.4, 872.2, 2061.8, 1249.8)
    NetIncome = [decimal[]]@(1332.8, 495.8, 460.2, 1652.4, 887.2)
    Depreciation = [decimal[]]@(97.1, 81.6, 74.3, 106.7, 70.9)
    Amortization = [decimal[]]@(211.5, 195.4, 196.7, 224.7, 149.4)
    CapitalExpenditures = [decimal[]]@(220.0, 167.0, 127.9, 425.0, 126.7)
    CapitalizedSoftware = [decimal[]]@(6.4, 17.1, 6.7, 5.3, 4.7)
    StockBasedCompensation = [decimal[]]@(45.9, 34.6, 25.0, 50.5, 38.7)
    WorkingCapitalCashSource = [decimal[]]@(339.3, 114.1, 66.7, 540.5, -166.7)
    TaxWorkingCapitalCashSource = [decimal[]]@(-67.4, 42.8, 45.2, 80.1, -73.8)
    DeferredRevenueCashSource = [decimal[]]@(717.5, 434.5, 274.2, 2312.9, 49.4)
    CashAcquisitions = [decimal[]]@(1184.8, 17.6, 28.8, 278.1, 195.7)
    InvestmentsInAffiliates = [decimal[]]@(0, 0, 0, 29.0, 0)
    OperatingCashFlow = [decimal[]]@(2113.8, 1319.3, 900.5, 2660.6, 1108.9)
    NetInterest = [decimal[]]@(86.1, 150.4, 180.1, 19.4, 69.4)
    RestructuringExpense = [decimal[]]@(54.5, 5.3, 28.6, -8.6, 33.7)
}
[decimal]$cash = 3512.9
[decimal]$shortTermInvestments = 198.8
[decimal]$uigClosingCash = 1450
[decimal]$faceDebt = 2955.2
[decimal[]]$bondPrincipals = @(850, 600, 500, 500, 500)
[decimal[]]$bondCoupons = @(0.04125, 0.04850, 0.05650, 0.05800, 0.05950)
[decimal]$latestBasicShares = 385060421
[decimal]$quarterlyDilutiveShares = 7686353
[decimal]$buybackSpend = 599900000
[decimal]$repurchasedShares = 9076444
[decimal[]]$equity = @(3941.3, 2434.3)
[decimal[]]$carryingDebt = @(2913.0, 2928.2)
[decimal[]]$liquidAssets = @(1827.9, 1227.6)
[decimal[]]$taxAndPretax2025 = @(409.1, 1741.9)
[decimal[]]$productAndServiceCost2025 = @(5447.2, 1067.5)

[decimal]$knownFactor = 1.10
[decimal]$knownPresentValue = 121 / ($knownFactor * $knownFactor)
if ($knownPresentValue -ne 100) { throw 'Decimal arithmetic check failed.' }

$financials.DA = [decimal[]]@(0, 0, 0, 0, 0)
$financials.WorkingCapitalInvestment = [decimal[]]@(0, 0, 0, 0, 0)
$financials.NonTaxWorkingCapitalInvestment = [decimal[]]@(0, 0, 0, 0, 0)
for ($i = 0; $i -lt 5; $i++) {
    $financials.DA[$i] = $financials.Depreciation[$i] + $financials.Amortization[$i]
    $financials.WorkingCapitalInvestment[$i] = -$financials.WorkingCapitalCashSource[$i]
    $financials.NonTaxWorkingCapitalInvestment[$i] = $financials.TaxWorkingCapitalCashSource[$i] - $financials.WorkingCapitalCashSource[$i]
}

$ttm = @{}
$rows = foreach ($entry in $financials.GetEnumerator()) {
    $values = $entry.Value
    $ttm[$entry.Key] = $values[0] + $values[3] - $values[4]
    [pscustomobject]@{
        Line = $entry.Key
        TTM = $ttm[$entry.Key]
        FY2025 = $values[0]
        FY2024 = $values[1]
        FY2023 = $values[2]
    }
}
'Known present value = ' + $knownPresentValue
$rows | Format-Table -AutoSize
[decimal]$bondInterest = 0
for ($i = 0; $i -lt $bondPrincipals.Count; $i++) {
    $bondInterest += $bondPrincipals[$i] * $bondCoupons[$i]
}
[decimal]$capital2025 = $equity[0] + $carryingDebt[0] - $liquidAssets[0]
[decimal]$capital2024 = $equity[1] + $carryingDebt[1] - $liquidAssets[1]
[decimal]$nopat = $financials.OperatingProfit[0] * (1 - $taxAndPretax2025[0] / $taxAndPretax2025[1])
[pscustomobject]@{
    DilutedShareEstimate = $latestBasicShares + $quarterlyDilutiveShares
    BuybackPrice = [decimal]::Round($buybackSpend / $repurchasedShares, 2)
    CashAndShortTermInvestmentsAfterKnownClosingPayment = $cash + $shortTermInvestments - $uigClosingCash
    NetFaceDebtAfterKnownClosingPayment = $faceDebt - ($cash + $shortTermInvestments - $uigClosingCash)
    AnnualMajorBondCoupons = $bondInterest
    TTMCouponCoverage = [decimal]::Round($ttm.OperatingProfit / $bondInterest, 2)
    TTMNetInterestCoverage = [decimal]::Round($ttm.OperatingProfit / $ttm.NetInterest, 2)
    FY2025InvestedCapital = $capital2025
    FY2024InvestedCapital = $capital2024
    FY2025ROICPercent = [decimal]::Round(100 * $nopat / (($capital2025 + $capital2024) / 2), 2)
    FY2025ProductGrossMarginPercent = [decimal]::Round(100 * (1 - $productAndServiceCost2025[0] / $financials.ProductSales[0]), 2)
    FY2025ServiceGrossMarginPercent = [decimal]::Round(100 * (1 - $productAndServiceCost2025[1] / $financials.ServiceSales[0]), 2)
    TTMNonTaxWorkingCapitalCashSourceBeforeDeferredRevenue = -$ttm.NonTaxWorkingCapitalInvestment - $ttm.DeferredRevenueCashSource
} | Format-List
