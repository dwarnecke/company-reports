[decimal]$knownValue = [decimal]'0.1' + [decimal]'0.2'
if ($knownValue -ne [decimal]'0.3') { throw 'Decimal arithmetic check failed.' }

# USD millions. Annual inputs are from the fiscal 2026 Form 10-K, Item 8.
# Quarterly inputs are from the October 2, 2026 Form 10-Q, Part I, Item 1.
# Cash-flow changes retain their filed signs. Capex and loan issuances are positive outlays.
$lines = @(
    'Revenue', 'Cost of revenue', 'Operating income', 'Pretax income', 'Income tax expense',
    'Net income', 'Interest expense', 'R&D', 'D&A', 'SBC', 'Operating cash flow', 'Capex',
    'AR change', 'Inventory change', 'AP change', 'Related-party AP change',
    'Accrued expenses change', 'Accrued compensation change', 'Refund liability change',
    'Contract liabilities change', 'Income taxes payable change', 'Other assets and liabilities change',
    'JV loans issued', 'JV loan proceeds', 'JV investing distributions', 'Business disposal proceeds',
    'Marketable equity purchases', 'Equity securities gain', 'Goodwill impairment', 'Separation costs',
    'Debt extinguishment loss', 'Employee termination and other', 'Business divestiture loss',
    'Buyback cash', 'Vesting tax remittances', 'Datacenter', 'Edge', 'Consumer'
)
[decimal[]]$fy26 = @(20248, 5776, 12389, 13017, 1584, 11433, 73, 1328, 149, 232, 11671, 177, -3640, -619, 109, 60, 10, 460, 1374, 1217, 1370, -129, 462, 187, 0, 25, 970, 808, 0, 25, 46, -2, 10, 4524, 630, 5153, 12160, 2935)
[decimal[]]$fy25 = @(7355, 5143, -1377, -1479, 162, -1641, 63, 1132, 163, 182, 84, 204, -100, -160, 93, -23, -1, 21, 25, -11, 0, -224, 333, 515, 176, 401, 0, -2, 1830, 67, 0, 21, -34, 0, 13, 960, 4127, 2268)
[decimal[]]$fy24 = @(6663, 5591, -468, -503, 169, -672, 40, 1061, 224, 149, -309, 166, -395, 314, 32, 21, -30, 99, -38, 17, 0, -106, 243, 482, 0, 0, 0, 1, 0, 64, 0, -40, 0, 0, 0, 325, 4069, 2269)
[decimal[]]$q127 = @(11031, 1653, 8780, 9319, 1218, 8101, 2, 384, 43, 91, 6363, 54, -1877, -318, 197, 89, -24, -215, 97, 287, 403, 14, 151, 3, 0, 34, 0, 513, 0, 0, 0, 0, 0, 5000, 755, 4802, 5832, 397)
[decimal[]]$q126 = @(2308, 1621, 176, 124, 12, 112, 40, 316, 36, 53, 488, 50, -125, 172, 30, 86, -65, 35, 25, -3, -40, 135, 87, 97, 0, 25, 0, 0, 0, 9, 0, -3, 10, 0, 15, 269, 1387, 652)

# USD millions. FY2023 and FY2022 are from the S-1, combined statements, pp. F-5 and F-7.
$historyInputs = @(
    [pscustomobject]@{ Period = 'FY2023'; Revenue = [decimal]6086; GrossProfit = [decimal]430; EBIT = [decimal]-2035; NetIncome = [decimal]-2143; DA = [decimal]448; SBC = [decimal]165; Capex = [decimal]219; RnD = [decimal]1167; CFO = [decimal]-713; AR = [decimal]750; Inventory = [decimal]-277; AP = [decimal]-124; RelatedAP = [decimal]-23; Accrued = [decimal]-104; Compensation = [decimal]-56; Other = [decimal]31; NetJVLoans = [decimal]-14; BusinessDisposalProceeds = [decimal]0; GoodwillImpairment = [decimal]671 }
    [pscustomobject]@{ Period = 'FY2022'; Revenue = [decimal]9754; GrossProfit = [decimal]3244; EBIT = [decimal]1200; NetIncome = [decimal]1064; DA = [decimal]525; SBC = [decimal]171; Capex = [decimal]410; RnD = [decimal]1362; CFO = [decimal]1151; AR = [decimal]-165; Inventory = [decimal]-56; AP = [decimal]39; RelatedAP = [decimal]-78; Accrued = [decimal]160; Compensation = [decimal]-31; Other = [decimal]-469; NetJVLoans = [decimal]91; BusinessDisposalProceeds = [decimal]25; GoodwillImpairment = [decimal]0 }
)

