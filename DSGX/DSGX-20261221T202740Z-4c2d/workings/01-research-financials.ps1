$ErrorActionPreference = 'Stop'

# Figures as filed, USD thousands. Descartes FY26 40-F Exhibit 99.2, statements and Notes 3, 4, 20 and 21,
# and FY27 Q3 Quarterly Report to Shareholders, corresponding statements and notes.
# Order: FY26, FY25, FY24, nine months FY27, nine months FY26.
$financialInputs = [ordered]@{
    'Revenue' = @(728992, 651000, 572931, 613074, 536235)
    'Operating income' = @(209978, 181124, 142849, 193949, 150966)
    'Net income' = @(163767, 143273, 115907, 148629, 118163)
    'Depreciation' = @(5948, 5589, 5474, 4728, 4430)
    'Acquired intangible amortization' = @(81183, 69399, 60501, 57280, 60311)
    'Capex' = @(5730, 6743, 5563, 7915, 4298)
    'Working-capital investment, reported cash-flow proxy' = @(17044, 13932, -15182, -7773, 16314)
    'Stock-based compensation' = @(20907, 19962, 16480, 22467, 14760)
    'R&D expensed' = @(105310, 95497, 84103, 87007, 78416)
    'R&D capitalized' = @(0, 0, 0, 0, 0)
    'Acquisitions, cash net of cash acquired' = @(151620, 290204, 142700, 277858, 151620)
    'Earn-outs paid in financing' = @(1671, 9223, 19084, 0, 1170)
    'Earn-outs paid in operating cash flow, approximately' = @(0, 25000, 12600, 0, 0)
    'Acquisition charges' = @(5591, 5803, 3697, 4573, 4797)
    'Earn-out accretion and remeasurement in other charges' = @(218, 707, 16334, 379, 79)
    'Restructuring in other charges' = @(4620, 956, 1618, 0, 4420)
    'Operating cash flow' = @(266246, 219272, 207680, 240291, 190299)
    'Interest expense' = @(967, 1004, 1363, 717, 723)
    'Cash share repurchases' = @(892, 0, 0, 46105, 0)
}

# Purchase price allocations. These assets are part of acquisition spend.
$purchaseAllocation = [ordered]@{
    'FY26' = @(39600, 43200, 450, 250)
    'FY25' = @(61573, 76821, 2223, 1952)
    'FY24' = @(29400, 48771, 1100, 1000)
    'TTM deal cohort' = @(56122, 78471, 3300, 1750)
}

# Balance sheet figures in USD thousands, from FY24 and FY26 statements and FY27 Q3.
$equity = @(1099391, 1238034, 1385003, 1618912, 1701553)
$cash = @(276385, 320952, 236138, 356526, 262553)
$openingCashOct2025 = 278790
$openingEquityOct2025 = 1551682
$nineMonthFY25Revenue = 483529
$normalizedTaxRate = 0.25
$latestCommonShares = 85580297
$quarterBasicShares = 85551000
$quarterDilutedShares = 87035000
$options = 2152909
$performanceUnits = 1082378
$restrictedUnits = 531753
$maximumExtraPerformanceUnits = 320193
$nineMonthNewExistingGrowth = 50700
$nineMonthCurrentDealRevenue = 18300
$committedUnusedCredit = 350000

function Get-Trailing($values) {
    $values[0] + $values[3] - $values[4]
}

function Format-USDMillions($amount) {
    '{0:0.000}' -f ($amount / 1000)
}

$totalDA = for ($i = 0; $i -lt 5; $i++) {
    $financialInputs['Depreciation'][$i] + $financialInputs['Acquired intangible amortization'][$i]
}
$financialInputs.Insert(3, 'D&A', @($totalDA))
$markdown = @(
    '| Line (USD millions) | Trailing twelve months to October 31, 2026 | FY26 | FY25 | FY24 |'
    '|---|---:|---:|---:|---:|'
)
foreach ($line in $financialInputs.Keys) {
    $values = $financialInputs[$line]
    $markdown += '| ' + $line + ' | ' + ((@((Get-Trailing $values), $values[0], $values[1], $values[2]) |
        ForEach-Object { Format-USDMillions $_ }) -join ' | ') + ' |'
}
$boughtAssets = foreach ($cohort in @('TTM deal cohort', 'FY26', 'FY25', 'FY24')) {
    Format-USDMillions (($purchaseAllocation[$cohort] | Measure-Object -Sum).Sum)
}
$markdown += '| Bought finite-lived intangibles, within acquisitions | ' + ($boughtAssets -join ' | ') + ' |'
$markdown += ''
$markdown += 'Annual statement lines are sourced and LTM is FY26 plus 9MFY27 less 9MFY26. D&A and acquired intangibles subtotals are derived. FY26 ended January 31, 2026. Positive working-capital investment denotes a cash use. The proxy reverses the sign of the filed cash-flow line and includes income tax, leases and accruals. A subset of acquisition cash is recorded in working capital by GAAP. Existing intangible goodwill is separate from the finite-lived purchase allocations. No software-development capex is separately disclosed and software purchases are included in PP&E capex. FY26 nine-month operating cash flow included $6.0m personnel departure payments, distinct from the accrual schedule. [F, Q]'
$markdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$markdown

