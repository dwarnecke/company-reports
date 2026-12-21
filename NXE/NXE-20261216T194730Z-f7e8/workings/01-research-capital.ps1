$ErrorActionPreference = 'Stop'
$cadPerUsd = [decimal]1.5461 / [decimal]1.0704 # ECB, 2026-12-16
$novemberCdis = [long]128789658 # ASX Appendix 4A, 2026-12-03, 1:1
$novemberNonCdiShares = [long]560411770
$decemberCouponShares = [long]509151 # ASX notice dated 2026-12-10
$basicShares = $novemberCdis + $novemberNonCdiShares + $decemberCouponShares
$options = [long]44793433
$convertibleShares = [long]23299161
$shares2023 = [long]525340525
$cashCad = [decimal]567.172
$shortTermCad = [decimal]254.398
$inventoryPounds = [decimal]2.702411
$spot = [decimal]89.78
$physicalTrustValueUsd = [decimal]7350269513 # Sprott physical uranium value, 2026-12-15
$physicalTrustPounds = [decimal]81697348
$debtPrincipal = [decimal]250
$cashCoupon = [decimal]0.06
$nineMonthCashMineCapexCad = [decimal]159.456 + [decimal]16.909
$initialBudgetCad = [decimal]2200
$cadInputs = [ordered]@{
    'Cash' = $cashCad
    'Short-term investments' = $shortTermCad
    'Cash and short-term investments' = $cashCad + $shortTermCad
    'Strategic inventory book cost' = [decimal]341.150
    'IsoEnergy carrying value' = [decimal]181.010
    'IsoEnergy disclosed fair value' = [decimal]229.721
    'Debentures at Q3 fair value' = [decimal]508.521
    'Outstanding 2024 debentures at Q3 fair value' = [decimal]374.257
    'Working capital' = [decimal]248.380
    'Lease cash payments' = [decimal]6.355
    'Surety bonds' = [decimal]15.472
    'CNSC year-four surety guarantee' = [decimal]61.848
    '2025 equity raise gross' = [decimal]948.6
    '2025 equity raise net' = [decimal]903.728
    'Revised initial capex' = $initialBudgetCad
    'Old initial capital including early works' = 1300
    'Revised cash operating cost per pound' = [decimal]13.86
    'Old cash operating cost per pound' = [decimal]7.58
    'Sustaining and closure total' = 785
    'Closure included in total' = 70
    'Nine-month 2026 key management compensation' = [decimal]54.315
    'Nine-month 2026 reported additions to assets under construction' = [decimal]246.259
    'Nine-month 2026 exploration-to-construction carrying-value transfer' = [decimal]721.609
    'Nine-month 2026 capitalized interest, accrual' = [decimal]4.777
    '2026 ownership-related associate purchase' = [decimal]25
    'October 2025 North American issuance per share' = [decimal]12.08
    'Lowest disclosed option strike' = [decimal]5.31
    'Highest disclosed option strike' = [decimal]13.32
    'FY25 one-time IsoEnergy impairment' = [decimal]81.009
    'FY23 one-time IsoEnergy deconsolidation gain' = [decimal]204.038
    'FY25 debenture mark-to-market loss' = [decimal]78.178
    'FY24 debenture mark-to-market gain' = [decimal]18.375
    'FY23 debenture mark-to-market loss' = [decimal]48.745
    'Cameco 2024 uranium revenue' = 2677
    'Cameco 2025 uranium revenue' = 2874
    'Denison Phoenix 2023 initial capex' = [decimal]419.4
    'Denison Phoenix 2026 initial capex' = 600
    'Denison Phoenix project cash operating cost/lb' = [decimal]8.51
}
foreach ($entry in $cadInputs.GetEnumerator()) {
    $usd = [decimal]$entry.Value / $cadPerUsd
    Write-Output ('{0} | CAD {1} | USD {2:F3}' -f $entry.Key, $entry.Value, $usd)
}
Write-Output ('Share count (basic, gross options-only, options plus conversion): {0:N0}, {1:N0}, {2:N0}' -f $basicShares, ($basicShares + $options), ($basicShares + $options + $convertibleShares))
Write-Output ('Basic share count growth since FY23: {0:P2}' -f ([decimal]$basicShares / [decimal]$shares2023 - 1))
Write-Output ('Cash coupon (US$M per year): {0:N2}' -f ($debtPrincipal * $cashCoupon))
Write-Output ('Strategic inventory at observed spot before selling costs (US$M): {0:N2}' -f ($inventoryPounds * $spot))
Write-Output ('Physical trust benchmark, December 15 (USD per pound): {0:F4}' -f ($physicalTrustValueUsd / $physicalTrustPounds))
Write-Output ('Initial budget less identified 9M26 mine PP&E and advances, less Q3 cash and short-term investments (illustrative US$M): {0:N2}' -f (($initialBudgetCad - $nineMonthCashMineCapexCad - $cashCad - $shortTermCad) / $cadPerUsd))
Write-Output ('Historical TTM coverage, operating expense subtotal divided by debenture interest: {0:N2}x' -f ([decimal](-89836 - 99541 + 53189) / [decimal](46446 + 27182 - 34443)))
