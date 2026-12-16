$ErrorActionPreference = 'Stop'

# Euro amounts are in millions except share counts and per-share inputs.
[decimal]$usdPerEur = 1.0704
[decimal]$fy27Q1 = 2234
[decimal]$fy26Q1 = 2384
$years = @('FY26', 'FY25', 'FY24')
$lines = [ordered]@{
    'Net sales' = @(9404, 10959, 11598)
    'IFRS operating profit' = @(2162, 2743, 2724)
    'Recurring operating profit' = @(2423, 2951, 3116)
    'Consolidated net profit' = @(1238, 1674, 1514)
    'Parent net profit' = @(1203, 1626, 1476)
    'Depreciation and amortisation' = @(413, 422, 441)
    'Cash capex' = @(391, 667, 773)
    'Working capital cash investment' = @(241, 470, 768)
    'Share-based payment expense' = @(13, 26, 45)
    'Gross purchases of activities and financial assets' = @(64, 174, 245)
    'Proceeds from activities and financial assets' = @(438, 308, 334)
    'Gross software and other intangible additions' = @(32, 33, 42)
    'Gross trademark additions' = @(0, 0, 32)
    'Cash flow from operations' = @(1579, 1788, 1727)
}
$segments = [ordered]@{
    Americas = @(2584, 3154, 659)
    'Asia and Rest of World' = @(3920, 4635, 1074)
    Europe = @(2900, 3170, 690)
    'Unallocated non-recurring bridge' = @(0, 0, -261)
}
[decimal]$issuedShares = 252269195
[decimal]$suspendedVotes = 397608
[decimal]$dilutiveAwards = 578172
[decimal]$adrPerOrdinary = 5
[decimal]$maximumScripShares = 9730289
[decimal]$currentDebt = 12217
[decimal]$leases = 449
[decimal]$cash = 1993
[decimal]$delayedCash = 371
[decimal]$unusedCredit = 2810
[decimal]$companyNetDebt = 10662
[decimal]$interest = 494
[decimal]$hybridNominal = 1500
[decimal]$tenderNominal = 1219.4
[decimal]$hybridCouponShort = 0.05625
[decimal]$hybridCouponLong = 0.06125
$debtMaturities = @(363, 1843, 1360, 1518, 1499, 5481)
$tenderByBucket = @(0, 460.9, 168.7, 0, 270.6, 319.2)
$parentAndMinorityEquity = @(16797, 16226, 16540)
$netDebt = @(10951, 10727, 10662)
$recurringEbit = @(3116, 2951, 2423)
$normalTaxes = @([decimal]0.25, [decimal]0.248, [decimal]0.244)
$otherInputs = [ordered]@{
    '2026 / 2025 / 2024 restructuring' = @(288, 136, 142)
    '2026 / 2025 / 2024 impairment in other operating expense' = @(76, 42, 499)
    '2026 / 2025 / 2024 disposal gains and acquisition costs, net' = @(102, 4, 267)
    '2026 / 2025 / 2024 recurring parent profit' = @(1476, 1829, 2000)
    '2026 / 2025 management free cash flow' = @(1197, 1133)
    '2026 / 2025 net capex plus strategic inventory (management)' = @(616, 1213)
    '2026 / 2025 / 2024 ageing stock (gross)' = @(7232, 7099, 6643)
    '2026 / 2025 net working capital investment within management cash bridge' = @(5, -42)
    '2026 / 2025 strategic inventory investment within management cash bridge' = @(233, 557)
    '2026 / 2025 net capex within management cash bridge' = @(383, 656)
    'FY26 US / China / India / travel retail sales' = @(1588, 687, 1193, 496)
    'FY26 profit from recurring operations cost lines: gross margin / A&P / structure' = @(5495, 1409, 1663)
    'International brands, local brands and operating efficiency target' = @(6096, 1656, 1000)
    'FY26 dividend per ordinary share / final dividend' = @([decimal]4.70, [decimal]2.35)
    'FY26 / FY25 / FY24 net treasury cash out' = @(10, 11, 334)
    'FY24 non-liquidity gross purchase cost (m) and price per ordinary share' = @([decimal]312.385154, [decimal]154.94)
    'FY26 liquidity agreement average purchase price per ordinary share' = @([decimal]79.41)
    'FY23 announced programme buyback spend' = @(750)
    'India reported advertising-related disputed tax euro equivalent' = @(111)
    'FY20 Absolut gross impairment' = @(912)
}