$trailingEBIT = Get-Trailing $financialInputs['Operating income']
$trailingRevenue = Get-Trailing $financialInputs['Revenue']
$trailingInterest = Get-Trailing $financialInputs['Interest expense']
$trailingEBITDA = $trailingEBIT + (Get-Trailing $totalDA)
$trailingCFO = Get-Trailing $financialInputs['Operating cash flow']
$trailingSBC = Get-Trailing $financialInputs['Stock-based compensation']
$preDealOwnerCash = $trailingCFO - (Get-Trailing $financialInputs['Capex']) - $trailingSBC
$postDealOwnerCash = $preDealOwnerCash - (Get-Trailing $financialInputs['Acquisitions, cash net of cash acquired']) -
    (Get-Trailing $financialInputs['Earn-outs paid in financing'])
$endInvestedCapital = for ($i = 0; $i -lt $equity.Count; $i++) { $equity[$i] - $cash[$i] }
$returns = for ($i = 2; $i -ge 0; $i--) {
    $closingIndex = 3 - $i
    $averageCapital = ($endInvestedCapital[$closingIndex - 1] + $endInvestedCapital[$closingIndex]) / 2
    '{0:P1}' -f ($financialInputs['Operating income'][$i] * (1 - $normalizedTaxRate) / $averageCapital)
}
$effectiveShares = $latestCommonShares + $quarterDilutedShares - $quarterBasicShares
$fullIssuedAwards = $latestCommonShares + $options + $performanceUnits + $restrictedUnits
$incrementalReturn = ($financialInputs['Operating income'][0] - $financialInputs['Operating income'][2]) *
    (1 - $normalizedTaxRate) / ($endInvestedCapital[3] - $endInvestedCapital[1])
$trailingAverageCapital = ($openingEquityOct2025 - $openingCashOct2025 + $endInvestedCapital[4]) / 2
$metrics = [ordered]@{
    'TTM operating margin' = '{0:P2}' -f ($trailingEBIT / $trailingRevenue)
    'TTM EBIT / booked interest' = '{0:0.0}x' -f ($trailingEBIT / $trailingInterest)
    'TTM EBITDA including SBC' = Format-USDMillions $trailingEBITDA
    'TTM cash after capex and SBC, before M&A' = Format-USDMillions $preDealOwnerCash
    'TTM cash after capex, SBC, deal payments and financing earn-outs' = Format-USDMillions $postDealOwnerCash
    'Cash and unused credit at Oct 31' = Format-USDMillions ($cash[4] + $committedUnusedCredit)
    'FY24 / FY25 / FY26 ROIC including goodwill' = $returns -join ' / '
    'TTM ROIC including goodwill' = '{0:P1}' -f ($trailingEBIT * (1 - $normalizedTaxRate) / $trailingAverageCapital)
    'FY24 to FY26 incremental after-tax return' = '{0:P1}' -f $incrementalReturn
    'Estimated valuation-date diluted common shares' = $effectiveShares
    'Gross common plus outstanding awards' = $fullIssuedAwards
    'Gross common plus maximum awards' = $fullIssuedAwards + $maximumExtraPerformanceUnits
    'Nine-month new/existing customer growth / prior total' = '{0:P2}' -f ($nineMonthNewExistingGrowth / $financialInputs['Revenue'][4])
    'Nine-month current-deal growth / prior total' = '{0:P2}' -f ($nineMonthCurrentDealRevenue / $financialInputs['Revenue'][4])
    'Nine-month growth bridge residual' = Format-USDMillions ($financialInputs['Revenue'][3] -
        $financialInputs['Revenue'][4] - $nineMonthNewExistingGrowth - $nineMonthCurrentDealRevenue)
    'TTM vs year-ago TTM growth' = '{0:P1}' -f ($trailingRevenue / ($financialInputs['Revenue'][1] +
        $financialInputs['Revenue'][4] - $nineMonthFY25Revenue) - 1)
}
$metrics.GetEnumerator() | ForEach-Object { '{0} = {1}' -f $_.Key, $_.Value }
