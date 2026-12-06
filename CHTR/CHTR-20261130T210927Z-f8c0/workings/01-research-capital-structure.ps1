$ErrorActionPreference = 'Stop'

# Charter 3Q26 Debt Schedule & Share Count, pp. 5-7 and 9; Charter 3Q26 10-Q, Notes 5-9.
# Debt amounts are USD millions. Share inputs are shares and Class A share equivalents.
[decimal]$principal = 108574
[decimal]$cash = 573
[decimal]$equipmentFacility = 1696
[decimal]$vendorFinance = 1200
[decimal]$parentRedeemablePreferred = 159
[decimal]$parentCommon = 114454222
[decimal]$advanceNewhouseCommonUnits = 15511283
[decimal]$coxCommonUnits = 33586045
[decimal]$coxPreferredShareEquivalents = 12567840
[decimal]$incrementalRestrictedStockUnits = 1262745
[decimal]$incrementalOptions = 25
[decimal]$coxPreferredFace = 6000
[decimal]$coxPreferredCoupon = 0.06875
[decimal]$coxPreferredConversionPrice = 477.41
[decimal]$redemptionThreshold = 1.30
[decimal]$publishedFullyDiluted = 177382160

# Total bar values in Charter's maturity profile, with years without a bar omitted.
$maturities = [ordered]@{
    '2026' = 75; '2027' = 2305; '2028' = 6516; '2029' = 7183; '2030' = 16588;
    '2031' = 9383; '2032' = 6537; '2033' = 6117; '2034' = 6001; '2035' = 3900;
    '2036' = 2441; '2037' = 1500; '2038' = 4197; '2039' = 1921; '2040' = 1200;
    '2041' = 3919; '2042' = 2737; '2043' = 500; '2045' = 3500; '2047' = 1757;
    '2048' = 2430; '2049' = 731; '2050' = 2355; '2051' = 2227; '2052' = 1884;
    '2053' = 2020; '2054' = 750; '2055' = 1250; '2056' = 1000; '2061' = 3250;
    '2062' = 1400; '2063' = 1000
}

# Charter November 18, 2026 tender results, accepted principal and USD cash per USD 1,000.
$tender = [ordered]@{ '2051' = @(528, 576.70); '2061' = @(1274, 543.71); '2062' = @(917, 548.83) }

[decimal]$commonEquivalent = $parentCommon + $advanceNewhouseCommonUnits + $coxCommonUnits
[decimal]$dilutedWithSeparatePreferred = $commonEquivalent + $incrementalRestrictedStockUnits + $incrementalOptions
[decimal]$dilutedAsConverted = $dilutedWithSeparatePreferred + $coxPreferredShareEquivalents
if ($dilutedAsConverted -ne $publishedFullyDiluted) { throw 'Share count failed to reconcile.' }
Write-Output "Common equivalents before employee dilution: $commonEquivalent"
Write-Output "Diluted common equivalents with preferred treated separately: $dilutedWithSeparatePreferred"
Write-Output "Published fully diluted, as converted: $dilutedAsConverted"
Write-Output "Cox annual preferred distribution on face (USD millions): $($coxPreferredFace * $coxPreferredCoupon)"
Write-Output "Cox preferred optional redemption stock-price hurdle (USD): $($coxPreferredConversionPrice * $redemptionThreshold)"
Write-Output "Sept. 30 principal less cash: $($principal - $cash)"
Write-Output "Sept. 30 principal plus EIP borrowing plus deferred vendor financing less cash: $($principal + $equipmentFacility + $vendorFinance - $cash)"
Write-Output "Same including separate parent redeemable preferred at initial fair value: $($principal + $equipmentFacility + $vendorFinance + $parentRedeemablePreferred - $cash)"

[decimal]$tenderedPrincipal = 0
[decimal]$tenderCash = 0
foreach ($year in $tender.Keys) {
    [decimal]$accepted = $tender[$year][0]
    [decimal]$price = $tender[$year][1]
    $tenderedPrincipal += $accepted
    $tenderCash += $accepted * $price / 1000
}
Write-Output "Principal accepted: $tenderedPrincipal"
Write-Output ('Estimated tender consideration excluding accrued interest and fees: {0:N3}' -f $tenderCash)
Write-Output ('Tender principal less consideration: {0:N3}' -f ($tenderedPrincipal - $tenderCash))

[decimal]$maturityTotal = 0
[decimal]$maturitiesThrough2031 = 0
$schedule = foreach ($year in $maturities.Keys) {
    [decimal]$scheduled = $maturities[$year]
    $maturityTotal += $scheduled
    if ([int]$year -le 2031) { $maturitiesThrough2031 += $scheduled }
    [decimal]$accepted = 0
    if ($tender.Contains($year)) { $accepted = $tender[$year][0] }
    [pscustomobject]@{ Year = $year; SeptemberPrincipal = $scheduled; AfterTenderOnly = $scheduled - $accepted }
}
$schedule | Format-Table -AutoSize
Write-Output "Scheduled through 2031: $maturitiesThrough2031"
Write-Output "Maturity chart sum: $maturityTotal; difference versus reported principal: $($maturityTotal - $principal)"
