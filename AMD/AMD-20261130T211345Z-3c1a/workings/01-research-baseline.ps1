# AMD research baseline. All money inputs are in USD millions unless stated.
# FY2025 10-K, Q3 2026 10-Q, FY2023 10-K, and November 2026 S-3ASR.
$periods = [ordered]@{
    FY2025 = [decimal[]]@(34639, 17152, 3694, 4335, 4269, 750, 2254, 974, 1638, 8091, 1760, 502, 6493)
    FY2024 = [decimal[]]@(25785, 12725, 1900, 1641, 1641, 671, 2393, 636, 1407, 6456, 548, 341, 3041)
    FY2023 = [decimal[]]@(22680, 10460,  401,  854,  854, 642, 2811, 546, 1384, 5872, 131,  11, 1667)
    YTD2026 = [decimal[]]@(35166, 18829, 6298, 6108, 6105, 666, 1629, 1845, 1513, 7728, 129, 1082, 6523)
    YTD2025 = [decimal[]]@(24369, 11575, 1942, 2824, 2649, 556, 1697,  752, 1152, 5761, 1716, 432, 4189)
}
$lineNames = @(
    'Revenue', 'Gross profit', 'Operating income', 'Net income', 'Continuing net income',
    'D&A excluding acquired intangibles', 'Acquired-intangible amortization', 'Cash capex',
    'SBC', 'R&D expense', 'Cash acquisitions net of acquired cash',
    'Long-term investment purchases', 'Continuing operating cash flow'
)
# As signed in the filings, in the order presented.
$workingCapital = [ordered]@{
    FY2025 = [decimal[]]@(-121, -2189,   -11,  410, -467)
    FY2024 = [decimal[]]@(-1865,-1458,   339,    3,  883)
    FY2023 = [decimal[]]@(-1339, -580,  -390, -519, -221)
    YTD2026 = [decimal[]]@(-2894,-3543,-2061, 4483,  384)
    YTD2025 = [decimal[]]@(   -7,-1579, -259,  998, -998)
    FY2022 = [decimal[]]@(-1091,-1401,  -13,-1197,  379, 931, 546)
    FY2021 = [decimal[]]@(-640, -556,     8, -920,    7, 801, 526)
}
$history = [ordered]@{
    FY2022 = [decimal[]]@(23601, 1264, 1320, 4174, 450, 1081, 5005, 1544, 3565)
    FY2021 = [decimal[]]@(16434, 3648, 3162,  407, 301,  379, 2845,    0, 3521)
}
$historyLabels = @('Revenue','Operating income','Net income','Total D&A','Cash capex','SBC','R&D expense','Cash acquisitions net of acquired cash','Operating cash flow')
$segmentInputs = @(
    @{Name='Data Center'; FY25Revenue=16635; FY24Revenue=12579; FY25Operating=3603; FY24Operating=3482; Y26Revenue=21039; Y25Revenue=11255; Y26Operating=6584; Y25Operating=1851; Q26Revenue=8546; Q26Operating=2882}
    @{Name='Client and Gaming'; FY25Revenue=14550; FY24Revenue=9649; FY25Operating=2855; FY24Operating=1187; Y26Revenue=11168; Y25Revenue=10610; Y26Operating=1730; Y25Operating=2130; Q26Revenue=3722; Q26Operating=573}
    @{Name='Embedded'; FY25Revenue=3454; FY24Revenue=3557; FY25Operating=1243; FY24Operating=1421; Y26Revenue=2959; Y25Revenue=2504; Y26Operating=1177; Y25Operating=886; Q26Revenue=1109; Q26Operating=453}
    @{Name='All Other'; FY25Revenue=0; FY24Revenue=0; FY25Operating=-4007; FY24Operating=-4190; Y26Revenue=0; Y25Revenue=0; Y26Operating=-3193; Y25Operating=-2925; Q26Revenue=0; Q26Operating=-1076}
)
[decimal[]]$clientRevenueFY25FY24Y26Y25 = @(10640, 7054, 8896, 7543)
[decimal[]]$gamingRevenueFY25FY24Y26Y25 = @(3910, 2595, 2272, 3067)
[decimal]$outstandingNov18 = 1656317509
[decimal]$q3EmployeeDilution = 25000000
[decimal]$taalasClosingExchangeable = 466267
[decimal]$taalasContingentCommon = 568128
[decimal]$taalasContingentExchangeable = 904980
[decimal]$customerWarrantsEach = 160000000
[decimal]$q3Cash = 7404
[decimal]$q3ShortTermInvestments = 8372
[decimal]$fy25Cash = 5539
[decimal]$fy25ShortTermInvestments = 5013
[decimal]$fy24Cash = 3787
[decimal]$fy24ShortTermInvestments = 1345
[decimal]$fy23Cash = 3933
[decimal]$fy23ShortTermInvestments = 1840
[decimal]$fy25DebtPrincipal = 3250
[decimal]$fy24DebtPrincipal = 1750
[decimal]$fy23DebtPrincipal = 2500
[decimal[]]$q3DebtTranches = @(625, 1250, 750, 1500, 500, 1000, 1000, 500)
[decimal]$q4FY25MI308ReserveRelease = 360
[decimal]$fy25MI308NetCharge = 440
[decimal]$fy24Restructuring = 186
[decimal]$q3OperatingCashFlow = 1202
[decimal]$q3CashCapex = 648
[decimal]$q3WarrantCashFlowAdjustment = 1179
[decimal]$q3WarrantRemeasurement = 1097
[decimal]$postQuarterOctoberInvestment = 1000
[decimal]$postQuarterNovemberAnthropicInvestment = 2500

