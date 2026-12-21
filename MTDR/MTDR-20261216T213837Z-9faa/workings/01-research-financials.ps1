$filed = [ordered]@{
    'Revenue, GAAP'                    = @(3696.277d, 3504.981d, 2806.785d, 3020.672d, 2848.285d)
    'Revenue from customers'           = @(3656.514d, 3478.958d, 2817.621d, 3505.567d, 2846.968d)
    'Operating income'                 = @(1226.542d, 1434.698d, 1209.322d, 978.025d, 983.794d)
    'Net income, consolidated'         = @(860.769d, 971.343d, 910.359d, 592.933d, 645.230d)
    'Net income, parent'               = @(759.221d, 885.322d, 846.074d, 526.900d, 566.674d)
    'DD&A'                             = @(1195.358d, 974.300d, 716.688d, 950.809d, 889.847d)
    'Cash drilling and completion'     = @(1542.253d, 1222.831d, 1192.800d, 1177.707d, 1093.010d)
    'Cash midstream capex'              = @(297.746d, 283.881d, 165.719d, 96.033d, 237.436d)
    'Cash other PP&E capex'             = @(4.246d, 5.691d, 3.636d, 3.697d, 3.047d)
    'Working-capital investment'       = @(-176.189d, -13.080d, -50.027d, 27.019d, -177.127d)
    'SBC cash-flow addback'             = @(18.327d, 14.982d, 13.661d, 17.529d, 14.641d)
    'SBC recognized as liability'      = @(11.451d, 13.565d, 11.380d, 15.849d, 8.795d)
    'Cash upstream lease/property buys' = @(339.126d, 454.443d, 187.655d, 1277.510d, 261.831d)
    'Cash major acquisitions/deposit'  = @(0d, 1831.214d, 1676.132d, 824.708d, 0d)
    'Cash other midstream acquisition'  = @(0d, 0d, 0d, 6.200d, 0d)
    'Operating cash flow'              = @(2425.015d, 2246.885d, 1867.828d, 2002.106d, 1950.566d)
    'Interest expense'                 = @(208.520d, 171.687d, 121.520d, 192.326d, 153.475d)
    'Realized derivative gain (loss)'   = @(21.679d, 12.724d, -9.575d, -247.151d, 13.607d)
    'Unrealized derivative gain (loss)' = @(18.084d, 13.299d, -1.261d, -237.744d, -12.290d)
}
$check = 100d / (1.10d * 1.10d)
if ([Math]::Round($check, 6) -ne 82.644628d) { throw 'Decimal check failed.' }

$filed['Organic cash capex, total'] = for ($i=0; $i -lt 5; $i++) {
    $filed['Cash drilling and completion'][$i] + $filed['Cash midstream capex'][$i] + $filed['Cash other PP&E capex'][$i]
}
$lines = foreach ($key in $filed.Keys) {
    $v = $filed[$key]
    $ttm = $v[0] + $v[3] - $v[4]
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $key,$ttm,$v[0],$v[1],$v[2]
}
'| Line ($m) | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
'|---|---:|---:|---:|---:|'
$lines
''
'| Segment | What it sells and how it earns | FY 2025 revenue | FY 2024 revenue | FY 2025 operating income |'
'|---|---|---:|---:|---:|'
'| Exploration and production | Own oil and gas/NGL sales, purchased-gas marketing, and derivatives in GAAP revenues | {0:N1} | {1:N1} | 1,064.9 |' -f (3227.055d+99.346d+21.679d+18.084d),(3129.598d+22.186d+12.724d+13.299d)
'| Midstream | Fees for gathering, processing, transportation and water, plus purchased-gas and hydrocarbon sales | {0:N1} | {1:N1} | 278.3 |' -f (11.695d+549.865d+153.685d),(14.236d+453.464d+171.911d)
'| Unallocated corporate costs | Corporate overhead | 0.0 | 0.0 | (116.6) |'
'| Intersegment eliminations | Internal midstream services | (385.1) | (312.4) | 0.0 |'
'| Consolidated | All operations | 3,696.3 | 3,505.0 | 1,226.5 |'
''
'Point diluted share proxy (millions): {0:F6}' -f (123.747774d + 0.080d)
'TTM EBIT / interest: {0:F2}' -f ((1226.542d+978.025d-983.794d)/(208.520d+192.326d-153.475d))
'TTM EBIT excluding unrealized hedges / interest: {0:F2}' -f ((1226.542d+978.025d-983.794d-(18.084d-237.744d+12.290d))/(208.520d+192.326d-153.475d))
'Organic cash retained after capex, before acquisitions: FY25 {0:N1}, FY24 {1:N1}, FY23 {2:N1}' -f (2425.015d-$filed['Organic cash capex, total'][0]),(2246.885d-$filed['Organic cash capex, total'][1]),(1867.828d-$filed['Organic cash capex, total'][2])


$septemberDebt = 951d + 2400d + 1002d + 650d
$datedProFormaDebt = 2250d + 2400d + (1002d - 160d) + 850d
$parentAvailability = 2750d - 2250d - 53.059d
''
'Consolidated September face debt ($m): {0:N0}' -f $septemberDebt
'Indicative debt after disclosed October-November activity ($m): {0:N0}' -f $datedProFormaDebt
'Parent November implied committed headroom ($m): {0:N1}' -f $parentAvailability
'FY25 own-hydrocarbon revenue/BOE: {0:F2}' -f (3238.750d/75.581d)
'FY25 direct netback/BOE before overhead: {0:F2}' -f ((3238.750d-415.810d-66.787d-275.629d)/75.581d)
'FY25 cash D/C/E per BOE produced: {0:F2}' -f (1542.253d/75.581d)
'2026 BLM purchase per net acre: {0:N0}' -f (1160000000d/5154d)
'Sep 2026 trailing EBIT before all commodity derivatives ($m): {0:N1}' -f (1220.773d + 239.079d + 207.370d)

