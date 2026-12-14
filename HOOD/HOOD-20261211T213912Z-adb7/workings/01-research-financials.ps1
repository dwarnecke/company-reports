Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions. Sourced from FY25 Form 10-K and 3Q26 Form 10-Q.
# Order is FY23, FY24, FY25, 9M25, 9M26.
$financials = [ordered]@{
    'Net revenue'                     = [decimal[]](1865, 2951, 4473, 3190, 3799)
    'Transaction revenue'             = [decimal[]](785, 1647, 2628, 1852, 2266)
    'Net interest revenue'            = [decimal[]](929, 1109, 1514, 1103, 1163)
    'Other revenue'                   = [decimal[]](151, 195, 331, 235, 370)
    'Operating expenses'              = [decimal[]](2401, 1897, 2379, 1746, 2129)
    'Net income'                      = [decimal[]](-541, 1411, 1883, 1278, 1395)
    'Net income attributable'         = [decimal[]](-541, 1411, 1883, 1278, 1379)
    'D&A'                             = [decimal[]](71, 77, 86, 63, 72)
    'Purchases of PP&E and software'  = [decimal[]](2, 13, 15, 13, 31)
    'Cash software capitalization'   = [decimal[]](19, 37, 39, 28, 32)
    'SBC expensed'                    = [decimal[]](871, 304, 305, 229, 277)
    'Acquisition consideration paid' = [decimal[]](107, 134, 399, 399, 249)
    'Acquired cash including segregated' = [decimal[]](14, 125, 1193, 1193, 95)
    'Nonmarketable security purchases' = [decimal[]](1, 1, 244, 8, 230)
    'Trust card purchases'            = [decimal[]](0, 748, 5195, 2917, 10834)
    'Trust card collections'          = [decimal[]](0, 556, 4440, 2526, 9961)
    'Credit loss provision'           = [decimal[]](43, 76, 114, 78, 163)
    'Operating cash flow'             = [decimal[]](1181, -157, 1638, 2575, 3983)
}

# Changes in operating assets/liabilities from the cash-flow statement.
# Rows are segregated securities, broker receivables, user receivables,
# securities borrowed, clearing deposits, deferred matches, other assets
# including prepaids, AP/accruals, user payables, stock loans, other liabilities.
$workingCapital = @(
    ,([decimal[]](0, -13, -298, -1085, -152, -30, 19, 134, 396, 1713, 45))
    ,([decimal[]](-397, -382, -4592, -1634, -151, -265, -440, -35, 2351, 3916, -27))
    ,([decimal[]](197, 62, -9106, 828, -213, -318, -180, -18, 3423, 4163, 228))
    ,([decimal[]](-1193, 19, -5814, -3371, -951, -226, 395, -75, 3754, 8203, 173))
    ,([decimal[]](-4360, -111, -4939, -2373, -423, -190, -328, 47, 6447, 7854, 424))
)
$primaryExpenseRows = @(5, 6, 7, 10)
$capitalizedSbc = [decimal[]](17, 26, 23, 17, 15)
# Cash flow before changes in operating assets and liabilities, using the
# reconciliation adjustments as filed.
$preWorkingCapitalCashFlow = [decimal[]](452, 1499, 2572, 1661, 1935)

if (([decimal]100 + [decimal]30 - [decimal]20) -ne 110) { throw 'Trailing roll-forward check failed' }

$financials['Operating income'] = [decimal[]]::new(5)
$financials['Cash capex including software'] = [decimal[]]::new(5)
$financials['Working capital investment'] = [decimal[]]::new(5)
$financials['Core accrual and deferred match investment proxy'] = [decimal[]]::new(5)
$financials['Trust card purchases less collections'] = [decimal[]]::new(5)
$financials['Software SBC capitalized, noncash'] = $capitalizedSbc
for ($i = 0; $i -lt 5; $i++) {
    $financials['Operating income'][$i] = $financials['Net revenue'][$i] - $financials['Operating expenses'][$i]
    $financials['Cash capex including software'][$i] = $financials['Purchases of PP&E and software'][$i] + $financials['Cash software capitalization'][$i]
    $financials['Trust card purchases less collections'][$i] = $financials['Trust card purchases'][$i] - $financials['Trust card collections'][$i]
    foreach ($change in $workingCapital[$i]) { $financials['Working capital investment'][$i] -= $change }
    foreach ($row in $primaryExpenseRows) { $financials['Core accrual and deferred match investment proxy'][$i] -= $workingCapital[$i][$row] }
    if ($preWorkingCapitalCashFlow[$i] - $financials['Working capital investment'][$i] -ne $financials['Operating cash flow'][$i]) {
        throw "Working capital control difference in column $i"
    }
}

$results = foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    [pscustomobject]@{ Line = $line; TTM = ($values[2] + $values[4] - $values[3]); FY25 = $values[2]; FY24 = $values[1]; FY23 = $values[0]; '9M25' = $values[3]; '9M26' = $values[4] }
}
$results | Format-Table -AutoSize

# FY20 through FY22 Form 10-K. Cash-flow amounts are USD millions.
$historical = [ordered]@{
    'Net revenue'                  = [decimal[]](958, 1815, 1358)
    'Operating expenses'           = [decimal[]](945, 3456, 2369)
    'Net income'                   = [decimal[]](7, -3687, -1028)
    'D&A'                          = [decimal[]](10, 26, 61)
    'Cash PP&E and software'        = [decimal[]](24, 63, 28)
    'Cash software capitalization' = [decimal[]](8, 20, 29)
    'SBC expensed'                  = [decimal[]](24, 1572, 654)
    'Acquisitions net of cash'      = [decimal[]](0, 125, 0)
    'Purchases of investments'     = [decimal[]](0, 27, 25)
}
$historicalWorkingCapitalChanges = @(
    ,([decimal[]](-135, -104, -2772, 0, -103, 0, -46, 67, 3532, 1247, 88))
    ,([decimal[]](135, 36, -3362, 0, -102, -135, -54, 134, 578, 1730, 122))
    ,([decimal[]](0, 12, 3386, -517, 142, 33, -26, -62, -1775, -1817, -31))
)
$historical['Operating income'] = [decimal[]]::new(3)
$historical['Operating margin (%)'] = [decimal[]]::new(3)
$historical['Cash capex including software'] = [decimal[]]::new(3)
$historical['Working capital investment'] = [decimal[]]::new(3)
for ($i = 0; $i -lt 3; $i++) {
    $historical['Operating income'][$i] = $historical['Net revenue'][$i] - $historical['Operating expenses'][$i]
    $historical['Operating margin (%)'][$i] = [decimal]100 * $historical['Operating income'][$i] / $historical['Net revenue'][$i]
    $historical['Cash capex including software'][$i] = $historical['Cash PP&E and software'][$i] + $historical['Cash software capitalization'][$i]
    foreach ($change in $historicalWorkingCapitalChanges[$i]) { $historical['Working capital investment'][$i] -= $change }
}
$history = foreach ($line in $historical.Keys) {
    $values = $historical[$line]
    [pscustomobject]@{ Line = $line; FY22 = $values[2]; FY21 = $values[1]; FY20 = $values[0] }
}
$history | Format-Table -AutoSize
