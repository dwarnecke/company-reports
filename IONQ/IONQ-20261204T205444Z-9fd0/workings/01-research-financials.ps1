$ErrorActionPreference = 'Stop'

# All financial inputs are USD thousands. Columns are FY25, FY24, FY23, 9M26 and 9M25.
# IonQ FY25 10-K F-7 and F-11, and 3Q26 10-Q Part I Item 1 pp. 2 and 6.
$series = [ordered]@{
    Revenue = 130016, 43073, 22042, 318549, 68126
    OperatingIncome = -633715, -232455, -157754, -1041825, -405084
    NetIncome = -512121, -331647, -157771, -500876, -1265394
    ParentNetIncome = -510378, -331647, -157771, -498425, -1264045
    DandA = 82004, 18654, 10375, 216858, 41359
    SBC = 312032, 106878, 69743, 417268, 205366
    CashCapex = 16417, 17992, 13703, 34924, 7628
    AcquisitionCashUse = -523, 15454, 0, 926230, 13100
    StrategicInvestmentsCashUse = 88500, 0, 0, 150500, 0
    OtherInvestingCashUse = 4224, 5577, 5846, 3962, 8267
    RAndDExpense = 305705, 136827, 92321, 428037, 209610
    CostOfRevenueBeforeDA = 77488, 20597, 8108, 245168, 33895
    WarrantGain = 66710, -117107, -19206, 304669, -882930
    IncomeTaxBenefit = 44572, -59, -48, 154151, 19695
    CashFromOperations = -283187, -105683, -78811, -570318, -208677
}
$workingCapitalChanges = @(
    @(-37667, 0, -72171, -7636, 7382, 9285),
    @(1609, 0, -15200, -601, -411, -1752),
    @(-8175, 0, -14413, 2188, 3319, 2604),
    @(-18469, -32018, -141537, 6114, -47398, 15098),
    @(-15849, 0, -42572, -17413, 27777, 268)
)
$otherOperatingChanges = -8474, 3161, 1865, -7801, -4969

# Nov. 13 resale prospectus S-1 plus Q3 10-Q notes 14, 17 and 23.
$issuedShares = [decimal]462881896
$octoberPrefunded = [decimal]29500000
$options = [decimal]2783889
$rsus = [decimal]18515487
$expectedPsus = [decimal]8358879
$seriesA = [decimal]36042530
$seriesB = [decimal]43010800
$seriesC = [decimal]100000000
$seriesAStrike = [decimal]99.88
$seriesBStrike = [decimal]155
$seriesCStrike = [decimal]69.46
$customerWarrantsIfStillOutstanding = [decimal]543152
$elisityEarnoutMaximum = [decimal]4265934
$cashAndInvestments = 209454, 788458, 664482
$offeringNetProceeds = [decimal]1990000
$reportedInterestExpense9M26 = [decimal]2315
$filedMaturities = 1998, 8557, 8425, 8563, 37265, 2306
$cashGrossProfitQuarterRevenue = [decimal]173831
$cashGrossProfitQuarterCost = [decimal]135804
$cashGrossProfitQuarterSBCInCost = [decimal]14177
$remainingPerformanceObligations = [decimal]1168000
$nearTermPerformanceShare = [decimal]0.50
$FY25OldPlan = [decimal]237000
$FY25SelectedAcquisitions = 1589670, 424847, 306212, 116217
$YTD26SelectedAcquisitions = 1944382, 76045, 191918

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal check failed.' }
if (([decimal]130016 + [decimal]318549 - [decimal]68126) -ne [decimal]380439) { throw 'Trailing bridge check failed.' }

$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    $investment = [decimal]0
    foreach ($change in $workingCapitalChanges[$i]) { $investment -= [decimal]$change }
    $investment
}
$series.WorkingCapitalInvestment = $workingCapital
$series.AllOperatingBalanceInvestment = for ($i = 0; $i -lt 5; $i++) {
    $workingCapital[$i] - [decimal]$otherOperatingChanges[$i]
}

'| Line | Trailing twelve months | FY25 | FY24 | FY23 | 9M26 | 9M25 |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($entry in $series.GetEnumerator()) {
    $v = $entry.Value
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} |' -f $entry.Key, ($ttm / 1000), ([decimal]$v[0] / 1000), ([decimal]$v[1] / 1000), ([decimal]$v[2] / 1000), ([decimal]$v[3] / 1000), ([decimal]$v[4] / 1000)
}

$reportedLiquidity = [decimal]0
foreach ($item in $cashAndInvestments) { $reportedLiquidity += [decimal]$item }
$grossDebt = [decimal]0
foreach ($item in $filedMaturities) { $grossDebt += [decimal]$item }
$ttmEbit = [decimal]$series.OperatingIncome[0] + [decimal]$series.OperatingIncome[3] - [decimal]$series.OperatingIncome[4]
$unconditionalBasicEquivalent = $issuedShares + $octoberPrefunded
$employeeDiluted = $unconditionalBasicEquivalent + $options + $rsus + $expectedPsus
$grossIfAllWarrantsExercised = $employeeDiluted + $seriesA + $seriesB + $seriesC
$grossProceedsIfAllWarrantsExercised = $seriesA * $seriesAStrike + $seriesB * $seriesBStrike + $seriesC * $seriesCStrike
'September reported cash and investments ($000) = {0}' -f $reportedLiquidity
'October pro forma liquidity before subsequent movements ($000) = {0}' -f ($reportedLiquidity + $offeringNetProceeds)
'Funded gross principal ($000) = {0}' -f $grossDebt
'Trailing EBIT / reported interest expense = {0:F1}x' -f ($ttmEbit / $reportedInterestExpense9M26)
'Basic economic equivalents = {0}' -f $unconditionalBasicEquivalent
'Diluted before strike warrants and M&A earnouts = {0}' -f $employeeDiluted
'Gross diluted including all strike warrants before M&A earnouts = {0}' -f $grossIfAllWarrantsExercised
'Gross proceeds if all strike warrants exercised ($) = {0}' -f $grossProceedsIfAllWarrantsExercised
'Gross count if customer warrants and maximum Elisity earnout are also included = {0}' -f ($grossIfAllWarrantsExercised + $customerWarrantsIfStillOutstanding + $elisityEarnoutMaximum)
'Quarter gross economics before D&A = {0:P1}' -f (($cashGrossProfitQuarterRevenue - $cashGrossProfitQuarterCost) / $cashGrossProfitQuarterRevenue)
'Quarter gross economics before D&A and direct SBC = {0:P1}' -f (($cashGrossProfitQuarterRevenue - $cashGrossProfitQuarterCost + $cashGrossProfitQuarterSBCInCost) / $cashGrossProfitQuarterRevenue)
'Next 12 months of remaining performance obligations ($000) = {0}' -f ($remainingPerformanceObligations * $nearTermPerformanceShare)
'FY25 actual as share of 2021 management plan = {0:P1}' -f ([decimal]$series.Revenue[0] / $FY25OldPlan)
$FY25SelectedTotal = [decimal]0
foreach ($item in $FY25SelectedAcquisitions) { $FY25SelectedTotal += [decimal]$item }
$YTD26SelectedTotal = [decimal]0
foreach ($item in $YTD26SelectedAcquisitions) { $YTD26SelectedTotal += [decimal]$item }
'Selected consideration in FY25 and 9M26 ($000) = {0}, {1}' -f $FY25SelectedTotal, $YTD26SelectedTotal
