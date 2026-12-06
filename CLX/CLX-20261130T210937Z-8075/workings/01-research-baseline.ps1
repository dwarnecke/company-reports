$ErrorActionPreference = 'Stop'

# USD millions unless specified. Statement inputs are in chronological fiscal-year order.
# FY2022 and FY2023: FY2024 Form 10-K, Exhibit 99.1, earnings and cash flows.
# FY2024 to FY2026: FY2026 Form 10-K, Exhibit 99.1, earnings, cash flows and Note 22.
# September quarters: September 2026 Form 10-Q, earnings, cash flows and Note 11.
$annual = @(
    @{ Period = 'FY2022'; Sales = 7107; GrossProfit = 2545; SellingAdmin = 954; Advertising = 709; RnD = 132; NetEarnings = 471; ParentEarnings = 462; EBT = 607; InterestExpense = 106; DA = 224; Capex = 251; Receivables = -84; Inventory = -18; Prepaid = 16; Payables = -47; SBC = 52; CashFromOperations = 786; AcquisitionCash = 0; GladCash = 0 }
    @{ Period = 'FY2023'; Sales = 7389; GrossProfit = 2908; SellingAdmin = 1183; Advertising = 734; RnD = 138; NetEarnings = 161; ParentEarnings = 149; EBT = 238; InterestExpense = 90; DA = 236; Capex = 228; Receivables = -13; Inventory = 58; Prepaid = -1; Payables = 157; SBC = 73; CashFromOperations = 1158; AcquisitionCash = 0; GladCash = 0 }
    @{ Period = 'FY2024'; Sales = 7093; GrossProfit = 3048; SellingAdmin = 1167; Advertising = 832; RnD = 126; NetEarnings = 292; ParentEarnings = 280; EBT = 398; InterestExpense = 90; InterestIncome = 23; AdjustedEBIT = 1045; DA = 235; Capex = 212; Receivables = -34; Inventory = 55; Prepaid = 25; Payables = -140; SBC = 74; CashFromOperations = 695; AcquisitionCash = 0; GladCash = 0; DivestitureCash = 17; IntangibleAmortization = 29 }
    @{ Period = 'FY2025'; Sales = 7104; GrossProfit = 3213; SellingAdmin = 1124; Advertising = 770; RnD = 121; NetEarnings = 824; ParentEarnings = 810; EBT = 1078; InterestExpense = 88; InterestIncome = 9; AdjustedEBIT = 1316; DA = 219; Capex = 220; Receivables = -145; Inventory = 63; Prepaid = -9; Payables = -124; SBC = 81; CashFromOperations = 981; AcquisitionCash = 0; GladCash = 0; DivestitureCash = 128; IntangibleAmortization = 21 }
    @{ Period = 'FY2026'; Sales = 6720; GrossProfit = 2844; SellingAdmin = 1066; Advertising = 749; RnD = 116; NetEarnings = 601; ParentEarnings = 587; EBT = 791; InterestExpense = 130; InterestIncome = 8; AdjustedEBIT = 1030; DA = 247; Capex = 207; Receivables = 151; Inventory = -71; Prepaid = 2; Payables = 38; SBC = 48; CashFromOperations = 612; AcquisitionCash = 2104; GladCash = 476; DivestitureCash = 0; IntangibleAmortization = 28 }
)
$priorQuarter = @{ Period = 'September 2025'; Sales = 1429; GrossProfit = 596; SellingAdmin = 277; Advertising = 166; RnD = 28; NetEarnings = 82; ParentEarnings = 80; EBT = 107; InterestExpense = 23; InterestIncome = 2; AdjustedEBIT = 160; DA = 56; Capex = 36; Receivables = 118; Inventory = -55; Prepaid = -41; Payables = -40; SBC = 10; CashFromOperations = 93; AcquisitionCash = 0; GladCash = 0; DivestitureCash = 0; IntangibleAmortization = 5 }
$latestQuarter = @{ Period = 'September 2026'; Sales = 1905; GrossProfit = 770; SellingAdmin = 290; Advertising = 190; RnD = 29; NetEarnings = 173; ParentEarnings = 170; EBT = 207; InterestExpense = 52; InterestIncome = 1; AdjustedEBIT = 284; DA = 74; Capex = 38; Receivables = 42; Inventory = -4; Prepaid = -44; Payables = -68; SBC = 9; CashFromOperations = 143; AcquisitionCash = 0; GladCash = 0; DivestitureCash = 0; IntangibleAmortization = 12 }

# FY2026 Form 10-K, Exhibit 99.1, Note 22. June 2026 segment data.
$segments = @(
    @{ Name = 'Health and Wellness'; Sales = 2697; ProductCost = 1390; AdjustedEBIT = 678 }
    @{ Name = 'Household'; Sales = 1787; ProductCost = 1208; AdjustedEBIT = 192 }
    @{ Name = 'Lifestyle'; Sales = 1123; ProductCost = 584; AdjustedEBIT = 208 }
    @{ Name = 'International'; Sales = 1113; ProductCost = 708; AdjustedEBIT = 113 }
)

