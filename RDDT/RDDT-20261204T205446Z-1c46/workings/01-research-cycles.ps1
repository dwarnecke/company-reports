$ErrorActionPreference = 'Stop'
# IAB/PwC reports in USD millions. The 2020 same-quarter comparison uses the
# rounding and percentage in the published study.
$dotComPeak = [decimal]8087
$dotComTrough = [decimal]6010
$gfcPeak = [decimal]23448
$gfcTrough = [decimal]22661
# Reddit March 2024 S-1/A, quarterly statements, USD thousands.
$reddit2021Revenue = 79003,108054,121187,176672
$reddit2021Operating = -56793,-70441,-7166,7187
$reddit2022Revenue = [decimal]666701
$reddit2022Operating = [decimal]-172162
$reddit2023Revenue = [decimal]804029
$reddit2023Operating = [decimal]-140161
$reddit2022OtherWorkingCapitalCashFlows = -30230,-1911,10905,21481

function Get-Total([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    $total
}
if ((Get-Total @(2,3)) -ne [decimal]5) { throw 'Total calculation failed.' }
$reddit2021Sales = Get-Total $reddit2021Revenue
$reddit2021Ebit = Get-Total $reddit2021Operating
'Dot-com two-year decline: {0:P2}' -f ($dotComTrough / $dotComPeak - 1)
'Financial crisis one-year decline: {0:P2}' -f ($gfcTrough / $gfcPeak - 1)
'Reddit FY2021, FY2022 and FY2023 margin: {0:P2}, {1:P2}, {2:P2}' -f (
    $reddit2021Ebit / $reddit2021Sales), ($reddit2022Operating / $reddit2022Revenue), ($reddit2023Operating / $reddit2023Revenue)
'Reddit 2021-2023 revenue-weighted operating margin: {0:P2}' -f (
    ($reddit2021Ebit + $reddit2022Operating + $reddit2023Operating) / ($reddit2021Sales + $reddit2022Revenue + $reddit2023Revenue))
'FY2022 cash invested in working capital (USD thousands): {0}' -f (-(Get-Total $reddit2022OtherWorkingCapitalCashFlows))
