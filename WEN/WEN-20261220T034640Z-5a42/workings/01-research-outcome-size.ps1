$ErrorActionPreference = 'Stop'

# USD billions. Only middle-case endpoints are forecast here.
$probabilities = [ordered]@{ A = .45d; B = .20d; C = .15d; D = .05d; E = .10d; F = .05d }
$size = [ordered]@{
    A = @(2.40, 2.95, 14.7)
    B = @(2.65, 3.55, 18.5)
    C = @(1.95, 2.10, 10.5)
    D = @(2.50, 3.15, 14.7)
}
$latestRevenue = 2.201175
$latestRevenueExAd = 1.750693
$latestUsSystemSales = 11.2018
$latestWorldSystemSales = 13.3441
$priorRevenue = 1.896998 # FY21
$priorUsSystemSales = 11.1107 # FY21
$priorGlobalSystemSales = 12.5073 # FY21
$historicalYears = 4.75
$priorUsFood = 2417.2 # USDA nominal 2024
$latestUsFood = 2511.8 # USDA nominal 2025
$marketGrowth = .04 # Judgment for nowcast and period 10.
$latestUsFastFoodShareOfFoodAway = .365
$latestUsFoodAwayShare = .563
$nowcast = $latestUsFood * (1 + $marketGrowth)
$marketYr10 = $nowcast * [math]::Pow(1 + $marketGrowth, 10)
$totalProbability = [decimal]0
foreach ($p in $probabilities.Values) { $totalProbability += $p }
if ($totalProbability -ne 1) { throw "Probabilities sum to $totalProbability" }

'Probability sum: {0:N2}' -f $totalProbability
'U.S. total food today / yr 10 ($bn): {0:N1} / {1:N1}; FY25 growth {2:P2}' -f $nowcast, $marketYr10, ($latestUsFood / $priorUsFood - 1)
'U.S. limited-service proxy (same growth): {0:N1} / {1:N1}; current WEN shares broad / narrow: {2:P3} / {3:P2}' -f ($nowcast * $latestUsFoodAwayShare * $latestUsFastFoodShareOfFoodAway), ($marketYr10 * $latestUsFoodAwayShare * $latestUsFastFoodShareOfFoodAway), ($latestUsSystemSales / $nowcast), ($latestUsSystemSales / ($nowcast * $latestUsFoodAwayShare * $latestUsFastFoodShareOfFoodAway))
'Historical compound growth FY21 to TTM Sep26: GAAP {0:P1}; US system {1:P1}; global system {2:P1}; current corporate revenue excluding ad funds ${3:N3}bn' -f ([math]::Pow($latestRevenue / $priorRevenue, 1 / $historicalYears) - 1), ([math]::Pow($latestUsSystemSales / $priorUsSystemSales, 1 / $historicalYears) - 1), ([math]::Pow($latestWorldSystemSales / $priorGlobalSystemSales, 1 / $historicalYears) - 1), $latestRevenueExAd
foreach ($row in $size.GetEnumerator()) {
    $v = $row.Value
    '{0} {1:P0}: yr5 ${2:N2}bn, yr10 ${3:N2}bn, CAGR now to 5 / 5 to 10 / now to 10 {4:P1} / {5:P1} / {6:P1}; yr10 US share {7:P3}' -f $row.Key, $probabilities[$row.Key], $v[0], $v[1], ([math]::Pow($v[0] / $latestRevenue, .2) - 1), ([math]::Pow($v[1] / $v[0], .2) - 1), ([math]::Pow($v[1] / $latestRevenue, .1) - 1), ($v[2] / $marketYr10)
}
