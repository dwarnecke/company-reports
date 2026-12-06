$ErrorActionPreference = 'Stop'

# USD millions. FY2025 Form 10-K and September 2026 Form 10-Q, statements of
# operations and cash flows. Columns are FY2025, 9M2025, 9M2026.
$reported = [ordered]@{
    Sales = 6054.525, 4065.332, 4418.374
    CostOfSales = 3556.947, 2482.441, 2741.178
    Marketing = 1379.880, 937.237, 1329.934
    Technology = 459.912, 326.357, 388.217
    Overhead = 673.603, 486.874, 514.501
    EBIT = -15.817, -167.577, -555.456
    NetIncome = 3.710, -132.716, -515.260
    DA = 275.488, 201.486, 229.383
    SBCExpense = 339.311, 236.020, 233.794
    SBCSoftware = 23.5, 17.466, 19.173
    PropertyCash = 15.352, 11.396, 55.431
    SoftwareCash = 131.154, 93.432, 113.460
    LicenseCash = 7.956, 4.343, 2.068
    AcquisitionCash = 16.381, 0, 0
    AcquisitionEquity = 28.708, 0, 0
    ReceivableFlow = -57.695, -17.673, 13.797
    PrepaidFlow = -16.423, -25.097, -18.092
    PayableFlow = 132.182, 54.988, 127.675
    UserReceivableFlow = 60.688, 0, 0
    UserLiabilityFlow = -44.452, 42.899, 42.729
    OtherOperatingFlow = 23.048, 21.544, 18.871
    OperatingCashFlow = 662.855, 342.382, 63.026
    InterestCash = 27.881, 18.630, 29.602
    GamingTaxes = 2110.590, 1440.781, 1609.036
}

if (([decimal]105 / (1 + [decimal]0.05)) -ne 100) { throw 'Known PV failed.' }
$ttm = [ordered]@{}
foreach ($line in $reported.Keys) {
    $fy, $comparable, $latest = [decimal[]]$reported[$line]
    $ttm[$line] = $fy - $comparable + $latest
}
$ttm.Gross = $ttm.Sales - $ttm.CostOfSales
if ($ttm.Gross - $ttm.Marketing - $ttm.Technology - $ttm.Overhead -ne $ttm.EBIT) {
    throw 'Operating income does not add up.'
}
$ttm.CashCapex = $ttm.PropertyCash + $ttm.SoftwareCash
$ttm.CorporateWC = -($ttm.ReceivableFlow + $ttm.PrepaidFlow + $ttm.PayableFlow)
$ttm.AllOpWC = $ttm.CorporateWC - $ttm.UserReceivableFlow - $ttm.UserLiabilityFlow - $ttm.OtherOperatingFlow
$ttm.SBCRate = $ttm.SBCSoftware / $ttm.Sales
[pscustomobject]$ttm | Format-List
