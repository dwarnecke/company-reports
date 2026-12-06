# Compare-stage diagnostics for SARO.
# USD millions except shares, EPS and per-share values.
# Outside consensus is the QDD Research data-aggregator series dated 2026-11-09.
# Its EPS is an adjusted/non-GAAP series: its 2025 "actual" of $1.19 matches
# StandardAero adjusted EPS rather than filed GAAP diluted EPS of $0.83.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

# Known decimal arithmetic test.
[decimal]$sanity=(D '100')/(D '4')
if($sanity -ne (D '25')){throw 'decimal arithmetic failed'}

# Common model inputs.
[decimal]$shares=D '328.498879'
[decimal]$tax=D '0.24'

# Outside annual consensus: FY2026, FY2027, FY2028.
$consRev=@((D '6534'),(D '7129'),(D '7773'))
$consAdjEps=@((D '1.55'),(D '1.81'),(D '2.12'))

# Rebase calendar years to model periods. P1 has 51 days of 2026 and 314 of
# 2027. P2 has 51 days of 2027 and 315 of leap-year 2028.
[decimal]$p1Old=D '51'; [decimal]$p1New=D '314'; [decimal]$p1Days=D '365'
[decimal]$p2Old=D '51'; [decimal]$p2New=D '315'; [decimal]$p2Days=D '366'
[decimal]$consP1Rev=($consRev[0]*$p1Old+$consRev[1]*$p1New)/$p1Days
[decimal]$consP2Rev=($consRev[1]*$p2Old+$consRev[2]*$p2New)/$p2Days
[decimal]$consP1Eps=($consAdjEps[0]*$p1Old+$consAdjEps[1]*$p1New)/$p1Days
[decimal]$consP2Eps=($consAdjEps[1]*$p2Old+$consAdjEps[2]*$p2New)/$p2Days
[decimal]$consP1NI=$consP1Eps*$shares
[decimal]$consP2NI=$consP2Eps*$shares

# Corrected model schedules from Stage 4. O4 is zero-valued but its operating
# path remains in the probability-weighted P1/P2 accounting diagnostic.
$prob=@((D '0.33'),(D '0.47'),(D '0.17'),(D '0.03'))
$p1Rev=@((D '7105.933364'),(D '6920.197141'),(D '6739.537980'),(D '6025.171790'))
$p2Rev=@((D '7714.023738'),(D '7304.828835'),(D '6739.537980'),(D '5281.496175'))
$p1NI=@((D '470.585'),(D '429.043'),(D '333.376'),(D '199.042972'))
$p2NI=@((D '544.504'),(D '466.009'),(D '284.850'),(D '-38.407276'))

function Weighted([decimal[]]$values,[decimal[]]$weights){
  [decimal]$total=0
  for($i=0;$i -lt $values.Count;$i++){$total += $values[$i]*$weights[$i]}
  return $total
}
[decimal]$modelP1Rev=Weighted $p1Rev $prob
[decimal]$modelP2Rev=Weighted $p2Rev $prob
[decimal]$modelP1NI=Weighted $p1NI $prob
[decimal]$modelP2NI=Weighted $p2NI $prob
[decimal]$modelP1Eps=$modelP1NI/$shares
[decimal]$modelP2Eps=$modelP2NI/$shares

# Highest-probability O2 path.
[decimal]$o2P1Rev=$p1Rev[1]; [decimal]$o2P2Rev=$p2Rev[1]
[decimal]$o2P1NI=$p1NI[1]; [decimal]$o2P2NI=$p2NI[1]
[decimal]$o2P1Margin=$o2P1NI/$o2P1Rev; [decimal]$o2P2Margin=$o2P2NI/$o2P2Rev

# Quantifiable basis items excluded from outside adjusted EPS but included in
# model GAAP NI. Amortization is re-based from the filed estimates: Q4 2026
# $37.183m, FY2027 $148.092m, FY2028 $146.870m. SBC is modeled at 0.3% revenue.
[decimal]$amortP1=(D '37.183')*(D '51')/(D '92')+(D '148.092')*(D '314')/(D '365')
[decimal]$amortP2=(D '148.092')*(D '51')/(D '366')+(D '146.870')*(D '315')/(D '366')
[decimal]$sbcP1=$o2P1Rev*(D '0.003')
[decimal]$sbcP2=$o2P2Rev*(D '0.003')
[decimal]$basisP1=($amortP1+$sbcP1)*(1-$tax)
[decimal]$basisP2=($amortP2+$sbcP2)*(1-$tax)

[decimal]$gapP1=$consP1NI-$o2P1NI
[decimal]$gapP2=$consP2NI-$o2P2NI
[decimal]$scaleP1=($consP1Rev-$o2P1Rev)*$o2P1Margin
[decimal]$scaleP2=($consP2Rev-$o2P2Rev)*$o2P2Margin
[decimal]$marginP1=$gapP1-$basisP1-$scaleP1
[decimal]$marginP2=$gapP2-$basisP2-$scaleP2

