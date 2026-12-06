Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions. 2025 Form 10-K Item 8 (full year), Sept 2026 Form 10-Q Item 1 (comparative nine months).
# Each row is FY2025, 9M2026, 9M2025. Cash outlays below are shown as positive unless cash-flow signs are specified.
$statement = [ordered]@{
    Revenue=@(200.966,181.712,141.073)
    OperatingIncome=@(83.276,54.635,58.531)
    PretaxIncome=@(85.932,53.509,60.578)
    NetIncome=@(60.458,52.481,37.690)
    DandA=@(18.616,19.509,13.205)
    SBCExpense=@(20.427,20.939,14.537)
    SBCCashFlow=@(20.427,21.053,14.537)
    OperatingCashFlow=@(115.800,96.873,79.586)
    GrossPPEPurchases=@(69.691,83.055,48.308)
    FinanceLeasePrincipal=@(2.524,2.769,1.770)
    AcquisitionsAndIntangibles=@(4.231,0.584,0.815)
    NonmarketableEquityPurchases=@(18.330,2.544,18.260)
    HeldForSaleConstruction=@(2.432,1.612,1.797)
    VentureDistributions=@(2.554,1.037,0)
    RDExpense=@(57.372,59.409,40.237)
    CashTax=@(7.578,2.926,6.293)
    Ads=@(196.175,177.449,138.037)
    FamilyOther=@(2.584,2.987,1.784)
    FamilyOperatingIncome=@(102.469,67.410,71.702)
    RealityLabsRevenue=@(2.207,1.276,1.252)
    RealityLabsOperatingIncome=@(-19.193,-12.775,-13.171)
}
# Cash-flow signs for AR, other current assets, AP, other current liabilities, other assets, other liabilities.
$workingCapital = @(
    @(-1.815,-0.089,-0.014,1.077,-0.481,0.437),
    @(-3.272,-4.166,1.242,7.602,-4.973,2.910),
    @(0.660,-0.348,-0.637,-2.883,-0.209,0.868)
)
# FY2025 operating return benchmark on average FY2024 and FY2025 financing-method capital.
# Rows hold equity, note book debt, finance leases, cash and marketable securities, private investments.
$benchmark = [ordered]@{
    Meta = @{FY24=@(182.637,28.826,0.709,77.815,6.070); FY25=@(217.243,58.744,1.184,81.592,27.524);
        EBIT=83.276; Pretax=85.932; Tax=9.544}
    Alphabet = @{FY24=@(325.084,14.182,1.677,95.657,37.982); FY25=@(415.265,48.543,2.500,126.843,68.687);
        EBIT=129.039; Pretax=158.826; Tax=26.656}
}

$assumedTaxRate = [decimal]0.10
$discount = [decimal]1
foreach ($year in 1..2) { $discount *= 1+$assumedTaxRate }
if ([decimal]::Round(100/$discount,4) -ne [decimal]82.6446) { throw 'Known value failed' }

$current = @()
$broad = @()
foreach ($period in $workingCapital) {
    $current += -([decimal]$period[0]+[decimal]$period[1]+[decimal]$period[2]+[decimal]$period[3])
    $broad += $current[-1]-[decimal]$period[4]-[decimal]$period[5]
}
$statement['CurrentWorkingCapitalInvestment'] = $current
$statement['BroadWorkingCapitalInvestment'] = $broad
$ttm = [ordered]@{}
foreach ($key in $statement.Keys) {
    $three = $statement[$key]
    $ttm[$key] = [decimal]$three[0]+[decimal]$three[1]-[decimal]$three[2]
}
$ttm['TaxProvision'] = $ttm.PretaxIncome-$ttm.NetIncome
$ttm['IssuerCashCapex'] = $ttm.GrossPPEPurchases+$ttm.FinanceLeasePrincipal
$ttm['IssuerFreeCashFlow'] = $ttm.OperatingCashFlow-$ttm.IssuerCashCapex
$ttm['FamilyRevenue'] = $ttm.Ads+$ttm.FamilyOther
if ($ttm.FamilyRevenue+$ttm.RealityLabsRevenue -ne $ttm.Revenue -or
    $ttm.FamilyOperatingIncome+$ttm.RealityLabsOperatingIncome -ne $ttm.OperatingIncome) { throw 'Segment bridge failed' }
'FY2025 | 9M2026 | 9M2025 | TTM (USD billions)'
foreach ($key in $ttm.Keys) {
    if ($statement.Contains($key)) {
        '{0}: {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $key,$statement[$key][0],$statement[$key][1],$statement[$key][2],$ttm[$key]
    } else { '{0}: TTM {1:F3}' -f $key,$ttm[$key] }
}

# Normalization cross-checks. Legal releases and operating expense effects stay visibly separate.
$normalizedEbit = $ttm.OperatingIncome+[decimal]11.890
$q3OperatingIncome = [decimal]12.988
$q3ReportedRevenue = [decimal]64.601
$q3RecurringEbit = $q3OperatingIncome+[decimal]9.890
'Operating income with separately identified multistate charge removed: TTM {0:F3}; Q3 {1:F3}; Q3 margin {2:P3}' -f
    $normalizedEbit,$q3RecurringEbit,($q3RecurringEbit/$q3ReportedRevenue)

foreach ($name in $benchmark.Keys) {
    $h = $benchmark[$name]
    $capital = @(foreach ($data in @($h.FY24,$h.FY25)) {
        [decimal]$data[0]+[decimal]$data[1]+[decimal]$data[2]-[decimal]$data[3]-[decimal]$data[4]
    })
    $afterTaxOperating = [decimal]$h.EBIT*(1-[decimal]$h.Tax/[decimal]$h.Pretax)
    $averageCapital = ($capital[0]+$capital[1])/2
    '{0} FY25 return {1:P3}, capital FY24 {2:F3}, FY25 {3:F3}' -f $name, ($afterTaxOperating/$averageCapital),$capital[0],$capital[1]
}

