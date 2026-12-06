# PHM refute-stage assumption checks. USD millions and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function D([string]$x){[decimal]$x}

[decimal]$test=(D '10')/(D '4')
if($test -ne (D '2.5')){throw 'Decimal arithmetic test failed'}
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

# Reported SG&A is reduced by favorable adjustments to previously recorded
# insurance reserves. Adding those adjustments back gives a conservative
# comparison to forecast SG&A ratios without assuming future releases.
$years=[ordered]@{
    FY2023=[pscustomobject]@{HomeRevenue=D '15598.707';SGA=D '1312.642';ReserveRelease=D '130.841'}
    FY2024=[pscustomobject]@{HomeRevenue=D '17318.521';SGA=D '1321.276';ReserveRelease=D '333.853'}
    FY2025=[pscustomobject]@{HomeRevenue=D '16743.522';SGA=D '1573.928';ReserveRelease=D '42.298'}
    Q3_2026=[pscustomobject]@{HomeRevenue=D '3859.030';SGA=D '397.198';ReserveRelease=D '0'}
}
Write-Output 'Period | reported SG&A/revenue | ex-release SG&A/revenue'
foreach($k in $years.Keys){
    $x=$years[$k]
    [decimal]$reported=$x.SGA/$x.HomeRevenue
    [decimal]$normalized=($x.SGA+$x.ReserveRelease)/$x.HomeRevenue
    Write-Output ("{0} | {1:P4} | {2:P4}" -f $k,$reported,$normalized)
}

# Weighted coupon on filed September 30, 2026 senior-note principal.
[decimal]$couponCost=(D '400')*(D '0.0425')+(D '300')*(D '0.07875')+(D '400')*(D '0.06375')+(D '300')*(D '0.06')+(D '400')*(D '0.049')
[decimal]$seniorPrincipal=D '1800'
Write-Output ("Filed senior-note weighted coupon={0:P6}; model P1-P4 debt rate=5.750000%" -f ($couponCost/$seniorPrincipal))

# Interest reclassification check.
[decimal]$ytdExpensedInterest=D '81.979'
[decimal]$ytdHomeRevenue=D '10973.638'
Write-Output ("YTD capitalized-interest amortization/home revenue={0:P6}; model reclassification=0.750000%" -f ($ytdExpensedInterest/$ytdHomeRevenue))
