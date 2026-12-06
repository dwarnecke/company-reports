# USD millions. Annual inputs: FY2025 Form 10-K, statements of operations and cash flows.
# Interim inputs: Q3 2026 Form 10-Q, nine-month statements of operations and cash flows.
# Positive capex and withholding denote cash uses. Asset and liability changes retain cash-flow signs.
$fy2025 = [ordered]@{
    Revenue = 3; CostOfRevenue = 17; OperatingIncome = -901; NetIncome = -816
    DepreciationAmortization = 30; Capex = 31; StockCompensation = 188
    OtherOperatingAssetChange = -9; OtherOperatingLiabilityChange = 67; LeaseLiabilityChange = -29
    ResearchDevelopment = 745; GeneralAdministrative = 142; DerivativeGainLoss = 29; OtherIncome = 56
    OperatingCashFlow = -581; EquityAwardTaxWithholding = 79
}
$fy2024 = [ordered]@{
    Revenue = 0; CostOfRevenue = 0; OperatingIncome = -786; NetIncome = -748
    DepreciationAmortization = 21; Capex = 34; StockCompensation = 144
    OtherOperatingAssetChange = -22; OtherOperatingLiabilityChange = -3; LeaseLiabilityChange = -26
    ResearchDevelopment = 676; GeneralAdministrative = 110; DerivativeGainLoss = -24; OtherIncome = 62
    OperatingCashFlow = -611; EquityAwardTaxWithholding = 2
}
$fy2023 = [ordered]@{
    Revenue = 0; CostOfRevenue = 0; OperatingIncome = -835; NetIncome = -796
    DepreciationAmortization = 21; Capex = 15; StockCompensation = 160
    OtherOperatingAssetChange = 1; OtherOperatingLiabilityChange = 22; LeaseLiabilityChange = -25
    ResearchDevelopment = 716; GeneralAdministrative = 119; DerivativeGainLoss = -20; OtherIncome = 59
    OperatingCashFlow = -598; EquityAwardTaxWithholding = 7
}
$nineMonths2026 = [ordered]@{
    Revenue = 6; CostOfRevenue = 21; OperatingIncome = -767; NetIncome = -727
    DepreciationAmortization = 18; Capex = 92; StockCompensation = 160
    OtherOperatingAssetChange = -2; OtherOperatingLiabilityChange = 2; LeaseLiabilityChange = -19
    ResearchDevelopment = 609; GeneralAdministrative = 143; DerivativeGainLoss = -4; OtherIncome = 44
    OperatingCashFlow = -554; EquityAwardTaxWithholding = 67
}
$nineMonths2025 = [ordered]@{
    Revenue = 2; CostOfRevenue = 11; OperatingIncome = -663; NetIncome = -610
    DepreciationAmortization = 17; Capex = 23; StockCompensation = 140
    OtherOperatingAssetChange = -6; OtherOperatingLiabilityChange = 46; LeaseLiabilityChange = -21
    ResearchDevelopment = 551; GeneralAdministrative = 103; DerivativeGainLoss = 12; OtherIncome = 41
    OperatingCashFlow = -435; EquityAwardTaxWithholding = 66
}
# FY2025 10-K Note 6 and Q3 2026 10-Q MD&A. Cash-settlement comparison for the old award only.
[decimal]$priorBonusSettledInShares = 55
# FY2024 10-K, statements of operations and cash flows, older precommercial comparator.
[decimal]$fy2022OperatingIncome = -1852
[decimal]$fy2022GoodwillImpairment = 1114
[decimal]$fy2022OperatingAssetChange = 47
[decimal]$fy2022OperatingLiabilityChange = -10
[decimal]$fy2022OperatingCashFlow = -508
[decimal]$fy2022Capex = 15

$ErrorActionPreference = 'Stop'
if (([decimal]10 + [decimal]6 - [decimal]3) -ne [decimal]13) {
    throw 'Trailing-twelve-month arithmetic check failed.'
}

$trailing = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $trailing[$line] = [decimal]$fy2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
}

$periods = [ordered]@{
    TTM = $trailing; FY2025 = $fy2025; FY2024 = $fy2024; FY2023 = $fy2023
    NineMonths2026 = $nineMonths2026; NineMonths2025 = $nineMonths2025
}
$results = foreach ($name in $periods.Keys) {
    $period = $periods[$name]
    $grossProfit = [decimal]$period.Revenue - [decimal]$period.CostOfRevenue
    $workingCapitalInvestment = -([decimal]$period.OtherOperatingAssetChange + [decimal]$period.OtherOperatingLiabilityChange)
    $cashFlowAfterCapex = [decimal]$period.OperatingCashFlow - [decimal]$period.Capex
    if (($grossProfit - [decimal]$period.ResearchDevelopment - [decimal]$period.GeneralAdministrative) -ne [decimal]$period.OperatingIncome) {
        throw "Operating income did not reconcile for $name. Check for filing rounding or missing inputs."
    }
    if (([decimal]$period.OperatingIncome + [decimal]$period.DerivativeGainLoss + [decimal]$period.OtherIncome) -ne [decimal]$period.NetIncome) {
        throw "Net income did not reconcile for $name. Check for filing rounding or missing inputs."
    }
    $row = [ordered]@{ Period = $name }
    foreach ($line in $period.Keys) { $row[$line] = $period[$line] }
    $row.GrossProfit = $grossProfit
    $row.WorkingCapitalInvestmentProxy = $workingCapitalInvestment
    $row.CashFlowAfterCapex = $cashFlowAfterCapex
    $row.CashFlowAfterCapexAndAwardWithholding = $cashFlowAfterCapex - [decimal]$period.EquityAwardTaxWithholding
    [pscustomobject]$row
}
$results | ConvertTo-Json
"FY2023-FY2025 reported R&D: $([decimal]$fy2023.ResearchDevelopment + [decimal]$fy2024.ResearchDevelopment + [decimal]$fy2025.ResearchDevelopment)"
"FY2023-FY2025 combined operating cash use and capex: $(-([decimal]$fy2023.OperatingCashFlow + [decimal]$fy2024.OperatingCashFlow + [decimal]$fy2025.OperatingCashFlow) + [decimal]$fy2023.Capex + [decimal]$fy2024.Capex + [decimal]$fy2025.Capex)"
"Nine-month 2025 operating cash flow if the prior award had instead been cash-settled at its carrying amount: $([decimal]$nineMonths2025.OperatingCashFlow - $priorBonusSettledInShares)"
"Nine-month operating cash flow change on that basis: $([decimal]$nineMonths2026.OperatingCashFlow - ([decimal]$nineMonths2025.OperatingCashFlow - $priorBonusSettledInShares))"
"FY2022 operating income excluding goodwill impairment: $($fy2022OperatingIncome + $fy2022GoodwillImpairment)"
"FY2022 working capital investment proxy: $(-($fy2022OperatingAssetChange + $fy2022OperatingLiabilityChange))"
"FY2022 operating cash flow after capex: $($fy2022OperatingCashFlow - $fy2022Capex)"
