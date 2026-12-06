$ErrorActionPreference = 'Stop'
$cadToUsd = [decimal]1.0801 / [decimal]1.5412
# Q3 2026 TELUS MD&A 5.4 direct contribution, CAD millions.
$mobileRevenue = [decimal]2296
$mobileDirectCost = [decimal]736
$fixedRevenue = [decimal]1558
$fixedDirectCost = [decimal]481
# CRTC CTMR 2026, Figures 5 and 34. USD translation uses the baseline cross.
$phoneLines = [decimal]37.7
$internetLines = [decimal]17.1
$marketUsd = [ordered]@{
    'Industry 2024' = 59.6
    'Retail phone 2024' = 31.0
    'Retail phone 2020' = 25.9
    'Retail fixed internet 2024' = 16.0
    'Retail fixed internet 2020' = 13.3
    'Wireless capex in 2022' = 3.8
    'Wireless capex in 2024' = 3.6
    'B.C. compute economic injection described by TELUS' = 9.0
    'Bell Saskatchewan announced capex' = 1.7
}
foreach ($row in $marketUsd.GetEnumerator()) {
    '{0}: {1:N2} USD billion' -f $row.Key, ([decimal]$row.Value * $cadToUsd)
}
'Mobile direct margin: {0:P1}' -f (($mobileRevenue - $mobileDirectCost) / $mobileRevenue)
'Fixed direct margin: {0:P1}' -f (($fixedRevenue - $fixedDirectCost) / $fixedRevenue)
'Period-10 line expansion vs 2024, phone / internet: {0:P1} / {1:P1}' -f ([decimal]45 / $phoneLines - 1), ([decimal]20.5 / $internetLines - 1)
