$ErrorActionPreference = 'Stop'
$runShares = 11.991189
$q3Sales = 112.543
$q3Pretax = 4.563
$q3NetInterestIncome = .032
$q3PriorSales = 122.693
$yearPriorSales = 529.812
$yearSalesRange = @(475.0,490.0)
$yearPretaxRange = @(45.0,53.0)
$refund = 13.2
$ytdPretax = 40.074
$fy26PriorDayShare = .33
$historicalQ4CashAfterCapex = 12.118
$undervaluableEquity = 658.25
$argusForecastNI = 39.4
$argusMultiple = 10.0
$penmarkValue = 18.45
$penmarkModelMarketCap = 215.5
$penmarkReferencePrice = 17.81
$penmarkCash = 4.0
$cleanYear = ($yearPretaxRange | Measure-Object -Average).Average - $refund
$cleanYtd = $ytdPretax - $refund
'Q3 calculated EBIT {0:F3}; margin {1:P2}; Q3 sales change {2:P2}' -f ($q3Pretax-$q3NetInterestIncome),(($q3Pretax-$q3NetInterestIncome)/$q3Sales),($q3Sales/$q3PriorSales-1)
'Clean FY26 pretax midpoint {0:F3}; clean YTD {1:F3}; residual fourth quarter {2:F3}; P1 contribution {3:F3}' -f $cleanYear,$cleanYtd,($cleanYear-$cleanYtd),(($cleanYear-$cleanYtd)*$fy26PriorDayShare)
'Guided revenue midpoint change {0:P2}' -f ((($yearSalesRange | Measure-Object -Average).Average)/$yearPriorSales-1)
'Undervaluable fixed-share comparison {0:F2}; Argus fixed-share comparison {1:F2}; Penmark implied shares {2:F3} million and fixed-share no-surplus comparison {3:F2}' -f ($undervaluableEquity/$runShares),($argusMultiple*$argusForecastNI/$runShares),($penmarkModelMarketCap/$penmarkReferencePrice),(($penmarkValue*($penmarkModelMarketCap/$penmarkReferencePrice)-$penmarkCash)/$runShares)
