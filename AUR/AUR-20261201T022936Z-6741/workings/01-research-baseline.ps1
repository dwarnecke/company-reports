$ErrorActionPreference = 'Stop'

# Aurora FY2024 Form 10-K, consolidated statements of operations and Note 3.
$fy2022OperatingIncome = [decimal]-1852
$fy2022GoodwillImpairment = [decimal]1114

# Financial statement figures in USD millions. Cash-flow changes retain their filed signs.
# Aurora FY2025 Form 10-K, Item 8; Q3 2026 Form 10-Q, Part I, Item 1.
$periods = [ordered]@{
    FY2025 = @{
        Revenue = 3; CostOfRevenue = 17; OperatingIncome = -901; NetIncome = -816
        ResearchAndDevelopment = 745; SellingGeneralAndAdministrative = 142
        DerivativeGain = 29; OtherIncome = 56; DepreciationAndAmortization = 30
        StockBasedCompensation = 188; CapitalExpenditure = 31; OperatingCashFlow = -581
        OtherOperatingAssetsChange = -9; OtherOperatingLiabilitiesChange = 67
        OperatingLeaseLiabilitiesChange = -29; CommonStockProceeds = 916
        EquityAwardTaxPayments = 79
    }
    FY2024 = @{
        Revenue = 0; CostOfRevenue = 0; OperatingIncome = -786; NetIncome = -748
        ResearchAndDevelopment = 676; SellingGeneralAndAdministrative = 110
        DerivativeGain = -24; OtherIncome = 62; DepreciationAndAmortization = 21
        StockBasedCompensation = 144; CapitalExpenditure = 34; OperatingCashFlow = -611
        OtherOperatingAssetsChange = -22; OtherOperatingLiabilitiesChange = -3
        OperatingLeaseLiabilitiesChange = -26; CommonStockProceeds = 497
        EquityAwardTaxPayments = 2
    }
    FY2023 = @{
        Revenue = 0; CostOfRevenue = 0; OperatingIncome = -835; NetIncome = -796
        ResearchAndDevelopment = 716; SellingGeneralAndAdministrative = 119
        DerivativeGain = -20; OtherIncome = 59; DepreciationAndAmortization = 21
        StockBasedCompensation = 160; CapitalExpenditure = 15; OperatingCashFlow = -598
        OtherOperatingAssetsChange = 1; OtherOperatingLiabilitiesChange = 22
        OperatingLeaseLiabilitiesChange = -25; CommonStockProceeds = 840
        EquityAwardTaxPayments = 7
    }
    NineMonths2026 = @{
        Revenue = 6; CostOfRevenue = 21; OperatingIncome = -767; NetIncome = -727
        ResearchAndDevelopment = 609; SellingGeneralAndAdministrative = 143
        DerivativeGain = -4; OtherIncome = 44; DepreciationAndAmortization = 18
        StockBasedCompensation = 160; CapitalExpenditure = 92; OperatingCashFlow = -554
        OtherOperatingAssetsChange = -2; OtherOperatingLiabilitiesChange = 2
        OperatingLeaseLiabilitiesChange = -19; CommonStockProceeds = 293
        EquityAwardTaxPayments = 67
    }
    NineMonths2025 = @{
        Revenue = 2; CostOfRevenue = 11; OperatingIncome = -663; NetIncome = -610
        ResearchAndDevelopment = 551; SellingGeneralAndAdministrative = 103
        DerivativeGain = 12; OtherIncome = 41; DepreciationAndAmortization = 17
        StockBasedCompensation = 140; CapitalExpenditure = 23; OperatingCashFlow = -435
        OtherOperatingAssetsChange = -6; OtherOperatingLiabilitiesChange = 46
        OperatingLeaseLiabilitiesChange = -21; CommonStockProceeds = 896
        EquityAwardTaxPayments = 66
    }
}

if (([decimal]100 / [decimal]4 * [decimal]2) -ne [decimal]50) {
    throw 'Decimal arithmetic check failed.'
}

