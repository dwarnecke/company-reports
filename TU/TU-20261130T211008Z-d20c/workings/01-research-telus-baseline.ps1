$ErrorActionPreference = 'Stop'

# Bank of Canada Daily Digest, Exchange Rates, USD/CAD on 2026-11-30.
$cadPerUsd = [decimal]1.4275

# CAD millions. Columns: FY2025, FY2024, FY2023, 9M2026, 9M2025, FY2022.
# Sources: TELUS FY2025, FY2024 and FY2023 audited statements and MD&A, and
# September 2026 and 2025 interim statements, including Notes 14, 18, 20 and 31.
# Working capital is entered with its cash-flow sign. Investing payments are positive.
$baseline = [ordered]@{
    'Operating revenue'                        = @(20346, 20139, 20005, 14929, 15116, 18292)
    'Other income'                             = @(160, 247, 111, 39, 129, 120)
    'Operating revenue and other income'        = @(20506, 20386, 20116, 14968, 15245, 18412)
    'Operating income'                         = @(2363, 2804, 2362, -1286, 1669, 2954)
    'Consolidated net income'                   = @(777, 938, 867, -2346, 487, 1718)
    'Net income attributable to common shares'  = @(1113, 993, 841, -2371, 821, 1615)
    'Depreciation'                              = @(2454, 2513, 2514, 1791, 1814, 2226)
    'Amortization of intangibles'               = @(1605, 1523, 1555, 1219, 1193, 1226)
    'D&A'                                       = @(4059, 4036, 4069, 3010, 3007, 3452)
    'Cash capex excluding spectrum'            = @(2515, 2750, 3182, 1950, 1886, 3647)
    'Capex additions excluding leases and spectrum' = @(2566, 2635, 2822, 2030, 1917, 3472)
    'Working-capital investment'               = @(-105, 21, -552, 507, 68, -193)
    'SBC expense before associated cash costs'  = @(176, 199, 171, 138, 144, 201)
    'SBC cash flow adjustment'                 = @(144, 151, 117, 131, 121, 122)
    'Spectrum payments'                         = @(0, 637, 29, 373, 0, 0)
    'Acquisition payments, net'                 = @(531, 359, 1289, 0, 464, 1547)
    'Amortizable intangible additions ex M&A'   = @(1025, 1048, 981, 775, 705, 1021)
    'Direct additions to software class'        = @(81, 107, 119, 72, 70, 151)
    'Transfers into software class'             = @(850, 921, 845, 552, 504, 622)
    'Amortizable intangibles acquired in M&A'    = @(390, 227, 997, 0, 369, 1778)
    'Capitalized contract-cost additions'       = @(560, 511, 407, 409, 393, 357)
    'Contract cost amortization in operating costs' = @(444, 359, 311, 461, 321, 280)
    'Real estate JV advances and investment'    = @(3, 18, 138, 1, 1, 21)
    'Portfolio investments and other'           = @(106, 66, 132, 198, 81, 214)
    'Cash provided by operations'               = @(4866, 4847, 4499, 3877, 3736, 4811)
    'Goodwill and intangible impairment'        = @(500, 0, 0, 2935, 500, 0)
    'Restructuring and other included in EBITDA' = @(432, 493, 718, 715, 339, $null)
    'Issuer adjusted EBITDA'                    = @(7354, 7333, 7149, 5374, 5515, $null)
    'Issuer adjusted net income to common'      = @(1411, 1549, 1373, 861, 1100, $null)
    'Real estate contribution gains'            = @(44, 110, 35, 15, 21, $null)
    'Gain repurchasing debt'                     = @(303, 0, 0, 0, 222, $null)
    'Finance costs'                             = @(1161, 1576, 1273, 1131, 871, 632)
}

# Segment measure includes other income and intersegment sales. Operating income is EBIT.
$segments = [ordered]@{
    'TTech'         = @(15614, 15809, 3243)
    'TELUS Health'  = @(2060, 1790, -138)
    'TELUS Digital' = @(3882, 3724, -663)
    'Eliminations'  = @(-1050, -937, -79)
}

# Q3 2026 Supplemental Investor Information, pp. 4, 6, 10, 12, and Q3 MD&A.
# CAD millions. FY2025, 9M2026, 9M2025 on the post-privatization segment basis.
$recastRevenue = [ordered]@{
    'TTech' = @(15587, 11395, 11595)
    'TELUS Health' = @(2060, 1592, 1520)
    'TELUS Digital' = @(3327, 2324, 2462)
    'Eliminations' = @(-468, -343, -332)
}
$recastAdjustedEbitda = [ordered]@{
    'TTech' = @(6705, 4950, 5047)
    'TELUS Health' = @(380, 284, 279)
    'TELUS Digital' = @(339, 215, 236)
    'Eliminations' = @(-70, -75, -47)
}

