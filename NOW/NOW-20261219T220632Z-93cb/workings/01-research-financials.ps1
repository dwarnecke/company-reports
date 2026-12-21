$ErrorActionPreference = 'Stop'

# ServiceNow filings, USD millions unless noted. Columns: FY25, FY24, FY23, 9M26, 9M25.
$rows = [ordered]@{
    'Revenue' = @(13278,10984,8971,11863,9710)
    'Subscription revenue' = @(12883,10646,8680,11536,9417)
    'Services revenue' = @(395,338,291,327,293)
    'Operating income' = @(1824,1364,762,1050,1381)
    'Net income' = @(1748,1425,1731,1044,1347)
    'D&A' = @(738,564,562,1055,526)
    'Cash capex' = @(868,852,694,346,630)
    'Expensed SBC' = @(1955,1746,1604,1846,1461)
    'Cash flow SBC addback' = @(1955,1746,1604,1829,1461)
    'Acquisitions, net cash' = @(1084,113,279,9167,215)
    'Purchased intangibles' = @(43,40,3,0,43)
    'Strategic investment purchases' = @(1056,181,75,191,1020)
    'Expensed R&D' = @(2960,2543,2124,2694,2187)
    'Operating cash flow' = @(5444,4267,3398,3096,3206)
    'Commission amortization' = @(621,550,459,519,454)
    'Deferred commission additions' = @(758,713,717,589,462)
    'Cash impact of receivables' = @(-312,-254,-300,442,740)
    'Cash impact of other operating assets' = @(-384,-332,-203,-221,-199)
    'Cash impact of payables' = @(55,-52,-142,81,48)
    'Cash impact of deferred revenue' = @(1179,1179,1085,-845,-713)
    'Cash impact of accruals and other liabilities' = @(249,107,176,-122,-211)
    'Buyback cash' = @(1840,696,538,2225,1243)
}
$debtFace = [decimal]7600
$cashAndSecurities = [decimal]2393 + 2214 + 2354
$q3Basic = [decimal]1034.942
$q3Diluted = [decimal]1043.011
$endingBasic = [decimal]1037.917
$priorEndingBasic = [decimal]1047.278
$q3Interest = [decimal]81
$nineMonthInterest = [decimal]153
$priorNineMonthInterest = [decimal]18
$fy25Interest = [decimal]23

$normalization = [ordered]@{
    'Purchased intangible amortization' = @(120,94,85,494,79)
    'Combination and related expenses' = @(109,33,38,153,44)
    'Severance' = @(74,0,0,167,53)
    'Asset impairment' = @(30,0,0,0,30)
    'Legal settlements' = @(0,17,0,0,0)
    'Contract termination' = @(37,0,0,0,0)
}
$subscriptionCost = @(2569,1942,1606,2904,1852)
$servicesCost = @(414,345,315,416,297)
$annualBuybackShares = @([decimal]10.3, [decimal]4.0, [decimal]4.5)
$ytdBuybackShares = [decimal]20.1
$openMarketSharesYtd = [decimal]1.6
$openMarketSpendYtd = [decimal]225
$fixedDebtPrincipals = @(1500,750,600,650,1250,750)
$fixedDebtCoupons = @([decimal]0.014,[decimal]0.0425,[decimal]0.047,[decimal]0.0505,[decimal]0.054,[decimal]0.063)
$commercialPaper = [decimal]2100
$commercialPaperRate = [decimal]0.0405
$cloudCommitments = @(262,432,606,737,2800)
$taxReleaseFY23 = [decimal]1050

if (([decimal]'1.1' * [decimal]'1.1') -ne [decimal]'1.21') { throw 'Decimal multiplication check failed.' }

$results = [ordered]@{}
foreach ($name in $rows.Keys) {
    $fy25, $fy24, $fy23, $current, $prior = [decimal[]]$rows[$name]
    $results[$name] = @(($fy25 + $current - $prior), $fy25, $fy24, $fy23)
}

