$ErrorActionPreference = 'Stop'

# All statement inputs are USD millions. Filing periods run from oldest to newest.
# FY2022: Tesla FY2023 10-K, statements of operations and cash flows, Notes 6 and 11.
# FY2023-FY2025: Tesla FY2025 10-K, statements of operations and cash flows, Notes 6, 9 and 16.
# Nine-month periods: Tesla Q3 2026 10-Q, statements of operations and cash flows, Notes 5 and 8.
$periods = @('FY2022', 'FY2023', 'FY2024', 'FY2025', '9M2025', '9M2026')
$inputs = [ordered]@{
    Revenue                 = @(81462, 96773, 97690, 94827, 69926, 78669)
    GrossProfit             = @(20853, 17660, 17450, 17094, 12085, 14965)
    OperatingIncome         = @(13656, 8891, 7076, 4355, 2946, 2057)
    NetIncome               = @(12587, 14974, 7153, 3855, 2999, 2423)
    CommonNetIncome         = @(12556, 14997, 7091, 3794, 2954, 2378)
    DandAandImpairment      = @(3747, 4667, 5368, 6148, 4505, 5061)
    PPEDepreciation         = @(2420, 3330, 4120, 5030, 3650, 4290)
    CashCapex               = @(7163, 8899, 11342, 8527, 6134, 13014)
    StockCompensation       = @(1560, 1812, 1999, 2825, 1871, 3346)
    CashBusinessCombinations = @(0, 64, 0, 0, 0, 0)
    CashPurchasedIntangibles = @(9, 0, 0, 0, 0, 7)
    CashSpaceXInvestment    = @(0, 0, 0, 0, 0, 2002)
    ResearchAndDevelopment  = @(3075, 3969, 4540, 6411, 4628, 7078)
    SellingGeneralAdmin     = @(3946, 4800, 5150, 5834, 4179, 5830)
    Restructuring           = @(176, 0, 684, 494, 332, 0)
    OperatingCashFlow       = @(14724, 13256, 14923, 14747, 10934, 14897)
    ReceivablesCash         = @(-1124, -586, -1083, -261, -306, -188)
    InventoryCash           = @(-6465, -1195, 937, -630, -416, -1976)
    OperatingLeaseFleetCash = @(-1570, -1952, -590, -25, 54, 300)
    PrepaidsOtherAssetsCash = @(-3713, -2652, -3273, -3181, -2280, -2846)
    PayablesOtherLiabsCash  = @(8029, 2605, 3588, 4376, 2979, 7332)
    DeferredRevenueCash     = @(1131, 1532, 502, 363, 825, 1746)
    AutomotiveSales         = @(67210, 78509, 72480, 65821, 49071, 55573)
    AutomotiveSalesCost     = @(49599, 65121, 61870, 56267, 42393, 46052)
    AutomotiveCredits       = @(1776, 1790, 2763, 1993, 1451, 639)
    AutomotiveLeasing       = @(2476, 2120, 1827, 1712, 1311, 1098)
    AutomotiveLeasingCost   = @(1509, 1268, 1003, 898, 692, 567)
    ServicesRevenue         = @(6091, 8319, 10534, 12530, 9159, 12931)
    ServicesCost            = @(5880, 7830, 9921, 11599, 8526, 11203)
    EnergyRevenue           = @(3909, 6035, 10086, 12771, 8934, 8428)
    EnergyCost              = @(3621, 4894, 7446, 8969, 6230, 5882)
    InterestIncome          = @(297, 1066, 1569, 1680, 1231, 1301)
    InterestExpense         = @(191, 156, 350, 338, 253, 263)
    OtherIncomeNet          = @(-43, 172, 695, -419, 173, -62)
    Taxes                   = @(1132, -5001, 1837, 1423, 1098, 610)
}

# Tesla IR production and delivery releases and Q3 2026 update, p. 5.
$deliveries = @(1313851, 1808581, 1789226, 1636129, 1217902, 1324681)
$storageGWh = @('6.54', '14.72', '31.4', '46.7', '32.5', '36.0')
$geographicRevenue2025 = [ordered]@{ UnitedStates = 47627; China = 20962; Other = 26238 }