# September 2026 Note 26(i), Canadian-dollar total after hedges, including leases.
$maturities = [ordered]@{
    '2026 remaining at September 30' = 1363
    '2027' = 2491
    '2028' = 2422
    '2029' = 1795
    '2030' = 1934
    '2031 to 2035' = 6951
    '2036 onward' = 12140
}
$balanceSheet = [ordered]@{
    'Senior notes' = 16945
    'Commercial paper' = 1701
    'Other senior unsecured' = 34
    'Junior subordinated notes' = 7397
    'Other secured' = 469
    'Lease liabilities' = 3238
    'Short-term borrowings' = 1576
    'Cash and temporary investments' = 1308
    'Long-term debt current maturities' = 3854
    'Long-term debt noncurrent' = 25930
    'Hybrid equity credit' = 3699
    'Debt issuance costs' = 155
    'Hedge assets used in issuer net debt' = 57
    'Related OCI used in issuer net debt' = 470
    'Noncontrolling interests carrying amount' = 808
}
$facts = [ordered]@{
    'TTech mobile network revenue FY2025' = 6974
    'TTech mobile network revenue FY2024' = 7004
    'TTech fixed data FY2025' = 4679
    'TTech fixed data FY2024' = 4558
    'TTech fixed voice FY2025' = 671
    'TTech fixed voice FY2024' = 709
    'Agriculture and consumer goods FY2025' = 383
    'Agriculture and consumer goods FY2024' = 390
    'Mobile network revenue 9M2026' = 5273
    'Mobile network revenue 9M2025' = 5210
    'Fixed data revenue 9M2026' = 3536
    'Fixed data revenue 9M2025' = 3501
    'Health direct customer revenue 9M2026' = 1586
    'Health direct costs 9M2026' = 730
    'Health direct contribution 9M2026' = 856
    'Digital segment revenue 9M2026' = 2324
    'Digital segment revenue 9M2025 restated' = 2462
    'Digital intersegment revenue FY2025' = 1020
    'Digital adjusted EBITDA 9M2026' = 215
    'Digital adjusted EBITDA 9M2025 restated' = 236
    'Canadian telecom services industry 2024' = 59620
    'Workplace Options cash consideration' = 453
    'Terrion sale consideration' = 1260
    'Digital impairment 9M2026' = 2135
    'Digital customer-relationship impairment 9M2026' = 500
    'Health impairment Q3 2026' = 800
    'Health CGU recoverable amount' = 2600
    'Digital CGU recoverable amount' = 1800
    'Accelerated contract-cost amortization' = 130
    'Digital acquisition provision reversal 9M2026' = 18
    '2024 virtual power purchase agreement forward loss' = 231
    '2022 virtual power purchase agreement forward gain' = 193
    '2025 subsidiary minority purchase cash flow' = 713
    'Health Workplace Options FY2025 acquired revenue' = 132
    'Health Workplace Options FY2025 acquired net loss' = -40
    'Issuer LTM CFO cross-check' = 5007
    'Issuer LTM non-GAAP FCF' = 2098
    'LTM non-discretionary lease principal' = 478
    'LTM discretionary lease prepayment' = 849
    'LTM tax on subsidiary equity issue excluded from FCF' = 116
    '2026 9M debt prepayment premium' = 51
    '2026 9M prior debt prepayment premium' = 27
    '2023 real estate rationalization charge net of NCI' = 73
    '2024 real estate rationalization charge net of NCI' = 82
    '2025 real estate rationalization charge net of NCI' = 21
    '2026 9M real estate rationalization charge net of NCI' = 5
    'TELUS fiscal 2028 annualized cash savings target' = 900
    'TELUS 2026 cash restructuring disbursement assumption' = 650
    'Quebecor projected recurring operating synergies' = 160
    'Quebecor projected recurring capital efficiencies' = 235
    'Canadian residual spectrum auction 2026' = 318
    'Acquired use of subordinated spectrum licences 2026' = 55
    '2024 spectrum additions' = 936
    'Noncash 2024 spectrum subordination' = 298
    'Terrion partnership distributions to minority 9M2026' = 21
    'Unsecured non-revolving credit facility' = 650
}

