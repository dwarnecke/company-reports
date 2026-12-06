# Presentation calculations for the final SARO report.
# Inputs are the reviewed model outputs. USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

[decimal]$sanity=(D '100')/(D '4')
if($sanity -ne (D '25')){throw 'decimal arithmetic failed'}

$p=[ordered]@{O1=D '0.33';O2=D '0.47';O3=D '0.17';O4=D '0.03'}
$v=[ordered]@{O1=D '30.283146';O2=D '20.523901';O3=D '8.131966';O4=D '0'}
[decimal]$weighted=0
foreach($id in $p.Keys){$weighted += $p[$id]*$v[$id]}

$terminal=[ordered]@{
  O1=@{Revenue=D '12613.894';OCF=D '879.699';PVTV=D '5611.217513'}
  O2=@{Revenue=D '10048.385';OCF=D '591.823';PVTV=D '3501.032855'}
  O3=@{Revenue=D '7305.497';OCF=D '233.251';PVTV=D '1286.477427'}
}

$key=[ordered]@{
 O1=@(
  @{P='P1';Revenue=D '7105.933';Margin=D '0.05481';OCF=D '389.477';PV=D '356.045'},
  @{P='P5';Revenue=D '9558.805';Margin=D '0.08066';OCF=D '771.012';PV=D '492.236'},
  @{P='P10';Revenue=D '12246.499';Margin=D '0.06915';OCF=D '846.904';PV=D '345.190'})
 O2=@(
  @{P='P1';Revenue=D '6920.197';Margin=D '0.05390';OCF=D '373.001';PV=D '340.982'},
  @{P='P5';Revenue=D '8349.862';Margin=D '0.06491';OCF=D '542.019';PV=D '346.040'},
  @{P='P10';Revenue=D '9803.302';Margin=D '0.05849';OCF=D '573.391';PV=D '233.708'})
 O3=@(
  @{P='P1';Revenue=D '6739.538';Margin=D '0.04006';OCF=D '269.987';PV=D '246.811'},
  @{P='P5';Revenue=D '6487.851';Margin=D '0.02133';OCF=D '138.414';PV=D '88.367'},
  @{P='P10';Revenue=D '7162.252';Margin=D '0.03054';OCF=D '218.714';PV=D '89.146'})
}

"SANITY=$sanity"
"PROBABILITY-SUM={0:F10}|WEIGHTED={1:F6}|ROUNDED={2:F0}" -f (($p.Values|Measure-Object -Sum).Sum),$weighted,[decimal]::Round($weighted,0,[MidpointRounding]::AwayFromZero)
foreach($id in $terminal.Keys){
  [decimal]$margin=$terminal[$id].OCF/$terminal[$id].Revenue
  "{0}-TERMINAL|Revenue={1:F3}|OCF={2:F3}|Margin={3:P6}|PVTV={4:F6}" -f $id,$terminal[$id].Revenue,$terminal[$id].OCF,$margin,$terminal[$id].PVTV
}
foreach($id in $key.Keys){
  foreach($x in $key[$id]){
    "{0}-{1}|RevenueBn={2:F2}|Margin={3:P2}|OCFBn={4:F2}|PVOCFBn={5:F2}" -f $id,$x.P,($x.Revenue/1000),$x.Margin,($x.OCF/1000),($x.PV/1000)
  }
}
[decimal]$quote=D '28.49'
"QUOTE={0:F2}|ABOVE-WEIGHTED={1:F2}|BELOW-O1={2:F2}" -f $quote,($quote-$weighted),($v.O1-$quote)
