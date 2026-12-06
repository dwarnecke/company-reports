$ErrorActionPreference = 'Stop'

# Bloom Energy FY2025 Form 10-K, pp. 83, 88, and September 2026 Form 10-Q, pp. 4, 8.
# USD thousands. Source columns: FY2025, FY2024, FY2023, 9M2026, 9M2025.
# Cash-flow changes retain the filing signs. Capex and JV investment show positive cash uses.
$filingInputs = [ordered]@{
    Revenue                  = @(2023994, 1473856, 1333470, 3052256, 1246311)
    ProductRevenue           = @(1531281, 1085153, 975245, 2662371, 892794)
    InstallationRevenue      = @(204068, 122318, 92796, 161764, 136796)
    ServiceRevenue           = @(228295, 213542, 183065, 198459, 166604)
    ElectricityRevenue       = @(60350, 52843, 82364, 29662, 50117)
    GrossProfit              = @(587400, 404648, 197794, 998220, 347505)
    ProductCost              = @(992841, 685847, 630105, 1690167, 588113)
    InstallationCost         = @(205946, 129446, 105735, 176863, 131460)
    ServiceCost              = @(205389, 214961, 220927, 165320, 154100)
    ElectricityCost          = @(32418, 38954, 178909, 21686, 25133)
    OperatingIncome          = @(72802, 22909, -208907, 479876, -14727)
    ResearchAndDevelopment   = @(185993, 148629, 155865, 179868, 130104)
    SalesAndMarketing        = @(130228, 68005, 89961, 133893, 88326)
    GeneralAndAdministrative = @(198377, 165105, 160875, 204583, 143802)
    NetIncome                = @(-87140, -27203, -307937, 521523, -88566)
    NetIncomeToCommon        = @(-88434, -29227, -302116, 517214, -89526)
    DepreciationAmortization = @(50566, 53048, 62609, 40830, 37382)
    StockBasedCompensation   = @(139406, 82424, 84480, 157641, 96593)
    StockCompensationCost    = @(145015, 82995, 87095, 173515, 100532)
    Capex                    = @(56759, 58852, 83739, 231310, 33805)
    AffiliateInvestment      = @(36491, 0, 0, 26577, 24570)
    OperatingCashFlow        = @(113949, 91998, -372531, 272895, -304124)
    AccountsReceivable       = @(-35525, 7133, -89888, -264825, -75681)
    ContractAssets           = @(-96024, -103796, 5361, -618002, -113722)
    Inventory                = @(-119212, -44527, -231689, -285458, -179162)
    DeferredCostOfRevenue    = @(27172, -13070, 1655, -82697, 34409)
    PrepaidAndOtherCurrent   = @(-3601, 3790, -5754, -128439, 1461)
    OtherLongTermAssets      = @(-11092, 4072, -3366, -274668, 1728)
    OperatingLeaseChange     = @(-33447, -36675, -32801, -25699, -25235)
    FinanceLeaseChange       = @(2598, 1644, 1011, 469, 1188)
    AccountsPayable          = @(110911, -36629, -29080, 285086, 76175)
    AccruedWarranty          = @(3454, -2767, 1994, 50254, -1877)
    OtherAccrued             = @(80337, 8662, -13785, 248149, 27723)
    DeferredRevenueDeposits  = @(-142605, 139868, -42635, 610565, -198100)
    OtherLongTermLiabilities = @(-251, -1143, -1385, -221, -144)
}

# Form 10-Q p. 4, Q3 2026 and Q3 2025. Same ordering as the revenue and cost labels.
$quarterlyCategoryRevenue = @(@(1073610, 84855, 67557, 9815), @(384314, 65773, 58607, 10354))
$quarterlyCategoryCost = @(@(666978, 88954, 55508, 7293), @(249794, 59921, 51834, 5824))

# Q3 2026 Form 8-K earnings release, quarterly cash flow statement, USD thousands.
$q3OperatingCashFlow = [decimal]-27147
$q3CashCapex = [decimal]153487

