$ErrorActionPreference = 'Stop'

# USD millions. Order: FY26, FY25, FY24, Q1 FY27, Q1 FY26.
$inputs = [ordered]@{
    'Revenue' = 67357,57399,52961,19345,14926
    'Operating income' = 20606,17678,15353,6728,4277
    'Net income' = 17087,12443,10467,4760,2927
    'Depreciation' = 7623,3867,3129,3156,1351
    'Intangible amortization' = 1671,2307,3010,202,420
    'Cash capex' = 55663,21215,6866,28499,8502
    'SBC' = 4811,4674,3974,1127,1124
    'Receivables cash change' = -2190,-653,-965,-1009,-245
    'Prepaid and other assets cash change' = 2179,266,542,114,59
    'Payables and other liabilities cash change' = -240,-608,-594,-1076,-334
    'Income tax payables cash change' = -256,-659,-127,546,-391
    'Other deferred revenue cash change' = 50,154,656,3997,2550
    'Customer financing prepayments' = 4592,0,0,11363,0
    'CFO' = 31977,20821,18673,23103,8140
    'Gross investing purchases, pooled' = 2039,1272,1066,306,471
    'New finance lease ROU assets' = 4946,2921,0,1539,1122
    'R&D expense' = 10272,9860,8915,2401,2491
    'Restructuring and other expense' = 1838,374,718,94,415
    'Interest expense' = 4599,3578,3514,1428,923
}

# FY18 through FY23 as filed, in chronological order. Working capital cash
# movements are signed. Sources: FY20 and FY23 Forms 10-K, Item 8.
$cycleHistory = [ordered]@{
    'FY18' = 39383,13264,3587,1165,1620,1736,1607,267,-258,-260,236,1724
    'FY19' = 39506,13535,11083,1230,1689,1660,1653,-272,261,-102,306,363
    'FY20' = 39068,13896,10135,1382,1586,1564,1590,-690,665,-496,-222,124
    'FY21' = 40479,15213,13746,1537,1379,2135,1837,333,622,-23,405,41
    'FY22' = 42440,10926,6717,1972,1150,4511,2613,-874,11,-733,7,148
    'FY23' = 49954,13093,8503,2526,3582,8695,3547,-151,317,-281,781,27721
}

if ([decimal]3 * [decimal]1.1 * [decimal]1.1 -ne [decimal]3.63) { throw 'Decimal check failed' }

$inputs['D&A'] = @(0..4 | ForEach-Object { [decimal]$inputs['Depreciation'][$_] + $inputs['Intangible amortization'][$_] })
$inputs['Operating working capital investment'] = @(0..4 | ForEach-Object {
    -([decimal]$inputs['Receivables cash change'][$_] + $inputs['Prepaid and other assets cash change'][$_] +
        $inputs['Payables and other liabilities cash change'][$_] + $inputs['Other deferred revenue cash change'][$_])
})
$inputs['CFO less cash capex'] = @(0..4 | ForEach-Object { [decimal]$inputs['CFO'][$_] - $inputs['Cash capex'][$_] })
$inputs['CFO less cash capex and customer financing'] = @(0..4 | ForEach-Object {
    [decimal]$inputs['CFO less cash capex'][$_] - $inputs['Customer financing prepayments'][$_]
})
$outputRows = @('Revenue','Operating income','Net income','D&A','Cash capex','Operating working capital investment',
    'Customer financing prepayments','SBC','R&D expense','Gross investing purchases, pooled','New finance lease ROU assets',
    'Restructuring and other expense','Interest expense','CFO','CFO less cash capex','CFO less cash capex and customer financing')
'| Line, USD million | TTM Aug. 31, 2026 | FY26 | FY25 | FY24 |'
'|---|---:|---:|---:|---:|'
foreach ($label in $outputRows) {
    $values = $inputs[$label]
    $ttm = [decimal]$values[0] + $values[3] - $values[4]
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $label,$ttm,$values[0],$values[1],$values[2]
}
''
'| Year | Revenue | Operating income | Net income | D&A | Cash capex | SBC | Operating working capital investment | Acquisitions, net cash |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($fiscalYear in $cycleHistory.Keys) {
    $values = $cycleHistory[$fiscalYear]
    $depreciationAndAmortization = [decimal]$values[3] + $values[4]
    $operatingInvestment = -([decimal]$values[7] + $values[8] + $values[9] + $values[10])
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} |' -f $fiscalYear,$values[0],$values[1],$values[2],$depreciationAndAmortization,$values[5],$values[6],$operatingInvestment,$values[11]
}
