$ErrorActionPreference = 'Stop'
# USD millions unless a share count or per-share figure. Q3 2026 10-Q Items 2-3,
# Notes 2, 6, 8, 9 and 14, FY2025 10-K and Cox and A/N Schedules 13D/A.
$fixedMaturities = @(0,2000,5874,6903,6550,73557)
$floatingMaturities = @(75,305,642,280,10038,2350)
$maturityLabels = @(2026,2027,2028,2029,2030,'Thereafter')
$basicShares = [decimal]114454220
$employeeProxy = [decimal]1217542
$advanceNewhouse = [decimal]15511283
$coxCommon = [decimal]33586045
$preferredFace = [decimal]6000
$conversionPrice = [decimal]'477.41'
$preferredDividendRate = [decimal]'0.06875'
$buybacks = @(@('FY23',3127,7879962),@('FY24',1157,3709465),@('FY25',5033,16067725),@('9M26',1820,8424447))
$allBuybackCost = [decimal]80600
$allBuybackSharesMillion = [decimal]'188.1'
$reportedEbit = [decimal]6006
$impairment = [decimal]6326
$reportedEbitda = [decimal]22720
$netInterest = [decimal]5143
$fy25Ebit = [decimal]12908
$capitalFY24 = [decimal]1799 + 92134 + 19707 - 459
$capitalFY25 = [decimal]750 + 94006 + 20519 - 477
$taxAssumption = [decimal]'0.25'
$proFormaNineMonthSales = [decimal]49720
$proFormaPriorNineMonthSales = [decimal]50615
$proFormaFY25Sales = [decimal]67359
$proFormaFY25Ebit = [decimal]9551
$coxFY25Impairment = [decimal]5604
$internetRevenueQ3 = [decimal]7097
$mobileRevenueQ3 = [decimal]1158
$resInternetQ3Millions = @([decimal]'32.517',[decimal]'32.289')
$resMobileQ3Millions = @([decimal]'12.503',[decimal]'12.992')
$videoAccountsFY25 = @([decimal]'12.892',[decimal]'12.605')
$programmingFY25 = [decimal]8822
$ruralSpend = [decimal]7700
$ruralPassingsMillions = [decimal]'1.3'

if ([decimal]121 / ([decimal]'1.10' * [decimal]'1.10') -ne 100) { throw 'Known decimal calculation failed.' }
$principalTotal = [decimal]0
for ($i=0; $i -lt $fixedMaturities.Count; $i++) {
    $principal = [decimal]$fixedMaturities[$i] + [decimal]$floatingMaturities[$i]
    $principalTotal += $principal
    'Debt maturity {0}: {1:N0}' -f $maturityLabels[$i], $principal
}
'Principal total: {0:N0}' -f $principalTotal
$commonEquivalent = $basicShares + $employeeProxy + $advanceNewhouse + $coxCommon
'Estimated diluted parent shares: {0:N0}' -f ($basicShares + $employeeProxy)
'Estimated common equivalents: {0:N0}' -f $commonEquivalent
'Estimated common equivalents if Cox preferred converts: {0:N0}' -f ($commonEquivalent + $preferredFace * 1000000 / $conversionPrice)
'Annual Cox preferred distributions, USD millions: {0:N1}' -f ($preferredFace * $preferredDividendRate)
foreach ($repurchase in $buybacks) {
    'Average repurchase price {0}: {1:N2}' -f $repurchase[0], ([decimal]$repurchase[1]*1000000/[decimal]$repurchase[2])
}
'Buyback program average paid: {0:N2}' -f ($allBuybackCost/$allBuybackSharesMillion)
'Reported and impairment-adjusted EBIT coverage, and adjusted EBITDA coverage: {0:N2}, {1:N2}, {2:N2}' -f ($reportedEbit/$netInterest), (($reportedEbit+$impairment)/$netInterest), ($reportedEbitda/$netInterest)
'FY25 book return on average capital: {0:P2}' -f ($fy25Ebit*(1-$taxAssumption)/(($capitalFY24+$capitalFY25)/2))
'Pro forma annualized revenue, USD millions: {0:N0}' -f ($proFormaNineMonthSales*4/3)
'Combined trailing comparator, USD millions: {0:N0}' -f ($proFormaFY25Sales+$proFormaNineMonthSales-$proFormaPriorNineMonthSales)
'Combined FY25 EBIT before Cox impairment, USD millions: {0:N0}' -f ($proFormaFY25Ebit+$coxFY25Impairment)
'Internet and mobile monthly yield proxies: {0:N2}, {1:N2}' -f ($internetRevenueQ3/((($resInternetQ3Millions[0]+$resInternetQ3Millions[1])/2)*3)), ($mobileRevenueQ3/((($resMobileQ3Millions[0]+$resMobileQ3Millions[1])/2)*3))
'Monthly programming cost per video account proxy: {0:N2}' -f ($programmingFY25/((($videoAccountsFY25[0]+$videoAccountsFY25[1])/2)*12))
'Gross cumulative rural capex per activated passing: {0:N0}' -f ($ruralSpend/$ruralPassingsMillions)

