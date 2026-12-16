# Filed inputs in USD thousands. Order: FY2019, FY2020, FY2021, FY2022, FY2023, FY2024, FY2025, 9M25, 9M26.
# Source: LADR FY2021, FY2022, FY2025 Forms 10-K and 3Q26 Form 10-Q, income and cash flow statements.
$inputs = [ordered]@{
    GrossInterest = 330235,239849,176099,293520,407284,358625,266894,198829,232871
    PropertyRevenue = 106366,100248,101564,108269,96950,98681,99308,74214,88854
    LoanSalesNet = 54758,-1571,8398,-2511,-523,30,4716,4700,-110
    FeeOther = 24403,12654,11190,15020,8931,18700,14995,11952,-557
    AllInterestExpense = 204353,227474,182949,195602,245097,221537,174917,129180,164225
    Pretax = 139647,-19247,57821,170214,104745,110895,67188,51670,86814
    PropertyGainNet = 42,32102,55766,115998,8808,25277,3807,3807,65627
    DebtGain = -1070,22250,0,685,10718,188,151,151,79
    NetIncome = 137001,-9458,56893,165305,100501,107447,63695,47834,83049
    CommonIncome = 122645,-14445,56522,142217,101125,108255,64182,48293,83057
    DA = 38511,39079,37801,32673,29914,32327,31995,23617,26309
    SBC = 21777,42728,15300,31584,18577,18829,20329,17260,21525
    PropertyCapex = 7592,6103,4873,6949,4374,6497,8342,1986,2811
    AccruedInterestCF = 5556,4895,649,-11294,706,11297,-2955,-1549,-4468
    OtherAssetsCF = 1502,-8778,5758,4425,9081,-608,-3131,-1594,-3474
    AccruedLiabilitiesCF = -13192,-33363,-5015,36959,24647,-20264,-13290,-35064,-19175
    HFIOrigination = 1452049,353662,2309888,1234765,68415,195232,1294976,888703,1234639
    HFIPurchase = 0,0,63600,0,0,0,0,0,0
    HFIPrincipalAndSales = 1639101,1162196,1150171,909766,738464,1626554,710985,604058,419422
    SecuritiesPurchases = 1645640,440612,247022,96173,143953,898042,1949687,1480218,979348
    SecuritiesPrincipalAndSales = 1359584,1085927,609677,195578,254078,312188,947719,683079,895748
    PropertyPurchases = 20235,7440,20452,0,0,0,0,0,0
    PropertySaleProceeds = 12123,67104,190870,310527,13391,102285,13079,13079,166309
    VentureFunding = 56337,0,0,0,0,13125,25961,0,10030
    CFO = 183207,111943,79739,106710,180604,133921,87019,41656,42314
}
$labels = 'FY19','FY20','FY21','FY22','FY23','FY24','FY25','9M25','9M26'
$segmentRevenue = @(
    @{ Segment='Loans'; FY25=152303,4716,8860; FY24=247432,2700,19003; Pretax=151206; Removed=0 }
    @{ Segment='Securities'; FY25=99689,6069; FY24=43069,-655; Pretax=93959; Removed=0 }
    @{ Segment='Real estate'; FY25=264,99308,66; FY24=352,98681,52; Pretax=4064; Removed=3807 }
    @{ Segment='Corporate and other'; FY25=14638; FY24=67772,-2670,300; Pretax=-182041; Removed=151 }
)
$repurchaseShares = 477536,844557,11431,420139,371211,62273,808430
$repurchaseCost = 4945,8470,117,4199,3736,614,7555
$sharesOctober = 125992003
$unvestedSeptember = 2610928
$quarterlyTreasuryMethodIncrement = 786271
$commonEquityDec24 = 1535030d
$commonEquityDec25 = 1483926d
$commonEquitySep26 = 1463135d
$exampleLoan = 30d
$newLoanYield = .076d
$corporateRevolverCost = .0512d
$securitiesYield = .055d
$securitiesRepoCost = .0435d
$portfolioLoanRevenueYield = .073d
$fy25PropertyRevenue = 99.308d
$fy25PropertyExpense = 40.475d
$ltmDistributableEarnings = 124.9d
$jacksonvilleDistributableGain = 31d
$quarterDistributableEarnings = 44.7d
$quarterDistributions = .23d
$quarterDilutedSharesMillions = 124.885210d

if ([decimal]0.1 + [decimal]0.2 -ne [decimal]0.3) { throw 'Decimal check failed.' }
if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21) { throw 'Repeated multiplication check failed.' }

