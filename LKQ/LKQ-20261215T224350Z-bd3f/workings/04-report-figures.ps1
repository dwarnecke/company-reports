$ErrorActionPreference = 'Stop'
$borrowingCost = [decimal]0.050
$equityPremium = [decimal]0.040
$roundingIncrement = [decimal]0.005
$segmentSales = @(5651, 6311, 1693)
$priorSegmentSales = @(5763, 6407, 1657)
$segmentOperatingIncome = @(617,404,79)
$groupSales = [decimal]13651
if([decimal]2.5*[decimal]0.4 -ne [decimal]1){throw 'Decimal check failed'}
$marketRate = [decimal]::Round(($borrowingCost+$equityPremium)/$roundingIncrement,0)*$roundingIncrement
'Market rate {0:P1}: company average borrowing cost {1:P1} plus a judgment premium of {2:P1} for holding long-duration residual cash flows after fixed financing claims.' -f $marketRate,$borrowingCost,$equityPremium
$paths = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$fairValue = [decimal]0
$probability = [decimal]0
foreach($path in $paths){
  $fairValue += [decimal]$path.probability * [decimal]$path.fair_value
  $probability += [decimal]$path.probability
}
if($probability -ne 1){throw 'Probability does not sum to one'}
'Weighted fair value {0:F4}, presentation {0:F0}' -f $fairValue
for($i=0;$i -lt $segmentSales.Count;$i++){
  'Segment {0}: Revenue share {1:P1}, growth {2:P1}, EBIT margin {3:P1}' -f ($i+1),([decimal]$segmentSales[$i]/$groupSales),([decimal]$segmentSales[$i]/[decimal]$priorSegmentSales[$i]-1),([decimal]$segmentOperatingIncome[$i]/[decimal]$segmentSales[$i])
}
'2028 maturities in USD millions {0:F0}' -f ([decimal]283+[decimal]800)