function Get-Trailing([decimal]$annual, [decimal]$currentYtd, [decimal]$priorYtd) {
    return ($annual + $currentYtd - $priorYtd)
}
function Get-DecimalSum([decimal[]]$values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += $value }
    return $sum
}
function Get-Margin([decimal]$income, [decimal]$revenue) {
    return [decimal]::Round(100 * $income / $revenue, 2)
}
if ((Get-Trailing 100.25 45.75 30.50) -ne 115.50 -or
    (Get-DecimalSum @(-4.25, 2.50, -1.00)) -ne -2.75 -or
    (Get-Margin 12.50 50.00) -ne 25.00) {
    throw 'Known decimal calculation failed.'
}

'Line | TTM | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025'
for ($index = 0; $index -lt $lineNames.Count; $index++) {
    $ttm = Get-Trailing $periods.FY2025[$index] $periods.YTD2026[$index] $periods.YTD2025[$index]
    '{0} | {1} | {2} | {3} | {4} | {5} | {6}' -f $lineNames[$index],$ttm,$periods.FY2025[$index],$periods.FY2024[$index],$periods.FY2023[$index],$periods.YTD2026[$index],$periods.YTD2025[$index]
}
$wcInvestment = @{}
foreach ($key in $workingCapital.Keys) {
    $wcInvestment[$key] = -(Get-DecimalSum $workingCapital[$key])
}
$ttmWorkingCapital = Get-Trailing $wcInvestment.FY2025 $wcInvestment.YTD2026 $wcInvestment.YTD2025
'Operating asset/liability investment | {0} | {1} | {2} | {3} | {4} | {5}' -f $ttmWorkingCapital,$wcInvestment.FY2025,$wcInvestment.FY2024,$wcInvestment.FY2023,$wcInvestment.YTD2026,$wcInvestment.YTD2025
foreach ($key in $periods.Keys) {
    $values = $periods[$key]
    '{0} total D&A {1}, gross margin {2}%, EBIT margin {3}%, operating cash flow less capex {4}' -f $key,($values[5]+$values[6]),(Get-Margin $values[1] $values[0]),(Get-Margin $values[2] $values[0]),($values[12]-$values[7])
}
$ttmRevenue = Get-Trailing $periods.FY2025[0] $periods.YTD2026[0] $periods.YTD2025[0]
$ttmGross = Get-Trailing $periods.FY2025[1] $periods.YTD2026[1] $periods.YTD2025[1]
$ttmOperating = Get-Trailing $periods.FY2025[2] $periods.YTD2026[2] $periods.YTD2025[2]
$ttmDA = Get-Trailing ($periods.FY2025[5]+$periods.FY2025[6]) ($periods.YTD2026[5]+$periods.YTD2026[6]) ($periods.YTD2025[5]+$periods.YTD2025[6])
$ttmCashAfterCapex = Get-Trailing ($periods.FY2025[12]-$periods.FY2025[7]) ($periods.YTD2026[12]-$periods.YTD2026[7]) ($periods.YTD2025[12]-$periods.YTD2025[7])
'TTM total D&A {0}, gross margin {1}%, EBIT margin {2}%, operating cash flow less capex {3}' -f $ttmDA,(Get-Margin $ttmGross $ttmRevenue),(Get-Margin $ttmOperating $ttmRevenue),$ttmCashAfterCapex
'FY2025 with MI308 charge neutralized: EBIT {0}; TTM with MI308 release neutralized: EBIT {1}' -f ($periods.FY2025[2]+$fy25MI308NetCharge),($ttmOperating-$q4FY25MI308ReserveRelease)
'FY2024 EBIT before restructuring: {0}; Q3 2026 operating cash flow less capex: {1}' -f ($periods.FY2024[2]+$fy24Restructuring),($q3OperatingCashFlow-$q3CashCapex)
'Q3 2026 net warrant cash flow adjustment less below-operating remeasurement: {0}' -f ($q3WarrantCashFlowAdjustment-$q3WarrantRemeasurement)

