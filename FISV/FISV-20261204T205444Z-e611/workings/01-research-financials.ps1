$ErrorActionPreference = 'Stop'

# USD millions. Fiserv FY2025 Form 10-K, income statement, cash flows,
# and Notes 4, 9, 16 and 20. Values in order FY2025, FY2024, FY2023.
$annual = [ordered]@{
    'Revenue' = @(21193, 20456, 19093)
    'Operating income' = @(5818, 5879, 5014)
    'Net income, consolidated' = @(3490, 3180, 3129)
    'Net income, attributable' = @(3480, 3131, 3068)
    'Depreciation and other amortization' = @(1857, 1672, 1479)
    'Acquired-intangible amortization' = @(1304, 1423, 1642)
    'Debt cost and discount amortization' = @(46, 43, 41)
    'SBC' = @(357, 367, 342)
    'Receivables cash movement' = @(-123, -169, 23)
    'Prepaids and other assets cash movement' = @(-528, -398, -790)
    'Contract costs cash movement' = @(-252, -267, -246)
    'Payables and other liabilities cash movement' = @(878, 426, -54)
    'Contract liabilities cash movement' = @(16, 70, 155)
    'Operating cash flow' = @(6062, 6631, 5162)
    'Cash capex' = @(1763, 1569, 1388)
    'Software and intangibles obtained through financing' = @(578, 151, 188)
    'Hardware obtained through financing' = @(202, 0, 0)
    'New finance lease right-of-use assets' = @(924, 221, 279)
    'Acquisition payments, net of cash' = @(820, 0, 13)
    'Purchases of investments' = @(81, 155, 39)
    'Merchant and settlement advance cash investment' = @(636, 801, 0)
    'Net interest expense' = @(1493, 1195, 976)
    'Disposition gains in operating income' = @(120, 0, 167)
    'Goodwill impairment' = @(0, 0, 0)
    'Leased facility impairment' = @(0, 0, 0)
}

# Fiserv Q3 2026 Form 10-Q, income statement and cash flows. Nine months
# ended September, in order 2026, 2025. Advance investment uses both cash
# flow lines in 2026 and the combined line in 2025.
$nineMonths = [ordered]@{
    'Revenue' = @(15515, 15909)
    'Operating income' = @(-3561, 4527)
    'Net income, consolidated' = @(-4736, 2677)
    'Net income, attributable' = @(-4743, 2669)
    'Depreciation and other amortization' = @(1595, 1365)
    'Acquired-intangible amortization' = @(923, 993)
    'Debt cost and discount amortization' = @(36, 34)
    'SBC' = @(345, 302)
    'Receivables cash movement' = @(186, -111)
    'Prepaids and other assets cash movement' = @(-220, -561)
    'Contract costs cash movement' = @(-197, -179)
    'Payables and other liabilities cash movement' = @(-740, 117)
    'Contract liabilities cash movement' = @(12, 24)
    'Operating cash flow' = @(3094, 4118)
    'Cash capex' = @(1438, 1321)
    'Software and intangibles obtained through financing' = @(170, 554)
    'Hardware obtained through financing' = @(31, 202)
    'New finance lease right-of-use assets' = @(597, 763)
    'Acquisition payments, net of cash' = @(0, 369)
    'Purchases of investments' = @(28, 78)
    'Merchant and settlement advance cash investment' = @(-227, 614)
    'Net interest expense' = @(1050, 1118)
    'Disposition gains in operating income' = @(191, 117)
    'Goodwill impairment' = @(6452, 0)
    'Leased facility impairment' = @(68, 0)
}

$workingCapitalLines = @('Receivables cash movement', 'Prepaids and other assets cash movement',
    'Contract costs cash movement', 'Payables and other liabilities cash movement',
    'Contract liabilities cash movement')
$balanceDateBasic = [decimal]532.047720
$quarterAdjustedBasic = [decimal]531.8
$quarterAdjustedDiluted = [decimal]533.6
$buybackCash = @([decimal]5600, [decimal]300)
$buybackShares = @([decimal]32.2, [decimal]5.0)
$seniorNoteMaturities = [ordered]@{
    '2027' = @(234, 1000, 569)
    '2028' = @(900, 852, 700, 1000)
    '2029' = @(3000)
    '2030' = @(850, 1000, 569, 569)
    '2031' = @(1000, 500, 910, 696)
    '2032' = @(880)
    '2033' = @(900, 1300)
    '2034' = @(750, 569, 900)
    '2035' = @(1000)
    '2036' = @(738)
    '2049' = @(1006)
}
$totalDebtLongTerm = [decimal]25809
$totalDebtCurrent = [decimal]1254
$balanceSheetCash = [decimal]545
$availableCash = [decimal]193
# Dec. 2023, 2024 and 2025 GAAP balance sheets, FY24 and FY25 Forms 10-K.
$historicalDebt = @(23118, 24840, 28997)
$historicalEquity = @(30508, 27686, 25809)
$historicalMezzanine = @(161, 0, 0)
$historicalCash = @(1204, 1236, 798)
$standardizedTax = [decimal]0.25
$priorCloverRevenue = [decimal]3.3
$priorCloverGpv = [decimal]300
$priorCloverMerchantsMillions = [decimal]0.9

