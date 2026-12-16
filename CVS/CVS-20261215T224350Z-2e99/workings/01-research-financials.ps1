$ErrorActionPreference = 'Stop'

# CVS 2025 10-K pp. 93, 96-97 and MD&A pp. 68-70
# CVS Q3 2026 10-Q pp. 3, 5-6, 42-44. All inputs USD millions except shares.
# Columns are FY25, FY24, FY23, nine months 2026, nine months 2025.
$series = [ordered]@{
    'Revenue' = @(402067,372809,357776,314921,296374)
    'GAAP operating income' = @(4660,8516,13743,12949,2548)
    'Adjusted operating income' = @(14443,11976,17534,14501,11846)
    'Net income' = @(1728,4586,8368,8123,-1195)
    'Net income attributable to CVS' = @(1768,4614,8344,8094,-1175)
    'Interest expense' = @(3119,2958,2658,2278,2332)
    'D&A' = @(4606,4597,4366,3373,3459)
    'Acquired intangible amortization' = @(1976,2025,1905,1298,1493)
    'Stock-based compensation' = @(535,540,588,610,400)
    'Gross capex' = @(2832,2781,3031,2357,2048)
    'Cash acquisitions' = @(436,95,16612,15,429)
    'Investment purchases' = @(15012,15191,9043,13592,11045)
    'Investment proceeds' = @(12383,10353,7729,10382,9640)
    'Cash flow from operations' = @(10639,9107,13426,15318,7249)
}
# Cash-flow statement signs are preserved here. The output uses positive for investment.
$receivables = @(-3498,-1301,-6260,-2254,-7537)
$inventory = @(-1267,-102,1233,1006,-982)
$payables = @(3855,2335,3618,409,5052)
$otherAssets = @(-2593,-38,-510,532,-588)
$insurancePayables = @(16,2757,394,1053,734)
$otherLiabilities = @(2013,-3542,1540,2810,2868)
$debtCurrent = [decimal]3457
$debtNonCurrent = [decimal]57223
$cash = [decimal]11738
$sharesBasic = [decimal]1279.474188
$latestQuarterIncrementalShares = [decimal]9
$buybackCash = @(3023,2012)
$sharesRepurchased = @(39.7,22.8)

[decimal]$growthFactor = 1.10
if ($growthFactor * $growthFactor -ne [decimal]1.21) { throw 'Decimal check failed' }
'Decimal check: 100 / 1.10 / 1.10 = {0:N6}' -f ([decimal]100 / ($growthFactor * $growthFactor))

$series['Core WC investment'] = @(0..4 | ForEach-Object {
    -([decimal]$receivables[$_] + $inventory[$_] + $payables[$_])
})
$series['Broad operating working capital investment'] = @(0..4 | ForEach-Object {
    $series['Core WC investment'][$_] - $otherAssets[$_] - $insurancePayables[$_] - $otherLiabilities[$_]
})
$series['Net portfolio investment'] = @(0..4 | ForEach-Object {
    [decimal]$series['Investment purchases'][$_] - $series['Investment proceeds'][$_]
})
$series['Cash flow from operations less gross capex'] = @(0..4 | ForEach-Object {
    [decimal]$series['Cash flow from operations'][$_] - $series['Gross capex'][$_]
})
$results = foreach ($line in $series.Keys) {
    $values = $series[$line]
    [pscustomobject]@{
        Line = $line
        TTM = [decimal]$values[0] + $values[3] - $values[4]
        FY25 = $values[0]
        FY24 = $values[1]
        FY23 = $values[2]
        YTD26 = $values[3]
        YTD25 = $values[4]
    }
}
$results | Format-Table -AutoSize
$ttmOperating = ($results | Where-Object Line -eq 'GAAP operating income').TTM
$ttmInterest = ($results | Where-Object Line -eq 'Interest expense').TTM
$ttmAdjusted = ($results | Where-Object Line -eq 'Adjusted operating income').TTM
'Debt carrying value = {0}; less all consolidated cash = {1}' -f ($debtCurrent+$debtNonCurrent), ($debtCurrent+$debtNonCurrent-$cash)
'TTM GAAP and adjusted interest coverage = {0:N2}x and {1:N2}x' -f ($ttmOperating/$ttmInterest), ($ttmAdjusted/$ttmInterest)
'Point-in-time diluted share proxy (millions) = {0}' -f ($sharesBasic+$latestQuarterIncrementalShares)
'Cash per share repurchased in FY24/FY23 = {0:N2} / {1:N2}' -f ([decimal]$buybackCash[0]/[decimal]$sharesRepurchased[0]), ([decimal]$buybackCash[1]/[decimal]$sharesRepurchased[1])

# FY25 Form 10-K, segment operating metrics and Note 15 statutory financial data.
$statutoryIncome = @(3707,-1185)
$statutorySurplus = @(23505,20085,16961)
$fy25PharmacySales = [decimal]115510
$fy25PharmacyProfit = [decimal]6040
$fy25PharmacyFills = [decimal]'1808.8'
$fy25PBMChannelSales = [decimal]101775 + 79334
$fy25HealthServicesProfit = [decimal]7151
$fy25PBMClaims = [decimal]'1900.7'
'Statutory ROE FY25/FY24 = {0:P1} / {1:P1}' -f ([decimal]$statutoryIncome[0]/(([decimal]$statutorySurplus[0]+$statutorySurplus[1])/2)), ([decimal]$statutoryIncome[1]/(([decimal]$statutorySurplus[1]+$statutorySurplus[2])/2))
'FY25 retail pharmacy revenue per fill and segment profit per fill = {0:N2} / {1:N2}' -f ($fy25PharmacySales/$fy25PharmacyFills), ($fy25PharmacyProfit/$fy25PharmacyFills)
'FY25 PBM channel sales per claim and segment profit per claim = {0:N2} / {1:N2}' -f ($fy25PBMChannelSales/$fy25PBMClaims), ($fy25HealthServicesProfit/$fy25PBMClaims)
'FY25 GAAP interest coverage = {0:N2}x' -f ([decimal]$series['GAAP operating income'][0]/$series['Interest expense'][0])


