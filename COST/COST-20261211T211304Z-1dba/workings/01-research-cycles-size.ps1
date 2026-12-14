$ErrorActionPreference = 'Stop'

# Census MRTS, SM452311USN, USD millions, unadjusted monthly sales.
$monthlySales = [ordered]@{
+    '2007' = @(23834, 23441, 26314, 25444, 27172, 27237, 26740, 27535, 25353, 26260, 29220, 36413)
    '2008' = @(25753, 26603, 28600, 27091, 30815, 29663, 29445, 30245, 26796, 28435, 31060, 36720)
    '2009' = @(27636, 27007, 28560, 28175, 30585, 29012, 29109, 29740, 26927, 29420, 30774, 37584)
    '2010' = @(28155, 28241, 29834, 29333, 31254, 29821, 30548, 30574, 28175, 30389, 32492, 39177)
    '2019' = @(44276, 42549, 49357, 47602, 50698, 49900, 49717, 52563, 46474, 50017, 55130, 63029)
    '2020' = @(47049, 47522, 53500, 49250, 56729, 53044, 53951, 54385, 50434, 54462, 55907, 64383)
    '2021' = @(53370, 47642, 56915, 56797, 60681, 57490, 59608, 60627, 56068, 61894, 62786, 73065)
    '2022' = @(57675, 55133, 61345, 64482, 67180, 66291, 66850, 67494, 63157, 67111, 67952, 78428)
    '2023' = @(59214, 56211, 59871, 61858, 63392, 62328, 62850, 64185, 60004, 62258, 64101, 75372)
    '2024' = @(56519, 57099, 64215, 59550, 65364, 63978, 64238, 67241, 61139, 65001, 67955, 77213)
    '2025' = @(60548, 56907, 64647, 63171, 67327, 64968, 65877, 69144, 61822, 66628, 68692, 77619)
    '2026' = @(62642, 58553, 66915, 64632, 70577, 66667, 68895, 71159, 64936)
}
# Census MRTS, SM452311USS, seasonally adjusted same-channel peaks and lows.
$cycles = @(
    @('2008-09', 29924, 29288),
    @('2020', 55041, 50669),
    @('2022-23', 66961, 61659)
)
# Costco Forms 10-K FY2010, FY2013, FY2016, FY2019, FY2021, FY2023 and FY2026. Revenues, EBIT,
# attributable income, D&A, cash capex, cash working-capital components,
# SBC and separately disclosed cash acquisitions/investments, USD millions.
$historical = @(
    @('FY2008', 72483, 1969, 1283, 653, 1599, -192, 96, 245, 166, 0),
    @('FY2009', 71422, 1777, 1086, 728, 1250, -394, 255, 142, 181, 0),
    @('FY2010', 77946, 2077, 1303, 795, 1055, -213, 445, 283, 190, 0),
    @('FY2011', 88915, 2439, 1462, 855, 1290, -642, 804, 370, 207, 0),
    @('FY2012', 99137, 2759, 1709, 908, 1480, -490, 338, 332, 241, 789),
    @('FY2013', 105156, 3053, 2039, 946, 2083, -898, 718, 386, 285, 0),
    @('FY2014', 112640, 3220, 2058, 1029, 1993, -563, 529, 699, 327, 0),
    @('FY2015', 116199, 3624, 2377, 1127, 2393, -890, 880, 557, 394, 0),
    @('FY2016', 118719, 3672, 2350, 1255, 2649, -25, -1532, 547, 459, 0),
    @('FY2017', 129025, 4111, 2679, 1370, 2502, -894, 2258, 807, 514, 0),
    @('FY2018', 141576, 4480, 3134, 1437, 2969, -1313, 1561, 421, 544, 0),
    @('FY2019', 152703, 4737, 3659, 1492, 2998, -536, 322, 623, 595, 0),
    @('FY2020', 166761, 5435, 4002, 1645, 2810, -791, 2261, 728, 619, 1163),
    @('FY2021', 195929, 6708, 5007, 1781, 3588, -1892, 1838, 1057, 665, 0),
    @('FY2022', 226954, 7793, 5844, 1900, 3891, -4003, 1891, 549, 724, 842),
    @('FY2023', 242290, 8114, 6292, 2077, 4323, 1228, -382, 172, 774, 0),
    @('FY2024', 254453, 9285, 7367, 2237, 4710, -2068, 1938, 741, 818, 0),
    @('FY2025', 275235, 10383, 8099, 2426, 5498, 559, 404, 801, 860, 0)
)
$scenarioInputs = @(
    @{ Id='A'; P=[decimal]0.64; Sites5=1075; Sites10=1200; SalesPerSite5=393; SalesPerSite10=468; GroceryMix10=[decimal]0.53 },
    @{ Id='B'; P=[decimal]0.20; Sites5=1115; Sites10=1325; SalesPerSite5=411; SalesPerSite10=509; GroceryMix10=[decimal]0.55 },
    @{ Id='C'; P=[decimal]0.15; Sites5=1030; Sites10=1090; SalesPerSite5=355; SalesPerSite10=388; GroceryMix10=[decimal]0.50 },
    @{ Id='D'; P=[decimal]0.01 }
)
$ttmRevenue = [decimal]311614
$currentSites = [decimal]951
$globalGroceryBillions = [decimal]12310
$globalGroceryAnnualGrowth = [decimal]0.036
$groceryMixToday = ([decimal]116788 + [decimal]41715) / [decimal]303154
$historicalRevenues = @(
    @('Costco FY2016-26', 118719, 303154, 10),
    @('Costco FY2021-26', 195929, 303154, 5),
    @('Costco FY2024-26', 254453, 303154, 2),
    @('PriceSmart FY2016-26', 2905176, 5876324, 10)
)

