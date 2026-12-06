# USD millions unless another unit is named. Positive investment is a use of cash.
# Annual inputs: Yum China FY2025 Form 10-K, Item 8, pp. 90, 92 and MD&A pp. 72-75.
# Interim inputs: Q3 2026 Form 10-Q, Part I, Item 1, pp. 3 and 5.
# FY2022 comparison: FY2024 Form 10-K, Item 8, consolidated statements.
# Each series is FY2025, FY2024, FY2023, nine months 2026, nine months 2025, FY2022.
$series = [ordered]@{
    Revenue                  = [decimal[]](11797, 11303, 10978, 9886, 8974, 9569)
    OperatingProfit          = [decimal[]](1290, 1162, 1106, 1246, 1103, 629)
    ConsolidatedNetIncome    = [decimal[]](1004, 980, 901, 930, 851, 478)
    ParentNetIncome          = [decimal[]](929, 911, 827, 864, 789, 442)
    DepreciationAmortization = [decimal[]](448, 476, 453, 358, 333, 602)
    CapitalSpending          = [decimal[]](626, 705, 710, 417, 385, 679)
    ReceivablesCashEffect    = [decimal[]](-11, -9, -6, -19, -5, -1)
    InventoryCashEffect      = [decimal[]](-14, 8, -19, 22, 25, -19)
    PrepaidsVatCashEffect    = [decimal[]](-51, -27, -35, 69, -19, 207)
    PayablesCashEffect       = [decimal[]](-33, -3, 84, 21, -9, 16)
    ShareBasedCompensation   = [decimal[]](42, 41, 64, 33, 32, 42)
    IntangibleAcquisitions   = [decimal[]](0, 0, 0, 1202, 0, 0)
    BusinessAcquisitionsNet  = [decimal[]](0, 0, 0, 0, 0, 23)
    EquityInvestmentsBought  = [decimal[]](14, 0, 20, 0, 14, 0)
    NoncontrollingBuyouts    = [decimal[]](8, 0, 0, 0, 8, 113)
    AcquisitionHoldbacksPaid = [decimal[]](0, 0, 3, 0, 0, 7)
    CashFromOperations       = [decimal[]](1466, 1419, 1473, 1481, 1341, 1413)
    InterestIncomeNet        = [decimal[]](92, 129, 169, 35, 74, 84)
    InvestmentGainLoss       = [decimal[]](-24, 40, -49, -12, -25, -26)
    ClosuresAndImpairment    = [decimal[]](37, 39, 29, 16, 22, 32)
    IncomeBeforeTaxes        = [decimal[]](1358, 1331, 1226, 1269, 1152, 687)
    IncomeTaxProvision       = [decimal[]](369, 356, 329, 345, 313, 207)
}
# HKEX Next Day Disclosure Return, submitted 2026-11-29, I.A and I.B.
$hkexClosingShares = [decimal]336312240
$usPendingCancellation = [decimal]100335
$hkPendingLots = @(
    [decimal]23400, [decimal]23600, [decimal]23600, [decimal]23900, [decimal]24100, [decimal]24300, [decimal]24150
    [decimal]24250, [decimal]24250, [decimal]24350, [decimal]24800, [decimal]24350, [decimal]24450, [decimal]24400
    [decimal]25100, [decimal]25200, [decimal]25000, [decimal]24600, [decimal]24600, [decimal]6750, [decimal]23800
    [decimal]23300, [decimal]23400, [decimal]23200, [decimal]23400, [decimal]22300, [decimal]23500, [decimal]24000
    [decimal]24000, [decimal]23700, [decimal]23500, [decimal]23300, [decimal]23600, [decimal]22800, [decimal]21950
    [decimal]500, [decimal]300, [decimal]1250, [decimal]21550, [decimal]21700, [decimal]21600, [decimal]21800
    [decimal]21700, [decimal]21900, [decimal]35600, [decimal]35250, [decimal]35150, [decimal]35250, [decimal]35450
    [decimal]35550, [decimal]35250, [decimal]34900, [decimal]34750, [decimal]34900
)
# Q3 2026 Form 10-Q, Note 5, rounded incremental share-based award effect.
$dilutiveAwards = [decimal]1000000
# Q3 2026 Form 10-Q, balance sheet and Notes 9-10.
$cash = [decimal]535
$shortInvestments = [decimal]1132
$longDeposits = [decimal]670
$bankDebt = [decimal]1549
$financeLeaseCurrent = [decimal]6
$financeLeaseNonCurrent = [decimal]47
$operatingLeaseCurrent = [decimal]425
$operatingLeaseNonCurrent = [decimal]1709
# SAFE daily central parity for 30 November 2026. RMB and CNH face amounts below are disclosed.
$rmbPerUsd = [decimal]6.7080
$bridgePrincipalCnhMillions = [decimal]8400
$otherDebtRmbMillions = [decimal]1996
$kfcBuildRmbMillions = [decimal]1.3
$pizzaBuildRmbMillions = [decimal]1.0
# China NBS releases for annual 2025 and January-October 2026, RMB billions.
$catering2025RmbBillions = [decimal]5798.2
$cateringJanOct2026RmbBillions = [decimal]4720.3
$cateringOct2026RmbBillions = [decimal]523.5
# FY2025 Form 10-K, restaurant profit bridges (FY2025).
$restaurants = @(
    @{ Brand = 'KFC'; Sales = [decimal]8717; Food = [decimal]2690; Labor = [decimal]2338; Occupancy = [decimal]2175; Profit = [decimal]1514; BeginUnits = [decimal]10187; EndUnits = [decimal]11032 }
    @{ Brand = 'Pizza Hut'; Sales = [decimal]2282; Food = [decimal]752; Labor = [decimal]640; Occupancy = [decimal]598; Profit = [decimal]292; BeginUnits = [decimal]3525; EndUnits = [decimal]3830 }
)
# June 16, 2026 transaction announcement, footnote 3.
$dealPrice = [decimal]1200
$historicalRoyaltyAfterTax = [decimal]62
# Q3 release and earnings call: sales, approximate group operating margin benefit.
$q3ConsolidatedRevenue = [decimal]3477
$q3PizzaDealGroupMarginBenefitBps = [decimal]30
# Bridge Credit Agreement and closing 8-K. Illustrative dates assume funding at closing.
$assumedBridgeFundingDate = [datetime]'2026-08-07'
$bridgeInitialMaturityDays = 180
$bridgeMaximumMaturityDays = 364
$q3PizzaSameStoreSalesIndex = [decimal]97
$q3PizzaSameStoreTransactionIndex = [decimal]105

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or
    ([decimal]100 + [decimal]80 - [decimal]75) -ne [decimal]105) {
    throw 'Decimal or trailing-period check failed.'
}

