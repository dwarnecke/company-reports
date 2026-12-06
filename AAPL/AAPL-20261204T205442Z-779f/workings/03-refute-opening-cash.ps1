param([switch]$Recompute)
$ErrorActionPreference='Stop'
# USD millions, Apple SEC officer certificates or prospectus supplements.
# Face value and annual coupon, with two payments per year for these USD notes.
$groups=[ordered]@{
    'Nov 4, 2013 offering' = @(@(3000,0.0385))
    'Nov 6, 2014 offering' = @(@(1000,0.0445))
    'Nov 10, 2023 offering' = @(@(1500,0.04),@(500,0.0415),@(1000,0.043),@(1250,0.0485))
    'Nov 11, May 2017 offering' = @(@(2000,0.032))
    'Nov 11, 2020 offering' = @(@(1750,0.0165),@(2500,0.0265))
    'Nov 12, 2025 offering' = @(@(1500,0.04),@(1000,0.042),@(1000,0.045),@(1000,0.0475))
    'Nov 13, 2015 offering' = @(@(2000,0.04375))
    'Nov 13, November 2017 offering' = @(@(1500,0.03),@(1250,0.0375))
}
$euroPrincipal2026=[decimal]1400; $euroRate2026=[decimal]0.01625
$euroPrincipal2031=[decimal]1000; $euroRate2031=[decimal]0.005
$usdPerEuro=[decimal]1.0801
$oldExcess=[decimal]120.96917086
$shares=[decimal]14.592305
if(([decimal]1000*[decimal]0.06/2) -ne 30){throw 'Semiannual coupon arithmetic check'}
$usdCoupon=[decimal]0
foreach($key in $groups.Keys){
    $amount=[decimal]0
    $rows=$groups[$key]
    if($rows[0] -isnot [array]){$rows=,$rows}
    foreach($pair in $rows){$amount+=[decimal]$pair[0]*[decimal]$pair[1]/2}
    $usdCoupon+=$amount
    "$key USD million $amount"
}
$eurCoupon=$euroPrincipal2026*$euroRate2026+$euroPrincipal2031*$euroRate2031
$couponBn=($usdCoupon+$eurCoupon*$usdPerEuro)/1000
"USD coupons $usdCoupon million; EUR coupons $eurCoupon million; USD total $couponBn billion; excess $($oldExcess-$couponBn); weighted effect $(-$couponBn/$shares)"
if($Recompute){& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Write -ExtraExcess (-$couponBn)
    & (Join-Path $PSScriptRoot '03-refute-recheck.ps1') -CouponBn $couponBn -Write
}