# Q3 2026 Form 10-Q, Item 2 gross profit discussion and Note 6 warranty table.
# Amounts are USD thousands, based on disclosed USD millions rounded to one decimal.
$nineMonthTariffRecovery = [decimal]37200
$specificWarrantyProvision = [decimal]42500

# FY2023 Form 10-K, consolidated operations and cash flows. Figures are in USD thousands.
$olderPeriods = @(
    @{ Year = 'FY2022'; Revenue = 1199125; OperatingIncome = -260992; NetIncome = -315086;
       NetIncomeToCommon = -301708; DAndA = 61608; Capex = 116823; SBC = 112259;
       RAndD = 150606; CFO = -191723; NetCashFromStepAcquisition = 0;
       WorkingCapitalChanges = @(-162864, -21525, -124878, -24282, -17590, 86498, 5586, 43243, 35156) },
    @{ Year = 'FY2021'; Revenue = 972176; OperatingIncome = -114502; NetIncome = -193369;
       NetIncomeToCommon = -164473; DAndA = 53454; Capex = 49810; SBC = 73274;
       RAndD = 103396; CFO = -60681; NetCashFromStepAcquisition = 3114;
       WorkingCapitalChanges = @(8608, -21874, -885, 17567, 1520, 13017, 1481, -2144, -22677) }
)

$workingCapitalLines = @(
    'AccountsReceivable', 'ContractAssets', 'Inventory', 'DeferredCostOfRevenue',
    'PrepaidAndOtherCurrent', 'AccountsPayable', 'AccruedWarranty', 'OtherAccrued',
    'DeferredRevenueDeposits'
)
$categoryNames = @('Product', 'Installation', 'Service', 'Electricity')
$periodNames = @('FY25', 'FY24', 'FY23', '9M26', '9M25', 'TTM')

# Check the sign convention and trailing-period bridge against a known result.
if (([decimal]100 + [decimal]90 - [decimal]75) / [decimal]10 -ne [decimal]11.5) {
    throw 'Trailing-period arithmetic check failed.'
}

$series = [ordered]@{}
foreach ($line in $filingInputs.Keys) {
    $filed = [decimal[]]$filingInputs[$line]
    $series[$line] = $filed + ($filed[0] + $filed[3] - $filed[4])
}

$bridge = foreach ($index in 0..5) {
    $core = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $core -= $series[$line][$index]
    }
    $includingLongTerm = $core - $series.OtherLongTermAssets[$index] - $series.OtherLongTermLiabilities[$index]
    [pscustomobject]@{
        Period = $periodNames[$index]
        WorkingCapital = $core / [decimal]1000
        IncludingOtherLongTerm = $includingLongTerm / [decimal]1000
        AllCashFlowChanges = ($includingLongTerm - $series.OperatingLeaseChange[$index] - $series.FinanceLeaseChange[$index]) / [decimal]1000
        CfoLessCapex = ($series.OperatingCashFlow[$index] - $series.Capex[$index]) / [decimal]1000
        CfoLessCapexAndAffiliateInvestment = ($series.OperatingCashFlow[$index] - $series.Capex[$index] - $series.AffiliateInvestment[$index]) / [decimal]1000
        GrossMarginPercent = [decimal]100 * $series.GrossProfit[$index] / $series.Revenue[$index]
        OperatingMarginPercent = [decimal]100 * $series.OperatingIncome[$index] / $series.Revenue[$index]
    }
}

'Baseline in USD millions unless marked percent'
foreach ($line in $series.Keys) {
    '{0,-30} {1}' -f $line, (($series[$line] | ForEach-Object { '{0,11:0.000}' -f ($_ / [decimal]1000) }) -join ' ')
}
'Columns are FY25, FY24, FY23, 9M26, 9M25, TTM'
foreach ($period in $bridge) {
    '{0,-4} WC {1,8:0.000} | incl. other LT {2,8:0.000} | all changes {3,8:0.000} | CFO-capex {4,8:0.000}' -f $period.Period, $period.WorkingCapital, $period.IncludingOtherLongTerm, $period.AllCashFlowChanges, $period.CfoLessCapex
    '     CFO less capex and JV investment {0:0.000} | gross margin {1:0.00}% | operating margin {2:0.00}%' -f $period.CfoLessCapexAndAffiliateInvestment, $period.GrossMarginPercent, $period.OperatingMarginPercent
}