foreach ($key in $history.Keys) {
    for ($index = 0; $index -lt $historyLabels.Count; $index++) {
        '{0} {1}: {2}' -f $key,$historyLabels[$index],$history[$key][$index]
    }
    '{0} operating asset/liability investment: {1}' -f $key,$wcInvestment[$key]
}
[decimal]$segmentRevenueTotal = 0
[decimal]$segmentIncomeTotal = 0
foreach ($segment in $segmentInputs) {
    $revenue = Get-Trailing $segment.FY25Revenue $segment.Y26Revenue $segment.Y25Revenue
    $income = Get-Trailing $segment.FY25Operating $segment.Y26Operating $segment.Y25Operating
    $segmentRevenueTotal += $revenue
    $segmentIncomeTotal += $income
    '{0}: TTM revenue {1}, TTM operating income {2}, FY25 direct segment costs {3}, 9M26 direct segment costs {4}' -f $segment.Name,$revenue,$income,([decimal]$segment.FY25Revenue-$segment.FY25Operating),([decimal]$segment.Y26Revenue-$segment.Y26Operating)
    if ($revenue -ne 0) {
        '  FY25 / FY24 / TTM / Q3 2026 operating margins: {0}% / {1}% / {2}% / {3}%' -f (Get-Margin $segment.FY25Operating $segment.FY25Revenue),(Get-Margin $segment.FY24Operating $segment.FY24Revenue),(Get-Margin $income $revenue),(Get-Margin $segment.Q26Operating $segment.Q26Revenue)
    }
}
if ($segmentRevenueTotal -ne $ttmRevenue -or $segmentIncomeTotal -ne $ttmOperating) {
    throw 'Trailing segment totals do not reconcile to the consolidated statements.'
}
$dataCenter = $segmentInputs[0]
'Data Center share of TTM revenue: {0}%; share of 9M year-over-year revenue growth: {1}%' -f (Get-Margin (Get-Trailing $dataCenter.FY25Revenue $dataCenter.Y26Revenue $dataCenter.Y25Revenue) $ttmRevenue),(Get-Margin ($dataCenter.Y26Revenue-$dataCenter.Y25Revenue) ($periods.YTD2026[0]-$periods.YTD2025[0]))
'TTM Client / Gaming revenue: {0} / {1}' -f (Get-Trailing $clientRevenueFY25FY24Y26Y25[0] $clientRevenueFY25FY24Y26Y25[2] $clientRevenueFY25FY24Y26Y25[3]),(Get-Trailing $gamingRevenueFY25FY24Y26Y25[0] $gamingRevenueFY25FY24Y26Y25[2] $gamingRevenueFY25FY24Y26Y25[3])
$debtPrincipal = Get-DecimalSum $q3DebtTranches
$cashAndShortTerm = $q3Cash + $q3ShortTermInvestments
'Q3 2026 cash and short-term investments: {0}; debt principal: {1}; cash less debt principal: {2}' -f $cashAndShortTerm,$debtPrincipal,($cashAndShortTerm-$debtPrincipal)
'FY25 / FY24 / FY23 cash and short-term investments: {0} / {1} / {2}' -f ($fy25Cash+$fy25ShortTermInvestments),($fy24Cash+$fy24ShortTermInvestments),($fy23Cash+$fy23ShortTermInvestments)
'FY25 / FY24 / FY23 debt principal: {0} / {1} / {2}' -f $fy25DebtPrincipal,$fy24DebtPrincipal,$fy23DebtPrincipal
'Known October and November investments: {0}' -f ($postQuarterOctoberInvestment+$postQuarterNovemberAnthropicInvestment)
$dilutedProxy = $outstandingNov18 + $q3EmployeeDilution + $taalasClosingExchangeable
'Taalas separately contingent shares: {0}' -f ($taalasContingentCommon+$taalasContingentExchangeable)
'November diluted proxy shares: {0}; maximum customer warrant shares: {1}; maximum percentage of proxy shares: {2}%' -f $dilutedProxy,($customerWarrantsEach*2),(Get-Margin ($customerWarrantsEach*2) $dilutedProxy)
