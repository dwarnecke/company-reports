Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# USD millions. MarketScreener main NYSE listing, annual income statement and EPS table, December 4 snapshot.
[decimal[]]$streetRevenue=9289,9319,9630
[decimal[]]$streetIncome=2396,2402,2527
[decimal[]]$streetPretax=3168,3204,3359
[decimal[]]$streetNativeEPS=5.692,6.037,6.581
# Zoetis September 2026 10-Q, nine-month US GAAP.
[decimal[]]$actualYTD=7121,1883,2353,4.51
# Direct Q4 observations within the same table. FY28 Q4 is the annual residual, since Q4 is not quoted.
[decimal[]]$streetQ4Revenue=2172,2182,($streetRevenue[2]-2318-2539-2495)
[decimal[]]$streetQ4Income=443.6,430.8,($streetIncome[2]-547-691-633)
[decimal[]]$streetQ4Pretax=574.4,594.1
[decimal]$shares=406.316147
[decimal]$days=27
[decimal]$q4Period=92
[decimal]$q4PortionOfFullYear=0.24
# Independently rebuilt operating model, rounded here to 0.001m (precision exceeds report).
[decimal[]]$bRev=9506.011,10011.588
[decimal[]]$bNI=2509.101,2611.092
[decimal[]]$bEBIT=3449.894,3621.068
[decimal[]]$bInterest=283.836,315.888
[decimal[]]$weightedRev=9506.011,9968.131
[decimal[]]$weightedNI=2509.037,2549.511

if (([decimal]1.10*[decimal]1.10) -ne [decimal]1.21) {throw 'Known decimal multiplication failed.'}
$stub=$days/$q4Period
$previous=$q4PortionOfFullYear*$stub
$next=1-$previous
$results=@()
for ($p=0;$p -lt 2;$p++) {
    $rv=$streetRevenue[$p+1]+$stub*($streetQ4Revenue[$p]-$streetQ4Revenue[$p+1])
    $ni=$streetIncome[$p+1]+$stub*($streetQ4Income[$p]-$streetQ4Income[$p+1])
    $pt=$null
    if ($p -eq 0) {$pt=$streetPretax[1]+$stub*($streetQ4Pretax[0]-$streetQ4Pretax[1])}
    $streetEPS=$ni/$shares
    $gap=$ni-$bNI[$p]
    $scale=($rv-$bRev[$p])*$bNI[$p]/$bRev[$p]
    $unknown=$gap-$scale
    $bPretax=$bEBIT[$p]-$bInterest[$p]
    $pretaxGap=$null
    $unallocatedWedge=$null
    if ($null -ne $pt) {
        $pretaxGap=$pt-$bPretax
        $unallocatedWedge=($pt-$ni)-($bPretax-$bNI[$p])
        if ([math]::Abs($gap-($pretaxGap-$unallocatedWedge)) -gt [decimal]0.0000001) {throw 'Pretax check failed.'}
    }
    $results+=[pscustomobject]@{
       Period=$p+1;StreetR=$rv;StreetNI=$ni;StreetEPS=$streetEPS
       WeighR=$weightedRev[$p];WeighNI=$weightedNI[$p];WeighEPS=$weightedNI[$p]/$shares
       BaseR=$bRev[$p];BaseNI=$bNI[$p];BaseEPS=$bNI[$p]/$shares
       Gap=$gap;Scale=$scale;BasisAndMargin=$unknown
       StreetPretax=$pt;BasePretax=$bPretax;PretaxGap=$pretaxGap;ImpliedBelowPretaxWedge=$unallocatedWedge

    }
}
'Stub Q4 weight={0:P6}; current December Q4 slice for next calendar year={1:P6}; forthcoming fiscal slice={2:P6}' -f $stub,$previous,$next
foreach ($r in $results) {
    'P{0} consensus revenue {1:F3} net income {2:F3} EPS {3:F4} ; weighted {4:F3} / {5:F3} / {6:F4} ; B {7:F3} / {8:F3} / {9:F4}' -f $r.Period,$r.StreetR,$r.StreetNI,$r.StreetEPS,$r.WeighR,$r.WeighNI,$r.WeighEPS,$r.BaseR,$r.BaseNI,$r.BaseEPS
    'P{0} net gap {1:F3}; scale {2:F3}; non-scale residual {3:F3}; consensus / B EBT {4:F3} / {5:F3}; EBT gap {6:F3}; implied below-pretax gap {7:F3}' -f $r.Period,$r.Gap,$r.Scale,$r.BasisAndMargin,$r.StreetPretax,$r.BasePretax,$r.PretaxGap,$r.ImpliedBelowPretaxWedge
}
'MCH rounded-denominator-only diagnostic: {0:F2}; September face net debt excl leases, less unrestricted cash and securities: {1}' -f ([decimal]81.33*421/$shares),([decimal]9150-(1333-2)-200)