# Per-share and per-subscriber CAD inputs. Share counts are already in TU units.
$perUnit = [ordered]@{
    'Monthly phone ARPU Q3 2026' = [decimal]57.22
    'Monthly phone ARPU Q3 2025' = [decimal]57.21
    'Monthly phone ARPU 9M2026' = [decimal]56.71
    'Monthly phone ARPU 9M2025' = [decimal]56.97
    'Monthly phone ARPU FY2025' = [decimal]57.01
    'Monthly phone ARPU FY2024' = [decimal]58.67
    'Declared quarterly dividend' = [decimal]0.1875
    'Annualized reset dividend' = [decimal]0.75
    'September average outstanding option strike' = [decimal]20.69
    'Quebecor cash component' = [decimal]6.35
    'Quebecor headline proposal per share' = [decimal]19.45
    'Quebecor share reference price at November 13' = [decimal]77.06
    'Prohibited TELUS SIM provisioning fee' = [decimal]15
}
$basicShares = [decimal]1592
$equitySettledUnits = [decimal]23
$grossOptions = [decimal]3
$quebecorExchangeRatio = [decimal]0.1700
$industryMobileShare = [decimal]0.564
$industryFixedInternetShare = [decimal]0.280

function Convert-ToUsd([decimal]$cad, [decimal]$rate = $cadPerUsd) {
    return $cad / $rate
}

function Format-CurrencyPair($cad) {
    if ($null -eq $cad) { return 'n/a' }
    return '{0:N0} ({1:N0})' -f (Convert-ToUsd $cad), [decimal]$cad
}

# Known translation and trailing-period bridge before running the actual inputs.
if ((Convert-ToUsd 142.75 1.4275) -ne [decimal]100 -or ([decimal]100 + [decimal]80 - [decimal]75) -ne [decimal]105) {
    throw 'Known arithmetic check failed.'
}

'USD per CAD: {0:F12}' -f (Convert-ToUsd 1)
'Baseline, USD millions (CAD millions)'
'Line | LTM Sep 2026 | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025 | FY2022'
foreach ($row in $baseline.GetEnumerator()) {
    $fy25, $fy24, $fy23, $nine26, $nine25, $fy22 = $row.Value
    $trailing = [decimal]$fy25 + [decimal]$nine26 - [decimal]$nine25
    if ($row.Key -eq 'Working-capital investment') {
        $trailing, $fy25, $fy24, $fy23, $nine26, $nine25, $fy22 = @(
            -$trailing, -$fy25, -$fy24, -$fy23, -$nine26, -$nine25, -$fy22
        )
    }
    $display = @($trailing, $fy25, $fy24, $fy23, $nine26, $nine25, $fy22) |
        ForEach-Object { Format-CurrencyPair $_ }
    '{0} | {1}' -f $row.Key, ($display -join ' | ')
}

$trailingOperatingIncome = [decimal]2363 - [decimal]1286 - [decimal]1669
$trailingImpairment = [decimal]500 + [decimal]2935 - [decimal]500
$trailingCashFromOperations = [decimal]4866 + [decimal]3877 - [decimal]3736
$trailingCashCapex = [decimal]2515 + [decimal]1950 - [decimal]1886
if ($trailingCashFromOperations -ne $facts['Issuer LTM CFO cross-check']) {
    throw 'LTM operating cash flow does not reconcile to Note 3.'
}
'Operating income before impairment: {0}' -f (Format-CurrencyPair ($trailingOperatingIncome + $trailingImpairment))
'LTM EBIT before impairment and EBITDA-level restructuring: {0}' -f (Format-CurrencyPair (
    $trailingOperatingIncome + $trailingImpairment + [decimal]808
))
'Operating cash less cash capex ex spectrum: {0}' -f (Format-CurrencyPair ($trailingCashFromOperations - $trailingCashCapex))

'Segments, USD millions (CAD millions)'
foreach ($row in $segments.GetEnumerator()) {
    $display = $row.Value | ForEach-Object { Format-CurrencyPair $_ }
    '{0} | {1}' -f $row.Key, ($display -join ' | ')
}
$segmentEbit = [decimal]0
foreach ($segment in $segments.Values) { $segmentEbit += [decimal]$segment[2] }
if ($segmentEbit -ne $baseline['Operating income'][0]) { throw 'Segment EBIT does not reconcile.' }

