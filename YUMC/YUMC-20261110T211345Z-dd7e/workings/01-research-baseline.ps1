$ErrorActionPreference = 'Stop'

# Yum China research-stage reproducible calculations.
# Units are US$ millions except stores, shares and percentages.
# Source inputs: YUMC 2021-2025 Forms 10-K and 2026 Q3 Form 10-Q.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

Write-Output 'Known-calculation test (100 + 25 - 10, expected 115):'
$known = [decimal]100 + [decimal]25 - [decimal]10
if ($known -ne [decimal]115) { throw 'Decimal arithmetic test failed.' }
Write-Output $known

$fy2025 = [ordered]@{
    Revenue = [decimal]11797
    NetIncomeAttributable = [decimal]929
    DepreciationAmortization = [decimal]448
    CapitalExpenditures = [decimal]626
    # Positive means cash invested; the four cash-flow statement effects were
    # AR -11, inventories -14, prepaids/other current assets -51,
    # AP/other current liabilities -33, or -109 cash effect.
    WorkingCapitalInvestment = [decimal]109
    ShareBasedCompensation = [decimal]42
    DebtIssued = [decimal]29
    DebtRepaid = [decimal]129
}

$ytd2026 = [ordered]@{
    Revenue = [decimal]9886
    NetIncomeAttributable = [decimal]864
    DepreciationAmortization = [decimal]358
    CapitalExpenditures = [decimal]417
    # Cash effects: AR -19, inventories +22, prepaids/current assets +69,
    # AP/other current liabilities +21 = +93 cash, hence -93 investment.
    WorkingCapitalInvestment = [decimal]-93
    ShareBasedCompensation = [decimal]33
    DebtIssued = [decimal]1561
    DebtRepaid = [decimal]51
    PizzaHutBrandAcquisition = [decimal]1202
}

$ytd2025 = [ordered]@{
    Revenue = [decimal]8974
    NetIncomeAttributable = [decimal]789
    DepreciationAmortization = [decimal]333
    CapitalExpenditures = [decimal]385
    # Cash effects: AR -5, inventories +25, prepaids/current assets -19,
    # AP/other current liabilities -9 = -8 cash, hence +8 investment.
    WorkingCapitalInvestment = [decimal]8
    ShareBasedCompensation = [decimal]32
    DebtIssued = [decimal]29
    DebtRepaid = [decimal]129
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncomeAttributable','DepreciationAmortization','CapitalExpenditures','WorkingCapitalInvestment','ShareBasedCompensation')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}
$ttm.NetBorrowing = ($fy2025.DebtIssued - $fy2025.DebtRepaid) +
    ($ytd2026.DebtIssued - $ytd2026.DebtRepaid) -
    ($ytd2025.DebtIssued - $ytd2025.DebtRepaid)
$ttm.OwnerCashFlowBeforeOtherReinvestment = $ttm.NetIncomeAttributable +
    $ttm.DepreciationAmortization - $ttm.CapitalExpenditures -
    $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing
$ttm.OwnerCashFlowAfterPizzaHutAcquisition = $ttm.OwnerCashFlowBeforeOtherReinvestment -
    $ytd2026.PizzaHutBrandAcquisition

Write-Output ''
Write-Output 'TTM bridge (FY2025 + 9M2026 - 9M2025):'
foreach ($line in $ttm.Keys) {
    Write-Output ("{0,-42} {1,12:N2}" -f $line, $ttm[$line])
}

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]9853; NetIncome=[decimal]990; DandA=[decimal]516; Capex=[decimal]689; WCInvestment=[decimal]-25; SBC=[decimal]41; CompanySales=[decimal]8961; RestaurantExpense=[decimal]7734; OperatingProfit=[decimal]1386; DiscreteGain=[decimal]628},
    [pscustomobject]@{Year=2022; Revenue=[decimal]9569; NetIncome=[decimal]442; DandA=[decimal]602; Capex=[decimal]679; WCInvestment=[decimal]-203; SBC=[decimal]42; CompanySales=[decimal]9110; RestaurantExpense=[decimal]7829; OperatingProfit=[decimal]629; DiscreteGain=[decimal]0},
    [pscustomobject]@{Year=2023; Revenue=[decimal]10978; NetIncome=[decimal]827; DandA=[decimal]453; Capex=[decimal]710; WCInvestment=[decimal]-24; SBC=[decimal]64; CompanySales=[decimal]10391; RestaurantExpense=[decimal]8701; OperatingProfit=[decimal]1106; DiscreteGain=[decimal]0},
    [pscustomobject]@{Year=2024; Revenue=[decimal]11303; NetIncome=[decimal]911; DandA=[decimal]476; Capex=[decimal]705; WCInvestment=[decimal]31; SBC=[decimal]41; CompanySales=[decimal]10651; RestaurantExpense=[decimal]8972; OperatingProfit=[decimal]1162; DiscreteGain=[decimal]0},
    [pscustomobject]@{Year=2025; Revenue=[decimal]11797; NetIncome=[decimal]929; DandA=[decimal]448; Capex=[decimal]626; WCInvestment=[decimal]109; SBC=[decimal]42; CompanySales=[decimal]11039; RestaurantExpense=[decimal]9236; OperatingProfit=[decimal]1290; DiscreteGain=[decimal]0}
)

