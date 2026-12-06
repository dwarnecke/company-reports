# Historical money inputs in USD millions unless explicitly labeled.
[decimal[]]$repurchaseCash = 1000,1199.999,1199.996,1031.567
[decimal[]]$repurchaseShares = 13.793,10.067,10.642,8.352
[decimal]$latestShares = 184.086754
[decimal]$dilution = 1.205
[decimal]$baseShares = 225.840
[decimal]$ttmOperating = 2417.643
[decimal[]]$interestReleased = 122.112,81.979,86.756
[decimal[]]$interestIncurred = 104.479,85.874,78.360
[decimal]$fy25PretaxHomebuilding = 2753.291
[decimal]$fy25ReserveRelease = 42.3
[decimal[]]$inventories = 12925.413,12692.820
[decimal[]]$homePrices = 297.0,267.9,391.6,458.3,521.5,514.5,523.8
[decimal[]]$homeSales = 1283,306,822,771,641,686,678
[decimal[]]$crisisSales = 14694.535,14274.408,9256.499,6263.054,4084.389,4569.290,4136.690
[decimal[]]$crisisPretax = 2277.014,1082.728,-2496.903,-1682.599,-1975.119,-1234.546,-310.300
[decimal[]]$modernSales = 13736.995,16002.979,16061.578,17946.950,17311.953,15976.123
[decimal[]]$modernOperating = 2573.724,3453.276,3406.843,3899.929,2998.676,2417.643

foreach ($i in 0..3) { "Buyback average USD per share, index ${i}: $([decimal]::Round(($repurchaseCash[$i] / $repurchaseShares[$i]),2))" }
"Diluted proxy (millions): $($latestShares + $dilution)"
"Change in basic shares since FY22: $(100 * ($latestShares / $baseShares - 1))%"
$releasedTTM = $interestReleased[0] + $interestReleased[1] - $interestReleased[2]
$incurredTTM = $interestIncurred[0] + $interestIncurred[1] - $interestIncurred[2]
"TTM homebuilding interest released: $releasedTTM, capitalized: $incurredTTM"
"Coverage proxy: $(($ttmOperating + $releasedTTM) / $incurredTTM)"
"FY25 homebuilding pretax before reserve release divided by average inventory: $(100 * ($fy25PretaxHomebuilding - $fy25ReserveRelease) / (($inventories[0] + $inventories[1]) / 2))%"
foreach ($i in 0..6) {
    "New home purchase value, index ${i}, USD billions: $($homeSales[$i] * $homePrices[$i] / 1000)"
}
[decimal]$crisisSum = 0
foreach ($i in 0..6) {
    $margin = 100 * $crisisPretax[$i] / $crisisSales[$i]
    $crisisSum += $margin
    "Crisis year $($i + 2005) pretax margin: $margin%"
}
"Crisis mean annual pretax margin: $($crisisSum / 7)%"
foreach ($i in 0..5) { "Recent operating proxy, index ${i}: $(100 * $modernOperating[$i] / $modernSales[$i])%" }
"Recent 2021-2023 mean annual operating proxy: $((100 * $modernOperating[0] / $modernSales[0] + 100 * $modernOperating[1] / $modernSales[1] + 100 * $modernOperating[2] / $modernSales[2]) / 3)%"