$periods = [ordered]@{ FY2026 = $fy26; FY2025 = $fy25; FY2024 = $fy24; Q1FY2027 = $q127; Q1FY2026 = $q126 }
$inputRows = @{}
foreach ($period in $periods.Keys) {
    $values = $periods[$period]
    if ($values.Count -ne $lines.Count) { throw "$period input count does not match the labels." }
    $inputRows[$period] = @{}
    for ($index = 0; $index -lt $lines.Count; $index++) {
        $inputRows[$period][$lines[$index]] = $values[$index]
    }
}
$inputRows['LTM'] = @{}
foreach ($line in $lines) {
    $inputRows['LTM'][$line] = $inputRows['FY2026'][$line] + $inputRows['Q1FY2027'][$line] - $inputRows['Q1FY2026'][$line]
}

$allPeriods = @('LTM') + @($periods.Keys)
$filedAndBridged = foreach ($line in $lines) {
    $outputRow = [ordered]@{ Line = $line }
    foreach ($period in $allPeriods) { $outputRow[$period] = $inputRows[$period][$line] }
    [pscustomobject]$outputRow
}
$filedAndBridged | Format-Table -AutoSize

$derived = foreach ($period in $allPeriods) {
    $v = $inputRows[$period]
    if (($v.Datacenter + $v.Edge + $v.Consumer) -ne $v.Revenue) { throw "$period end markets do not reconcile." }
    $coreCash = $v['AR change'] + $v['Inventory change'] + $v['AP change'] + $v['Related-party AP change'] + $v['Accrued expenses change'] + $v['Accrued compensation change']
    $customerFunding = $v['Refund liability change'] + $v['Contract liabilities change']
    $operatingCashChanges = $coreCash + $customerFunding + $v['Other assets and liabilities change']
    $jvNetLoans = $v['JV loans issued'] - $v['JV loan proceeds']
    $grossProfit = $v.Revenue - $v['Cost of revenue']
    [pscustomobject][ordered]@{
        Period = $period
        GrossProfit = $grossProfit
        GrossMarginPct = [decimal]100 * $grossProfit / $v.Revenue
        OperatingMarginPct = [decimal]100 * $v['Operating income'] / $v.Revenue
        CoreWCInvestment = -$coreCash
        CustomerLiabilitiesCash = $customerFunding
        WCInvestmentExTax = -$operatingCashChanges
        AllCashFlowChangesInvestment = -($operatingCashChanges + $v['Income taxes payable change'])
        NetJVLoanOutlay = $jvNetLoans
        FCFBeforeJV = $v['Operating cash flow'] - $v.Capex
        FCFWithNetJVLoans = $v['Operating cash flow'] - $v.Capex - $jvNetLoans
        EBITBeforeSpecifiedItems = $v['Operating income'] + $v['Goodwill impairment'] + $v['Separation costs'] + $v['Debt extinguishment loss'] + $v['Employee termination and other'] + $v['Business divestiture loss']
        EBITCoverage = $v['Operating income'] / $v['Interest expense']
    }
}
$derived | Format-List

foreach ($v in $historyInputs) {
    $workingCapital = -($v.AR + $v.Inventory + $v.AP + $v.RelatedAP + $v.Accrued + $v.Compensation + $v.Other)
    $v | Select-Object *, @{Name = 'AllCashFlowChangesInvestment'; Expression = { $workingCapital }}, @{Name = 'GrossMarginPct'; Expression = { [decimal]100 * $_.GrossProfit / $_.Revenue }} | Format-List
}
