$ErrorActionPreference = 'Stop'

# USD millions except shares (also millions), percentages and ratios.
$latestBasic = [decimal]3031.501149
$novemberIssued = [decimal]86.206897
$employeeDilution = [decimal]34
$preferredMillions = [decimal]0.05
$conversionLow = [decimal]499.8126
$conversionHigh = [decimal]624.7657
$augustDebt = [decimal]125337
$augustLiquidAssets = [decimal](36369 + 708)
$issuanceNet = [decimal](9900 + 10000)
$novemberPrincipal = [decimal[]](2000,1750,2250,2500,1500)
$coupons = [decimal[]](0.0700,0.0745,0.0785,0.0800,0.0865)
$ttmEBIT = [decimal]23057
$ttmDA = [decimal]10881
$ttmInterest = [decimal]5104
$buybacks = @(,([decimal[]](93,0.4))) + @(,([decimal[]](600,3.9))) + @(,([decimal[]](1200,10.6)))
$history = [ordered]@{
    '2018' = [decimal[]](39383,13264)
    '2019' = [decimal[]](39506,13535)
    '2020' = [decimal[]](39068,13896)
    '2022' = [decimal[]](42440,10926)
    '2023' = [decimal[]](49954,13093)
    '2024' = [decimal[]](52961,15353)
}

if ([decimal]3 * [decimal]1.1 * [decimal]1.1 -ne [decimal]3.63) { throw 'Decimal check failed' }
$basic = $latestBasic + $novemberIssued
$low = $basic + $employeeDilution + $preferredMillions * $conversionLow
$high = $basic + $employeeDilution + $preferredMillions * $conversionHigh
$couponBill = [decimal]0
for ($i = 0; $i -lt $coupons.Count; $i++) { $couponBill += $novemberPrincipal[$i] * $coupons[$i] }
'Basic common roll-forward: {0:N3}m' -f $basic
'Common-equivalent dilution: {0:N3}m to {1:N3}m, midpoint {2:N3}m' -f $low,$high,(($low + $high) / 2)
'Financing-only pro forma borrowings: ${0:N0}m; cash and securities: approximately ${1:N0}m' -f ($augustDebt + 10000),($augustLiquidAssets + $issuanceNet)
'Annual added cash coupon: ${0:N3}m; weighted-average coupon: {1:P2}' -f $couponBill,($couponBill / 10000)
'Trailing EBIT / interest {0:N2}x; EBITDA / interest {1:N2}x; EBIT / interest including full new coupons {2:N2}x' -f ($ttmEBIT / $ttmInterest),(($ttmEBIT + $ttmDA) / $ttmInterest),($ttmEBIT / ($ttmInterest + $couponBill))
'Repurchase prices FY26/FY25/FY24: {0}' -f (($buybacks | ForEach-Object { '${0:N0}' -f ($_[0] / $_[1]) }) -join ', ')
'FY24 to FY26 growth in GAAP EBIT / cumulative FY25 and FY26 cash capex: {0:P1}' -f (([decimal]20606 - 15353) / (21215 + 55663))
'2019 indicative server revenue per shipment (assuming 9.3% volume decline): {0:P1}' -f ([decimal]0.884 / [decimal]0.907 - 1)
$margins = @{}
foreach ($year in $history.Keys) {
    $margins[$year] = $history[$year][1] / $history[$year][0]
    'FY{0} GAAP operating margin: {1:P2}' -f $year,$margins[$year]
}
'FY18-19 simple mean: {0:P2}; FY22-23 simple mean: {1:P2}' -f (($margins['2018'] + $margins['2019']) / 2),(($margins['2022'] + $margins['2023']) / 2)