Write-Output ''
Write-Output 'Five-year ratios:'
foreach ($row in $history) {
    $restaurantProfit = $row.CompanySales - $row.RestaurantExpense
    $normalizedOP = $row.OperatingProfit - $row.DiscreteGain
    [pscustomobject]@{
        Year = $row.Year
        NetMarginPct = [math]::Round([double](Pct $row.NetIncome $row.Revenue), 4)
        RestaurantMarginPct = [math]::Round([double](Pct $restaurantProfit $row.CompanySales), 4)
        ReportedOperatingMarginPct = [math]::Round([double](Pct $row.OperatingProfit $row.Revenue), 4)
        OperatingMarginExDiscreteGainPct = [math]::Round([double](Pct $normalizedOP $row.Revenue), 4)
        CapexToRevenuePct = [math]::Round([double](Pct $row.Capex $row.Revenue), 4)
        DandAToRevenuePct = [math]::Round([double](Pct $row.DandA $row.Revenue), 4)
        WCInvestmentToRevenuePct = [math]::Round([double](Pct $row.WCInvestment $row.Revenue), 4)
        SBCToRevenuePct = [math]::Round([double](Pct $row.SBC $row.Revenue), 4)
    } | Format-List | Out-String | Write-Output
}

# 2025 unit economics: average unit count uses simple average of year-end counts.
$kfc = [ordered]@{StartStores=[decimal]10187; EndStores=[decimal]11032; Sales=[decimal]8717; RestaurantProfit=[decimal]1514; NewStoreCapexRmbM=[decimal]1.3}
$ph = [ordered]@{StartStores=[decimal]3525; EndStores=[decimal]3830; Sales=[decimal]2282; RestaurantProfit=[decimal]292; NewStoreCapexRmbM=[decimal]1.0}

Write-Output '2025 approximate unit economics (simple average unit count):'
foreach ($brandName in @('KFC','Pizza Hut')) {
    $brand = if ($brandName -eq 'KFC') { $kfc } else { $ph }
    $averageStores = ($brand.StartStores + $brand.EndStores) / [decimal]2
    [pscustomobject]@{
        Brand = $brandName
        AverageStores = $averageStores
        SalesPerAverageStore_USDm = [math]::Round([double]($brand.Sales / $averageStores), 6)
        RestaurantProfitPerAverageStore_USDm = [math]::Round([double]($brand.RestaurantProfit / $averageStores), 6)
        RestaurantMarginPct = [math]::Round([double](Pct $brand.RestaurantProfit $brand.Sales), 4)
        StatedAverageNewStoreCapex_RMBm = $brand.NewStoreCapexRmbM
    } | Format-List | Out-String | Write-Output
}

$segmentRestaurantEconomics = @(
    [pscustomobject]@{Year=2021; KfcSales=[decimal]6816; KfcProfit=[decimal]1013; KfcDandA=[decimal]378; KfcCapex=[decimal]398; PhSales=[decimal]2092; PhProfit=[decimal]224; PhDandA=[decimal]111; PhCapex=[decimal]98},
    [pscustomobject]@{Year=2022; KfcSales=[decimal]7120; KfcProfit=[decimal]1121; KfcDandA=[decimal]460; KfcCapex=[decimal]327; PhSales=[decimal]1939; PhProfit=[decimal]178; PhDandA=[decimal]108; PhCapex=[decimal]116},
    [pscustomobject]@{Year=2023; KfcSales=[decimal]8116; KfcProfit=[decimal]1440; KfcDandA=[decimal]319; KfcCapex=[decimal]358; PhSales=[decimal]2214; PhProfit=[decimal]263; PhDandA=[decimal]93; PhCapex=[decimal]113},
    [pscustomobject]@{Year=2024; KfcSales=[decimal]8375; KfcProfit=[decimal]1414; KfcDandA=[decimal]337; KfcCapex=[decimal]383; PhSales=[decimal]2223; PhProfit=[decimal]268; PhDandA=[decimal]94; PhCapex=[decimal]111},
    [pscustomobject]@{Year=2025; KfcSales=[decimal]8717; KfcProfit=[decimal]1514; KfcDandA=[decimal]304; KfcCapex=[decimal]302; PhSales=[decimal]2282; PhProfit=[decimal]292; PhDandA=[decimal]97; PhCapex=[decimal]89}
)