$periods['LTM'] = @{}
$periods['Q4_2025_Bridge'] = @{}
foreach ($metric in $periods.FY2025.Keys) {
    $periods.Q4_2025_Bridge[$metric] = [decimal]$periods.FY2025[$metric] - [decimal]$periods.NineMonths2025[$metric]
    $periods.LTM[$metric] = [decimal]$periods.Q4_2025_Bridge[$metric] + [decimal]$periods.NineMonths2026[$metric]
}

$metrics = @('Revenue', 'CostOfRevenue', 'GrossProfit', 'OperatingIncome', 'NetIncome',
    'NetIncomeExDerivativeGain', 'DerivativeGain', 'OtherIncome', 'ResearchAndDevelopment',
    'SellingGeneralAndAdministrative', 'DepreciationAndAmortization', 'StockBasedCompensation',
    'CapitalExpenditure', 'OperatingCashFlow', 'OperatingCashFlowLessCapex',
    'OtherOperatingAssetsChange', 'OtherOperatingLiabilitiesChange', 'OperatingLeaseLiabilitiesChange',
    'WorkingCapitalInvestmentExLeases', 'WorkingCapitalInvestmentWithLeaseChanges',
    'CommonStockProceeds', 'EquityAwardTaxPayments')

foreach ($period in $periods.Values) {
    $period['GrossProfit'] = [decimal]$period.Revenue - [decimal]$period.CostOfRevenue
    $period['NetIncomeExDerivativeGain'] = [decimal]$period.NetIncome - [decimal]$period.DerivativeGain
    $period['OperatingCashFlowLessCapex'] = [decimal]$period.OperatingCashFlow - [decimal]$period.CapitalExpenditure
    $period['WorkingCapitalInvestmentExLeases'] = -([decimal]$period.OtherOperatingAssetsChange + [decimal]$period.OtherOperatingLiabilitiesChange)
    $period['WorkingCapitalInvestmentWithLeaseChanges'] = [decimal]$period.WorkingCapitalInvestmentExLeases - [decimal]$period.OperatingLeaseLiabilitiesChange
    if (([decimal]$period.GrossProfit - [decimal]$period.ResearchAndDevelopment - [decimal]$period.SellingGeneralAndAdministrative) -ne [decimal]$period.OperatingIncome) {
        throw 'Operating income does not reconcile.'
    }
    if (([decimal]$period.OperatingIncome + [decimal]$period.DerivativeGain + [decimal]$period.OtherIncome) -ne [decimal]$period.NetIncome) {
        throw 'Net income does not reconcile.'
    }
}

$rows = foreach ($metric in $metrics) {
    [pscustomobject][ordered]@{
        Line = $metric
        LTM = $periods.LTM[$metric]
        FY2025 = $periods.FY2025[$metric]
        FY2024 = $periods.FY2024[$metric]
        FY2023 = $periods.FY2023[$metric]
        NineMonths2026 = $periods.NineMonths2026[$metric]
        NineMonths2025 = $periods.NineMonths2025[$metric]
        Q4_2025_Bridge = $periods.Q4_2025_Bridge[$metric]
    }
}
$rows | Format-Table -AutoSize

$combinedRAndD = [decimal]$periods.FY2025.ResearchAndDevelopment + [decimal]$periods.FY2024.ResearchAndDevelopment + [decimal]$periods.FY2023.ResearchAndDevelopment
$combinedCashBurn = -([decimal]$periods.FY2025.OperatingCashFlowLessCapex + [decimal]$periods.FY2024.OperatingCashFlowLessCapex + [decimal]$periods.FY2023.OperatingCashFlowLessCapex)
$combinedEquityProceeds = [decimal]$periods.FY2025.CommonStockProceeds + [decimal]$periods.FY2024.CommonStockProceeds + [decimal]$periods.FY2023.CommonStockProceeds
'FY2023-FY2025 expensed R&D (USD m): {0}' -f $combinedRAndD
'FY2023-FY2025 operating cash outflow plus capex (USD m): {0}' -f $combinedCashBurn
'FY2023-FY2025 cash-flow common-stock proceeds (USD m): {0}' -f $combinedEquityProceeds
'FY2022 operating income excluding goodwill impairment (USD m): {0}' -f ($fy2022OperatingIncome + $fy2022GoodwillImpairment)
