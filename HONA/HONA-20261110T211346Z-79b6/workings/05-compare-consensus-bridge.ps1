# HONA compare-stage calculations
# Valuation date: 2026-11-10. USD millions except ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the independently reconstructed DCF functions and inputs. Capture its
# printed audit so this script emits only compare-stage results.
$auditOutput = . .\04-refute-recompute.ps1

function DecimalFactor([decimal]$rate,[int]$periods) {
    [decimal]$factor=1
    if($periods -gt 0){1..$periods | ForEach-Object {$factor=$factor*(1+$rate)}}
    return $factor
}
if((100*(DecimalFactor 0.10 2)) -ne 121){throw 'decimal arithmetic test failed'}

# S&P Global consensus reproduced by Simply Wall St, updated 2026-11-08.
[decimal]$consRevenue2026=18449; [decimal]$consRevenue2027=19774; [decimal]$consRevenue2028=21291
[decimal]$consNi2026=2345; [decimal]$consNi2027=2772; [decimal]$consNi2028=3170

# Period 1: 2026-11-11 to 2027-11-10 (51 calendar days in 2026, 314 in 2027).
# Period 2 crosses leap year 2028 (51 days in 2027, 315 in 2028).
[decimal]$p1ConsRevenue=($consRevenue2026*51+$consRevenue2027*314)/365
[decimal]$p1ConsNi=($consNi2026*51+$consNi2027*314)/365
[decimal]$p2ConsRevenue=($consRevenue2027*51+$consRevenue2028*315)/366
[decimal]$p2ConsNi=($consNi2027*51+$consNi2028*315)/366

# Model operating statements as corrected in refute. O4 has no operating
# statement; the unconditional series assigns it zero, transparently.
$p1=@(
 [pscustomobject]@{Id='O1';P=[decimal]0.30;Revenue=[decimal]19400.020;NI=[decimal]2608.240},
 [pscustomobject]@{Id='O2';P=[decimal]0.53;Revenue=[decimal]18931.360;NI=[decimal]2427.336},
 [pscustomobject]@{Id='O3';P=[decimal]0.15;Revenue=[decimal]18458.640;NI=[decimal]1952.573}
)
$p2=@(
 [pscustomobject]@{Id='O1';P=[decimal]0.30;Revenue=[decimal]21130.002;NI=[decimal]3166.170},
 [pscustomobject]@{Id='O2';P=[decimal]0.53;Revenue=[decimal]20004.990;NI=[decimal]2733.676},
 [pscustomobject]@{Id='O3';P=[decimal]0.15;Revenue=[decimal]18532.924;NI=[decimal]1749.028}
)
function WeightedStatement([object[]]$rows){
 [decimal]$revenue=0;[decimal]$ni=0
 foreach($x in $rows){$revenue+=$x.P*$x.Revenue;$ni+=$x.P*$x.NI}
 [pscustomobject]@{Revenue=$revenue;NI=$ni;EPS=$ni/$shares}
}
$p1Weighted=WeightedStatement $p1
$p2Weighted=WeightedStatement $p2
$p1O2=$p1|Where-Object Id -eq 'O2';$p2O2=$p2|Where-Object Id -eq 'O2'

# Gap: consensus minus O2. No disclosed basis difference is quantifiable, so
# basis is set to zero for the arithmetic and the margin residual contains any
# undisclosed basis difference.
function Gap([decimal]$consRev,[decimal]$consNi,[pscustomobject]$o2){
 [decimal]$gap=$consNi-$o2.NI
 [decimal]$netMargin=$o2.NI/$o2.Revenue
 [decimal]$basis=0
 [decimal]$scale=($consRev-$o2.Revenue)*$netMargin
 [decimal]$margin=$gap-$basis-$scale
 [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;O2Margin=$netMargin;Check=$basis+$scale+$margin-$gap}
}
$gap1=Gap $p1ConsRevenue $p1ConsNi $p1O2
$gap2=Gap $p2ConsRevenue $p2ConsNi $p2O2

