# USD millions except shares (millions), dollars per share and ratios.
# 2025 Form 10-K; 2025 original Q3 10-Q; 2026 Q3 10-Q.
$rows = @(
    @{Line='Revenue'; FY25=9467; FY24=9256; FY23=8544; Nine25=7080; Nine26=7121}
    @{Line='Cost of sales'; FY25=2666; FY24=2719; FY23=2561; Nine25=1954; Nine26=2012}
    @{Line='SG&A'; FY25=2378; FY24=2318; FY23=2151; Nine25=1759; Nine26=1762}
    @{Line='R&D expense'; FY25=698; FY24=686; FY23=614; Nine25=499; Nine26=527}
    @{Line='Intangible amortization (income statement line)'; FY25=128; FY24=141; FY23=149; Nine25=97; Nine26=93}
    @{Line='Restructuring and deal expense'; FY25=51; FY24=53; FY23=53; Nine25=34; Nine26=142}
    @{Line='Net income attributable'; FY25=2673; FY24=2486; FY23=2344; Nine25=2070; Nine26=1883}
    @{Line='D&A'; FY25=487; FY24=497; FY23=491; Nine25=366; Nine26=357}
    @{Line='Capex'; FY25=621; FY24=655; FY23=732; Nine25=460; Nine26=334}
    @{Line='SBC'; FY25=83; FY24=74; FY23=60; Nine25=61; Nine26=78}
    @{Line='Acquisitions, cash net'; FY25=24; FY24=8; FY23=155; Nine25=10; Nine26=155}
    @{Line='Deferred acquisition consideration, financing'; FY25=0; FY24=5; FY23=3; Nine25=0; Nine26=0}
    @{Line='Divestiture proceeds net'; FY25=-4; FY24=293; FY23=96; Nine25=-4; Nine26=0}
    @{Line='CFO'; FY25=2904; FY24=2953; FY23=2353; Nine25=2011; Nine26=1880}
    @{Line='Interest, net of capitalization'; FY25=222; FY24=225; FY23=239; Nine25=165; Nine26=185}
    @{Line='AR, cash effect'; FY25=-236; FY24=-61; FY23=-102; Nine25=-184; Nine26=-291}
    @{Line='Inventory, cash effect'; FY25=-199; FY24=-40; FY23=-361; Nine25=-212; Nine26=-143}
    @{Line='Other assets, cash effect'; FY25=-165; FY24=52; FY23=-95; Nine25=-175; Nine26=-174}
    @{Line='AP, cash effect'; FY25=46; FY24=31; FY23=13; Nine25=-30; Nine26=-28}
    @{Line='Other liabilities, cash effect'; FY25=85; FY24=114; FY23=67; Nine25=-3; Nine26=-23}
)
[decimal]$debt25 = 9150
[decimal]$debt24 = 6650
[decimal]$equity25 = 3331
[decimal]$equity24 = 4770
[decimal]$cash25 = 2312
[decimal]$cash24 = 1987
[decimal]$tax25 = 687
[decimal]$pretax25 = 3360
[decimal]$cash26 = 1333
[decimal]$restricted26 = 2
[decimal]$investments26 = 200
[decimal]$debt26 = 9150
[decimal]$capitalizedInterestLtm = 47 - 34 + 28
[decimal]$reportedQ4Dividend = 0.53
[decimal]$latestShares = 406.316147
[decimal]$buybackAmount24 = 1800
[decimal]$buybackShares24 = 10.4
[decimal]$buybackAmount25 = 3200
[decimal]$buybackShares25 = 23.9
[decimal]$buybackAmount = 1659
[decimal]$buybackShares = 17.7
[decimal]$startingShares = 424.927535
[decimal]$nine25RecastRevenue = 7094
[decimal]$nine25RecastNetIncome = 2049
[decimal]$usGrossProfit25 = 4255
[decimal]$usOperatingCosts25 = 817
[decimal]$internationalGrossProfit25 = 2942
[decimal]$internationalOperatingCosts25 = 677
[decimal]$otherBusinessContribution25 = -562

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Decimal check failed.' }
$table = @{}
foreach ($row in $rows) {
    $values = [ordered]@{FY25=[decimal]$row.FY25; FY24=[decimal]$row.FY24; FY23=[decimal]$row.FY23; Nine25=[decimal]$row.Nine25; Nine26=[decimal]$row.Nine26}
    $values.LTM = $values.FY25 - $values.Nine25 + $values.Nine26
    $table[$row.Line] = $values
}
$periods = @('LTM','FY25','FY24','FY23','Nine25','Nine26')
$operatingCosts = @('Cost of sales','SG&A','R&D expense','Intangible amortization (income statement line)','Restructuring and deal expense')
$workingCapital = @('AR, cash effect','Inventory, cash effect','Other assets, cash effect','AP, cash effect','Other liabilities, cash effect')
foreach ($line in @('Operating income','Core WC investment','Broad WC investment','CFO less capex')) { $table[$line] = @{} }
foreach ($period in $periods) {
    [decimal]$operatingIncome = $table.Revenue[$period]
    foreach ($line in $operatingCosts) { $operatingIncome -= $table[$line][$period] }
    $table['Operating income'][$period] = $operatingIncome
    $table['Core WC investment'][$period] = -($table[$workingCapital[0]][$period] + $table[$workingCapital[1]][$period] + $table[$workingCapital[3]][$period])
    [decimal]$investment = 0
    foreach ($line in $workingCapital) { $investment -= $table[$line][$period] }
    $table['Broad WC investment'][$period] = $investment
    $table['CFO less capex'][$period] = $table.CFO[$period] - $table.Capex[$period]
}
foreach ($line in (@($rows.Line) + @('Operating income','Core WC investment','Broad WC investment','CFO less capex'))) {
    $values = $table[$line]
    '{0} | {1} | {2} | {3} | {4} | {5} | {6}' -f $line,$values.LTM,$values.FY25,$values.FY24,$values.FY23,$values.Nine25,$values.Nine26
}
$averageCapital = ($debt25 + $equity25 - $cash25 + $debt24 + $equity24 - $cash24) / 2
$cashOperatingProfit = $table['Operating income'].FY25 * (1 - $tax25 / $pretax25)
$interest = $table['Interest, net of capitalization'].LTM
$ebit = $table['Operating income'].LTM
$netDebt = $debt26 - ($cash26 - $restricted26) - $investments26
'FY25 NOPAT {0:N0}, average invested capital {1:N0}, ROIC {2:P1}' -f $cashOperatingProfit,$averageCapital,($cashOperatingProfit/$averageCapital)
'LTM interest coverage {0:N2}x, including capitalized interest {1:N2}x' -f ($ebit/$interest),($ebit/($interest+$capitalizedInterestLtm))
'Sep26 net debt {0:N0}, leverage proxy {1:N2}x' -f $netDebt,($netDebt/($ebit+$table.'D&A'.LTM))
'Nine-month 2026 repurchase price {0:N2}, share count decline {1:P1}, Oct dividend cash proxy {2:N0}' -f ($buybackAmount/$buybackShares),(1-$latestShares/$startingShares),($reportedQ4Dividend*$latestShares)

'FY24 and FY25 repurchase price {0:N0}, {1:N0}' -f ($buybackAmount24/$buybackShares24),($buybackAmount25/$buybackShares25)

$usOperating = $usGrossProfit25 - $usOperatingCosts25
$internationalOperating = $internationalGrossProfit25 - $internationalOperatingCosts25
$unallocatedOperating = $table['Operating income'].FY25 - $usOperating - $internationalOperating - $otherBusinessContribution25
'FY25 geographic operating proxies {0}, {1}; residual {2}' -f $usOperating,$internationalOperating,$unallocatedOperating
'Mixed-basis LTM error check: revenue {0}, net income {1}' -f ($table.Revenue.FY25-$nine25RecastRevenue+$table.Revenue.Nine26),($table.'Net income attributable'.FY25-$nine25RecastNetIncome+$table.'Net income attributable'.Nine26)
'FY25 consolidated gross margin {0:P1}' -f (1-$table.'Cost of sales'.FY25/$table.Revenue.FY25)
