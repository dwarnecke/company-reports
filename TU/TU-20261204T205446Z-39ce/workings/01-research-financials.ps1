$ErrorActionPreference = 'Stop'
$euroToUsd = [decimal]1.0801
$euroToCad = [decimal]1.5412

# CAD millions. Columns are FY25, FY24, FY23, 9M26, and 9M25.
# FY25/24 statements: income, cash flows, and Notes 14 and 18.
# FY24/23 statements: same locations. Q3 2026 6-K exhibit 99.1: same locations.
$filed = [ordered]@{
    'Operating revenue' = @(20346, 20139, 20005, 14929, 15116)
    'Other operating income' = @(160, 247, 111, 39, 129)
    'Operating income' = @(2363, 2804, 2362, -1286, 1669)
    'Net income' = @(777, 938, 867, -2346, 487)
    'Depreciation and amortization' = @(4059, 4036, 4069, 3010, 3007)
    'Cash capital payments excluding spectrum' = @(2515, 2750, 3182, 1950, 1886)
    'Working capital investment' = @(105, -21, 552, -507, -68)
    'SBC expense' = @(176, 199, 171, 138, 144)
    'SBC cash flow addback' = @(144, 151, 117, 131, 121)
    'Cash spectrum purchases' = @(0, 637, 29, 373, 0)
    'Net cash business acquisitions' = @(531, 359, 1289, 0, 464)
    'Direct software additions within capital' = @(81, 107, 119, 72, 70)
    'Intangible construction additions within capital' = @(912, 865, 857, 669, 606)
    'Acquired identifiable intangibles within business combinations' = @(390, 227, 997, 0, 369)
    'Portfolio and other cash investment' = @(106, 66, 132, 198, 81)
    'Real estate JV advances and investments' = @(3, 18, 138, 1, 1)
    'Goodwill and intangible impairment' = @(500, 0, 0, 2935, 500)
    'Restructuring and other costs in EBITDA' = @(432, 493, 718, 715, 339)
    'Operating cash flow' = @(4866, 4847, 4499, 3877, 3736)
}

# FY25 Note 5. Comparative segment data is recast.
$segments = [ordered]@{
    'Technology Solutions' = @(15444, 15628, 3243)
    'Health' = @(2041, 1779, -138)
    'Digital Experience' = @(2861, 2732, -663)
    'Eliminations' = @(0, 0, -79)
}

$known = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([decimal]::Round($known, 6) -ne [decimal]82.644628) {
    throw 'Decimal arithmetic check failed.'
}
$usdPerCad = $euroToUsd / $euroToCad
'USD per CAD: {0}' -f $usdPerCad
'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($row in $filed.GetEnumerator()) {
    $values = $row.Value
    $ttm = [decimal]$values[0] + $values[3] - $values[4]
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $row.Key,
        ($ttm * $usdPerCad), ($values[0] * $usdPerCad),
        ($values[1] * $usdPerCad), ($values[2] * $usdPerCad)
}
'| Segment | FY25 external revenue | FY24 external revenue | FY25 reported EBIT |'
'|---|---:|---:|---:|'
foreach ($row in $segments.GetEnumerator()) {
    $values = $row.Value
    '| {0} | {1:N1} | {2:N1} | {3:N1} |' -f $row.Key,
        ($values[0] * $usdPerCad), ($values[1] * $usdPerCad), ($values[2] * $usdPerCad)
}
