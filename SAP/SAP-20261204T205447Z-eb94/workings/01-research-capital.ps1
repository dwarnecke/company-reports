$fx = [decimal]1.0801
# SAP 2026 Share Buy-Back Program, first tranche total and second tranche daily disclosure through November 27.
$firstShares = [decimal]16280097
$firstCost = [decimal]2623766508.13
$issuerSecondShares = [decimal]11640531
$trades = @'
Date,Shares,Cost
+2026-07-27,79424,11501850.10
2026-07-28,130261,19982480.29
2026-07-29,647000,103902377.00
2026-07-30,657253,104181698.83
2026-07-31,670492,104750227.62
2026-08-03,711000,117357304.50
2026-08-04,616250,102267550.25
2026-08-05,694655,118391788.29
2026-08-06,729903,124443206.20
2026-08-07,142291,25137398.41
2026-08-10,10000,1779882.00
2026-08-11,10000,1810825.00
2026-08-12,10000,1777853.00
2026-08-13,10000,1773020.00
2026-08-14,10000,1826065.00
2026-08-17,10000,1790935.00
2026-08-18,10000,1818812.00
2026-08-19,10000,1831966.00
2026-08-20,10000,1849027.00
2026-08-21,10000,1855804.00
2026-08-24,10000,1867849.00
2026-08-25,10000,1857071.00
2026-08-26,638365,114653545.83
2026-08-27,8218,1522680.35
2026-08-28,10000,1897781.00
2026-08-31,10000,1899602.00
2026-09-01,10000,1858182.00
2026-09-02,10000,1825625.00
2026-09-03,10000,1855827.00
2026-09-04,536917,100480419.21
2026-09-07,330855,60233112.23
2026-09-08,416952,75742999.98
2026-09-09,10000,1844730.00
2026-09-10,530250,94429253.10
2026-09-11,535800,94711544.28
2026-09-14,10000,1850371.00
2026-09-15,10000,1854025.00
2026-09-16,10000,1851634.00
2026-09-17,10000,1870775.00
2026-09-18,10000,1851785.00
2026-09-21,10000,1842794.00
2026-09-22,10000,1843709.00
2026-09-23,10000,1853608.00
2026-09-24,550000,100981100.00
2026-09-25,10000,1847390.00
2026-09-28,10000,1829067.00
2026-09-29,10000,1852021.00
2026-09-30,10000,1841113.00
2026-10-01,10000,1866261.00
2026-10-02,10000,1862771.00
2026-10-05,10000,1863214.00
2026-10-06,10000,1888545.00
2026-10-07,10000,1873055.00
2026-10-08,10000,1877576.00
2026-10-09,10000,1913519.00
2026-10-12,10000,1938202.00
2026-10-13,10000,1960188.00
2026-10-14,10000,1976736.00
2026-10-15,8222,1638980.88
2026-10-16,10000,2020080.00
2026-10-19,10000,1993506.00
2026-10-20,10000,2015686.00
2026-10-21,10000,2058571.00
2026-10-22,2848,590704.82
2026-10-23,10000,2134734.00
2026-10-26,10000,2148032.00
2026-10-27,10000,2140349.00
2026-10-28,10000,2119346.00
2026-10-29,10000,2093269.00
2026-10-30,10000,2124310.00
2026-11-02,10000,2095977.00
2026-11-03,429395,87766835.12
2026-11-04,6017,1266715.69
2026-11-05,10000,2176284.00
2026-11-06,10000,2102437.00
2026-11-09,10000,2136296.00
2026-11-10,10000,2106190.00
2026-11-11,10000,2102819.00
2026-11-12,10000,2106310.00
2026-11-13,10000,2135620.00
2026-11-16,10000,2134827.00
2026-11-17,419163,84955663.43
2026-11-18,495000,97994358.00
2026-11-19,506700,95396561.01
2026-11-20,507300,93339750.36
2026-11-23,10000,1848024.00
2026-11-24,10000,1869462.00
2026-11-25,10000,1895339.00
2026-11-26,10000,1930962.00
2026-11-27,10000,1941595.00
'@ | ConvertFrom-Csv
$fy25Shares = [decimal]7581111
$fy25Average = [decimal]250.90
# Beginning treasury stock and reissues from H1 2026, Note E.2. Latest dilution from Q3 2026 EPS footnote.
$issuedShares = [decimal]1228504232
$treasuryStart = [decimal]60900000
$reportedReissues = [decimal]3000000
$quarterDilution = [decimal]7000000
$cash = [decimal]9364
$netLiquidity = [decimal]2213
$commercialPaper = [decimal]500
$bonds = [ordered]@{'2027'=1000; '2028'=1800; '2029'=1650; '2030'=500; '2031'=2100; '2033'=1000}
$unusedRevolver = [decimal]3000
$unusedUncommitted = [decimal]1150
$ttmEbit = [decimal]10654
$ttmCashInterest = [decimal]511
$equity = @([decimal]45806, [decimal]45073)
$debt = @([decimal]9385, [decimal]6150)
$liquidity = @([decimal]11080, [decimal]9531)
$fy25Ebit = [decimal]9617
$fy25Teradata = [decimal]387
$fy25Restructuring = [decimal]3
$cashTaxRate = [decimal]0.28

