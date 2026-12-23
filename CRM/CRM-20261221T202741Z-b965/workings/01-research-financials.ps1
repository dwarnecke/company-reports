[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# USD millions. Annual: FY26 10-K statements of operations and cash flows and Note 9.
# Nine months: FY27 Q3 10-Q Part I, Item 1. Expense and investment outflows are positive.
$inputs = @(
    # Line, FY26, FY25, FY24, nine months to Oct 2026, nine months to Oct 2025.
    @('Revenue', 41525, 37895, 34857, 34108, 30324),
    @('Operating income', 8331, 7205, 5011, 7335, 6462),
    @('Net income', 7457, 6197, 4136, 7667, 5514),
    @('D&A as filed', 3631, 3477, 3959, 2876, 2511),
    @('Capex', 594, 658, 736, 484, 453),
    @('Stock-based compensation expense', 3509, 3183, 2787, 2753, 2426),
    @('Customer contract costs capitalized', 2811, 2121, 1872, 1579, 1319),
    @('Amortization of capitalized customer contract costs', 2197, 2095, 1925, 1766, 1637),
    @('Business combinations, cash outflow net of acquired cash', 9268, 2734, 82, 6223, 1032),
    @('Amortization of acquired intangibles within D&A', (692+995), (750+901), (978+891), (637+908), (468+693)),
    @('Restructuring charges', 586, 461, 988, 245, 300),
    @('Net strategic investment gain or (loss) in earnings', 1017, -121, -277, 3653, 206),
    @('Interest expense', 324, 272, 283, 1257, 202),
    @('Cash from operations', 14996, 13092, 10234, 9604, 9532),
    @('Cash repurchases', 12596, 7829, 7620, 27334, 8659)
)
# Operating cash flow signs. Exclude separately shown deferred commissions and operating leases.
# Sequence: receivables, prepaid and other operating assets, payables and other liabilities, unearned revenue.
$workingCapitalCashFlows = @(
    @(-2160, 819, 1014, 2924), @(-490, -1495, 1089, 1584),
    @(-659, -843, -478, 1623), @(8067, 664, -1041, -7542), @(6472, -117, -1224, -5747)
)
# Ending fiscal capital in chronological order from FY23 to FY26 and latest October.
# Each row is equity, debt carrying amount, cash, marketable securities, strategic investments.
$capital = @(
    @(58359, 10601, 7016, 5492, 4672), @(59646, 9426, 8472, 5722, 4848),
    @(61173, 8433, 8848, 5184, 4852), @(59142, 14439, 7327, 2238, 7591),
    @(40963, 39295, 6624, 702, 12226)
)
# Fixed 25% cash-tax proxy for historical return comparison. Q3 figures for post-financing coverage.
$normalizedTax = 0.25
$quarterEbit = 2657
$quarterInterest = 467
$cash = 6624
$marketable = 702
$revolver = 5000
$principal = 39500
$listenLabs = 1900
$cresta = 2700
$brazeGrossEquity = 6000
$brazeEnterpriseValue = 5700
$bankTermMarch2031 = 6000
$notesJuly2031 = 1500
$notesSeptember2031 = 3750
$preFY32Maturities = @(0, 6000, 4250, 0)
$fiscal26CostOfRevenue = 9270
$fiscal26OperatingExpenses = 23924
$q3Basic = 813
$q3Diluted = 823
$novemberBasic = 796
$restrictedOutstanding = 40
$restrictedIntrValue = 9110
$restrictedExpectedToVest = 34
$optionExpectedIntrValue = 241
$annualBasicShares = @(929, 962, 971)
$annualDilutedWA = @(956, 974, 984)

$workingCapital = foreach ($period in $workingCapitalCashFlows) { -($period | Measure-Object -Sum).Sum }
$inputs += ,@('Working-capital investment excluding commissions and leases', $workingCapital[0], $workingCapital[1], $workingCapital[2], $workingCapital[3], $workingCapital[4])
$series = @{}
'| Line (USD millions) | TTM Oct. 31, 2026 | FY26 | FY25 | FY24 |'
'|---|---:|---:|---:|---:|'
foreach ($entry in $inputs) {
    $ttm = $entry[1] + $entry[4] - $entry[5]
    $series[$entry[0]] = $ttm
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $entry[0], $ttm, $entry[1], $entry[2], $entry[3]
}
$investedCapital = foreach ($row in $capital) { $row[0] + $row[1] - $row[2] - $row[3] - $row[4] }
$annualEbit = @(5011, 7205, 8331)
''
'| Metric | Result |'
'|---|---:|'
for ($year = 0; $year -lt $annualEbit.Count; $year++) {
    $averageCapital = ($investedCapital[$year] + $investedCapital[$year+1]) / 2
    '| FY{0} ROIC including acquired goodwill | {1:P1} |' -f (24+$year), ($annualEbit[$year]*(1-$normalizedTax)/$averageCapital)
}
'| Operating invested capital FY23 through FY26 and latest October, USD m | {0} |' -f ($investedCapital -join ', ')
'| TTM EBIT margin | {0:P1} |' -f ($series['Operating income']/$series['Revenue'])
'| TTM interest coverage | {0:N2}x |' -f ($series['Operating income']/$series['Interest expense'])
'| Latest quarter interest coverage | {0:N2}x |' -f ($quarterEbit/$quarterInterest)
'| TTM CFO less capex and SBC, USD m | {0:N0} |' -f ($series['Cash from operations']-$series['Capex']-$series['Stock-based compensation expense'])
'| Cash and marketable securities, USD m | {0:N0} |' -f ($cash+$marketable)
'| Cash, securities and full undrawn revolver, USD m | {0:N0} |' -f ($cash+$marketable+$revolver)
'| Same less Listen Labs cash outlay, USD m | {0:N0} |' -f ($cash+$marketable+$revolver-$listenLabs)
'| Same less Listen Labs, Cresta and gross Braze cash uses, USD m | {0:N0} |' -f ($cash+$marketable+$revolver-$listenLabs-$cresta-$brazeGrossEquity)
'| Aggregate acquisitions at Listen Labs and Cresta cash figures plus Braze EV, USD m | {0:N0} |' -f ($listenLabs+$cresta+$brazeEnterpriseValue)
$fiscal32 = $bankTermMarch2031+$notesJuly2031+$notesSeptember2031
'| FY32 debt maturities, USD m | {0:N0} |' -f $fiscal32
'| Principal due after FY32, USD m | {0:N0} |' -f ($principal-$fiscal32-($preFY32Maturities | Measure-Object -Sum).Sum)
'| FY26 operating costs unallocated by product, USD m | {0:N0} |' -f ($fiscal26CostOfRevenue+$fiscal26OperatingExpenses)
'| Principal less cash and marketable securities, USD m | {0:N0} |' -f ($principal-$cash-$marketable)
'| GAAP incremental dilution proxy, millions | {0:N0} |' -f ($novemberBasic+$q3Diluted-$q3Basic)
$awardReference = $restrictedIntrValue/$restrictedOutstanding
$economicDiluted = $novemberBasic+$restrictedExpectedToVest+$optionExpectedIntrValue/$awardReference
'| Award reference mark for option dilution only, USD per share | {0:N2} |' -f $awardReference
'| Economic diluted shares proxy, millions | {0:N1} |' -f $economicDiluted
'| FY26/FY25/FY24 ending basic shares, millions | {0} |' -f ($annualBasicShares -join ' / ')
'| FY26/FY25/FY24 weighted diluted shares, millions | {0} |' -f ($annualDilutedWA -join ' / ')