# Reuse the filed-driver model to change only the discount convention toward
# the outside MCH Research method. Suppress the earlier script's printout.
$null = . "$PSScriptRoot\03-model-dcf.ps1"
[decimal]$outsideRate=D '0.085'
[decimal]$rateBridge=0
foreach($id in @('O1','O2','O3')){
  $atOutsideRate=Build-Forecast -Config $outcomes[$id] -DiscountRate $outsideRate
  $rateBridge += $outcomes[$id].Probability*$atOutsideRate.PerShare
}
[decimal]$baseWeighted=D '21.022106'
[decimal]$rateEffect=$rateBridge-$baseWeighted

# Change only share count from the corrected model count to MCH's stale 335m.
[decimal]$outsideShares=D '335'
[decimal]$shareBridge=$baseWeighted*$shares/$outsideShares
[decimal]$shareEffect=$shareBridge-$baseWeighted

# Diagnostic for the common outside CFO-capex/adjusted-FCF convention: omit
# the model's licence, tooling, repair-development and similar "other"
# reinvestment. This is deliberately not adopted; it shows the valuation bias
# created by treating those cash outlays as non-economic.
$zeros=DecArray @('0','0','0','0','0','0','0','0','0','0')
[decimal]$omitOtherWeighted=0
$omitOtherEffects=[ordered]@{}
foreach($id in @('O1','O2','O3')){
  $clone=$outcomes[$id].PSObject.Copy()
  $clone.OtherReinvestmentPct=$zeros
  $omit=Build-Forecast -Config $clone
  $omitOtherEffects[$id]=$omit.PerShare-$results[$id].Main.PerShare
  $omitOtherWeighted += $outcomes[$id].Probability*$omit.PerShare
}
[decimal]$omitOtherWeightedEffect=$omitOtherWeighted-$baseWeighted

"SANITY={0}" -f $sanity
"CONS-P1|Revenue={0:F6}|AdjNI={1:F6}|AdjEPS={2:F6}" -f $consP1Rev,$consP1NI,$consP1Eps
"CONS-P2|Revenue={0:F6}|AdjNI={1:F6}|AdjEPS={2:F6}" -f $consP2Rev,$consP2NI,$consP2Eps
"MODEL-P1|Revenue={0:F6}|GAAPNI={1:F6}|GAAPEPS={2:F6}" -f $modelP1Rev,$modelP1NI,$modelP1Eps
"MODEL-P2|Revenue={0:F6}|GAAPNI={1:F6}|GAAPEPS={2:F6}" -f $modelP2Rev,$modelP2NI,$modelP2Eps
"O2-P1|Revenue={0:F6}|GAAPNI={1:F6}|GAAPEPS={2:F6}|Margin={3:P6}" -f $o2P1Rev,$o2P1NI,($o2P1NI/$shares),$o2P1Margin
"O2-P2|Revenue={0:F6}|GAAPNI={1:F6}|GAAPEPS={2:F6}|Margin={3:P6}" -f $o2P2Rev,$o2P2NI,($o2P2NI/$shares),$o2P2Margin
"GAP-P1|Gap={0:F6}|AmortPretax={1:F6}|SBCPretax={2:F6}|BasisAfterTax={3:F6}|Scale={4:F6}|MarginResidual={5:F6}|Check={6:F12}" -f $gapP1,$amortP1,$sbcP1,$basisP1,$scaleP1,$marginP1,($basisP1+$scaleP1+$marginP1-$gapP1)
"GAP-P2|Gap={0:F6}|AmortPretax={1:F6}|SBCPretax={2:F6}|BasisAfterTax={3:F6}|Scale={4:F6}|MarginResidual={5:F6}|Check={6:F12}" -f $gapP2,$amortP2,$sbcP2,$basisP2,$scaleP2,$marginP2,($basisP2+$scaleP2+$marginP2-$gapP2)
"BRIDGE-RATE|Base={0:F6}|At8.5={1:F6}|Effect={2:F6}" -f $baseWeighted,$rateBridge,$rateEffect
"BRIDGE-SHARES|Base={0:F6}|At335m={1:F6}|Effect={2:F6}" -f $baseWeighted,$shareBridge,$shareEffect
"OMIT-OTHER|O1Effect={0:F6}|O2Effect={1:F6}|O3Effect={2:F6}|Weighted={3:F6}|WeightedEffect={4:F6}" -f $omitOtherEffects.O1,$omitOtherEffects.O2,$omitOtherEffects.O3,$omitOtherWeighted,$omitOtherWeightedEffect