# September 2026 Form 10-Q, cover, balance sheet, Notes 5 and 7.
[decimal]$latestBasicShares = 121147396
[decimal]$juneCommonShares = 120926454
[decimal]$septemberCommonShares = 120938184
[decimal]$quarterBasicAverage = 121619000
[decimal]$quarterDilutedAverage = 122027000
[decimal]$shortTermDebt = 1175
[decimal]$longTermDebtIncludingCurrent = 3983
[decimal]$cash = 184

# BLS Consumer Expenditures 2025, Table 1; consumer units in millions.
[decimal]$consumerUnits2024 = 135.760
[decimal]$consumerUnits2025 = 137.994
[decimal]$housekeepingPerUnit2024 = 877
[decimal]$housekeepingPerUnit2025 = 844

# Check decimal discounting with one period of repeated multiplication.
[decimal]$factor = 1
$factor *= [decimal]1 / [decimal]1.10
if ($factor * [decimal]110 -ne [decimal]100) { throw 'Decimal discount check failed' }

$latestFiscalYear = $annual[-1]
$trailing = @{ Period = 'LTM September 2026' }
foreach ($line in $latestFiscalYear.Keys) {
    if ($line -eq 'Period') { continue }
    $trailing[$line] = [decimal]$latestFiscalYear[$line] + [decimal]$latestQuarter[$line] - [decimal]$priorQuarter[$line]
}

$results = foreach ($period in @($trailing) + $annual + @($latestQuarter, $priorQuarter)) {
    [decimal]$sales = $period.Sales
    [decimal]$operatingSubtotal = [decimal]$period.GrossProfit - [decimal]$period.SellingAdmin - [decimal]$period.Advertising - [decimal]$period.RnD
    [decimal]$wcInvestment = -([decimal]$period.Receivables + [decimal]$period.Inventory + [decimal]$period.Prepaid + [decimal]$period.Payables)
    [decimal]$cashAfterCapex = [decimal]$period.CashFromOperations - [decimal]$period.Capex
    $ebitExcludingInterestIncome = if ($period.ContainsKey('InterestIncome')) {
        [decimal]$period.EBT + [decimal]$period.InterestExpense - [decimal]$period.InterestIncome
    }
    [pscustomobject]@{
        Period = $period.Period
        Revenue = $sales
        GrossProfit = $period.GrossProfit
        GrossMarginPct = [decimal]100 * [decimal]$period.GrossProfit / $sales
        OperatingSubtotal = $operatingSubtotal
        EBITExcludingInterestIncome = $ebitExcludingInterestIncome
        AdjustedEBIT = $period.AdjustedEBIT
        ConsolidatedNetEarnings = $period.NetEarnings
        NetEarningsAttributableToClorox = $period.ParentEarnings
        InterestExpense = $period.InterestExpense
        DepreciationAndAmortization = $period.DA
        IntangibleAmortization = $period.IntangibleAmortization
        CashCapex = $period.Capex
        OperatingWorkingCapitalInvestment = $wcInvestment
        StockBasedCompensation = $period.SBC
        Advertising = $period.Advertising
        ExpensedRnD = $period.RnD
        AcquisitionCashNet = $period.AcquisitionCash
        GladTerminationCash = $period.GladCash
        DivestitureProceedsNet = $period.DivestitureCash
        CashFromOperations = $period.CashFromOperations
        CashAfterCapex = $cashAfterCapex
        CashAfterCapexBeforeGladPayment = $cashAfterCapex + [decimal]$period.GladCash
    }
}
$results | Format-List

foreach ($segment in $segments) {
    [decimal]$sales = $segment.Sales
    [pscustomobject]@{
        Segment = $segment.Name
        GrossProfitPer100Sales = [decimal]100 * ($sales - [decimal]$segment.ProductCost) / $sales
        AdjustedEBITPer100Sales = [decimal]100 * [decimal]$segment.AdjustedEBIT / $sales
    }
}

[decimal]$grossDebt = $shortTermDebt + $longTermDebtIncludingCurrent
[decimal]$spend2024 = $consumerUnits2024 * $housekeepingPerUnit2024
[decimal]$spend2025 = $consumerUnits2025 * $housekeepingPerUnit2025
[decimal]$quarterCommonShareProxy = ($juneCommonShares + $septemberCommonShares) / [decimal]2
[decimal]$quarterBasicGap = $quarterBasicAverage - $quarterCommonShareProxy
[decimal]$quarterDilution = $quarterDilutedAverage - $quarterBasicAverage
[pscustomobject]@{
    GrossDebt = $grossDebt
    NetDebt = $grossDebt - $cash
    QuarterCommonShareProxy = $quarterCommonShareProxy
    QuarterBasicAverageGap = $quarterBasicGap
    QuarterIncrementalDilution = $quarterDilution
    DilutedSharesProxy = $latestBasicShares + $quarterBasicGap + $quarterDilution
    BLS2024HousekeepingExpenditureProxy = $spend2024
    BLS2025HousekeepingExpenditureProxy = $spend2025
    BLSHousekeepingExpenditureProxyChangePct = [decimal]100 * ($spend2025 / $spend2024 - [decimal]1)
} | Format-List
