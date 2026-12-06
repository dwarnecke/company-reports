$ErrorActionPreference = 'Stop'

# USD millions and millions of common-share units. Sep26 10-Q cover, Notes 7-11,
# FY25 10-K, and QXO July 2026 investor Q&A, Exhibit 99.2.
$basic = [decimal]1039.958653
$prefunded = [decimal]42
$seriesA = [decimal]219
$seriesBMinimum = [decimal]28.4
$seriesBMaximum = [decimal]34.8
$seriesC = [decimal]129
$optionsAndAwards = [decimal]33.4
$investorWarrants = [decimal]219
$cash = [decimal]528
$debt = [decimal]9100
$termLoan = [decimal]3850
$note2031 = [decimal]1500
$note2032 = [decimal]2250
$note2034 = [decimal]1500
$termLoanRate = [decimal]0.059
$note2031Rate = [decimal]0.065
$note2032Rate = [decimal]0.0675
$note2034Rate = [decimal]0.06875
$fy25CombinedEbitda = [decimal]2129.6
$thirdQuarterEbit = [decimal]2
$thirdQuarterInterest = [decimal]170
$thirdQuarterAdjustedEbitda = [decimal]557
$seriesADividends = [decimal]1000 * [decimal]0.09
$seriesBDividends = [decimal]575 * [decimal]0.055
$seriesCDividends = [decimal]3000 * [decimal]0.0475
$beaconPrice = [decimal]10556.5
$beaconEbitda = [decimal]930.2
$kodiakPrice = [decimal]2225
$kodiakEbitda = [decimal]204.7
$topBuildPrice = [decimal]14355
$topBuildEbitda = [decimal]1141.9
$quarterSales = [decimal]4895
$quarterGrossProfit = [decimal]1380
$customers = [decimal]194000
$locations = [decimal]1150

$baseEconomic = $basic + $prefunded
$grossBeforeB = $baseEconomic + $seriesA + $seriesC + $optionsAndAwards + $investorWarrants
$runRateInterest = $termLoan * $termLoanRate + $note2031 * $note2031Rate +
    $note2032 * $note2032Rate + $note2034 * $note2034Rate
$preferredDividends = $seriesADividends + $seriesBDividends + $seriesCDividends
'Common plus pre-funded: {0:n3}m; gross fully converted/exercised {1:n3}m to {2:n3}m' -f $baseEconomic, ($grossBeforeB + $seriesBMinimum), ($grossBeforeB + $seriesBMaximum)
'Net funded debt {0:n0}m; annualized coupon {1:n1}m; preferred dividends {2:n1}m' -f ($debt - $cash), $runRateInterest, $preferredDividends
'Q3 EBIT/gross interest {0:n2}x; Q3 adjusted EBITDA/gross interest {1:n2}x' -f ($thirdQuarterEbit / $thirdQuarterInterest), ($thirdQuarterAdjustedEbitda / $thirdQuarterInterest)
'Historical combined adjusted EBITDA / annualized coupon {0:n2}x; incl. preferred dividend {1:n2}x' -f ($fy25CombinedEbitda / $runRateInterest), ($fy25CombinedEbitda / ($runRateInterest + $preferredDividends))
'Headline EBITDA / filed net acquisition price, Beacon {0:p1}, Kodiak {1:p1}, TopBuild {2:p1}' -f ($beaconEbitda / $beaconPrice), ($kodiakEbitda / $kodiakPrice), ($topBuildEbitda / $topBuildPrice)
'Sales and gross profit per customer Q3, USD {0:n0} and {1:n0}; sales per site {2:n2}m' -f ($quarterSales * 1000000 / $customers), ($quarterGrossProfit * 1000000 / $customers), ($quarterSales / $locations)