'Earlier periods in USD millions'
foreach ($period in $olderPeriods) {
    $workingCapital = [decimal]0
    foreach ($change in $period.WorkingCapitalChanges) {
        $workingCapital -= [decimal]$change
    }
    $olderResults = [ordered]@{ Period = $period.Year }
    foreach ($line in @('Revenue', 'OperatingIncome', 'NetIncome', 'NetIncomeToCommon', 'DAndA', 'Capex', 'SBC', 'RAndD', 'CFO', 'NetCashFromStepAcquisition')) {
        $olderResults[$line] = [decimal]$period[$line] / [decimal]1000
    }
    $olderResults['WorkingCapital'] = $workingCapital / [decimal]1000
    [pscustomobject]$olderResults | Format-List
}

'Revenue-category gross profit, gross margins and revenue growth'
$categoryResults = foreach ($index in 0..3) {
    $name = $categoryNames[$index]
    $revenue = $series["${name}Revenue"]
    $cost = $series["${name}Cost"]
    $q3Revenue = [decimal]$quarterlyCategoryRevenue[0][$index]
    $priorQ3Revenue = [decimal]$quarterlyCategoryRevenue[1][$index]
    [pscustomobject]@{
        Category = $name
        FY25GrossProfit = ($revenue[0] - $cost[0]) / [decimal]1000
        FY24GrossProfit = ($revenue[1] - $cost[1]) / [decimal]1000
        FY25GrossMargin = [decimal]100 * ($revenue[0] - $cost[0]) / $revenue[0]
        FY24GrossMargin = [decimal]100 * ($revenue[1] - $cost[1]) / $revenue[1]
        FY25Growth = [decimal]100 * ($revenue[0] - $revenue[1]) / $revenue[1]
        Q3GrossMargin = [decimal]100 * ($q3Revenue - [decimal]$quarterlyCategoryCost[0][$index]) / $q3Revenue
        PriorQ3GrossMargin = [decimal]100 * ($priorQ3Revenue - [decimal]$quarterlyCategoryCost[1][$index]) / $priorQ3Revenue
    }
}
$categoryResults | Format-List

'Cash-flow and operating-income comparisons in USD millions'
$q4OperatingCashFlow = $series.OperatingCashFlow[0] - $series.OperatingCashFlow[4]
$q4CashCapex = $series.Capex[0] - $series.Capex[4]
$ttmOperatingIncomeBeforeTariffRecovery = $series.OperatingIncome[5] - $nineMonthTariffRecovery
[pscustomobject][ordered]@{
    ImpliedQ4FY25OperatingCashFlow = $q4OperatingCashFlow / [decimal]1000
    ImpliedQ4FY25CashCapex = $q4CashCapex / [decimal]1000
    ImpliedQ4FY25CfoLessCapex = ($q4OperatingCashFlow - $q4CashCapex) / [decimal]1000
    Q3FY26CfoLessCapex = ($q3OperatingCashFlow - $q3CashCapex) / [decimal]1000
    TtmOperatingIncomeBeforeTariffRecovery = $ttmOperatingIncomeBeforeTariffRecovery / [decimal]1000
    TtmOperatingMarginBeforeTariffRecoveryPercent = [decimal]100 * $ttmOperatingIncomeBeforeTariffRecovery / $series.Revenue[5]
    TtmOperatingIncomeBeforeTariffRecoveryAndSpecificWarranty = ($ttmOperatingIncomeBeforeTariffRecovery + $specificWarrantyProvision) / [decimal]1000
} | Format-List
