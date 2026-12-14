$ErrorActionPreference = 'Stop'

# Source columns are Ionis 2025 Form 10-K, F-5 and F-8, and Q3 2026 Form 10-Q, pp. 4 and 8.
# Inputs in USD thousands. FY2025, FY2024, FY2023, nine months 2026, nine months 2025.
$series = [ordered]@{
    'Revenue' = @(943711, 705138, 787647, 756762, 740381)
    'Owned product sales, net' = @(115315, 0, 0, 122390, 58091)
    'Partner royalties, GAAP gross of sold interest' = @(285529, 257307, 272803, 214874, 209811)
    'Other commercial revenue' = @(35004, 35769, 35788, 25375, 26621)
    'Collaborative agreement revenue' = @(465785, 332647, 352657, 356567, 413387)
    'WAINUA joint development revenue' = @(42078, 79415, 126399, 37556, 32471)
    'Cost of sales' = @(15909, 11215, 9133, 9043, 7952)
    'R&D and patent expense' = @(915619, 901530, 899625, 643158, 635973)
    'SG&A expense' = @(393867, 267474, 232619, 454977, 263681)
    'Operating income (loss)' = @(-381684, -475081, -353730, -350416, -167225)
    'Net income (loss)' = @(-381387, -453897, -366286, -317145, -151993)
    'Depreciation' = @(10008, 9614, 10292, 10333, 6749)
    'Other asset amortization' = @(2439, 2336, 2559, 2096, 1801)
    'Separate operating-lease ROU amortization' = @(10247, 10040, 9647, 10514, 6803)
    'Capex, cash purchases of PP&E' = @(51444, 45280, 23805, 50556, 30152)
    'Acquisition of licenses and other assets, net cash' = @(5640, 5061, 4184, 5139, 4275)
    'Stock-based compensation expense' = @(133874, 130200, 105809, 132294, 90554)
    'Royalty sold, revenue recognized without receipt' = @(52452, 44981, 44628, 35986, 38478)
    'Cash flow from operations' = @(-268583, -500947, -307513, -406705, -130874)
    'Interest expense excluding royalty financing' = @(17262, 16994, 12660, 14405, 12434)
    'Interest expense on royalty financing' = @(73282, 73457, 68797, 38972, 55422)
}

# Cash-flow adjustments by column: receivables, inventory, other assets, payables,
# accrued compensation, other accrued liabilities, deferred contract revenue. Excludes taxes.
$workingCapitalCashFlows = @(
    @(26129, -13674, -33212, -15360, 46622, 5332, -69731),
    @(5590, -5071, -25857, 15990, 1887, -42993, -156819),
    @(-72059, -2469, -33763, 8119, 18549, -5506, 13967),
    @(-22281, -46622, -60346, -2051, -54857, 15512, -46804),
    @(67580, -14600, -123489, -29116, -12595, 87683, -50601)
)
$currentCash = [decimal]296303
$shortTermInvestments = [decimal]1587604
$notePrincipal2028 = [decimal]575000
$notePrincipal2030 = [decimal]770000
$basicShares = [decimal]166545100
$basicShares2023 = [decimal]144341000
$fullyConvertedShares2028 = [decimal]10701900
$fullyConvertedShares2030 = [decimal]7848764
$allReservedShares = [decimal]28266057
$onoUpfront = [decimal]280000

function Get-Trailing([decimal[]]$Values) {
    return $Values[0] + $Values[3] - $Values[4]
}

if ((Get-Trailing @(100, 90, 80, 81, 75)) -ne [decimal]106) {
    throw 'Trailing-twelve-month arithmetic check failed.'
}

$series['D&A excl. operating-lease ROU amortization'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series['Depreciation'][$i] + [decimal]$series['Other asset amortization'][$i]
})
$series['Operating working-capital investment (cash-use proxy)'] = @(foreach ($period in $workingCapitalCashFlows) {
    $investment = [decimal]0
    foreach ($cashFlow in $period) { $investment -= [decimal]$cashFlow }
    $investment
})
$series['Cash from operations less PP&E and bought assets'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series['Cash flow from operations'][$i] - [decimal]$series['Capex, cash purchases of PP&E'][$i] - [decimal]$series['Acquisition of licenses and other assets, net cash'][$i]
})

'| Financials, USD millions | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $series.Keys) {
    $values = $series[$line]
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $line, ((Get-Trailing $values) / 1000), ([decimal]$values[0] / 1000), ([decimal]$values[1] / 1000), ([decimal]$values[2] / 1000)
}

$ebit = Get-Trailing $series['Operating income (loss)']
$ordinaryInterest = Get-Trailing $series['Interest expense excluding royalty financing']
$royaltyInterest = Get-Trailing $series['Interest expense on royalty financing']
$cashAndInvestments = $currentCash + $shortTermInvestments
$grossCashUse = -(Get-Trailing $series['Cash from operations less PP&E and bought assets'])
$availableAfter2028Principal = $cashAndInvestments - $notePrincipal2028
$revenueTtm = Get-Trailing $series['Revenue']
''
'Cash and investments, USD millions: {0:N3}' -f ($cashAndInvestments / 1000)
'Convert face debt, USD millions: {0:N3}' -f (($notePrincipal2028 + $notePrincipal2030) / 1000)
'Operating interest coverage, excluding and including royalty accounting: {0:N2}x / {1:N2}x' -f ($ebit / $ordinaryInterest), ($ebit / ($ordinaryInterest + $royaltyInterest))
'Cash after reserving 2028 principal, USD millions: {0:N3}' -f ($availableAfter2028Principal / 1000)
'Static years at trailing operating and investment cash use after reserving 2028 notes: {0:N2}' -f ($availableAfter2028Principal / $grossCashUse)
'Nov. 3 basic shares increase from FY2023: {0:P2}' -f ($basicShares / $basicShares2023 - 1)
'Basic plus both notes as fully share-settled, before employee awards: {0:N0}' -f ($basicShares + $fullyConvertedShares2028 + $fullyConvertedShares2030)
'Basic plus all shares reserved for outstanding securities, gross: {0:N0}' -f ($basicShares + $allReservedShares)
'Other share reservations beyond the notes: {0:N0}' -f ($allReservedShares - $fullyConvertedShares2028 - $fullyConvertedShares2030)
'FY2025 revenue excluding the Ono payment only, USD millions: {0:N3}' -f (([decimal]$series['Revenue'][0] - $onoUpfront) / 1000)
'FY2025 operating income excluding the Ono payment only, USD millions: {0:N3}' -f (([decimal]$series['Operating income (loss)'][0] - $onoUpfront) / 1000)
'Latest TTM versus FY2025; FY2025 versus FY2024: {0:P2} / {1:P2}' -f ($revenueTtm / [decimal]$series['Revenue'][0] - 1), ([decimal]$series['Revenue'][0] / [decimal]$series['Revenue'][1] - 1)