$workingCapitalRows = @(
    'Cash impact of receivables',
    'Cash impact of other operating assets',
    'Cash impact of payables',
    'Cash impact of deferred revenue',
    'Cash impact of accruals and other liabilities'
)
for ($i = 0; $i -lt 4; $i++) {
    $wcInvestment = [decimal]0
    foreach ($name in $workingCapitalRows) {
        $wcInvestment -= $results[$name][$i]
    }
    $netCommissionInvestment = $results['Deferred commission additions'][$i] - $results['Commission amortization'][$i]
    [pscustomobject]@{
        WorkingCapitalInvestmentExCommissions = $wcInvestment
        NetCommissionInvestment = $netCommissionInvestment
        EconomicWorkingCapitalInvestment = $wcInvestment + $netCommissionInvestment
        GrossCashWorkingCapitalInvestment = $wcInvestment + $results['Deferred commission additions'][$i]
        OperatingMarginPct = [decimal]100 * $results['Operating income'][$i] / $results['Revenue'][$i]
        OperatingCashLessCapexAndSbcAddback = $results['Operating cash flow'][$i] - $results['Cash capex'][$i] - $results['Cash flow SBC addback'][$i]
    } | Format-List
}

foreach ($name in $results.Keys) { Write-Output ('{0}: {1}' -f $name, ($results[$name] -join ' | ')) }
$ttmInterest = $fy25Interest + $nineMonthInterest - $priorNineMonthInterest
Write-Output ('TTM interest and coverage: {0} / {1:N2}x' -f $ttmInterest, ($results['Operating income'][0] / $ttmInterest))
Write-Output ('Run-rate EBIT interest coverage (Q3 x 4 interest): {0:N2}x' -f ($results['Operating income'][0] / (4 * $q3Interest)))
Write-Output ('Gross cash and securities / net debt face: {0} / {1}' -f $cashAndSecurities, ($debtFace - $cashAndSecurities))
Write-Output ('Estimated point-in-time diluted shares, millions: {0}' -f ($endingBasic + $q3Diluted - $q3Basic))
Write-Output ('2026 YTD change in common shares, percent: {0:N2}' -f (100 * ($endingBasic / $priorEndingBasic - 1)))
Write-Output ('FY25 incremental GAAP operating income / sales growth since FY23: {0:P2}' -f (([decimal]1824 - 762) / ([decimal]13278 - 8971)))



$ttmSubCost = [decimal]$subscriptionCost[0] + $subscriptionCost[3] - $subscriptionCost[4]
$ttmServicesCost = [decimal]$servicesCost[0] + $servicesCost[3] - $servicesCost[4]
Write-Output ('TTM subscription and services margins: {0:P1} / {1:P1}' -f (1 - $ttmSubCost/$results['Subscription revenue'][0]), (1 - $ttmServicesCost/$results['Services revenue'][0]))
Write-Output ('FY25 and FY24 subscription gross profit: {0} / {1}' -f ($rows['Subscription revenue'][0]-$subscriptionCost[0]), ($rows['Subscription revenue'][1]-$subscriptionCost[1]))
Write-Output ('FY25 and FY24 services gross profit: {0} / {1}' -f ($rows['Services revenue'][0]-$servicesCost[0]), ($rows['Services revenue'][1]-$servicesCost[1]))
$ttmPreSelectedAdjustments = $results['Operating income'][0]
foreach ($name in $normalization.Keys) {
    $fy25, $fy24, $fy23, $current, $prior = [decimal[]]$normalization[$name]
    $ttmLine = $fy25 + $current - $prior
    $ttmPreSelectedAdjustments += $ttmLine
    Write-Output ('TTM normalization, {0}: {1}' -f $name, $ttmLine)
}
Write-Output ('TTM EBIT before selected adjustments, retaining SBC: {0}' -f $ttmPreSelectedAdjustments)
Write-Output ('FY23 net income less allowance release: {0}' -f ($results['Net income'][3]-$taxReleaseFY23))
for ($i = 0; $i -lt 3; $i++) {
    Write-Output ('FY{0} approximate average buyback price, split adjusted: {1:N2}' -f (25-$i), ($rows['Buyback cash'][$i]/$annualBuybackShares[$i]))
}
Write-Output ('YTD 2026 approximate total and open market average buyback prices: {0:N2} / {1:N2}' -f ($rows['Buyback cash'][3]/$ytdBuybackShares), ($openMarketSpendYtd/$openMarketSharesYtd))
$couponRunRate = $commercialPaper * $commercialPaperRate
for ($i = 0; $i -lt $fixedDebtPrincipals.Count; $i++) { $couponRunRate += $fixedDebtPrincipals[$i] * $fixedDebtCoupons[$i] }
$contractedCloud = [decimal]0
foreach ($payment in $cloudCommitments) { $contractedCloud += $payment }
Write-Output ('Annualized note coupon plus commercial paper interest: {0:N1}m. Cloud provider commitments: {1}m.' -f $couponRunRate, $contractedCloud)
