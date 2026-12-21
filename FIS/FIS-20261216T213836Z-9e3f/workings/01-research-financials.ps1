$ErrorActionPreference = 'Stop'

# USD millions. Source: FIS FY2025 10-K, statements and Note 22, and
# FIS September 2026 10-Q, statements and Notes 3, 7, 10 and 11.
# Column order: FY25, FY24, FY23, nine months 2026, nine months 2025.
$series = [ordered]@{
    'Revenue' = @(10677, 10127, 9831, 10126, 7865)
    'Operating income' = @(1741, 1709, 1447, 1590, 1212)
    'Net income, consolidated' = @(385, 1453, -6648, 2956, -126)
    'Net income, continuing' = @(385, 790, 505, 2956, -126)
    'Net income attributable to FIS' = @(382, 1450, -6655, 2954, -128)
    'Net equity-method result' = @(-526, -145, 0, 2214, -692)
    'D&A' = @(1883, 1737, 1744, 1969, 1415)
    'Property and equipment additions' = @(154, 97, 115, 142, 135)
    'Cash software additions' = @(835, 720, 665, 657, 530)
    'Capex including financed commitments' = @(1174, 1004, 833, 1086, 806)
    'Stock-based compensation' = @(181, 186, 120, 146, 136)
    'Cash acquisitions net of acquired cash' = @(573, 514, 202, 7859, 574)
    'Operating asset impairment' = @(18, 52, 113, 104, 4)
    'Operating cash flow, continuing' = @(2608, 2175, 2078, 2183, 1850)
    'Net interest expense' = @(367, 250, 621, 596, 279)
}
$workingCapitalCash = [ordered]@{
    'Trade and other receivables' = @(-246, -94, 341, -76, 59)
    'Related-party receivables' = @(44, -84, 0, 39, 50)
    'Settlement activity' = @(14, 2, -3, 3, 4)
    'Prepaids and other assets' = @(-135, -205, -155, -169, -1)
    'Deferred contract costs' = @(-469, -509, -418, -292, -304)
    'Deferred revenue' = @(64, 31, 29, -88, -37)
    'Payables, accrued and other liabilities' = @(218, 72, 91, -238, -101)
}
$basicShares = [decimal]515470244
$incrementalShares = [decimal]1000000
$cash = [decimal]740
$longDebt = [decimal]16865
$commercialPaper = [decimal]3904
$quarter2026Revenue = [decimal]3454

if (([decimal]'1.05' * [decimal]'1.05') -ne [decimal]'1.1025') {
    throw 'Decimal multiplication check failed.'
}
$capitalSpending = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series['Property and equipment additions'][$i] + [decimal]$series['Cash software additions'][$i]
}
$broadInvestment = for ($i = 0; $i -lt 5; $i++) {
    $cashMovement = [decimal]0
    foreach ($line in $workingCapitalCash.Values) {
        $cashMovement += [decimal]$line[$i]
    }
    -$cashMovement
}
$series['Cash capex'] = $capitalSpending
$series['Broad working-capital investment'] = $broadInvestment
$series['Of which deferred contract cost investment'] = @(
    $workingCapitalCash['Deferred contract costs'] | ForEach-Object { -[decimal]$_ }
)
$series['Continuing net income before equity-method result'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series['Net income, continuing'][$i] - [decimal]$series['Net equity-method result'][$i]
}

$results = [ordered]@{}
foreach ($line in $series.GetEnumerator()) {
    $values = $line.Value
    $ltm = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    $results[$line.Key] = $ltm
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $line.Key, $ltm, $values[0], $values[1], $values[2]
}
'Diluted shares proxy: {0:N0}' -f ($basicShares + $incrementalShares)
'Gross / cash-net carrying debt: {0:N0} / {1:N0}' -f ($longDebt + $commercialPaper), ($longDebt + $commercialPaper - $cash)
'LTM GAAP operating income / net interest: {0:N2}x' -f ($results['Operating income'] / $results['Net interest expense'])
'Latest quarter annualized GAAP revenue: {0:N0}' -f ($quarter2026Revenue * [decimal]4)
