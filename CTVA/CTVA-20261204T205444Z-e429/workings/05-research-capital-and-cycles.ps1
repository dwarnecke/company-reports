$ErrorActionPreference = 'Stop'

# USD millions, except shares in millions and AgbioInvestor market in USD billions.
$marketEarly = [decimal[]](61.8, 55.8)
$marketRecent = [decimal[]](74.806, 70.061, 68.825)
$marketGlyphosate = [decimal[]](43.187, 40.147)
$dowSales = [decimal[]](7290, 6381, 6174)
$dowEbitda = [decimal[]](962, 1432, 806)
$dowAdjustedEbitda = [decimal[]](962, 859, 976)
$dowDa = [decimal[]](208, 195, 186)
$dowCapex = [decimal[]](383, 308, 223)
$cashSpend = [decimal[]](750, 1000, 1071, 500)
$sharesBought = [decimal[]](14.124, 17.909, 16.133, 6.285)
$shareBaseline = [decimal]713.419
$shareCurrent = [decimal]667.323
$historicalEquity = [decimal[]](9795, 11435)
$historicalDebt = [decimal[]](2688, 2468)
$historicalCash = [decimal[]](2569, 3693)
$normalized2025Ebit = [decimal]1077
$historicalCashTax = [decimal]0.25
$operatingEbit9m26PF = [decimal]547
$interest9m26PF = [decimal]85

if (([decimal]200 / [decimal]100 - [decimal]1) -ne [decimal]1) { throw 'Ratio check failed' }

'Recent industry peak to 2024/2025: {0:P1}, {1:P1}' -f (($marketRecent[1] / $marketRecent[0]) - 1), (($marketRecent[2] / $marketRecent[0]) - 1)
'Earlier industry peak to trough: {0:P1}' -f (($marketEarly[1] / $marketEarly[0]) - 1)
'2008 to 2009 glyphosate-led industry contraction: {0:P1}' -f (($marketGlyphosate[1] / $marketGlyphosate[0]) - 1)
$rawTotal = [decimal]0
$adjustedTotal = [decimal]0
for ($i = 0; $i -lt $dowSales.Length; $i++) {
    $rawMargin = ($dowEbitda[$i] - $dowDa[$i]) / $dowSales[$i]
    $adjustedMargin = ($dowAdjustedEbitda[$i] - $dowDa[$i]) / $dowSales[$i]
    $rawTotal += $rawMargin
    $adjustedTotal += $adjustedMargin
    'Dow proxy {0}: operating margin {1:P2}, adjusted operating margin {2:P2}, capex {3}' -f (2014 + $i), $rawMargin, $adjustedMargin, $dowCapex[$i]
}
'Dow proxy average raw and adjusted margin: {0:P2}, {1:P2}' -f ($rawTotal / 3), ($adjustedTotal / 3)
'Net share count change: {0:P2}' -f (($shareCurrent / $shareBaseline) - 1)
for ($i = 0; $i -lt $cashSpend.Length; $i++) {
    'Average buyback dollars/share {0}: {1:N2}' -f (2023 + $i), ($cashSpend[$i] / $sharesBought[$i])
}
$capital2024 = $historicalEquity[0] + $historicalDebt[0] - $historicalCash[0]
$capital2025 = $historicalEquity[1] + $historicalDebt[1] - $historicalCash[1]
$averageCapital = ($capital2024 + $capital2025) / 2
'FY25 reported-capital ROIC proxy: {0:P2} on average invested capital {1:N1}' -f (($normalized2025Ebit * (1 - $historicalCashTax)) / $averageCapital), $averageCapital
'9M26 pro forma EBIT / interest: {0:N2}x' -f ($operatingEbit9m26PF / $interest9m26PF)