'Recast segments: FY2025 revenue | LTM revenue | FY2025 adjusted EBITDA | LTM adjusted EBITDA'
$recastTrailingRevenue = [decimal]0
$recastTrailingAdjustedEbitda = [decimal]0
foreach ($segment in $recastRevenue.Keys) {
    $fyRev, $nineRev26, $nineRev25 = $recastRevenue[$segment]
    $fyAdj, $nineAdj26, $nineAdj25 = $recastAdjustedEbitda[$segment]
    $trailingRevenue = [decimal]$fyRev + [decimal]$nineRev26 - [decimal]$nineRev25
    $trailingAdjustedEbitda = [decimal]$fyAdj + [decimal]$nineAdj26 - [decimal]$nineAdj25
    $recastTrailingRevenue += $trailingRevenue
    $recastTrailingAdjustedEbitda += $trailingAdjustedEbitda
    $display = @($fyRev, $trailingRevenue, $fyAdj, $trailingAdjustedEbitda) |
        ForEach-Object { Format-CurrencyPair $_ }
    '{0} | {1}' -f $segment, ($display -join ' | ')
}
if ($recastTrailingRevenue -ne [decimal]20229 -or $recastTrailingAdjustedEbitda -ne [decimal]7213) {
    throw 'Recast segment totals do not reconcile.'
}

'Debt maturities and balance-sheet amounts, USD millions (CAD millions)'
$principal = [decimal]0
foreach ($row in $maturities.GetEnumerator()) {
    $principal += [decimal]$row.Value
    '{0} | {1}' -f $row.Key, (Format-CurrencyPair $row.Value)
}
if ($principal -ne [decimal]29096) { throw 'Maturities do not reconcile to Note 26(i).' }
'Scheduled principal | {0}' -f (Format-CurrencyPair $principal)
foreach ($row in $balanceSheet.GetEnumerator()) {
    '{0} | {1}' -f $row.Key, (Format-CurrencyPair $row.Value)
}
$longTermDebt = [decimal]$balanceSheet['Long-term debt current maturities'] + [decimal]$balanceSheet['Long-term debt noncurrent']
$grossDebt = $longTermDebt + [decimal]$balanceSheet['Short-term borrowings']
$simpleNetDebt = $grossDebt - [decimal]$balanceSheet['Cash and temporary investments']
$issuerNetDebt = $simpleNetDebt - [decimal]$balanceSheet['Hybrid equity credit'] +
    [decimal]$balanceSheet['Debt issuance costs'] - [decimal]$balanceSheet['Hedge assets used in issuer net debt'] -
    [decimal]$balanceSheet['Related OCI used in issuer net debt']
if ($issuerNetDebt -ne [decimal]25981) { throw 'Issuer net debt does not reconcile to Note 3.' }
'Gross carrying debt including leases | {0}' -f (Format-CurrencyPair $grossDebt)
'Carrying long-term debt including current portion | {0}' -f (Format-CurrencyPair $longTermDebt)
'Simple net debt including leases | {0}' -f (Format-CurrencyPair $simpleNetDebt)
'Simple net debt excluding leases | {0}' -f (Format-CurrencyPair ($simpleNetDebt - [decimal]$balanceSheet['Lease liabilities']))
'Issuer net debt | {0}' -f (Format-CurrencyPair $issuerNetDebt)

'Supporting amounts, USD millions (CAD millions)'
foreach ($row in $facts.GetEnumerator()) {
    '{0} | {1}' -f $row.Key, (Format-CurrencyPair $row.Value)
}
'Health direct contribution margin, 9M2026: {0:P2}' -f (
    ([decimal]1586 - [decimal]730) / [decimal]1586
)
'Digital 2025 intersegment revenue share: {0:P2}' -f ([decimal]1020 / [decimal]3882)
'2024 Canadian mobile industry revenue: {0}' -f (Format-CurrencyPair (
    [decimal]$facts['Canadian telecom services industry 2024'] * $industryMobileShare
))
'2024 Canadian fixed Internet industry revenue: {0}' -f (Format-CurrencyPair (
    [decimal]$facts['Canadian telecom services industry 2024'] * $industryFixedInternetShare
))
'Per-unit inputs, USD (CAD)'
foreach ($row in $perUnit.GetEnumerator()) {
    '{0} | {1:N4} ({2:N4})' -f $row.Key, (Convert-ToUsd $row.Value), $row.Value
}
'Quebecor reconstructed headline per share | {0:N4}' -f (Convert-ToUsd (
    $perUnit['Quebecor cash component'] + $quebecorExchangeRatio * $perUnit['Quebecor share reference price at November 13']
))
'Indicative diluted TU share count, millions | {0}' -f ($basicShares + $equitySettledUnits)
'Gross all-options share count, millions | {0}' -f ($basicShares + $equitySettledUnits + $grossOptions)