# Hand-check a small decimal bridge before using the filed values.
if (([decimal]100 + [decimal]50 - [decimal]40) -ne [decimal]110) {
    throw 'Decimal control failed.'
}

$data = [ordered]@{}
foreach ($line in $annual.Keys) {
    $fiscal = $annual[$line]
    $interim = $nineMonths[$line]
    $ttm = [decimal]$fiscal[0] + [decimal]$interim[0] - [decimal]$interim[1]
    $data[$line] = @($ttm, [decimal]$fiscal[0], [decimal]$fiscal[1], [decimal]$fiscal[2])
}

$data['Operating D&A, excluding financing costs'] = @(foreach ($column in 0..3) {
    $data['Depreciation and other amortization'][$column] + $data['Acquired-intangible amortization'][$column]
})
$data['Working-capital and contract investment'] = @(foreach ($column in 0..3) {
    $investment = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $investment -= $data[$line][$column]
    }
    $investment
})
$data['Operating cash flow less capex'] = @(foreach ($column in 0..3) {
    $data['Operating cash flow'][$column] - $data['Cash capex'][$column]
})
$data['Operating income before goodwill/lease impairment and disposition gains'] = @(foreach ($column in 0..3) {
    $data['Operating income'][$column] + $data['Goodwill impairment'][$column] +
        $data['Leased facility impairment'][$column] - $data['Disposition gains in operating income'][$column]
})

$table = @('| Line ($m) | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |',
    '|---|---:|---:|---:|---:|') + @(foreach ($line in $data.Keys) {
    $cells = $data[$line] | ForEach-Object { $_.ToString('N0', [cultureinfo]::InvariantCulture) }
    '| {0} | {1} |' -f $line, ($cells -join ' | ')
})
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$table

'Reported and selected-item normalized interest coverage, TTM: {0:N2}x and {1:N2}x' -f `
    ($data['Operating income'][0] / $data['Net interest expense'][0]), `
    ($data['Operating income before goodwill/lease impairment and disposition gains'][0] / $data['Net interest expense'][0])
'FY2025 reported interest coverage: {0:N2}x' -f ($data['Operating income'][1] / $data['Net interest expense'][1])
'Indicative diluted common shares, millions: {0:N2}' -f ($balanceDateBasic + $quarterAdjustedDiluted - $quarterAdjustedBasic)
'Approximate repurchase price FY2025 and 9M26: ${0:N0} and ${1:N0}' -f ($buybackCash[0] / $buybackShares[0]), ($buybackCash[1] / $buybackShares[1])
'Gross debt: {0:N0}; less all balance sheet cash: {1:N0}; less available cash: {2:N0}' -f `
    ($totalDebtLongTerm + $totalDebtCurrent), ($totalDebtLongTerm + $totalDebtCurrent - $balanceSheetCash),
    ($totalDebtLongTerm + $totalDebtCurrent - $availableCash)
foreach ($year in $seniorNoteMaturities.Keys) {
    $principal = [decimal]0
    foreach ($note in $seniorNoteMaturities[$year]) { $principal += [decimal]$note }
    '{0} senior notes: {1:N0}' -f $year, $principal
}

$investedCapital = @(foreach ($column in 0..2) {
    [decimal]$historicalDebt[$column] + [decimal]$historicalEquity[$column] +
        [decimal]$historicalMezzanine[$column] - [decimal]$historicalCash[$column]
})
$normalizedOperatingIncome = $data['Operating income before goodwill/lease impairment and disposition gains']
'Illustrative ROIC FY2024, FY2025: {0:P1} and {1:P1}' -f (
    $normalizedOperatingIncome[2] * (1 - $standardizedTax) / (($investedCapital[0] + $investedCapital[1]) / 2)
), (
    $normalizedOperatingIncome[1] * (1 - $standardizedTax) / (($investedCapital[1] + $investedCapital[2]) / 2)
)
'FY2025 Clover blended revenue divided by GPV {0:P2}; revenue per reported merchant {1:N0} USD' -f (
    $priorCloverRevenue / $priorCloverGpv
), ($priorCloverRevenue * [decimal]1000 / $priorCloverMerchantsMillions)
