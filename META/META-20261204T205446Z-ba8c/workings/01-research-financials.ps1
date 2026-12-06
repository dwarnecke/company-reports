$ErrorActionPreference = 'Stop'
# USD millions. Columns are FY25, FY24, FY23, nine months 2026, nine months 2025.
$lines = [ordered]@{
    'Revenue' = @(200966,164501,134902,181712,141073)
    'Advertising revenue' = @(196175,160633,131948,177449,138037)
    'Family of Apps non-ad revenue' = @(2584,1722,1058,2987,1784)
    'Reality Labs revenue' = @(2207,2146,1896,1276,1252)
    'Operating income' = @(83276,69380,46751,54635,58531)
    'Net income' = @(60458,62360,39098,52481,37690)
    'Interest expense' = @(1165,715,446,2322,709)
    'R&D expense' = @(57372,43873,38483,59409,40237)
    'D&A' = @(18616,15498,11178,19509,13205)
    'SBC, cash-flow add-back' = @(20427,16690,14027,21053,14537)
    'Operating cash flow' = @(115800,91328,71113,96873,79586)
    'Cash purchases of PP&E' = @(69691,37256,27045,83055,48308)
    'Finance-lease principal' = @(2524,1969,1058,2769,1770)
    'Businesses and bought intangibles' = @(4231,270,629,584,815)
    'Nonmarketable investments' = @(18330,11,1,2544,18260)
    'Held-for-sale infrastructure outlays' = @(2432,0,0,1612,1797)
    'Data-center venture distributions' = @(2554,0,0,1037,0)
}
$receivables = @(-1815,-1485,-2399,-3272,660)
$prepayments = @(-89,-698,559,-4166,-348)
$payables = @(-14,373,51,1242,-637)
$accruals = @(1077,323,5081,7602,-2883)
$quarterDailyPeople = [decimal]3640
$quarterAdRevenue = [decimal]63061
$quarterFoaRevenue = [decimal]64158
$quarterFoaExpenses = [decimal]47041
$quarterSettlementExpense = [decimal]9890
$nineMonthSettlementExpense = [decimal]11890
$severance = [decimal]1180
$discreteTax2026 = [decimal]8030
$discreteTax2025 = [decimal]15930
$factors = [decimal]1
1..2 | ForEach-Object { $factors *= [decimal]1.1 }
if ($factors -ne [decimal]1.21) { throw 'Decimal multiplication check failed' }
$lines['Current working-capital investment proxy'] = @(0..4 | ForEach-Object {
    -([decimal]$receivables[$_] + $prepayments[$_] + $payables[$_] + $accruals[$_])
})
$lines['Capex including finance-lease principal'] = @(0..4 | ForEach-Object {
    [decimal]$lines['Cash purchases of PP&E'][$_] + $lines['Finance-lease principal'][$_]
})
$lines['Meta-defined free cash flow'] = @(0..4 | ForEach-Object {
    [decimal]$lines['Operating cash flow'][$_] - $lines['Capex including finance-lease principal'][$_]
})
$lines['Operating margin, percent'] = @(0..4 | ForEach-Object {
    [decimal]100 * $lines['Operating income'][$_] / $lines['Revenue'][$_]
})
$table = @(
    '| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
)
foreach ($key in $lines.Keys) {
    $v = $lines[$key]
    $ttm = [decimal]$v[0] + $v[3] - $v[4]
    if ($key -eq 'Operating margin, percent') {
        $revenue = $lines['Revenue']
        $ebit = $lines['Operating income']
        $ttm = 100 * ([decimal]$ebit[0] + $ebit[3] - $ebit[4]) / ([decimal]$revenue[0] + $revenue[3] - $revenue[4])
        $table += ('| {0} | {1:N1}% | {2:N1}% | {3:N1}% | {4:N1}% |' -f $key,$ttm,$v[0],$v[1],$v[2])
    } else {
        $table += ('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $key,$ttm,$v[0],$v[1],$v[2])
    }
}
$table
$table | Set-Content (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding utf8
$ads = $lines['Advertising revenue']
$net = $lines['Net income']
$income = $lines['Operating income']
'TTM advertising per September daily person: {0:N2}' -f (([decimal]$ads[0] + $ads[3] - $ads[4]) / $quarterDailyPeople)
'Q3 ads, FoA revenue, and FoA cost per September daily person: {0:N2}; {1:N2}; {2:N2}' -f ($quarterAdRevenue/$quarterDailyPeople),($quarterFoaRevenue/$quarterDailyPeople),(($quarterFoaExpenses-$quarterSettlementExpense)/$quarterDailyPeople)
'TTM EBIT before identified settlement charges and severance: {0:N0}' -f ([decimal]$income[0] + $income[3] - $income[4] + $nineMonthSettlementExpense + $severance)
'TTM net income before discrete tax benefit: {0:N0}; FY2025 net income before discrete tax charge: {1:N0}' -f ([decimal]$net[0] + $net[3] - $net[4] - $discreteTax2026),([decimal]$net[0] + $discreteTax2025)
