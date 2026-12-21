$ErrorActionPreference = 'Stop'

# The Saturday valuation uses the prior trading day's CFETS 16:30 onshore spot close.
$cnyPerUsd = 6.70269
$cnyPerHkd = 0.85591 # Same-day CFETS cross reference for native HKD shareholder disclosures.
$cnyPerEur = 7.1905
$ordinaryPerAds = 1
$sepIssued = 9092605595
$sepPendingCancellation = 1381000
$novIssued = 9090558139
$q3DilutedWeightedAverage = 9125000000

# Financial-statement inputs in RMB million. Columns are FY2023, FY2024, FY2025, 9M2025, 9M2026.
$financials = [ordered]@{
    'Revenue' = @(609015, 660257, 751766, 557395, 608579)
    'IFRS operating income' = @(160074, 208099, 241562, 181224, 193798)
    'IFRS net income, consolidated' = @(118048, 196467, 229801, 170712, 182508)
    'IFRS net income attributable to owners' = @(115216, 194073, 224842, 166582, 177727)
    'D&A including right-of-use depreciation and content amortization' = @((19908+6397+32703), (21141+6191+28881), (26580+6219+33229), (18668+4581+24676), (29882+4881+21221))
    'Capex additions, excluding media content and combinations' = @(23893, 76760, 79198, 59566, 166153)
    'Cash from operations after cash taxes' = @(221962, 258521, 303052, 236577, 156713)
    'Operating SBC, including cash-settled awards' = @(22782, 23424, 31859, 24649, 20228)
    'Media-content amortization, included in D&A' = @(30088, 26166, 30323, 22510, 18741)
    'Interest and related expenses' = @(11885, 12447, 13456, 10133, 10018)
    'Net gains or losses from investments and others, below EBIT' = @((4283-1954-6847+752-95-165-2952+546+342), 4187, 10168, 6865, 23169)
    'Cash paid for business combinations, net of cash acquired' = @(7633, 7847, 11541, $null, $null)
    'Cash purchases and prepayments for intangible assets' = @(26042, 26394, 25399, $null, $null)
    'Working-capital investment, cash-flow definition' = @((-(-1010+1882+5469+8044+1349-322+3821)), (-(-1048+20+2632+10872-6765-363+16533)), (-(-1242-89+17007+13741-18745-331+6143)), $null, $null)
}
$segments = [ordered]@{
    'VAS' = @(369281, 319168, 222296)
    'Marketing' = @(144973, 121374, 83389)
    'FinTech and Business Services' = @(229435, 211956, 116616)
    'Others' = @(8077, 7759, 292)
}
$parentEquity = @(721391, 808591, 973548, 1154152, 1211581) # FY2022 to September 2026.
$cashBuybacks = @(43767, 102331, 73312) # FY2023 to FY2025, consolidated cash-flow amounts.
$cashEquivalents = 231717
$cashAndDeposits = 525727
$shortDebt = 88722
$borrowing = 380101
$notes = 159328
$listedInvestments = 505400
$privateInvestments = 397200
$octoberNotesUsdBn = 1.8
$octoberNotesCnyMn = 26000
$juneShortBorrowing = 84516
$juneLongBankDebtBuckets = @(1776, 19155, 182794, 10701)
$juneNoteBuckets = @(0, 17012, 44478, 92531)
$q3NewAiOperatingDrag = 15200
$q3CashCapex = 65100
$priorQ3CashCapex = 20000
$q3OperatingCashFlow = 2600
$quarterlyReportedFcf = @(34000, 56700, -13800, -69100) # 4Q25 through 3Q26.
$ubisoftInvestmentEurMn = 448
$narrowWorkingCapitalBalances = @(@(52357, 122039, 3852), @(50062, 129400, 1994)) # AR less current and non-current deferrals.
$currentAndPriorQ3 = @(@(207336, 59147), @(192869, 63554))
$history = [ordered]@{
    '2017' = @(237760, 90302, 3940, 20140, 13585)
    '2018' = @(312694, 97648, 4569, 16714, 23941)
    '2019' = @(377289, 118694, 6314, 19689, 32369)
    '2020' = @(482064, 126197, 0, 0, 33960)
    '2021' = @(560118, 124656, 0, 0, 33392)
    '2022' = @(554552, 110827, 0, 0, 18014)
    '2023' = @(609015, 160074, 0, 0, 23893)
}
$gamesChina2017To2019 = @(203610, 214440, 230880)
$gamesChina2021To2022 = @(296513, 265884)
$adsChina2021To2022 = @(543500, 508800)
$franchiseSalesAtTrough = @(50600, 123900, 82700) # 2018 PC, 2022 domestic games and 2022 online ads.
$unusualOperatingItems = @(2995, 4000) # FY23 Tenpay fine and FY25 overseas arrangement SBC.
$exampleAcquisition = @(14000, 8000) # FY26 Tencent Music total consideration and cash portion.