$historical = [ordered]@{}
for ($i = 0; $i -lt $labels.Count; $i++) {
    $period = [ordered]@{}
    foreach ($key in $inputs.Keys) { $period[$key] = [decimal]$inputs[$key][$i] }
    $historical[$labels[$i]] = $period
}
$historical['LTM'] = [ordered]@{}
foreach ($key in $inputs.Keys) {
    $historical['LTM'][$key] = $historical['FY25'][$key] + $historical['9M26'][$key] - $historical['9M25'][$key]
}

foreach ($label in $historical.Keys) {
    $p = $historical[$label]
    $p['Revenue'] = $p.GrossInterest + $p.PropertyRevenue + $p.LoanSalesNet + $p.FeeOther
    $p['OperatingProxy'] = $p.Pretax - $p.PropertyGainNet - $p.DebtGain
    $p['WorkingCapitalInvestment'] = -($p.AccruedInterestCF + $p.OtherAssetsCF + $p.AccruedLiabilitiesCF)
    $p['NetLoanInvestment'] = $p.HFIOrigination + $p.HFIPurchase - $p.HFIPrincipalAndSales
    $p['NetSecuritiesInvestment'] = $p.SecuritiesPurchases - $p.SecuritiesPrincipalAndSales
    $p['OperatingMarginPct'] = 100d * $p.OperatingProxy / $p.Revenue
    $p['InterestCoverage'] = ($p.OperatingProxy + $p.AllInterestExpense) / $p.AllInterestExpense
}

$display = 'LTM','FY25','FY24','FY23','FY22','FY21','FY20','FY19'
foreach ($key in $historical['FY25'].Keys) {
    $values = foreach ($label in $display) { $historical[$label][$key].ToString('0.###') }
    Write-Output "$key | $($values -join ' | ')"
}
Write-Output ('2019-20 margin average: {0:N2}%; 2019-21 through recovery: {1:N2}%; 2021-23 margin average: {2:N2}%' -f (($historical.FY19.OperatingMarginPct + $historical.FY20.OperatingMarginPct) / 2d), (($historical.FY19.OperatingMarginPct + $historical.FY20.OperatingMarginPct + $historical.FY21.OperatingMarginPct) / 3d), (($historical.FY21.OperatingMarginPct + $historical.FY22.OperatingMarginPct + $historical.FY23.OperatingMarginPct) / 3d))
foreach ($row in $segmentRevenue) {
    $current = [decimal]0
    $previous = [decimal]0
    foreach ($amount in $row.FY25) { $current += [decimal]$amount }
    foreach ($amount in $row.FY24) { $previous += [decimal]$amount }
    Write-Output "$($row.Segment) | $current | $previous | $($row.Pretax - $row.Removed)"
}
$totalCost = [decimal]0
$totalShares = [decimal]0
foreach ($amount in $repurchaseCost) { $totalCost += [decimal]$amount }
foreach ($amount in $repurchaseShares) { $totalShares += [decimal]$amount }
Write-Output ('9M26 repurchases: {0:N0} shares at ${1:N2} average' -f $totalShares, (1000d * $totalCost / $totalShares))
Write-Output ('Fully vested share-count convention: {0:N0}; estimated period-end EPS-equivalent: {1:N0}' -f $sharesOctober, ($sharesOctober - $unvestedSeptember + $quarterlyTreasuryMethodIncrement))
Write-Output ('FY25 GAAP common ROE: {0:N2}%; annualized 9M26 GAAP common ROE: {1:N2}%; September book value per share: ${2:N2}' -f (200d * $historical.FY25.CommonIncome / ($commonEquityDec24 + $commonEquityDec25)), (200d * 4d / 3d * $historical['9M26'].CommonIncome / ($commonEquityDec25 + $commonEquitySep26)), (1000d * $commonEquitySep26 / $sharesOctober))
Write-Output ('Example loan gross ${0:N2}m, revolver cost on equal nominal balance ${1:N2}m; gross loan vs securities yield difference {2:P1}; securities gross vs repo difference {3:P2}' -f ($exampleLoan * $newLoanYield),($exampleLoan * $corporateRevolverCost),($portfolioLoanRevenueYield - $securitiesYield),($securitiesYield - $securitiesRepoCost))
Write-Output ('FY25 property gross NOI ${0:N3}m, NOI margin {1:P1}; LTM DE minus sale ${2:N1}m; Q3 DE minus sale ${3:N1}m, equivalent ${4:N2}/share before DE tax reconciliation; quarterly distribution ${5:N2}' -f ($fy25PropertyRevenue - $fy25PropertyExpense),(1d - $fy25PropertyExpense / $fy25PropertyRevenue),($ltmDistributableEarnings - $jacksonvilleDistributableGain),($quarterDistributableEarnings - $jacksonvilleDistributableGain),(($quarterDistributableEarnings - $jacksonvilleDistributableGain) / $quarterDilutedSharesMillions),$quarterDistributions)