$workingCapital = for ($i = 0; $i -lt $series.Revenue.Count; $i++) {
    -($series.ReceivablesCashEffect[$i] + $series.InventoryCashEffect[$i] +
      $series.PrepaidsVatCashEffect[$i] + $series.PayablesCashEffect[$i])
}
$series.Add('WorkingCapitalInvestment', $workingCapital)
$baseline = foreach ($line in $series.Keys) {
    $v = $series[$line]
    [pscustomobject]@{
        Line = $line
        TTM = $v[0] + $v[3] - $v[4]
        FY2025 = $v[0]
        FY2024 = $v[1]
        FY2023 = $v[2]
        NineMonths2026 = $v[3]
        NineMonths2025 = $v[4]
        FY2022 = $v[5]
    }
}
$baseline | Format-Table -AutoSize

$ttmRevenue = $baseline[0].TTM
$ttmOperatingProfit = $baseline[1].TTM
$ttmCashFlow = $series.CashFromOperations[0] + $series.CashFromOperations[3] - $series.CashFromOperations[4]
$ttmCapex = $series.CapitalSpending[0] + $series.CapitalSpending[3] - $series.CapitalSpending[4]
$hkPendingCancellation = [decimal]0
foreach ($lot in $hkPendingLots) {
    $hkPendingCancellation += $lot
}
$economicBasicShares = $hkexClosingShares - $hkPendingCancellation - $usPendingCancellation
$liquidFunds = $cash + $shortInvestments + $longDeposits
$financeLeases = $financeLeaseCurrent + $financeLeaseNonCurrent
$operatingLeases = $operatingLeaseCurrent + $operatingLeaseNonCurrent

