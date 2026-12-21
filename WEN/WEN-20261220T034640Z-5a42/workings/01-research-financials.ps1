$ErrorActionPreference = 'Stop'

# USD millions. Columns: FY25, FY24, FY23, 9M26, 9M25. Wendy's Forms 10-K and 10-Q, statements and notes.
$rows = [ordered]@{
    Revenue = @(2176.891, 2246.492, 2181.578, 1658.201, 1633.917)
    OperatingIncome = @(343.452, 371.359, 381.984, 200.012, 279.435)
    NetIncome = @(165.075, 194.357, 204.440, 70.421, 138.594)
    DepreciationAndAmortization = @(152.222, 143.234, 135.789, 118.543, 111.932)
    CloudAmortization = @(18.647, 14.701, 12.778, 14.375, 13.449)
    Capex = @(101.927, 94.388, 85.021, 48.724, 64.043)
    ShareBasedCompensation = @(14.573, 23.019, 23.747, 11.744, 9.770)
    CashForAcquisitions = @(16.854, 0, 0, 0, 16.854)
    CloudCashInvestment = @(23.483, 18.815, 32.902, 16.406, 16.433)
    FranchiseDevelopment = @(38.410, 41.246, 7.951, 14.588, 23.096)
    Impairment = @(12.095, 9.713, 1.401, 7.417, 5.364)
    ReorganizationCost = @(-0.125, 8.528, 9.200, 2.642, -0.202)
    SystemOptimizationGain = @(1.030, 1.219, 0.880, 5.981, 0.326)
    OperatingCashFlow = @(344.543, 355.307, 345.416, 238.950, 275.263)
    NetInterest = @(126.467, 123.881, 124.061, 101.532, 93.965)
    AdvertisingRevenue = @(422.085, 458.092, 428.996, 347.135, 318.738)
}
$workingCapitalOutflows = @{
    FY25 = @(19.174, 0.473, 1.345, 4.007, 8.927, 17.629)
    FY24 = @(5.158, -0.138, 1.795, 20.733, -1.026, -5.139)
    FY23 = @(-0.430, -0.439, 0.672, 18.210, 8.826, -3.958)
}
$annualOtherOperatingAdjustments = @(25.093, 14.542, 22.883)
$interimWorkingCapitalAndOtherInflows = @(34.415, -26.216)
$sharesOutstanding = 191.242899
$latestQuarterIncrementalShares = 1.000
$cash = 373.704
$facility = 300.000
$lettersOfCredit = 29.186
$grossNotes = @(446.625, 95.750, 379.134, 410.894, 615.655, 390.748, 428.037)
$currentFinanceLeases = 28.105
$longTermFinanceLeases = 647.673
$currentOperatingLeases = 52.724
$longTermOperatingLeases = 581.740
$annualCashBuybacks = @(200.766, 77.375, 189.554)
$annualDilutedShares = @(194.032, 205.614, 211.534)
$cashCapital = @($cash, 300.833, 450.512) # Q3 FY26, FY25, FY24
$bookEquity = @(124.453, 117.383, 259.352)
$bookDebt = @(2742.477, 2760.252, 2740.293)
$financeLeases = @(675.778, 673.388, 597.872)
$taxRateForReturn = .25
$q3OperatingIncome = 55.807
$q3NetInterest = 33.576
$segmentEbitda25 = @(489.096, 43.134, 110.350)
$annualCashInterest25 = 145.819
$annualDeclaredDividend = .28 # Run rate implied by latest quarterly declaration.