function Get-DecimalSum($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}

function Get-Factor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= (1 + $rate) }
    $factor
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal](-0.99)
    $upper = [decimal]2
    for ($pass = 0; $pass -lt 75; $pass++) {
        $mid = ($lower + $upper) / 2
        if ((Get-Factor $mid $years) -lt ($end / $start)) { $lower = $mid }
        else { $upper = $mid }
    }
    ($lower + $upper) / 2
}

if ((Get-Factor 0.1 2) -ne 1.21 -or [decimal]::Round((Get-Cagr 100 121 2), 10) -ne 0.1) {
    throw 'Known calculation failed'
}
if ((Get-DecimalSum ($scenarioInputs | ForEach-Object { $_.P })) -ne 1) {
    throw 'Probabilities must sum to one'
}

foreach ($entry in $monthlySales.GetEnumerator()) {
    '{0}: {1:N0} across {2} months' -f $entry.Key, (Get-DecimalSum $entry.Value), $entry.Value.Count
}
$septTtm = (Get-DecimalSum $monthlySales['2025'][9..11]) + (Get-DecimalSum $monthlySales['2026'])
'U.S. warehouse/supercenter TTM through September 2026: {0:N0}' -f $septTtm
'U.S. warehouse/supercenter calendar 2023 annual growth: {0:P2}' -f ((Get-DecimalSum $monthlySales['2023']) / (Get-DecimalSum $monthlySales['2022']) - 1)
foreach ($cycle in $cycles) {
    '{0} SA monthly drawdown: {1:P2}' -f $cycle[0], ([decimal]$cycle[2] / [decimal]$cycle[1] - 1)
}

'FY | Revenue | EBIT | Net income | D&A | Cash capex | WC investment | SBC | Acquisitions/ stake'
$margins = @{}
foreach ($row in $historical) {
    $wc = -(Get-DecimalSum $row[6..8])
    $margins[$row[0]] = [decimal]$row[2] / [decimal]$row[1]
    '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0}' -f $row[0], $row[1], $row[2], $row[3], $row[4], $row[5], $wc, $row[9], $row[10]
    '{0} EBIT margin: {1:P2}' -f $row[0], $margins[$row[0]]
}
foreach ($window in @('FY2008,FY2009,FY2010', 'FY2019,FY2020,FY2021', 'FY2022,FY2023,FY2024,FY2025')) {
    $years = $window.Split(',')
    $sum = Get-DecimalSum ($years | ForEach-Object { $margins[$_] })
    '{0} average EBIT margin: {1:P2}' -f $window, ($sum / $years.Count)
}

foreach ($base in $historicalRevenues) {
    '{0} revenue CAGR: {1:P2}' -f $base[0], (Get-Cagr $base[1] $base[2] $base[3])
}
'Costco TTM productivity, USD million/site: {0:N2}' -f ($ttmRevenue / $currentSites)
'Current grocery-mix proxy: {0:P2}; current global grocery share {1:P2}' -f $groceryMixToday, (($ttmRevenue / 1000) * $groceryMixToday / $globalGroceryBillions)
$market10 = $globalGroceryBillions * (Get-Factor $globalGroceryAnnualGrowth 10)
'Period-10 global grocery market, USD billions: {0:N2}' -f $market10
foreach ($scenario in $scenarioInputs) {
    if ($scenario.Id -eq 'D') { continue }
    $raw5 = [decimal]$scenario.Sites5 * [decimal]$scenario.SalesPerSite5 / 1000
    $raw10 = [decimal]$scenario.Sites10 * [decimal]$scenario.SalesPerSite10 / 1000
    $rounded5 = [decimal]::Round($raw5 / 5) * 5
    $rounded10 = [decimal]::Round($raw10 / 5) * 5
    $share10 = $rounded10 * $scenario.GroceryMix10 / $market10
    '{0} | raw revenues USD bn {1:N2}/{2:N2} | rounded {3:N0}/{4:N0} | CAGR {5:P2}/{6:P2} | share {7:P2}' -f $scenario.Id, $raw5, $raw10, $rounded5, $rounded10, (Get-Cagr ($ttmRevenue / 1000) $rounded5 5), (Get-Cagr ($ttmRevenue / 1000) $rounded10 10), $share10
}