[pscustomobject]@{
    TTMOperatingMarginPct = [decimal]100 * $ttmOperatingProfit / $ttmRevenue
    TTMEffectiveTaxRatePct = [decimal]100 * ($series.IncomeTaxProvision[0] + $series.IncomeTaxProvision[3] - $series.IncomeTaxProvision[4]) / ($series.IncomeBeforeTaxes[0] + $series.IncomeBeforeTaxes[3] - $series.IncomeBeforeTaxes[4])
    IllustrativeBridgeInitialMaturity = $assumedBridgeFundingDate.AddDays($bridgeInitialMaturityDays).ToString('yyyy-MM-dd')
    IllustrativeBridgeLatestMaturity = $assumedBridgeFundingDate.AddDays($bridgeMaximumMaturityDays).ToString('yyyy-MM-dd')
    Q3PizzaDealIndicatedOperatingBenefitUsdMillions = $q3ConsolidatedRevenue * $q3PizzaDealGroupMarginBenefitBps / [decimal]10000
    TTMCashFromOperationsLessCapex = $ttmCashFlow - $ttmCapex
    HKPendingCancellationShares = $hkPendingCancellation
    USPendingCancellationShares = $usPendingCancellation
    EconomicBasicShares = $economicBasicShares
    IndicativeDilutedShares = $economicBasicShares + $dilutiveAwards
    LiquidFundsIncludingLongDeposits = $liquidFunds
    NetCashBeforeLeases = $liquidFunds - $bankDebt
    NetCashAfterFinanceLeases = $liquidFunds - $bankDebt - $financeLeases
    NetCashShortInvestmentsOnlyAfterFinanceLeases = $cash + $shortInvestments - $bankDebt - $financeLeases
    OperatingLeaseLiabilities = $operatingLeases
    FinanceLeaseLiabilities = $financeLeases
    BridgePrincipalAtReferenceRateUsdMillions = $bridgePrincipalCnhMillions / $rmbPerUsd
    OtherBorrowingsAtReferenceRateUsdMillions = $otherDebtRmbMillions / $rmbPerUsd
    FY2025CateringUsdBillions = $catering2025RmbBillions / $rmbPerUsd
    JanOct2026CateringUsdBillions = $cateringJanOct2026RmbBillions / $rmbPerUsd
    Oct2026CateringUsdBillions = $cateringOct2026RmbBillions / $rmbPerUsd
    KfcNewBuildUsd = $kfcBuildRmbMillions * [decimal]1000000 / $rmbPerUsd
    PizzaHutNewBuildUsd = $pizzaBuildRmbMillions * [decimal]1000000 / $rmbPerUsd
    DealPriceToHistoricalAfterTaxRoyalty = $dealPrice / $historicalRoyaltyAfterTax
    IndicativePizzaQ3SameStoreTicketChangePct = [decimal]100 * ($q3PizzaSameStoreSalesIndex / $q3PizzaSameStoreTransactionIndex - [decimal]1)
} | Format-List

foreach ($brand in $restaurants) {
    if ($brand.Sales - $brand.Food - $brand.Labor - $brand.Occupancy -ne $brand.Profit) {
        throw ('Restaurant profit does not reconcile for ' + $brand.Brand)
    }
    $averageUnits = ($brand.BeginUnits + $brand.EndUnits) / [decimal]2
    [pscustomobject]@{
        Brand = $brand.Brand
        FoodPer100Sales = [decimal]100 * $brand.Food / $brand.Sales
        LaborPer100Sales = [decimal]100 * $brand.Labor / $brand.Sales
        OccupancyOtherPer100Sales = [decimal]100 * $brand.Occupancy / $brand.Sales
        RestaurantProfitPer100Sales = [decimal]100 * $brand.Profit / $brand.Sales
        AnnualSalesPerAverageCompanyUnitUsd = $brand.Sales * [decimal]1000000 / $averageUnits
        AnnualProfitPerAverageCompanyUnitUsd = $brand.Profit * [decimal]1000000 / $averageUnits
    } | Format-List
}

