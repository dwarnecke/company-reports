# USD millions unless explicitly stated. Source: Fiserv FY 2025 10-K and Q3 2026 10-Q.
# Column order: FY 2025, FY 2024, FY 2023, nine months 2026, nine months 2025.
$lines = [ordered]@{
    'GAAP revenue' = @(21193,20456,19093,15515,15909)
    'Merchant revenue' = @(10140,9631,8722,7502,7602)
    'Financial revenue' = @(9664,9477,9101,6988,7302)
    'Corporate and Other revenue' = @(1389,1348,1270,1025,1005)
    'GAAP EBIT' = @(5818,5879,5014,-3561,4527)
    'Consolidated net income' = @(3490,3180,3129,-4736,2677)
    'Attributable net income' = @(3480,3131,3068,-4743,2669)
    'Depreciation and other amortization' = @(1857,1672,1479,1595,1365)
    'Acquired intangible amortization' = @(1304,1423,1642,923,993)
    'Cash-flow D&A' = @(3161,3095,3121,2518,2358)
    'Cash flow from operations' = @(6062,6631,5162,3094,4118)
    'Cash capex' = @(1763,1569,1388,1438,1321)
    'Software and intangibles obtained through financing' = @(578,151,188,170,554)
    'Hardware obtained through financing' = @(202,0,0,31,202)
    'SBC' = @(357,367,342,345,302)
    'Trade receivable cash effect' = @(-123,-169,23,186,-111)
    'Prepaids and other assets cash effect' = @(-528,-398,-790,-220,-561)
    'Contract origination investment' = @(252,267,246,197,179)
    'Payables and other liabilities cash effect' = @(878,426,-54,-740,117)
    'Contract liabilities cash effect' = @(16,70,155,12,24)
    'Cash business acquisitions' = @(820,0,13,0,369)
    'Cash payments for consolidated minority interests' = @(436,0,56,0,436)
    'Merchant cash advances investment net' = @(111,0,0,-119,0)
    'Settlement advance investment net' = @(525,801,0,-108,614)
    'Net interest expense' = @(1493,1195,976,1050,1118)
    'Cash interest paid' = @(1408,1153,879,1236,1237)
    'Goodwill impairment' = @(0,0,0,6452,0)
}
$common = [decimal]532047720
$unvestedTimeUnits = [decimal]9352000
$unvestedPerformanceUnits = [decimal]2306000
$goodwillTaxBenefit = [decimal]50
$cash = [decimal]545
$currentDebt = [decimal]1254
$longDebt = [decimal]25809
$revolverSize = [decimal]8000
$revolverDrawn = [decimal]240
$commercialPaper = [decimal]1610
$buybacks = [ordered]@{
    FY2023 = @{ Paid=4700; Shares=40 }
    FY2024 = @{ Paid=5500; Shares=33.9 }
    FY2025 = @{ Paid=5600; Shares=32.2 }
    NineMonths2026 = @{ Paid=300; Shares=5 }
}
$clover2025Revenue = [decimal]3300
$cloverMerchantsMillions = [decimal]0.9
$merchant2025Revenue = [decimal]10140
$platform2025VolumeMillions = [decimal]4600000
$seniorMaturities = [ordered]@{
    '2027' = @(234,1000,569)
    '2028' = @(900,852,700,1000)
    '2029' = @(3000)
    '2030' = @(850,1000,569,569)
    '2031' = @(1000,500,910,696)
    '2032' = @(880)
    '2033' = @(900,1300)
    '2034' = @(750,569,900)
    '2035' = @(1000)
    '2036' = @(738)
    '2049' = @(1006)
}
function Get-Trailing($values) {
    [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}
if ((Get-Trailing @(10,0,0,5,2)) -ne [decimal]13) { throw 'Known calculation failed' }
$wc = @(0..4 | ForEach-Object {
    -([decimal]$lines['Trade receivable cash effect'][$_] +
        [decimal]$lines['Prepaids and other assets cash effect'][$_] -
        [decimal]$lines['Contract origination investment'][$_] +
        [decimal]$lines['Payables and other liabilities cash effect'][$_] +
        [decimal]$lines['Contract liabilities cash effect'][$_])
})
$lines['Working-capital and contract-cost investment'] = $wc
$lines['Working-capital investment excluding contract cost investment'] = @(0..4 | ForEach-Object {
    [decimal]$wc[$_] - [decimal]$lines['Contract origination investment'][$_]
})
$lines['CFO less cash capex'] = @(0..4 | ForEach-Object {
    [decimal]$lines['Cash flow from operations'][$_] - [decimal]$lines['Cash capex'][$_]
})
'Line | TTM | FY25 | FY24 | FY23'
foreach ($key in $lines.Keys) {
    $row = $lines[$key]
    "$key | $(Get-Trailing $row) | $($row[0]) | $($row[1]) | $($row[2])"
}
$ebit = Get-Trailing $lines['GAAP EBIT']
$netIncome = Get-Trailing $lines['Consolidated net income']
$netInterest = Get-Trailing $lines['Net interest expense']
$impairment = Get-Trailing $lines['Goodwill impairment']
"EBIT excluding goodwill: $($ebit + $impairment)"
"Net income excluding after-tax goodwill charge: $($netIncome + $impairment - $goodwillTaxBenefit)"
"GAAP EBIT / reported net interest: $([decimal]::Round($ebit / $netInterest, 2))"
"EBIT ex-goodwill / reported net interest: $([decimal]::Round(($ebit + $impairment) / $netInterest, 2))"
"EBIT ex-goodwill / cash interest paid: $([decimal]::Round(($ebit + $impairment) / (Get-Trailing $lines['Cash interest paid']), 2))"
"Net carrying debt: $($currentDebt + $longDebt - $cash)"
"Nominal unused revolver: $($revolverSize - $revolverDrawn)"
"Unused revolver after CP support: $($revolverSize - $revolverDrawn - $commercialPaper)"
"Full-face common and award equivalent shares: $($common + $unvestedTimeUnits + $unvestedPerformanceUnits)"
"2025 Clover revenue per listed merchant, rough: $([decimal]::Round($clover2025Revenue/$cloverMerchantsMillions,0))"
"2025 Merchant GAAP revenue divided by platform payment volume, basis points: $([decimal]::Round($merchant2025Revenue/$platform2025VolumeMillions*10000,1))"
foreach ($period in $buybacks.Keys) {
    $trade = $buybacks[$period]
    "Approximate repurchase price ${period}: $([decimal]::Round([decimal]$trade.Paid/[decimal]$trade.Shares,2))"
}
foreach ($year in $seniorMaturities.Keys) {
    [decimal]$maturing = 0
    foreach ($note in $seniorMaturities[$year]) { $maturing += [decimal]$note }
    "Senior maturity ${year}: $maturing"
}