# Convention-only fair-value bridges. They do not adopt any outside value.
function O4AtRate([decimal]$rate,[decimal]$denominator){
 [decimal]$total=126.8;[decimal]$days=24
 return [decimal]([double]($total/$denominator)/[math]::Pow([double](1+$rate),[double]($days/365)))
}
function WeightedDcf([decimal]$rate){
 $script:r=$rate
 $a1=AuditCase $c1;$a2=AuditCase $c2;$a3=AuditCase $c3
 return 0.30*$a1.Value+0.53*$a2.Value+0.15*$a3.Value+0.02*(O4AtRate $rate $shares)
}
function DcfSet([decimal]$rate){
 $script:r=$rate
 $a1=AuditCase $c1;$a2=AuditCase $c2;$a3=AuditCase $c3
 [pscustomobject]@{O1=$a1.Value;O2=$a2.Value;O3=$a3.Value;O4=(O4AtRate $rate $shares);Weighted=(0.30*$a1.Value+0.53*$a2.Value+0.15*$a3.Value+0.02*(O4AtRate $rate $shares))}
}

[decimal]$baseRate=0.0939
[decimal]$baseShares=317.7
$script:r=$baseRate;$script:shares=$baseShares
[decimal]$baseValue=WeightedDcf $baseRate
[decimal]$rate90=WeightedDcf 0.09
[decimal]$rate92=WeightedDcf 0.092
$script:shares=$baseShares
$baseSet=DcfSet $baseRate;$rate90Set=DcfSet 0.09;$rate92Set=DcfSet 0.092

# Terminal-growth bridge: set a single terminal growth convention for O1-O3.
$script:r=$baseRate;$script:shares=$baseShares
[decimal]$g1=$c1.G;[decimal]$g2=$c2.G;[decimal]$g3=$c3.G
$c1.G=0.025;$c2.G=0.025;$c3.G=0.025
[decimal]$allG25=WeightedDcf $baseRate
$g25Set=DcfSet $baseRate
$c1.G=0.02;$c2.G=0.02;$c3.G=0.02
[decimal]$allG20=WeightedDcf $baseRate
$g20Set=DcfSet $baseRate
$c1.G=$g1;$c2.G=$g2;$c3.G=$g3

# Basic-share diagnostic from Morningstar/Market Matters. The model correctly
# retains 317.7 diluted shares; this is not an adopted input.
$script:r=$baseRate;$script:shares=317.031836
[decimal]$basicShareValue=WeightedDcf $baseRate
$basicSet=DcfSet $baseRate
$script:shares=$baseShares;$script:r=$baseRate

Write-Output ("CONSENSUS|P1|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p1ConsRevenue,$p1ConsNi,($p1ConsNi/$shares))
Write-Output ("MODEL_WEIGHTED|P1|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p1Weighted.Revenue,$p1Weighted.NI,$p1Weighted.EPS)
Write-Output ("MODEL_O2|P1|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p1O2.Revenue,$p1O2.NI,($p1O2.NI/$shares))
Write-Output ("GAP|P1|NI={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|Check={4}" -f $gap1.Gap,$gap1.Basis,$gap1.Scale,$gap1.Margin,$gap1.Check)
Write-Output ("CONSENSUS|P2|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p2ConsRevenue,$p2ConsNi,($p2ConsNi/$shares))
Write-Output ("MODEL_WEIGHTED|P2|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p2Weighted.Revenue,$p2Weighted.NI,$p2Weighted.EPS)
Write-Output ("MODEL_O2|P2|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $p2O2.Revenue,$p2O2.NI,($p2O2.NI/$shares))
Write-Output ("GAP|P2|NI={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|Check={4}" -f $gap2.Gap,$gap2.Basis,$gap2.Scale,$gap2.Margin,$gap2.Check)
Write-Output ("BRIDGE|Base={0:N6}|Rate9.0={1:N6}|Effect9.0={2:N6}|Rate9.2={3:N6}|Effect9.2={4:N6}" -f $baseValue,$rate90,($rate90-$baseValue),$rate92,($rate92-$baseValue))
Write-Output ("BRIDGE|AllG2.5={0:N6}|EffectG2.5={1:N6}|AllG2.0={2:N6}|EffectG2.0={3:N6}|BasicShares={4:N6}|EffectBasicShares={5:N6}" -f $allG25,($allG25-$baseValue),$allG20,($allG20-$baseValue),$basicShareValue,($basicShareValue-$baseValue))
foreach($name in @('O1','O2','O3','O4','Weighted')){
 Write-Output ("BRIDGE_EFFECT|{0}|Rate9.0={1:N6}|Rate9.2={2:N6}|AllG2.5={3:N6}|AllG2.0={4:N6}|BasicShares={5:N6}" -f $name,(($rate90Set.$name)-($baseSet.$name)),(($rate92Set.$name)-($baseSet.$name)),(($g25Set.$name)-($baseSet.$name)),(($g20Set.$name)-($baseSet.$name)),(($basicSet.$name)-($baseSet.$name)))
}
