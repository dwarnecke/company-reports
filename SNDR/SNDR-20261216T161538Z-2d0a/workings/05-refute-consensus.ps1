$ErrorActionPreference = 'Stop'

# December 16, 2026. USD and shares in millions. MarketScreener calendar quarter inputs.
$annualRevenue = [decimal[]](6530,6870)
$annualNetIncome = [decimal[]](291,386.95)
$fourthQuarterRevenue = [decimal[]](1582,1642,(6872-1669-1771-1764))
$fy2027MarketScreenerNet = [decimal]288
$fy2027Q4MarketScreenerNet = [decimal]91.3
$fy2028Q4NetProxy = $annualNetIncome[1]*$fy2027Q4MarketScreenerNet/$fy2027MarketScreenerNet
$fourthQuarterNet = [decimal[]](60.6,$fy2027Q4MarketScreenerNet,$fy2028Q4NetProxy)
$fraction = [decimal]15/92
$shares = [decimal]176.273893
$aRevenue = [decimal[]](6144.329883,6244.932568)
$aNet = [decimal[]](245.176897,224.383702)
$weightedRevenue = [decimal[]](6082.886584,6162.045321)
$weightedNet = [decimal[]](242.725128,218.884100)

if ([decimal]0.6*100+[decimal]0.4*200 -ne 140) { throw 'Known calculation failed' }
'Q4 2028 derived revenue {0:F6}, derived net income {1:F6}' -f $fourthQuarterRevenue[2],$fourthQuarterNet[2]
for ($i=0;$i -lt 2;$i++) {
    $consRevenue = $annualRevenue[$i]+$fraction*($fourthQuarterRevenue[$i]-$fourthQuarterRevenue[$i+1])
    $consNI = $annualNetIncome[$i]+$fraction*($fourthQuarterNet[$i]-$fourthQuarterNet[$i+1])
    $gap = $consNI-$aNet[$i]
    $scale = ($consRevenue-$aRevenue[$i])*$aNet[$i]/$aRevenue[$i]
    $unallocated = $gap-$scale
    'P{0} Consensus {1:F6}/{2:F6}/{3:F6} | A {4:F6}/{5:F6}/{6:F6} | Weighted {7:F6}/{8:F6}/{9:F6} | NI gap {10:F6} = scale {11:F6} + unallocated basis and margin {12:F6}' -f ($i+1),$consRevenue,$consNI,($consNI/$shares),$aRevenue[$i],$aNet[$i],($aNet[$i]/$shares),$weightedRevenue[$i],$weightedNet[$i],($weightedNet[$i]/$shares),$gap,$scale,$unallocated
}

# Validate the exact output payload. The runner saves the final response block, so this copy lives in workings.
$payload = @'
[
  {"name": "Dedicated Retention", "probability": 0.60, "fair_value": 13.57},
  {"name": "Rail Conversion", "probability": 0.20, "fair_value": 18.66},
  {"name": "Fleet Displacement", "probability": 0.15, "fair_value": 7.33},
  {"name": "Autonomous Disintermediation", "probability": 0.04, "fair_value": 9.56},
  {"name": "Credit Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$parsed = $payload | ConvertFrom-Json
$expectedNames = @('Dedicated Retention','Rail Conversion','Fleet Displacement','Autonomous Disintermediation','Credit Restructuring')
$expectedProbabilities = [decimal[]](0.60,0.20,0.15,0.04,0.01)
$expectedFairValues = [decimal[]](13.57,18.66,7.33,9.56,0)
$pTotal=[decimal]0; $vTotal=[decimal]0
if ($parsed.Count -ne $expectedNames.Count) { throw 'Wrong outcome count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    $prob = [decimal]$row.probability
    $value = [decimal]$row.fair_value
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong object fields' }
    if ($row.name -ne $expectedNames[$i] -or $prob -ne $expectedProbabilities[$i] -or $value -ne $expectedFairValues[$i]) { throw 'Table/JSON mismatch' }
    if ($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) { throw 'Probability increment' }
    if ($prob % [decimal]0.01 -ne 0) { throw 'Probability precision' }
    $pTotal += $prob; $vTotal += $prob*$value
}
if ([math]::Abs($pTotal-1) -gt [decimal]0.000000001 -or [math]::Round($vTotal,2) -ne [decimal]13.36) { throw 'Final totals failed' }
'Payload verified | probabilities {0:F9} | weighted from printed {1:F6} | weighted rounded {2:F2}' -f $pTotal,$vTotal,[math]::Round($vTotal,2)