$secondShares = [decimal]0
$secondCost = [decimal]0
$postQ3Shares = [decimal]0
foreach ($trade in $trades) {
    $secondShares += [decimal]$trade.Shares
    $secondCost += [decimal]$trade.Cost
    if ($trade.Date -gt '2026-09-30') { $postQ3Shares += [decimal]$trade.Shares }
}
if ($secondShares -ne $issuerSecondShares) { throw "Second-tranche shares sum to $secondShares" }
$buybacks = $firstShares + $secondShares
$cost = $firstCost + $secondCost
$basic = $issuedShares - $treasuryStart - $buybacks + $reportedReissues
'FY25 repurchased {0:N0} at USD {1:N2} [EUR {2:N2}] per share' -f $fy25Shares, ($fy25Average * $fx), $fy25Average
'2026 repurchased {0:N0} at USD {1:N2} [EUR {2:N2}] per share for USD {3:N2}m [EUR {4:N2}m]' -f $buybacks, ($cost / $buybacks * $fx), ($cost / $buybacks), ($cost * $fx / 1000000), ($cost / 1000000)
'First tranche average USD {0:N2}; second tranche average USD {1:N2}; known post-Q3 buybacks {2:N0}' -f ($firstCost / $firstShares * $fx), ($secondCost / $secondShares * $fx), $postQ3Shares
'Known-transaction basic share proxy {0:N2}m; diluted ADS proxy {1:N2}m' -f ($basic / 1000000), (($basic + $quarterDilution) / 1000000)
$listedDebt = $commercialPaper
foreach ($bond in $bonds.GetEnumerator()) {
    $listedDebt += $bond.Value
    '{0} bonds: USD {1:N1}m [EUR {2:N0}m]' -f $bond.Key, ([decimal]$bond.Value * $fx), $bond.Value
}
'Listed debt USD {0:N1}m [EUR {1:N0}m], including CP' -f ($listedDebt * $fx), $listedDebt
'Cash USD {0:N1}m; reported net liquidity USD {1:N1}m; committed lines USD {2:N1}m; uncommitted USD {3:N1}m' -f ($cash * $fx), ($netLiquidity * $fx), ($unusedRevolver * $fx), ($unusedUncommitted * $fx)
'Gross cash interest coverage {0:N2}x' -f ($ttmEbit / $ttmCashInterest)
$capital = ($equity[0] + $debt[0] - $liquidity[0] + $equity[1] + $debt[1] - $liquidity[1]) / 2
$nopat = ($fy25Ebit + $fy25Teradata + $fy25Restructuring) * (1 - $cashTaxRate)
'Normalized FY25 ROIC proxy {0:P1}; NOPAT USD {1:N1}m; average invested capital USD {2:N1}m' -f ($nopat / $capital), ($nopat * $fx), ($capital * $fx)

