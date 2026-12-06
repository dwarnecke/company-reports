$fx = [decimal]1.0801
# EUR millions from the 2025 Form 20-F, F-5 and F-9, and Q3 2026 statement, pp. 9 and 11.
# Columns are FY25, FY24, FY23, 9M26, 9M25. Outlays are positive.
$inputs = [ordered]@{
    'Revenue' = @(36800, 34176, 31207, 29703, 27116)
    'Cloud' = @(21023, 17141, 13664, 18911, 15413)
    'Licenses' = @(990, 1399, 1764, 395, 538)
    'Support' = @(10525, 11290, 11496, 7342, 7969)
    'Services' = @(4262, 4346, 4283, 3055, 3196)
    'Operating income' = @(9617, 4665, 5799, 8313, 7276)
    'Net income consolidated' = @(7326, 3150, 5964, 6424, 5596)
    'Net income attributable' = @(7161, 3124, 6139, 6360, 5481)
    'Net income continuing consolidated' = @(7326, 3150, 3600, 6424, 5596)
    'D&A' = @(1311, 1280, 1373, 954, 986)
    'Gross cash capex' = @(739, 797, 785, 521, 559)
    'Asset sale proceeds' = @(121, 122, 99, 85, 110)
    'Trade receivables cash change' = @(-388,-247,-393,-142,679)
    'Other assets cash change' = @(-1315,-632,-700,-55,-365)
    'Operating liabilities cash change' = @(-308,603,633,-564,-1676)
    'Contract liabilities cash change' = @(1336,869,443,1371,1492)
    'SBC expense' = @(1695, 2385, 2220, 1227, 1379)
    'SBC cash settlement' = @(817, 1282, 1091, 440, 691)
    'Business combinations net of acquired cash' = @(702, 1114, 1168, 1829, 700)
    'Expensed R&D' = @(6633, 6514, 6324, 5411, 4935)
    'Lease principal' = @(299,310,332,182,204)
    'Continuing CFO' = @(9156,5207,6134,8586,7859)
    'Cash interest paid' = @(574,550,393,388,451)
    'Restructuring expense' = @(3,3144,215,16,0)
}

if (([decimal]100 * $fx) -ne [decimal]108.01) { throw 'Known FX test failed' }
$workingCapitalInvestment = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$inputs['Trade receivables cash change'][$i] + $inputs['Other assets cash change'][$i] + $inputs['Operating liabilities cash change'][$i] + $inputs['Contract liabilities cash change'][$i])
}
$inputs['Working capital investment proxy'] = $workingCapitalInvestment
$intangibles = @(79, 89, 84)
$acquiredIntangibles = @(206, 502, 476)

'| Line | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
'|---|---:|---:|---:|---:|'
foreach ($item in $inputs.GetEnumerator()) {
    $v = $item.Value
    $amounts = @(([decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]), $v[0], $v[1], $v[2])
    $cells = foreach ($amount in $amounts) { '{0:N1} [{1:N0}]' -f ([decimal]$amount * $fx), $amount }
    '| {0} | {1} |' -f $item.Key, ($cells -join ' | ')
}
foreach ($item in @(
    @{Name = 'Other intangible additions'; Values = $intangibles},
    @{Name = 'Intangibles recognized in business combinations'; Values = $acquiredIntangibles}
)) {
    $cells = foreach ($amount in $item.Values) {
        if ($null -eq $amount) { 'n/d' } else { '{0:N1} [{1:N0}]' -f ([decimal]$amount * $fx), $amount }
    }
    '| {0} | n/d | {1} |' -f $item.Name, ($cells -join ' | ')
}
