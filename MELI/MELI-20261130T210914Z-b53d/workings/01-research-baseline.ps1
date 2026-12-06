$ErrorActionPreference = 'Stop'

# USD millions unless the label specifies shares or a percentage.
# Sources are MELI FY2025 Form 10-K, Q3 2026 Form 10-Q and the cited earnings exhibits.
# Each five-value vector is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$inputs = [ordered]@{
    Revenue                     = 28893, 20777, 15107, 29764, 20134
    GrossProfit                 = 12858, 9577, 7590, 12405, 9074
    OperatingIncome             = 3201, 2631, 2207, 1970, 2312
    PretaxIncome                = 2842, 2432, 1553, 1786, 2058
    IncomeTaxExpense            = 845, 521, 569, 455, 620
    NetIncome                   = 1997, 1911, 987, 1331, 1438
    FxLossBelowOperatingIncome  = 337, 182, 615, 111, 274
    DepreciationAndAmortization = 818, 617, 524, 844, 580
    CapexExcludingDigitalAssets = 1327, 860, 509, 1215, 900
    GAAPCapexAndFairValueAssets = 1343, 860, 509, 1215, 916
    CapitalizedWebsiteCosts     = 378, 292, 240, $null, $null
    TechnologyDevelopment       = 2269, 1934, 1831, 2173, 1685
    RestrictedSharesEquityLine  = 1, 0, 1, 1, 1
    CashRetentionAccrual        = 303, 261, 167, 235, 252
    CashPaidForAcquisitions     = 0, 6, 0, $null, $null
    ProvisionForDoubtfulAccounts = 3091, 1858, 1050, 3862, 2108
    Receivables                 = -1508, -2687, -1413, -2173, -1103
    Inventories                 = -235, -113, -69, -444, -187
    OtherAssets                 = -491, -308, -55, -434, -234
    PayablesAndAccruals          = 1487, 1595, 1225, 1612, 718
    FundsPayableToCustomers     = 5341, 3605, 1502, 3816, 2607
    CardSettlementPayables      = 1592, 1213, 693, 1648, 766
    OtherLiabilities            = 145, 75, 80, -33, 256
    OperatingLeaseLine          = -408, -189, -168, -403, -276
    OperatingCashFlow           = 12116, 7918, 5140, 8687, 6907
    LoanPortfolioCashInvestment = 6659, 4688, 2047, 6212, 4586
    AdjustmentsToOperatingCash  = -15, 211, 70, 38, 70
    RestrictedAssetsAndEquityUse = 4986, 3072, 1463, 3574, 2528
    FintechNetFunding           = 2352, 1706, 248, 2719, 1755
    ReportedAdjustedFreeCashFlow = 1481, 1215, 1439, 443, 718
    ArgentinaTaxBenefit         = 64, 33, 42, 40, 50
    GrossMerchandiseVolume      = 65037, 51467, 44749, 63694, 45131
    ItemsSoldMillions           = 2429, 1787, 1404, 2384, 1677
    TotalPaymentVolume          = 277823, 196660, 146738, 296939, 194129
    AcquiringPaymentVolume      = 188105, 142200, 115953, 188351, 132394
    PaymentTransactionsMillions = 15470, 11355, 7595, 15477, 10964
    CommerceRevenue             = 16294, 12159, 8201, 16771, 11316
    FintechRevenue              = 12599, 8618, 6906, 12993, 8818
}
$workingCapitalLines = @('Receivables', 'Inventories', 'OtherAssets', 'PayablesAndAccruals', 'OtherLiabilities')
$settlementLines = @('FundsPayableToCustomers', 'CardSettlementPayables')
$basicShares = [decimal]50696802
$latestQuarterIncrementalShares = [decimal]112
$annualDilutedShares = 50697320, 50697428, 51006860
$nineMonthDilutedShares2026 = [decimal]50697234
$nineMonthDilutedShares2025 = [decimal]50697344
$fiscalYearDays = [decimal]365
$nineMonthDays = [decimal]273
$fy2023NonRecurringOperatingCharge = [decimal]281
$segmentRevenues2025 = 15201, 6475, 5962, 1255
$segmentContributions2025 = 2075, 1171, 2481, 176
$unallocated2025 = [decimal]2702
$q3NetDebtInputs = [ordered]@{ CurrentLoans = 6909; NoncurrentLoans = 6281; CurrentOperatingLeases = 599; NoncurrentOperatingLeases = 2365; Cash = 4010; ShortTermInvestments = 2740; LongTermInvestments = 1376 }

$discountFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $discountFactor *= [decimal]1.10 }
if ([decimal]121 / $discountFactor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

$periods = for ($index = 0; $index -lt 5; $index++) {
    $period = [ordered]@{}
    foreach ($line in $inputs.Keys) {
        $amount = $inputs[$line][$index]
        if ($null -ne $amount) { $period[$line] = [decimal]$amount } else { $period[$line] = $null }
    }
    $workingCapitalInvestment = [decimal]0
    foreach ($line in $workingCapitalLines) { $workingCapitalInvestment -= $period[$line] }
    $settlementSource = [decimal]0
    foreach ($line in $settlementLines) { $settlementSource += $period[$line] }
    $period['WorkingCapitalInvestmentExcludingExplicitSettlementAndLeases'] = $workingCapitalInvestment
    $period['ExplicitSettlementAndCustomerFundsCashSource'] = $settlementSource
    $period['WorkingCapitalInvestmentIncludingExplicitSettlementBeforeLeases'] = $workingCapitalInvestment - $settlementSource
    $period['AllCashFlowAssetLiabilityChangeInvestment'] = $workingCapitalInvestment - $settlementSource - $period['OperatingLeaseLine']
    $period['ReconciledAdjustedFreeCashFlow'] = $period['OperatingCashFlow'] + $period['AdjustmentsToOperatingCash'] - $period['RestrictedAssetsAndEquityUse'] - $period['CapexExcludingDigitalAssets'] - $period['LoanPortfolioCashInvestment'] + $period['FintechNetFunding']
    if ($period['ReconciledAdjustedFreeCashFlow'] -ne $period['ReportedAdjustedFreeCashFlow']) { throw "Adjusted free cash flow does not reconcile for period $index." }
    if ($period['CommerceRevenue'] + $period['FintechRevenue'] -ne $period['Revenue']) { throw "Revenue streams do not reconcile for period $index." }
    $period
}

$trailing = [ordered]@{}
foreach ($line in $periods[0].Keys) {
    if ($null -ne $periods[3][$line] -and $null -ne $periods[4][$line]) {
        $trailing[$line] = $periods[0][$line] + $periods[3][$line] - $periods[4][$line]
    } else { $trailing[$line] = $null }
}

$results = @($trailing, $periods[0], $periods[1], $periods[2], $periods[3], $periods[4])
$names = @('TTM-Sep2026', 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025')
for ($index = 0; $index -lt $results.Count; $index++) {
    $period = $results[$index]
    "`n$($names[$index])"
    foreach ($line in $period.Keys) {
        $display = $period[$line]
        if ($null -eq $display) { $display = 'Undisclosed' }
        '{0,-61} {1,11}' -f $line, $display
    }
    'Operating margin %: {0:N2}' -f (100 * $period['OperatingIncome'] / $period['Revenue'])
    'Effective tax rate %: {0:N2}' -f (100 * $period['IncomeTaxExpense'] / $period['PretaxIncome'])
    'GMV / item: ${0:N2}' -f ($period['GrossMerchandiseVolume'] / $period['ItemsSoldMillions'])
    'Commerce revenue / item: ${0:N2}' -f ($period['CommerceRevenue'] / $period['ItemsSoldMillions'])
    'Payment volume / transaction: ${0:N2}' -f ($period['TotalPaymentVolume'] / $period['PaymentTransactionsMillions'])
}

$trailingDilutedShares = ([decimal]$annualDilutedShares[0] * $fiscalYearDays + ($nineMonthDilutedShares2026 - $nineMonthDilutedShares2025) * $nineMonthDays) / $fiscalYearDays
$totalContribution = [decimal]0
$totalSegmentRevenue = [decimal]0
for ($index = 0; $index -lt $segmentContributions2025.Count; $index++) {
    $totalContribution += [decimal]$segmentContributions2025[$index]
    $totalSegmentRevenue += [decimal]$segmentRevenues2025[$index]
}
if ($totalContribution - $unallocated2025 -ne $periods[0]['OperatingIncome'] -or $totalSegmentRevenue -ne $periods[0]['Revenue']) { throw 'Segment reconciliation failed.' }
$grossFinancialDebt = [decimal]$q3NetDebtInputs.CurrentLoans + $q3NetDebtInputs.NoncurrentLoans
$grossDebtWithLeases = $grossFinancialDebt + $q3NetDebtInputs.CurrentOperatingLeases + $q3NetDebtInputs.NoncurrentOperatingLeases
$availableFunds = [decimal]$q3NetDebtInputs.Cash + $q3NetDebtInputs.ShortTermInvestments + $q3NetDebtInputs.LongTermInvestments

"`nShares, segments, and debt"
"Reference point-in-time diluted shares: $($basicShares + $latestQuarterIncrementalShares)"
'TTM weighted-average diluted shares estimate: {0:N0}' -f $trailingDilutedShares
"FY2025 total direct contribution: $totalContribution"
"FY2023 operating income before the identified historical charge: $($periods[2]['OperatingIncome'] + $fy2023NonRecurringOperatingCharge)"
"Gross financial debt: $grossFinancialDebt"
"Gross debt with operating leases: $grossDebtWithLeases"
"Company-defined available funds: $availableFunds"
"Company-defined net debt: $($grossDebtWithLeases - $availableFunds)"

