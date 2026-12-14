$ErrorActionPreference = 'Stop'

# UEC FY2026 10-K, F-6/F-7 and Notes 13-14; Q1 FY2027 10-Q, pp. 9-10, 14, 22, 28.
# All financial inputs are in USD thousands. Column order is FY26, FY25, FY24, Oct-26 quarter, Oct-25 quarter.
$financials = [ordered]@{
    'Revenue' = 37250, 66837, 224, 0, 0
    'Gross profit' = 16895, 24477, 37, 0, 0
    'Operating income (loss)' = -133147, -73321, -56402, -48632, -29822
    'Net income (loss)' = -137311, -87656, -29221, -57970, -10341
    'D&A and accretion (cash-flow statement)' = 6921, 4486, 2183, 2292, 1479
    'D&A excluding accretion (derived)' = 4721, 2832, 1195, 1710, 950
    'SBC expensed' = 8041, 6015, 5172, 3596, 1679
    'SBC capitalized' = 5, 3, 0, 4, 1
    'Cash PP&E capex' = 8783, 5480, 1988, 2616, 1128
    'Sweetwater acquisition cash' = 0, 179598, 0, 0, 0
    'Acquired mineral rights and properties' = 0, 215, 1440, 0, 0
    'Equity-accounted additional interests and capital contributions' = 41052, 538, 12114, 0, 0
    'Equity securities purchased' = 40428, 25695, 12115, 0, 0
    'Mineral property expense' = 102365, 66064, 32383, 33123, 20920
    'Of which expensed development' = 57799, 33891, 6650, 23244, 13444
    'Of which expensed exploration' = 23228, 11140, 14669, 4783, 3717
    'Conversion project expense' = 6284, 0, 0, 2291, 0
    'Operating cash flow' = -98558, -64458, -106487, -53381, -34308
    'Interest expense and finance costs' = 2072, 1446, 827, 476, 723
    'Net cash from share issuances' = 529958, 287513, 176708, 64, 342760
}
$inventoryCashFlow = 1145, -2305, -69626, -2452, -2077
$prepaidReceivableCashFlow = -2315, 232, -74, -2075, -3004
$payableCashFlow = 7622, -2993, 10360, -10333, -4473
# Signed segment operating inputs in order Wyoming, Texas, Saskatchewan, Other, corporate.
$segmentRevenue = 0, 0, 0, 0, 37250
$segmentCostOfSales = 0, 0, 0, 0, 20355
$segmentDaa = 5126, 1591, 181, 19, 4
$segmentOtherOpEx = 64067, 28993, 17494, 1472, 31095
$basicShares = [decimal]495652696
$fy24Shares = [decimal]410355768
$fy25Shares = [decimal]454015855
$fy26Shares = [decimal]495572369
$octOptions = [decimal]3774307
$optionStrike = [decimal]3.97
$octRsus = [decimal]1535168
$julyMaximumPrsus = [decimal]2863154
$octCash = [decimal]434672
$octQOperatingCashUsed = [decimal]53381
$octQCapex = [decimal]2616

if (([decimal]10 * [decimal]0.2 + [decimal]1) -ne [decimal]3) { throw 'Decimal arithmetic check failed.' }
$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$inventoryCashFlow[$i] + [decimal]$prepaidReceivableCashFlow[$i] + [decimal]$payableCashFlow[$i])
}
$financials['Working-capital investment (core)'] = $workingCapital
$financials['Inventory investment'] = $inventoryCashFlow | ForEach-Object { -[decimal]$_ }
'| Line, USD millions | TTM Oct. 31, 2026 | FY2026 | FY2025 | FY2024 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $financials.GetEnumerator()) {
    $values = $line.Value
    $ttm = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $line.Key, ($ttm / 1000), ([decimal]$values[0] / 1000), ([decimal]$values[1] / 1000), ([decimal]$values[2] / 1000)
}
$segmentIncome = for ($i = 0; $i -lt $segmentRevenue.Count; $i++) {
    ([decimal]$segmentRevenue[$i] - [decimal]$segmentCostOfSales[$i] - [decimal]$segmentDaa[$i] - [decimal]$segmentOtherOpEx[$i]) / 1000
}
'Segment operating income (USD millions, Wyoming/Texas/Saskatchewan/Other/Corporate) = {0}' -f ($segmentIncome -join ', ')
$fullyDiluted = $basicShares + $octOptions + $octRsus + $julyMaximumPrsus
'Maximum gross-share proxy = {0:N0}, with estimated gross option proceeds of ${1:N2}' -f $fullyDiluted, ($octOptions * $optionStrike)
'Basic share growth FY24 to latest = {0:P2}, FY25 to FY26 = {1:P2}' -f (($basicShares / $fy24Shares) - 1), (($fy26Shares / $fy25Shares) - 1)
'Cash runway at latest quarterly operating and PP&E burn in quarters = {0:N2}' -f ($octCash / ($octQOperatingCashUsed + $octQCapex))
'Latest quarter rough expense ratio, EBIT / interest and finance costs = {0:N2}' -f ([decimal]-48632 / [decimal]476)
'FY26 and FY25 inventory resale gross dollars/lb = {0:N2}, {1:N2}' -f ([decimal]16895/400), ([decimal]24477/810)