# Tesla Q3 2026 10-Q, cover, balance sheet and Notes 2, 8, 9 and 13.
[decimal]$legalShares = 3952757946
[decimal]$award2025Shares = 423743904
[decimal]$award2018Shares = 286428773
[decimal]$q3BasicShares = 3240000000
[decimal]$q3IncrementalShares = 301000000
[decimal]$q3DilutedShares = 3541000000
[decimal]$cash = 17853
[decimal]$shortTermInvestments = 27594
[decimal]$restrictedShortTermInvestments = 231
[decimal]$currentDebtAndFinanceLeases = 1387
[decimal]$longTermDebtAndFinanceLeases = 8136
[decimal]$spaceXRevenue = 626
[decimal]$spaceXCost = 478
[decimal]$capexGuidanceFloor = 20000
[decimal]$autoTariffRefund = 260
[decimal]$energyTariffRefund = 526
[decimal]$energyRefundPassedToCustomers = 339
[decimal]$regulatoryCreditReversal = 475
[decimal]$q3OperatingIncome = 718
[decimal]$q3EnergyRevenue = 2881
[decimal]$q3EnergyCost = 1927
[decimal]$fy2025CEOAwardExpense = 162
[decimal]$nineMonths2026CEOAwardExpense = 802
[decimal]$fy2023TaxAllowanceReconciliation = 5962

# Tesla FY2025 10-K, Note 9, and Q3 2026 10-Q, Note 8.
$debtPrincipal2026 = [ordered]@{ AutoABS = 2665; ChinaFacility = 5966; EnergyABS = 651; Other = 2 }
$debtPrincipal2025 = [ordered]@{ AutoABS = 3249; ChinaFacility = 4288; EnergyABS = 397; CashEquityDebt = 240; Other = 3 }

if ([decimal]'0.1' + [decimal]'0.2' -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed.'
}

$data = [ordered]@{}
for ($index = 0; $index -lt $periods.Count; $index++) {
    $period = [ordered]@{}
    foreach ($line in $inputs.Keys) {
        $period[$line] = [decimal]$inputs[$line][$index]
    }
    $period.Deliveries = [decimal]$deliveries[$index]
    $period.StorageGWh = [decimal]$storageGWh[$index]
    $data[$periods[$index]] = $period
}

$trailing = [ordered]@{}
foreach ($line in $data.FY2025.Keys) {
    $trailing[$line] = $data.FY2025[$line] + $data.'9M2026'[$line] - $data.'9M2025'[$line]
}
$data.TTM = $trailing