Write-Output 'Five-year segment restaurant margins:'
foreach ($row in $segmentRestaurantEconomics) {
    [pscustomobject]@{
        Year = $row.Year
        KFC_RestaurantMarginPct = [math]::Round([double](Pct $row.KfcProfit $row.KfcSales), 4)
        KFC_DandA_ToCompanySalesPct = [math]::Round([double](Pct $row.KfcDandA $row.KfcSales), 4)
        KFC_Capex_ToCompanySalesPct = [math]::Round([double](Pct $row.KfcCapex $row.KfcSales), 4)
        PizzaHut_RestaurantMarginPct = [math]::Round([double](Pct $row.PhProfit $row.PhSales), 4)
        PizzaHut_DandA_ToCompanySalesPct = [math]::Round([double](Pct $row.PhDandA $row.PhSales), 4)
        PizzaHut_Capex_ToCompanySalesPct = [math]::Round([double](Pct $row.PhCapex $row.PhSales), 4)
    } | Format-Table -AutoSize | Out-String | Write-Output
}

# September 30, 2026 balance-sheet liquidity and share-count bridge.
$cash = [decimal]535
$shortTermInvestments = [decimal]1132
$longTermDepositsAndNotes = [decimal]670
$restrictedDeposits = [decimal]21
$minimumOperatingLiquidity = [decimal]500
$shortTermBorrowings = [decimal]1549
$coverSharesOct30 = [decimal]336.860181
$incrementalDilutionFromLatestWeightedAverage = [decimal]1.0
$dilutedShares = $coverSharesOct30 + $incrementalDilutionFromLatestWeightedAverage
$grossTreasuryAssets = $cash + $shortTermInvestments + $longTermDepositsAndNotes
$excessLiquidity = $grossTreasuryAssets - $restrictedDeposits - $minimumOperatingLiquidity
$netExcessAfterBorrowings = $excessLiquidity - $shortTermBorrowings
$minimumLiquidityDaysOfTtmRevenue = $minimumOperatingLiquidity / ($ttm.Revenue / [decimal]365)

Write-Output 'Liquidity and diluted-share bridge:'
[pscustomobject]@{
    GrossCashInvestmentsDeposits = $grossTreasuryAssets
    LessRestricted = $restrictedDeposits
    LessMinimumOperatingLiquidity_Judgment = $minimumOperatingLiquidity
    MinimumLiquidityDaysOfTtmRevenue = [math]::Round([double]$minimumLiquidityDaysOfTtmRevenue, 2)
    ExcessLiquidity = $excessLiquidity
    LessShortTermBorrowings = $shortTermBorrowings
    NetExcessLiquidityAfterBorrowings = $netExcessAfterBorrowings
    CoverShares_2026_10_30_m = $coverSharesOct30
    IncrementalDilution_Proxy_m = $incrementalDilutionFromLatestWeightedAverage
    BestSupportedDilutedShares_m = $dilutedShares
} | Format-List | Out-String | Write-Output

# Supplier concentration and a public competitor's reported store economics.
$sunner2025Purchases = [decimal]367
$foodAndPaper2025 = [decimal]3455
$sunner9m2026Purchases = [decimal]320
$foodAndPaper9m2026 = [decimal]2892
$dpc2025StoreOperatingProfitRmbM = [decimal]739.667
$dpc2025RevenueRmbM = [decimal]5382.047

Write-Output 'Selected concentration and competitor calculations:'
[pscustomobject]@{
    SunnerPurchasesToFoodPaper_2025_Pct = [math]::Round([double](Pct $sunner2025Purchases $foodAndPaper2025), 4)
    SunnerPurchasesToFoodPaper_9M2026_Pct = [math]::Round([double](Pct $sunner9m2026Purchases $foodAndPaper9m2026), 4)
    DPCDashStoreOperatingProfitMargin_2025_Pct = [math]::Round([double](Pct $dpc2025StoreOperatingProfitRmbM $dpc2025RevenueRmbM), 4)
} | Format-List | Out-String | Write-Output

$capitalReturns = @(
    [pscustomobject]@{Year='2021'; Repurchases=[decimal]75; Dividends=[decimal]203},
    [pscustomobject]@{Year='2022'; Repurchases=[decimal]466; Dividends=[decimal]202},
    [pscustomobject]@{Year='2023'; Repurchases=[decimal]613; Dividends=[decimal]216},
    [pscustomobject]@{Year='2024'; Repurchases=[decimal]1249; Dividends=[decimal]248},
    [pscustomobject]@{Year='2025'; Repurchases=[decimal]1144; Dividends=[decimal]353},
    [pscustomobject]@{Year='9M 2026'; Repurchases=[decimal]778; Dividends=[decimal]302}
)

Write-Output 'Capital returned to common shareholders:'
foreach ($row in $capitalReturns) {
    [pscustomobject]@{
        Period = $row.Year
        Repurchases = $row.Repurchases
        Dividends = $row.Dividends
        Total = $row.Repurchases + $row.Dividends
    } | Format-Table -AutoSize | Out-String | Write-Output
}