function Format-UsdMillions([decimal]$euro) {
    return ([decimal]::Round($euro * $usdPerEur, 2)).ToString('0.00')
}

if ((Format-UsdMillions 100) -ne '107.04') { throw 'Currency test failed' }
$ltmSales = $lines['Net sales'][0] + $fy27Q1 - $fy26Q1
'| Line | September 2026 LTM | FY26 | FY25 | FY24 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $lines.GetEnumerator()) {
    $ltm = 'Unavailable'
    if ($line.Key -eq 'Net sales') { $ltm = Format-UsdMillions $ltmSales }
    $dollars = foreach ($value in $line.Value) { Format-UsdMillions $value }
    "| $($line.Key) | $ltm | $($dollars -join ' | ') |"
}
'| Segment | FY26 sales | FY25 sales | FY26 operating result |'
'|---|---:|---:|---:|'
foreach ($segment in $segments.GetEnumerator()) {
    $dollars = foreach ($value in $segment.Value) { Format-UsdMillions $value }
    "| $($segment.Key) | $($dollars -join ' | ') |"
}
$ordinaryDiluted = $issuedShares - $suspendedVotes + $dilutiveAwards
"Estimated as-of diluted ordinary shares: $ordinaryDiluted"
"Estimated as-of diluted ADR equivalents: $($ordinaryDiluted * $adrPerOrdinary)"
"Maximum post-scrip diluted ADR equivalents: $(($ordinaryDiluted + $maximumScripShares) * $adrPerOrdinary)"
"Liquidity, cash plus confirmed unused facilities (USDm): $(Format-UsdMillions ($cash + $unusedCredit))"
"Liquidity excluding delayed cash, and delayed cash itself (USDm): $(Format-UsdMillions ($cash + $unusedCredit - $delayedCash)) / $(Format-UsdMillions $delayedCash)"
"Gross debt excluding/including leases (USDm): $(Format-UsdMillions $currentDebt) / $(Format-UsdMillions ($currentDebt + $leases))"
"Company net debt (USDm): $(Format-UsdMillions $companyNetDebt)"
"Interest coverage, IFRS/recurring EBIT: $([decimal]::Round($lines['IFRS operating profit'][0] / $interest, 2)) / $([decimal]::Round($lines['Recurring operating profit'][0] / $interest, 2))"
"Hybrid principal/tender principal (USDm): $(Format-UsdMillions $hybridNominal) / $(Format-UsdMillions $tenderNominal)"
"Initial annual hybrid coupons (USDm): $(Format-UsdMillions ($hybridNominal * ($hybridCouponShort + $hybridCouponLong) / 2))"
foreach ($entry in $otherInputs.GetEnumerator()) {
    $converted = foreach ($value in $entry.Value) { Format-UsdMillions $value }
    "$($entry.Key), USD: $($converted -join ' / ')"
}
for ($i = 0; $i -lt $debtMaturities.Length; $i++) {
    "Maturity bucket $($i + 1), June and adjusted for tender only (USDm): $(Format-UsdMillions $debtMaturities[$i]) / $(Format-UsdMillions ($debtMaturities[$i] - $tenderByBucket[$i]))"
}
for ($i = 0; $i -lt $parentAndMinorityEquity.Length; $i++) {
    $endCapital = [decimal]$parentAndMinorityEquity[$i] + [decimal]$netDebt[$i]
    $capital = $endCapital
    if ($i -gt 0) {
        $priorCapital = [decimal]$parentAndMinorityEquity[$i - 1] + [decimal]$netDebt[$i - 1]
        $capital = ($endCapital + $priorCapital) / 2
    }
    $return = [decimal]$recurringEbit[$i] * (1 - $normalTaxes[$i]) / $capital
    "FY$(24 + $i) recurring operating return on book capital proxy: $([decimal]::Round(100 * $return, 2))%"
}
