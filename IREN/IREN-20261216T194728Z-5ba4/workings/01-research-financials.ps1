$ErrorActionPreference = 'Stop'

# USD millions. June 2026 10-K F-7/F-10 and September 2026 10-Q pp. 8, 11–12, 32–33.
$periods = [ordered]@{
    FY26 = @(707.007,-1046.714,-702.621,417.729,2998.006,1335.081,205.023,9.144,1841.662,107.573,203.439,10.184,92.483,2100.418,59.251,128.795,578.212)
    FY25 = @(501.023,17.327,86.941,181.136,573.456,799.171,42.642,12.476,-1.674,0,19.502,0,0,245.886,11.045,16.394,484.629)
    FY24 = @(187.192,-27.234,-28.920,50.470,141.855,338.054,23.636,-7.833,2.558,0,18.600,0,0,52.219,0.098,3.105,184.087)
    Sep26 = @(228,-186,-263,148,2131,2693,106,160,645,65,337,0,-13,529,73,200,28)
    Sep25 = @(240,-76,385,85,180,100,72,-27,22,0,0,0,0,142,9,7,233)
}
$labels = @('Revenue','Operating income','Net income','D&A','Facility and other PP&E cash capex','Computer hardware cash capex','SBC','Working capital investment before customer deferrals','Cash source from deferred revenue','Cash intangible purchases','Investing deposits and prepayments','Deposits on right-of-use assets','Net acquisition cash paid','Operating cash flow','Finance expense','AI Cloud revenue','Bitcoin Mining revenue')
$unrestrictedCash = [decimal]3522
$debtCarrying = [decimal]9897
$financeLeases = [decimal]311
$basicShares = [decimal]424357381
$serviceRsus = [decimal]34206417
$performanceRsus = [decimal]6000440
$options = [decimal]5050763
$nvidiaRights = [decimal]30000000
$convertiblePrincipal = @(212.310,233.389,1000,1150,1150,3000)
$conversionPrice = @(16.81,13.64,85.63,51.40,51.40,73.07)
$adjustedEbitda = @(245.672,66,92)
$leaseAssetAdditions = @(291.592,1.686,0.347,96,0)

# Older IFRS comparative data in the FY24 20-F, statements and Note 28.
$earlierPeriods = [ordered]@{
    FY22 = @(59.037,0.307,-419.770,7.741,83.654,210.593,13.896,-6.295,0,0,22.038,0,0,21.557)
    FY23 = @(75.509,-153.851,-171.871,30.856,116.064,0,14.356,-7.752,0,0,7.363,0,0,6.045)
}

if (([decimal]10 + [decimal]6 - [decimal]4) -ne [decimal]12) { throw 'Decimal TTM check failed.' }
$ttm = @()
for ($index = 0; $index -lt $labels.Count; $index++) {
    $ttm += [decimal]$periods.FY26[$index] + [decimal]$periods.Sep26[$index] - [decimal]$periods.Sep25[$index]
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $labels[$index],$ttm[$index],$periods.FY26[$index],$periods.FY25[$index],$periods.FY24[$index]
}
'TTM cash PP&E | {0:F3}' -f ($ttm[4] + $ttm[5])
'Noncash right-of-use asset additions, TTM and annual | {0:F3} | {1:F3} | {2:F3} | {3:F3}' -f ([decimal]$leaseAssetAdditions[0] + [decimal]$leaseAssetAdditions[3] - [decimal]$leaseAssetAdditions[4]),$leaseAssetAdditions[0],$leaseAssetAdditions[1],$leaseAssetAdditions[2]
'TTM working capital investment incl. deferrals | {0:F3}' -f ($ttm[7] - $ttm[8])
'TTM operating cash flow ex. reported deferred revenue movement | {0:F3}' -f ($ttm[13] - $ttm[8])
'TTM EBIT / finance expense | {0:F2}' -f ($ttm[1] / $ttm[14])
'TTM adjusted EBITDA / finance expense | {0:F2}' -f (([decimal]$adjustedEbitda[0] + [decimal]$adjustedEbitda[1] - [decimal]$adjustedEbitda[2]) / $ttm[14])
'Carrying debt plus finance leases minus unrestricted cash | {0:F0}' -f ($debtCarrying + $financeLeases - $unrestrictedCash)
'Latest-count gross dilution, service and performance RSUs, before strike-based claims | {0:F0}' -f ($basicShares + $serviceRsus + $performanceRsus)
'Latest-count gross dilution, service and performance RSUs and options | {0:F0}' -f ($basicShares + $serviceRsus + $performanceRsus + $options)
$conversionShares = [decimal]0
for ($index = 0; $index -lt $convertiblePrincipal.Count; $index++) {
    $conversionShares += [decimal]$convertiblePrincipal[$index] * 1000000 / [decimal]$conversionPrice[$index]
}
'Gross initial convertible share equivalents | {0:F0}' -f $conversionShares
'Gross including awards, options, NVIDIA rights and all convertibles | {0:F0}' -f ($basicShares + $serviceRsus + $performanceRsus + $options + $nvidiaRights + $conversionShares)
foreach ($entry in $earlierPeriods.GetEnumerator()) {
    '{0} IFRS revenue, EBIT, net, D&A, cash PP&E, SBC, WC investment, deposits and CFO | {1}' -f $entry.Key, ( @($entry.Value[0], $entry.Value[1], $entry.Value[2], $entry.Value[3], ([decimal]$entry.Value[4] + [decimal]$entry.Value[5]), $entry.Value[6], $entry.Value[7], $entry.Value[10], $entry.Value[13]) -join ' | ')
}
