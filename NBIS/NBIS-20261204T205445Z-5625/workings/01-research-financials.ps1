$ErrorActionPreference = 'Stop'

# Nebius FY2025 20-F, F-9/F-11, and September 2026 6-K Ex. 99.2, F-3/F-9.
# Inputs are USD millions in order FY2025, FY2024, FY2023, 9M2025, 9M2026.
$rows = [ordered]@{
    'Revenue' = [decimal[]]@(529.8, 91.5, 9.8, 302.1, 1962.1)
    'Operating income' = [decimal[]]@(-611.7, -399.6, -285.7, -361.7, -253.5)
    'Net income, consolidated' = [decimal[]]@(82.5, -641.4, 265.9, 351.3, 393.3)
    'Net income, continuing operations' = [decimal[]]@(9.8, -352.0, -299.0, 278.6, 393.3)
    'Net income attributable to Nebius' = [decimal[]]@(82.5, -641.4, 241.3, 351.3, 393.3)
    'D&A, operating statement' = [decimal[]]@(417.9, 77.1, 29.3, 223.3, 826.4)
    'Cash capex, including purchased intangibles' = [decimal[]]@(4066.0, 807.5, 82.9, 2010.0, 15430.7)
    'SBC, cash-flow reconciliation' = [decimal[]]@(83.2, 54.5, 28.8, 58.3, 196.5)
    'Cash acquisitions net of cash acquired' = [decimal[]]@(0, 0, 0, 0, 251.6)
    'Notes advanced for third-party data centers' = [decimal[]]@(0, 0, 0, 0, 348.6)
    'Toloka and nonmarketable equity cash investment' = [decimal[]]@(92.7, 0, 0, 92.7, 0)
    'Continuing operating cash flow' = [decimal[]]@(401.9, -269.9, -222.0, -432.4, 4231.1)
    'Equity investment remeasurement gain' = [decimal[]]@(598.9, 0, 0, 597.4, 780.6)
    'Reported interest expense' = [decimal[]]@(61.5, 0, 0, 19.5, 295.3)
}

# Cash-flow change in receivables, prepaids, payables, deferred revenue, other assets and VAT.
$workingCapital = @(
    [decimal[]]@(-714.6, -17.8, -29.0, 1565.8, -339.2, -101.8),
    [decimal[]]@(-9.8, -14.8, -28.0, 10.0, -23.7, -6.1),
    [decimal[]]@(2.3, -5.6, 1.5, 1.9, -7.8, 6.8),
    [decimal[]]@(-81.8, -5.9, -54.4, -0.7, -172.3, -109.0),
    [decimal[]]@(-3333.9, -119.0, -116.4, 7829.0, -842.3, -32.8)
)
$rows['Working-capital investment, cash use positive'] = [decimal[]]@(0, 0, 0, 0, 0)
$rows['Working-capital investment, excluding deferred revenue'] = [decimal[]]@(0, 0, 0, 0, 0)
$rows['Deferred revenue change, cash inflow positive'] = [decimal[]]@(0, 0, 0, 0, 0)

for ($column = 0; $column -lt $workingCapital.Count; $column++) {
    [decimal]$change = 0
    foreach ($item in $workingCapital[$column]) {
        $change += $item
    }
    $deferred = $workingCapital[$column][3]
    $rows['Working-capital investment, cash use positive'][$column] = -$change
    $rows['Working-capital investment, excluding deferred revenue'][$column] = $deferred - $change
    $rows['Deferred revenue change, cash inflow positive'][$column] = $deferred
}

$trailing = @{}
'| USD millions | TTM September 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $rows.Keys) {
    $amounts = $rows[$line]
    $trailing[$line] = $amounts[0] + $amounts[4] - $amounts[3]
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $line, $trailing[$line], $amounts[0], $amounts[1], $amounts[2]
}

$ebit = $trailing['Operating income']
$interest = $trailing['Reported interest expense']
$ebitda = $ebit + $trailing['D&A, operating statement']
$withoutAdvances = $trailing['Continuing operating cash flow'] - $trailing['Deferred revenue change, cash inflow positive']
''
'TTM EBIT / expensed interest: {0:N2}x' -f ($ebit / $interest)
'TTM EBIT plus D&A / expensed interest: {0:N2}x' -f ($ebitda / $interest)
'TTM operating cash flow excluding deferred revenue changes: {0:N1}' -f $withoutAdvances