foreach ($period in $data.Values) {
    $period.WorkingCapitalInvestment = -(
        $period.ReceivablesCash + $period.InventoryCash + $period.OperatingLeaseFleetCash +
        $period.PrepaidsOtherAssetsCash + $period.PayablesOtherLiabsCash + $period.DeferredRevenueCash
    )
    $period.WorkingCapitalExLeaseFleet = $period.WorkingCapitalInvestment + $period.OperatingLeaseFleetCash
    $period.OtherInvestmentCash = $period.CashBusinessCombinations + $period.CashPurchasedIntangibles
    $period.CashFlowAfterCapex = $period.OperatingCashFlow - $period.CashCapex
    $period.AutoSegmentRevenue = $period.AutomotiveSales + $period.AutomotiveCredits +
        $period.AutomotiveLeasing + $period.ServicesRevenue
    $period.AutoSegmentGrossProfit = $period.AutoSegmentRevenue - $period.AutomotiveSalesCost -
        $period.AutomotiveLeasingCost - $period.ServicesCost
    $period.EnergyGrossProfit = $period.EnergyRevenue - $period.EnergyCost
    $period.UnallocatedOperatingExpenses = $period.ResearchAndDevelopment +
        $period.SellingGeneralAdmin + $period.Restructuring
    $period.OperatingMarginPct = 100 * $period.OperatingIncome / $period.Revenue
    $period.AutoSalesRevenuePerDelivery = 1000000 * $period.AutomotiveSales / $period.Deliveries
    $period.AutoSalesCostPerDelivery = 1000000 * $period.AutomotiveSalesCost / $period.Deliveries
    $period.AutoSalesGrossPerDelivery = $period.AutoSalesRevenuePerDelivery - $period.AutoSalesCostPerDelivery
    $period.AutoSalesGrossMarginPct = 100 * ($period.AutomotiveSales - $period.AutomotiveSalesCost) /
        $period.AutomotiveSales
    $period.ServicesGrossMarginPct = 100 * ($period.ServicesRevenue - $period.ServicesCost) / $period.ServicesRevenue
    $period.EnergyGrossMarginPct = 100 * $period.EnergyGrossProfit / $period.EnergyRevenue
    $period.EnergyRevenuePerDeployedKWh = $period.EnergyRevenue / $period.StorageGWh
    $period.EnergyCostPerDeployedKWh = $period.EnergyCost / $period.StorageGWh
    $period.EnergyGrossPerDeployedKWh = $period.EnergyGrossProfit / $period.StorageGWh
    $period.OperatingIncomeBeforeRestructuring = $period.OperatingIncome + $period.Restructuring
    $period.OperatingIncomeBeforeRestructuringExCredits = $period.OperatingIncomeBeforeRestructuring -
        $period.AutomotiveCredits
    $period.OperatingMarginBeforeRestructuringExCreditsPct = 100 *
        $period.OperatingIncomeBeforeRestructuringExCredits / ($period.Revenue - $period.AutomotiveCredits)

    if ($period.AutoSegmentRevenue + $period.EnergyRevenue -ne $period.Revenue -or
        $period.AutoSegmentGrossProfit + $period.EnergyGrossProfit -ne $period.GrossProfit -or
        $period.AutoSegmentGrossProfit + $period.EnergyGrossProfit - $period.UnallocatedOperatingExpenses -ne
        $period.OperatingIncome) {
        throw 'Segment reconciliation failed.'
    }
}

$order = @('TTM', 'FY2025', 'FY2024', 'FY2023', 'FY2022', '9M2026', '9M2025')
$results = foreach ($line in $data.TTM.Keys) {
    $row = [ordered]@{ Line = $line }
    foreach ($period in $order) {
        $row[$period] = $data[$period][$line].ToString('0.##')
    }
    [pscustomobject]$row
}
$results | Format-Table -AutoSize

[decimal]$netTariffBenefit = $autoTariffRefund + $energyTariffRefund - $energyRefundPassedToCustomers
[decimal]$netEnergyTariffBenefit = $energyTariffRefund - $energyRefundPassedToCustomers
[decimal]$q3EnergyRevenueBeforeRefund = $q3EnergyRevenue + $energyRefundPassedToCustomers
[decimal]$nineMonthEnergyRevenueBeforeRefund = $data.'9M2026'.EnergyRevenue + $energyRefundPassedToCustomers

