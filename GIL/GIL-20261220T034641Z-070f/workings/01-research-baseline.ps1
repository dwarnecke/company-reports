$ErrorActionPreference = 'Stop'

# USD millions and share counts as filed. Cash flow magnitudes use an investment-positive sign.
# 2025 40-F Ex. 99.2, 2024 40-F Ex. 99.2, and 2026 Q3 6-K Ex. 99.2.
$annual2025 = [ordered]@{
    'Net sales, continuing' = 3619.236; 'IFRS operating income, continuing' = 619.938
    'IFRS net income, continuing' = 393.935; 'IFRS net income, consolidated' = 398.879
    'D&A' = 147.566; 'Cash PP&E capex' = 106.436; 'Working-capital investment' = 11.177
    'SBC, cash-flow add-back' = 47.951; 'Cash purchases of intangibles' = 7.371
    'Cash acquisitions, net of cash acquired' = 122.717; 'Operating cash flow' = 606.315
    'Restructuring and acquisition charges (recoveries)' = 120.578
    'Purchase-accounting inventory step-up expense' = 35.4; 'Proxy and leadership charges' = 2.8
    'IEEPA refunds in cost of sales' = 0; 'Net financial expense' = 148.746; 'Gross debt interest' = 108.992
}
$annual2024 = @(3270.590,618.239,400.865,400.865,138.202,145.332,65.921,64.529,5.020,0,501.388,-5.329,0,82.7,0,104.154,80.256)
$annual2023 = @(3195.911,643.853,533.580,533.580,121.644,203.289,84.468,26.957,4.720,0,546.606,45.762,0,6.3,0,79.670)
$ytd2026 = @(4215.067,528.283,288.474,143.626,179.007,73.463,-100.459,29.055,5.032,0,700.630,182.596,201.6,2.9,202,197.157,158.667)
$ytd2025 = @(2540.743,521.245,342.766,342.766,105.072,77.114,229.504,35.978,4.771,0,269.903,32.344,0,2.2,0,105.564,76.245)

$commonShares = 185203126
$treasuryRsus = 1606456
$stockOptions = 27999
$filedDebt = 3980.813
$cash = 249.9
$leases = 309.027
$settlementAdjustment = 3.9
$revolver = 1600
$lettersOfCredit = 27.4
$commercialPaper = 390.593
$termLoanRepaid = 500
$cadPerUsd = 1.4426
$cadPerAud = 0.9331
$australiaSaleAud = 700
$canadianPrincipal = [ordered]@{ 'S1' = 500; 'S2' = 200; 'S3' = 150; 'S4' = 200; 'S5' = 350 }
$canadianHedgedUsd = [ordered]@{ 'S1+S2' = 500; 'S3' = 104; 'S4' = 139; 'S5' = 243 }
$septCanadianUsd = @{ S1 = 353.650; S2 = 141.460; S3 = 106.095; S4 = 141.460; S5 = 247.555 }
$loan2028 = 600
$loan2029 = 300
$note2030 = 600
$note2035 = 600

# Additional inputs for normalization and diagnostics.
$adjEbit2025 = 778.7
$adjEbitYtd2026 = 915.4
$adjEbitYtd2025 = 555.7
$priorYearGrantCaughtUp = 25
$totalTariffRefundIncome = 211
$australiaImpairment = 153
$japanSaleLoss = 12.799
$japanDispositionCashOutflow = 21.945
$receivablesOnBalanceSheet = 1004.899
$receivablesPreviouslySold = 875.9
$operatingProxy = @(
    # Year, net sales, filed EBIT, adjusted EBIT, cash capex including software where available.
    @(2008,1249.7,190.2,195.7,0), @(2009,1038.3,89.3,95.5,44.9), @(2010,1311.5,200.9,209.6,0),
    @(2011,1725.7,220.6,0,0), @(2012,1948.3,155.1,0,0), @(2013,2184.3,342.7,0,167),
    @(2018,2908.6,403.2,437.4,125.2), @(2019,2823.9,289,391.3,140.2),
    @(2020,1981.3,-180.8,18,58.3), @(2021,2922.6,651.9,591.4,130.2),
    @(2022,3240.482,603.385,639.3,244.554), @(2023,3195.911,643.853,552.9,208.009),
    @(2024,3270.590,618.239,695.6,150.352), @(2025,3619.236,619.938,778.7,113.807)
)
$promoSales = @(24.223484868,19.617112147,25.522419472,26.094912163,27.128982165)
$importSales = @(86.0,69.2,99.9,79.3)
$topsImports = @(21.7,16.4,26.9,20.7)
$imprintRevenue = @(860.844,560.040,1140.3,1326.5,1346.8)
$imprintOperatingIncome = @(53.932,4.392,102.9,136.2,145.2)
$calendarSales2013To2015 = @(2214.9,2299.2,2568.6)
$calendarEbit2013To2015 = @(349.2,284.8,367.5)