$ttm = @{}
foreach ($row in $rows.GetEnumerator()) {
    $v = $row.Value
    $ttm[$row.Key] = $v[0] + $v[3] - $v[4]
    '{0,-30} {1,10:N3} {2,10:N3} {3,10:N3} {4,10:N3}' -f $row.Key, $ttm[$row.Key], $v[0], $v[1], $v[2]
}
$fy25WorkingCapital = ($workingCapitalOutflows.FY25 | Measure-Object -Sum).Sum
$fy24WorkingCapital = ($workingCapitalOutflows.FY24 | Measure-Object -Sum).Sum
$fy23WorkingCapital = ($workingCapitalOutflows.FY23 | Measure-Object -Sum).Sum
$ttmWorkingCapitalProxy = $fy25WorkingCapital - $annualOtherOperatingAdjustments[0] - $interimWorkingCapitalAndOtherInflows[0] + $interimWorkingCapitalAndOtherInflows[1]
'FY working-capital outflows, 2025/24/23: {0:N3}, {1:N3}, {2:N3}' -f $fy25WorkingCapital, ($workingCapitalOutflows.FY24 | Measure-Object -Sum).Sum, ($workingCapitalOutflows.FY23 | Measure-Object -Sum).Sum
'TTM working-capital and other inflows: {0:N3}' -f (-$ttmWorkingCapitalProxy)
'FY working-capital and other outflows, 2025/24/23: {0:N3}, {1:N3}, {2:N3}' -f ($fy25WorkingCapital - $annualOtherOperatingAdjustments[0]), ($fy24WorkingCapital - $annualOtherOperatingAdjustments[1]), ($fy23WorkingCapital - $annualOtherOperatingAdjustments[2])
'TTM D&A incl. cloud: {0:N3}' -f ($ttm.DepreciationAndAmortization + $ttm.CloudAmortization)
'TTM EBIT/net interest: {0:N2}x; Q3: {1:N2}x' -f ($ttm.OperatingIncome / $ttm.NetInterest), ($q3OperatingIncome / $q3NetInterest)
'Diluted share estimate: {0:N6}m' -f ($sharesOutstanding + $latestQuarterIncrementalShares)
'Conservative unused general credit: {0:N3}m; with unrestricted cash: {1:N3}m' -f ($facility - $lettersOfCredit), ($cash + $facility - $lettersOfCredit)
'Senior notes gross: {0:N3}m; net of unrestricted cash: {1:N3}m; finance leases: {2:N3}m; operating leases: {3:N3}m' -f ($grossNotes | Measure-Object -Sum).Sum, (($grossNotes | Measure-Object -Sum).Sum - $cash), ($currentFinanceLeases + $longTermFinanceLeases), ($currentOperatingLeases + $longTermOperatingLeases)
'Buyback cash FY23-25: {0:N3}m; annual diluted share count decline: {1:P1}' -f ($annualCashBuybacks | Measure-Object -Sum).Sum, (1 - $annualDilutedShares[0] / $annualDilutedShares[2])
$cashAfterCapexAndDevelopment = $ttm.OperatingCashFlow - $ttm.Capex - $ttm.FranchiseDevelopment
'Historical cash after capex and franchise fund, pre-dividends/principal: {0:N3}m' -f $cashAfterCapexAndDevelopment
'Annualized dividend at latest declared rate: {0:N3}m; FY25 EBIT/cash interest {1:N2}x' -f ($annualDeclaredDividend * $sharesOutstanding), ($rows.OperatingIncome[0] / $annualCashInterest25)
'FY25 operating bridge from segment adjusted EBITDA: {0:N3}m' -f ($rows.OperatingIncome[0] - ($segmentEbitda25 | Measure-Object -Sum).Sum)
$operatingProfits = @($ttm.OperatingIncome, $rows.OperatingIncome[0], $rows.OperatingIncome[1])
for ($i = 0; $i -lt $operatingProfits.Count; $i++) {
    $invested = $bookDebt[$i] + $financeLeases[$i] + $bookEquity[$i] - $cashCapital[$i]
    'Ending invested capital / approximate after-tax operating return: {0:N3}m / {1:P2}' -f $invested, ($operatingProfits[$i] * (1 - $taxRateForReturn) / $invested)
}