[pscustomobject][ordered]@{
    LegalShareCount = $legalShares
    LegalSharesExBothRestrictedCEOBlocks = $legalShares - $award2025Shares - $award2018Shares
    LegalSharesExUnachieved2025CEOBlock = $legalShares - $award2025Shares
    Q3EPSDilutedShares = $q3DilutedShares
    Q3EPSDilutedShareBridgeCheck = ($q3BasicShares + $q3IncrementalShares -eq $q3DilutedShares)
    ApproxPointInTimeSharesIncludingOtherQ3Dilution = $legalShares - $award2025Shares +
        ($q3IncrementalShares - $award2018Shares)
    CashAndShortTermInvestments = $cash + $shortTermInvestments
    NetCashBeforeOperatingCashAndRestrictions = $cash + $shortTermInvestments -
        $currentDebtAndFinanceLeases - $longTermDebtAndFinanceLeases
    NetCashExReportedRestrictedShortTermInvestments = $cash + $shortTermInvestments -
        $restrictedShortTermInvestments - $currentDebtAndFinanceLeases - $longTermDebtAndFinanceLeases
    SpaceXMegapackGrossProfit = $spaceXRevenue - $spaceXCost
    SpaceXMegapackGrossMarginPct = 100 * ($spaceXRevenue - $spaceXCost) / $spaceXRevenue
    SpaceXShareOfNineMonthEnergyRevenuePct = 100 * $spaceXRevenue / $data.'9M2026'.EnergyRevenue
    FY2026ImpliedQ4CashCapexFloor = $capexGuidanceFloor - $data.'9M2026'.CashCapex
    FY2025UnitedStatesSharePct = 100 * [decimal]$geographicRevenue2025.UnitedStates / $data.FY2025.Revenue
    FY2025ChinaSharePct = 100 * [decimal]$geographicRevenue2025.China / $data.FY2025.Revenue
    FY2025OtherSharePct = 100 * [decimal]$geographicRevenue2025.Other / $data.FY2025.Revenue
    NineMonthDeliveryGrowthPct = 100 * ($data.'9M2026'.Deliveries / $data.'9M2025'.Deliveries - 1)
    FY2025DeliveryGrowthPct = 100 * ($data.FY2025.Deliveries / $data.FY2024.Deliveries - 1)
    FY2025StorageGrowthPct = 100 * ($data.FY2025.StorageGWh / $data.FY2024.StorageGWh - 1)
    NineMonthStorageGrowthPct = 100 * ($data.'9M2026'.StorageGWh / $data.'9M2025'.StorageGWh - 1)
    NineMonthEnergyRevenueChangeBeforeRefundPct = 100 *
        ($nineMonthEnergyRevenueBeforeRefund / $data.'9M2025'.EnergyRevenue - 1)
    Q3EnergyGrossMarginBeforeRefundPct = 100 *
        ($q3EnergyRevenue - $q3EnergyCost - $netEnergyTariffBenefit) / $q3EnergyRevenueBeforeRefund
    NineMonthEnergyGrossMarginBeforeRefundPct = 100 *
        ($data.'9M2026'.EnergyGrossProfit - $netEnergyTariffBenefit) / $nineMonthEnergyRevenueBeforeRefund
    TariffBenefitToOperatingIncome = $netTariffBenefit
    EnergyTariffBenefitToGrossProfit = $netEnergyTariffBenefit
    Q3OperatingIncomeExTariffRefundAndCreditReversal = $q3OperatingIncome -
        $netTariffBenefit + $regulatoryCreditReversal
    TTMOperatingIncomeExTariffRefundAndCreditReversal = $data.TTM.OperatingIncome -
        $netTariffBenefit + $regulatoryCreditReversal
    TTMOperatingIncomeBeforeRestructuringExCreditsAndTariffRefund = $data.TTM.OperatingIncomeBeforeRestructuringExCredits -
        $netTariffBenefit
    TTMOperatingCashFlowLessCapexAndWorkingCapitalRelease = $data.TTM.CashFlowAfterCapex +
        $data.TTM.WorkingCapitalInvestment
    TTMCEOAwardExpense = $fy2025CEOAwardExpense + $nineMonths2026CEOAwardExpense
    FY2023CommonNetIncomeExTaxAllowanceReconciliation = $data.FY2023.CommonNetIncome -
        $fy2023TaxAllowanceReconciliation
    DebtPrincipal2026 = [decimal]$debtPrincipal2026.AutoABS + [decimal]$debtPrincipal2026.ChinaFacility +
        [decimal]$debtPrincipal2026.EnergyABS + [decimal]$debtPrincipal2026.Other
    DebtPrincipal2025 = [decimal]$debtPrincipal2025.AutoABS + [decimal]$debtPrincipal2025.ChinaFacility +
        [decimal]$debtPrincipal2025.EnergyABS + [decimal]$debtPrincipal2025.CashEquityDebt + [decimal]$debtPrincipal2025.Other
} | Format-List