function Show-Number([double]$Number) { $Number.ToString('0.0;-0.0;0.0') }

$ttm = [ordered]@{}
$keys = @($annual2025.Keys)
for ($i = 0; $i -lt $keys.Count; $i++) {
    $ttm[$keys[$i]] = $annual2025[$keys[$i]] + $ytd2026[$i] - $ytd2025[$i]
}

'| Line | TTM to Sep. 27, 2026 (D) | FY2025 (S) | FY2024 (S) | FY2023 (S) |'
'|---|---:|---:|---:|---:|'
for ($i = 0; $i -lt $annual2023.Count; $i++) {
    $key = $keys[$i]
    '| {0} | {1} | {2} | {3} | {4} |' -f $key,(Show-Number $ttm[$key]),(Show-Number $annual2025[$key]),(Show-Number $annual2024[$i]),(Show-Number $annual2023[$i])
}

$infra = [ordered]@{
    GrossFullyDilutedShares = $commonShares + $treasuryRsus + $stockOptions
    UnusedRevolverBeforeCP = $revolver - $lettersOfCredit
    UnusedRevolverAfterCP = $revolver - $lettersOfCredit - $commercialPaper
    LiquidityAfterCPReserve = $cash + $revolver - $lettersOfCredit - $commercialPaper
    PostSaleGrossBorrowings = $filedDebt - $termLoanRepaid
    PostSaleNetDebtExLeases = $filedDebt - $termLoanRepaid - $cash - $settlementAdjustment
    PostSaleNetDebtInclLeases = $filedDebt - $termLoanRepaid - $cash - $settlementAdjustment + $leases
    TtmInterestCoverage = $ttm['IFRS operating income, continuing'] / $ttm['Gross debt interest']
    YtdInterestCoverage = $ytd2026[1] / $ytd2026[16]
    TtmNetFinancingCoverage = $ttm['IFRS operating income, continuing'] / $ttm['Net financial expense']
    TtmOperatingMarginPct = 100 * $ttm['IFRS operating income, continuing'] / $ttm['Net sales, continuing']
    YtdEbitExAdjustmentsAndRefundAndCatchUp = $adjEbitYtd2026 - $ttm['IEEPA refunds in cost of sales'] - $priorYearGrantCaughtUp
    YtdEbitExAdjustmentsAndRefundAndCatchUpPct = 100 * ($adjEbitYtd2026 - $ttm['IEEPA refunds in cost of sales'] - $priorYearGrantCaughtUp) / $ytd2026[0]
    TtmEbitExAdjustmentsAndRefundAndCatchUp = $adjEbit2025 + $adjEbitYtd2026 - $adjEbitYtd2025 - $ttm['IEEPA refunds in cost of sales'] - $priorYearGrantCaughtUp
    AUSDollarInUSD = $cadPerAud / $cadPerUsd
    CADDollarInUSD = 1 / $cadPerUsd
    AustraliaSaleAtValuationFx = $australiaSaleAud * $cadPerAud / $cadPerUsd
    TtmCashCapexIncludingIntangibles = $ttm['Cash PP&E capex'] + $ttm['Cash purchases of intangibles']
    TtmOperatingCashFlowLessCashCapex = $ttm['Operating cash flow'] - $ttm['Cash PP&E capex'] - $ttm['Cash purchases of intangibles']
    YtdOperatingCashBeforeWorkingCapital = $ytd2026[10] + $ytd2026[6]
    ReceivablesIncludingPreviouslySold = $receivablesOnBalanceSheet + $receivablesPreviouslySold
    YtdTariffRefundAndInterestRecognized = $totalTariffRefundIncome
    DiscontinuedImpairmentAndJapanSaleLoss = $australiaImpairment + $japanSaleLoss
    JapanDispositionCashOutflow = $japanDispositionCashOutflow
}
''
$infra.GetEnumerator() | ForEach-Object { '{0} = {1:N4}' -f $_.Key,$_.Value }
$canadianPrincipal.GetEnumerator() | ForEach-Object { 'Canadian {0}: CAD {1:N1}, spot USD {2:N1}' -f $_.Key,$_.Value,($_.Value / $cadPerUsd) }
$canadianHedgedUsd.GetEnumerator() | ForEach-Object { 'Canadian {0}: swap-adjusted USD {1:N1}' -f $_.Key,$_.Value }
$debtByMaturity = [ordered]@{
    'CP <60 days as of Sep 27' = $commercialPaper
    '2027 after October repayment' = 0
    '2028' = $loan2028 + $septCanadianUsd.S3 + $septCanadianUsd.S4
    '2029' = $loan2029 + $septCanadianUsd.S1
    '2030' = $note2030 + $septCanadianUsd.S5
    '2031' = $septCanadianUsd.S2
    '2035' = $note2035
}
$debtByMaturity.GetEnumerator() | ForEach-Object { 'Debt maturity {0}: USD {1:N1}' -f $_.Key,$_.Value }
if ([math]::Abs(($debtByMaturity.Values | Measure-Object -Sum).Sum - $infra.PostSaleGrossBorrowings) -gt 0.01) {
    throw 'Maturity schedule does not sum to the post-sale gross borrowing bridge.'
}

