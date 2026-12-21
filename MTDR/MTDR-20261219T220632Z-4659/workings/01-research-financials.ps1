$ErrorActionPreference = 'Stop'

# Filed amounts in $000. Columns: FY25, FY24, FY23, 9M26, 9M25.
# Matador 2025 10-K Item 8 and September 2026 10-Q Item 1 and MD&A.
$financials = [ordered]@{
    'Revenue, reported' = @(3696277,3504981,2806785,3020672,2848285)
    'Realized derivative gain (loss)' = @(21679,12724,-9575,-247151,13607)
    'Unrealized derivative gain (loss)' = @(18084,13299,-1261,-237744,-12290)
    'Oil and gas revenue' = @(3238750,3143834,2545599,3128436,2535933)
    'Operating income' = @(1226542,1434698,1209322,978025,983794)
    'Net income, consolidated' = @(860769,971343,910359,592933,645230)
    'Net income, attributable' = @(759221,885322,846074,526900,566674)
    'D&A including depletion' = @(1195358,974300,716688,950809,889847)
    'Stock-based compensation, cash-flow addback' = @(18327,14982,13661,17529,14641)
    'Drilling, completion and equipping, cash' = @(1542253,1222831,1192800,1177707,1093010)
    'Midstream capex, cash' = @(297746,283881,165719,96033,237436)
    'Other PP&E capex, cash' = @(4246,5691,3636,3697,3047)
    'Change in operating assets and liabilities, investment' = @(-176189,-13080,-50027,27019,-177127)
    'Oil and gas property purchases' = @(339126,454443,187655,1277510,261831)
    'Named upstream transactions, including deposits' = @(0,1831214,1676132,63750,0)
    'Named midstream acquisition plus other midstream assets' = @(0,0,0,767158,0)
    'Operating cash flow' = @(2425015,2246885,1867828,2002106,1950566)
    'GAAP interest expense' = @(208520,171687,121520,192326,153475)
}
$equityFY25 = [decimal]5996652
$equityFY24 = [decimal]5457432
$debtFY25 = [decimal]3402102
$debtFY24 = [decimal]3325408
$cashFY25 = [decimal]15314
$cashFY24 = [decimal]23033
$normalTax = [decimal]0.25
$sharesNovember = [decimal]123747774
$dilutionQ3 = [decimal]80000
$parentRevolverNovember = [decimal]2250
$parentRevolverCommitments = [decimal]2750
$parentLettersSeptember = [decimal]53.1
$sanMateoRevolverSeptember = [decimal]1002
$sanMateoRevolverPaydown = [decimal]160
$consolidatedDebtSeptemberPrincipal = [decimal]5003
$sanMateoRefinancingNotes = [decimal]850
$sanMateoLoanRepaid = [decimal]650

function Join-Trailing([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}

if ((Join-Trailing @(100,90,80,75,70)) -ne 105) { throw 'Trailing period arithmetic check failed.' }

function Format-FinancialRow([string]$label, [decimal[]]$values) {
    $display = @((Join-Trailing $values), $values[0], $values[1], $values[2]) |
        ForEach-Object { '{0:N3}' -f ($_ / [decimal]1000) }
    '| ' + $label + ' | ' + ($display -join ' | ') + ' |'
}

$capex = for ($column = 0; $column -lt 5; $column++) {
    [decimal]$financials['Drilling, completion and equipping, cash'][$column] +
    [decimal]$financials['Midstream capex, cash'][$column] +
    [decimal]$financials['Other PP&E capex, cash'][$column]
}
$acquisitions = for ($column = 0; $column -lt 5; $column++) {
    [decimal]$financials['Oil and gas property purchases'][$column] +
    [decimal]$financials['Named upstream transactions, including deposits'][$column] +
    [decimal]$financials['Named midstream acquisition plus other midstream assets'][$column]
}
$unhedgedRevenue = for ($column = 0; $column -lt 5; $column++) {
    [decimal]$financials['Revenue, reported'][$column] -
    [decimal]$financials['Realized derivative gain (loss)'][$column] -
    [decimal]$financials['Unrealized derivative gain (loss)'][$column]
}
$financials.Add('Cash capex, excluding purchases of properties and businesses', $capex)
$financials.Add('Gross cash acquisitions and property purchases', $acquisitions)
$financials.Add('Commercial revenue, excluding derivative marks and settlements', $unhedgedRevenue)

'| Financials, $ millions | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
'|---|---:|---:|---:|---:|'
foreach ($entry in $financials.GetEnumerator()) { Format-FinancialRow $entry.Key $entry.Value }

$operatingIncome = Join-Trailing $financials['Operating income']
$interest = Join-Trailing $financials['GAAP interest expense']
$unrealizedDerivatives = Join-Trailing $financials['Unrealized derivative gain (loss)']
$averageCapital = ($equityFY25 + $debtFY25 - $cashFY25 + $equityFY24 + $debtFY24 - $cashFY24) / 2
$unhedgedOperatingIncomeFY25 = [decimal]$financials['Operating income'][0] -
    [decimal]$financials['Realized derivative gain (loss)'][0] -
    [decimal]$financials['Unrealized derivative gain (loss)'][0]
$approximateDebt = $consolidatedDebtSeptemberPrincipal + ($parentRevolverNovember - 951) +
    $sanMateoRefinancingNotes - $sanMateoLoanRepaid - $sanMateoRevolverPaydown
$parentLiquidity = $parentRevolverCommitments - $parentRevolverNovember - $parentLettersSeptember
$outstandingSharesDiluted = $sharesNovember + $dilutionQ3
[pscustomobject]@{
    ReportedEbitInterestCover = [decimal]::Round($operatingIncome / $interest, 2)
    EbitInterestCoverExcludingDerivativeMarks = [decimal]::Round(($operatingIncome - $unrealizedDerivatives) / $interest, 2)
    ApproximateGrossPrincipalAfterDisclosedEventsMillions = $approximateDebt
    EstimatedParentUnusedCommitmentMillions = $parentLiquidity
    EstimatedSanMateoRevolverAfterNoteProceedsMillions = $sanMateoRevolverSeptember - $sanMateoRevolverPaydown
    EstimatedDilutedShares = $outstandingSharesDiluted
    FY25BookReturnOnCapitalPct = [decimal]::Round(100 * (1 - $normalTax) * $unhedgedOperatingIncomeFY25 / $averageCapital, 2)
}