function Convert-ToUsdBillions ($cnyMillions) {
    if ($null -ne $cnyMillions) { '{0:F2}' -f ($cnyMillions / $cnyPerUsd / 1000) } else { 'N/D' }
}

$ttm = @{}
'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($name in $financials.Keys) {
    $figures = $financials[$name]
    $ttm[$name] = if ($null -ne $figures[3] -and $null -ne $figures[4]) { $figures[2] - $figures[3] + $figures[4] }
    '| {0} | {1} | {2} | {3} | {4} |' -f $name, (Convert-ToUsdBillions $ttm[$name]), (Convert-ToUsdBillions $figures[2]), (Convert-ToUsdBillions $figures[1]), (Convert-ToUsdBillions $figures[0])
}
foreach ($name in $segments.Keys) {
    $figures = $segments[$name]
    '{0} FY25 and FY24 revenue, FY25 gross profit: {1}, {2}, {3}' -f $name, (Convert-ToUsdBillions $figures[0]), (Convert-ToUsdBillions $figures[1]), (Convert-ToUsdBillions $figures[2])
}
$grossProfit2025 = ($segments.Values | ForEach-Object { $_[2] } | Measure-Object -Sum).Sum
'Unallocated bridge from FY25 gross profit to operating income: {0}' -f (Convert-ToUsdBillions ($financials['IFRS operating income'][2] - $grossProfit2025))