''
'| Fiscal year | Sales | IFRS EBIT | IFRS margin | Company-adjusted EBIT | Adjusted margin | Cash capex |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($row in $operatingProxy) {
    $adjustedEbit = if ($row[3]) { Show-Number $row[3] } else { 'n/a' }
    $adjustedMargin = if ($row[3]) { Show-Number (100 * $row[3] / $row[1]) } else { 'n/a' }
    $capex = if ($row[4]) { Show-Number $row[4] } else { 'n/a' }
    '| {0} | {1} | {2} | {3}% | {4} | {5} | {6} |' -f $row[0], (Show-Number $row[1]), (Show-Number $row[2]), (Show-Number (100 * $row[2] / $row[1])), $adjustedEbit, $adjustedMargin, $capex
}
foreach ($range in @(@(2008,2010),@(2011,2013),@(2018,2021),@(2022,2024))) {
    $cycle = $operatingProxy | Where-Object { $_[0] -ge $range[0] -and $_[0] -le $range[1] }
    $reportedMean = ($cycle | ForEach-Object { $_[2] / $_[1] * 100 } | Measure-Object -Average).Average
    $adjustedMean = ($cycle | Where-Object { $_[3] } | ForEach-Object { $_[3] / $_[1] * 100 } | Measure-Object -Average).Average
    'Cycle {0}-{1} mean IFRS margin = {2:N1}%, adjusted (if complete) = {3:N1}%' -f $range[0],$range[1],$reportedMean,$adjustedMean
}
'Gildan revenue changes 2019-20, 2022-23 = {0:N1}%, {1:N1}%' -f (100*(1981.3/2823.9-1)),(100*(3195.911/3240.5-1))
'Promo changes 2019-20, 2022-23 = {0:N1}%, {1:N1}%' -f (100*($promoSales[1]/$promoSales[0]-1)),(100*($promoSales[3]/$promoSales[2]-1))
'Apparel import changes 2019-20, 2022-23 = {0:N1}%, {1:N1}%' -f (100*($importSales[1]/$importSales[0]-1)),(100*($importSales[3]/$importSales[2]-1))
'Knit top import changes 2019-20, 2022-23 = {0:N1}%, {1:N1}%' -f (100*($topsImports[1]/$topsImports[0]-1)),(100*($topsImports[3]/$topsImports[2]-1))
'4imprint margins 2019, 2020, 2022, 2023 = {0:N1}%, {1:N1}%, {2:N1}%, {3:N1}%' -f (100*$imprintOperatingIncome[0]/$imprintRevenue[0]),(100*$imprintOperatingIncome[1]/$imprintRevenue[1]),(100*$imprintOperatingIncome[2]/$imprintRevenue[2]),(100*$imprintOperatingIncome[3]/$imprintRevenue[3])
$calendarMargins = for ($i = 0; $i -lt $calendarSales2013To2015.Count; $i++) { 100*$calendarEbit2013To2015[$i]/$calendarSales2013To2015[$i] }
'Calendar 2013-15 EBIT margins and mean = {0:N1}%, {1:N1}%, {2:N1}%, {3:N1}%' -f $calendarMargins[0],$calendarMargins[1],$calendarMargins[2],(($calendarMargins | Measure-Object -Average).Average)
