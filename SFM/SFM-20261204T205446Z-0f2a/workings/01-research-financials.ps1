$ErrorActionPreference = 'Stop'

# Filed amounts in USD thousands except share and store counts.
# Sprouts FY2025 10-K, Item 7, and Item 8 income and cash-flow statements.
# Sprouts Q3 2026 10-Q, Item 1, 39-week income and cash-flow statements.
$reported = [ordered]@{
    'Revenue' = @(8806159, 7719290, 6837384, 6959703, 6657468)
    'Gross profit' = @(3416389, 2941491, 2521841, 2698718, 2600014)
    'Operating income' = @(686158, 504497, 350231, 542266, 563086)
    'Net income' = @(523670, 380601, 258856, 406340, 433845)
    'D&A, including cost of sales' = @(157722, 140164, 137811, 137671, 116003)
    'Cash capex, before landlord reimbursements' = @(248267, 230375, 225310, 284210, 176081)
    'Share-based compensation' = @(31103, 28417, 18898, 19465, 22045)
    'Cash acquisitions, net' = @(0, 0, 13032, 0, 0)
    'Acquisition consideration in shares' = @(0, 0, 18139, 0, 0)
    'Cash from operations' = @(715998, 645214, 465068, 555127, 577471)
    'Store closure and other costs, net' = @(5575, 12896, 39280, 1752, 4679)
    'Operating lease asset amortization' = @(146599, 133923, 127208, 121171, 107866)
    'New operating lease assets, net of terminations' = @(332427, 278230, 364997, 332012, 237068)
    'Property acquired through financing obligations' = @(69839, 0, 0, 48209, 40978)
    'Cash paid for interest' = @(1809, 5008, 12561, 2488, 1293)
}
$workingCapitalCashFlow = @(
    @(27216, -83766, 36672, 11198, 25246, -1975),
    @(30007, -20131, 11903, 27986, 39305, 23240),
    @(3173, -10857, 2210, 12215, 11746, 12880),
    @(8495, -13339, 25836, 4819, -34660, -30516),
    @(24688, -56608, 5310, 23231, 23496, -8397)
)
$beginningStores = 440
$endingStores = 477
$yearEndSquareFeet = 12992097
$priorYearEndSquareFeet = 12123032
$commonSharesOctober26 = 92232635
$commonSharesFY2024 = 99255036
$dilutiveAwardSharesQ3 = 538000
$revolverCommitment = 600000
$lettersOfCredit = 22000
$longTermOperatingLeases = 1909922
$currentOperatingLeases = 192553
$longTermFinanceObligations = 129577
$currentFinanceObligations = 3509
$storeCounts = @(386, 407, 440, 477, 519) # FY2022 through FY2025 actual, FY2026 October plan

$check = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($check, 6) -ne [decimal]82.644628) {
    throw 'Decimal arithmetic check failed.'
}

$reported['Working-capital investment'] = foreach ($period in $workingCapitalCashFlow) {
    [decimal]$investment = 0
    foreach ($cashFlow in $period) {
        $investment -= [decimal]$cashFlow
    }
    $investment
}

function Get-TrailingAmount($series) {
    [decimal]$series[0] + [decimal]$series[3] - [decimal]$series[4]
}

'Line | TTM Sep 27 2026 | FY2025 | FY2024 | FY2023'
foreach ($label in $reported.Keys) {
    $series = $reported[$label]
    $amounts = @((Get-TrailingAmount $series), $series[0], $series[1], $series[2])
    $values = foreach ($amount in $amounts) { ([decimal]$amount / [decimal]1000).ToString('N3') }
    "$label | $($values -join ' | ')"
}

'39-week source inputs in USD thousands'
foreach ($label in $reported.Keys) {
    $series = $reported[$label]
    "$label | $($series[3]) | $($series[4])"
}

$revenue = $reported['Revenue']
$grossProfit = $reported['Gross profit']
$operatingIncome = $reported['Operating income']
$averageStores = ([decimal]$beginningStores + [decimal]$endingStores) / 2
$averageSquareFeet = ([decimal]$yearEndSquareFeet + [decimal]$priorYearEndSquareFeet) / 2
'FY2025 net sales, gross profit and operating income per average store, USD millions'
foreach ($line in @($revenue, $grossProfit, $operatingIncome)) {
    [decimal]::Round(([decimal]$line[0] / $averageStores / 1000), 3)
}
"FY2025 sales per average square foot: $([decimal]::Round(([decimal]$revenue[0] * 1000 / $averageSquareFeet), 2))"
'Operating margins in percent, TTM and FY2025 through FY2023'
[decimal]::Round(100 * (Get-TrailingAmount $operatingIncome) / (Get-TrailingAmount $revenue), 3)
for ($i = 0; $i -lt 3; $i++) {
    [decimal]::Round(100 * [decimal]$operatingIncome[$i] / [decimal]$revenue[$i], 3)
}
"Finance obligations, current and long-term, USD millions: $(([decimal]$currentFinanceObligations + [decimal]$longTermFinanceObligations) / 1000)"
"Operating lease liabilities, current and long-term, USD millions: $(([decimal]$currentOperatingLeases + [decimal]$longTermOperatingLeases) / 1000)"
"Common shares decline from FY2024 to Oct 26, 2026, percent: $([decimal]::Round(100 * (1 - [decimal]$commonSharesOctober26 / $commonSharesFY2024), 3))"
"Estimated point-in-time diluted shares: $($commonSharesOctober26 + $dilutiveAwardSharesQ3)"
"Available revolver, USD millions: $(([decimal]$revolverCommitment - $lettersOfCredit) / 1000)"
"EBIT over cash interest, trailing: $([decimal]::Round((Get-TrailingAmount $operatingIncome) / (Get-TrailingAmount $reported['Cash paid for interest']), 1))"
'Net store count growth, percent, FY2023 through FY2026 (FY2026 plan)'
for ($i = 1; $i -lt $storeCounts.Count; $i++) {
    [decimal]::Round(100 * ([decimal]$storeCounts[$i] / $storeCounts[$i - 1] - 1), 2)
}