$diluted = ($q3DilutedWeightedAverage + $novIssued - ($sepIssued - $sepPendingCancellation)) / $ordinaryPerAds
'Diluted ADS equivalents, estimate: {0:N0}' -f $diluted
'RMB-based USD/HKD cross per USD: {0:F5}' -f ($cnyPerUsd / $cnyPerHkd)
'Revenue FY23 to TTM CAGR over 2.75 years: {0:P2}' -f ([Math]::Pow($ttm['Revenue'] / $financials['Revenue'][0], 1 / 2.75) - 1)
'TTM reported EBIT margin and gross interest coverage: {0:P2}, {1:F2}x' -f ($ttm['IFRS operating income'] / $ttm['Revenue']), ($ttm['IFRS operating income'] / $ttm['Interest and related expenses'])
'Q3 gross interest coverage and cash equivalents/current debt: {0:F2}x, {1:F2}x' -f (59147/3672), ($cashEquivalents / $shortDebt)
'Debt, current debt, cash equivalents, broader cash, management net debt: {0}, {1}, {2}, {3}, {4}' -f (Convert-ToUsdBillions ($borrowing+$notes)), (Convert-ToUsdBillions $shortDebt), (Convert-ToUsdBillions $cashEquivalents), (Convert-ToUsdBillions $cashAndDeposits), (Convert-ToUsdBillions ($borrowing+$notes-$cashAndDeposits))
'Listed and unlisted investments: {0}, {1}' -f (Convert-ToUsdBillions $listedInvestments), (Convert-ToUsdBillions $privateInvestments)
'October face amount, USD bn: {0:F2}' -f ($octoberNotesUsdBn + $octoberNotesCnyMn / $cnyPerUsd / 1000)
'June 2026 maturity buckets, USD bn (bank and notes combined):'
for ($index = 0; $index -lt $juneLongBankDebtBuckets.Count; $index++) {
    $maturity = $juneLongBankDebtBuckets[$index] + $juneNoteBuckets[$index]
    if ($index -eq 0) { $maturity += $juneShortBorrowing }
    Convert-ToUsdBillions $maturity
}
$balances = @($narrowWorkingCapitalBalances | ForEach-Object { $_[0]-$_[1]-$_[2] })
'TTM change in receivables net of total deferred revenue, USD bn: {0}' -f (Convert-ToUsdBillions ($balances[1] - $balances[0]))
'Q3 cash capex, year-ago Q3 cash capex, Q3 operating cash flow and new AI operating drag, USD bn: {0}, {1}, {2}, {3}' -f (Convert-ToUsdBillions $q3CashCapex), (Convert-ToUsdBillions $priorQ3CashCapex), (Convert-ToUsdBillions $q3OperatingCashFlow), (Convert-ToUsdBillions $q3NewAiOperatingDrag)
'TTM company-defined FCF, USD bn: {0}' -f (Convert-ToUsdBillions (($quarterlyReportedFcf | Measure-Object -Sum).Sum))
'Pending Ubisoft investment, USD bn: {0}' -f (Convert-ToUsdBillions ($ubisoftInvestmentEurMn * $cnyPerEur))
for ($index = 0; $index -lt $cashBuybacks.Count; $index++) {
    $roe = $financials['IFRS net income attributable to owners'][$index] / (($parentEquity[$index] + $parentEquity[$index+1]) / 2)
    'FY{0} parent ROE: {1:P2}. Cash buybacks: ${2}bn' -f (2023+$index), $roe, (Convert-ToUsdBillions $cashBuybacks[$index])
}
foreach ($year in $history.Keys) {
    $row = $history[$year]
    'FY{0}: revenue {1}, EBIT {2}, reported margin {3:P2}, old presentation excluded interest and other gains {4:P2}, capex {5}' -f $year, (Convert-ToUsdBillions $row[0]), (Convert-ToUsdBillions $row[1]), ($row[1]/$row[0]), (($row[1]-$row[2]-$row[3])/$row[0]), (Convert-ToUsdBillions $row[4])
}
'FY17-19 average EBIT margin excluding interest and other gains: {0:P2}' -f ((@('2017','2018','2019') | ForEach-Object { $r=$history[$_]; ($r[1]-$r[2]-$r[3])/$r[0] } | Measure-Object -Average).Average)
'FY21-23 average IFRS EBIT margin, restated: {0:P2}' -f ((@('2021','2022','2023') | ForEach-Object { $r=$history[$_]; $r[1]/$r[0] } | Measure-Object -Average).Average)
'3Q2025 and 3Q2026 IFRS EBIT margins: {0:P2}, {1:P2}' -f ($currentAndPriorQ3[1][1]/$currentAndPriorQ3[1][0]), ($currentAndPriorQ3[0][1]/$currentAndPriorQ3[0][0])
'China games sales FY17-19, USD bn: {0}' -f (($gamesChina2017To2019 | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')
'China games sales FY21-22, USD bn: {0}' -f (($gamesChina2021To2022 | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')
'China digital ad sales FY21-22, USD bn: {0}' -f (($adsChina2021To2022 | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')
'Tencent PC, domestic games, online ad sales at their cited troughs, USD bn: {0}' -f (($franchiseSalesAtTrough | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')
'Unusual operating charges, USD bn: {0}' -f (($unusualOperatingItems | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')
'Tencent Music acquisition total consideration and cash portion, USD bn: {0}' -f (($exampleAcquisition | ForEach-Object { Convert-ToUsdBillions $_ }) -join ', ')

