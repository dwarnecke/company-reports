$ErrorActionPreference = 'Stop'

# Aurora FY2025 Form 10-K (pp. 60, 62-63), and Q3 2026 Form 10-Q (pp. 5, 8-9).
# USD millions except common share count, which is in millions. Expenses and
# capex are positive. Cash-flow statement components keep their reported signs.
$periods = [ordered]@{
    FY2025 = @{ Revenue = 3; CostOfRevenue = 17; RAndD = 745; SGA = 142; EBIT = -901; NetIncome = -816; DA = 30; Capex = 31; SBC = 188; OtherOperatingAssets = -9; OtherOperatingLiabilities = 67; OperatingLeaseLiabilities = -29; CFO = -581; DerivativeMark = 29; OtherIncome = 56; SharesIssuedProceeds = 916; AwardTaxes = 79 }
    FY2024 = @{ Revenue = 0; CostOfRevenue = 0; RAndD = 676; SGA = 110; EBIT = -786; NetIncome = -748; DA = 21; Capex = 34; SBC = 144; OtherOperatingAssets = -22; OtherOperatingLiabilities = -3; OperatingLeaseLiabilities = -26; CFO = -611; DerivativeMark = -24; OtherIncome = 62; SharesIssuedProceeds = 497; AwardTaxes = 2 }
    FY2023 = @{ Revenue = 0; CostOfRevenue = 0; RAndD = 716; SGA = 119; EBIT = -835; NetIncome = -796; DA = 21; Capex = 15; SBC = 160; OtherOperatingAssets = 1; OtherOperatingLiabilities = 22; OperatingLeaseLiabilities = -25; CFO = -598; DerivativeMark = -20; OtherIncome = 59; SharesIssuedProceeds = 840; AwardTaxes = 7 }
    NineMonths2026 = @{ Revenue = 6; CostOfRevenue = 21; RAndD = 609; SGA = 143; EBIT = -767; NetIncome = -727; DA = 18; Capex = 92; SBC = 160; OtherOperatingAssets = -2; OtherOperatingLiabilities = 2; OperatingLeaseLiabilities = -19; CFO = -554; DerivativeMark = -4; OtherIncome = 44; SharesIssuedProceeds = 293; AwardTaxes = 67 }
    NineMonths2025 = @{ Revenue = 2; CostOfRevenue = 11; RAndD = 551; SGA = 103; EBIT = -663; NetIncome = -610; DA = 17; Capex = 23; SBC = 140; OtherOperatingAssets = -6; OtherOperatingLiabilities = 46; OperatingLeaseLiabilities = -21; CFO = -435; DerivativeMark = 12; OtherIncome = 41; SharesIssuedProceeds = 896; AwardTaxes = 66 }
}
$fiscalYearEndShares = [ordered]@{ FY2025 = 1943; FY2024 = 1733; FY2023 = 1529; FY2022 = 1166 }
# FY2022 Form 10-K, Item 7, comparison of 2022 and 2021.
$fiscal2022OperatingLoss = [decimal]-1852
$fiscal2022GoodwillImpairment = [decimal]1114

$metrics = @('Revenue', 'CostOfRevenue', 'RAndD', 'SGA', 'EBIT', 'NetIncome', 'DA', 'Capex', 'SBC',
    'OtherOperatingAssets', 'OtherOperatingLiabilities', 'OperatingLeaseLiabilities', 'CFO',
    'DerivativeMark', 'OtherIncome', 'SharesIssuedProceeds', 'AwardTaxes')
$ttm = @{}
foreach ($metric in $metrics) {
    $ttm[$metric] = [decimal]$periods.FY2025[$metric] + [decimal]$periods.NineMonths2026[$metric] -
        [decimal]$periods.NineMonths2025[$metric]
}

$outputPeriods = [ordered]@{ TTM = $ttm }
foreach ($period in $periods.Keys) {
    $outputPeriods[$period] = $periods[$period]
}

$results = foreach ($period in $outputPeriods.Keys) {
    $inputs = $outputPeriods[$period]
    $row = [ordered]@{ Period = $period }
    foreach ($metric in $metrics) {
        $row[$metric] = [decimal]$inputs[$metric]
    }
    $row.GrossProfit = $row.Revenue - $row.CostOfRevenue
    $row.OperatingWorkingCapitalInvestmentProxy = -($row.OtherOperatingAssets + $row.OtherOperatingLiabilities)
    $row.AllReportedOperatingBalanceInvestment = $row.OperatingWorkingCapitalInvestmentProxy - $row.OperatingLeaseLiabilities
    $row.CFOMinusCapex = $row.CFO - $row.Capex
    $row.NetIncomeBeforeDerivativeMark = $row.NetIncome - $row.DerivativeMark
    if ($row.GrossProfit - $row.RAndD - $row.SGA -ne $row.EBIT) {
        throw "Income statement fails to reconcile for $period."
    }
    if ($row.EBIT + $row.DerivativeMark + $row.OtherIncome -ne $row.NetIncome) {
        throw "Net income fails to reconcile for $period."
    }
    [pscustomobject]$row
}

$results | ConvertTo-Csv -NoTypeInformation
Write-Output ('Fiscal year-end shares, millions: ' + ($fiscalYearEndShares | ConvertTo-Json -Compress))
Write-Output ('FY2022 operating income before goodwill impairment, USD millions: {0}' -f ($fiscal2022OperatingLoss + $fiscal2022GoodwillImpairment))
