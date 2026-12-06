$ErrorActionPreference = 'Stop'
$shares = [decimal]317.731836
$probability = [decimal[]]@(0.55,0.20,0.20,0.04,0.01)
$shareValues = [decimal[]]@(158.15,96.47,206.37,60.60,0)
$refinancingCost = [decimal]0.059
$equityRiskAllowance = [decimal]0.036
$segmentName = @('Electronic Solutions','Engines & Power Systems','Control Systems')
$lastSales = [decimal[]]@(6816,5411,5177)
$previousSales = [decimal[]]@(6025,4731,4689)
$segmentProfit = [decimal[]]@(1988,691,1523)
$totalSales = [decimal]17404
$treasury = [decimal]0.0508
$marketPremium = [decimal]0.0462
$factor = [decimal]1
foreach ($year in 1,2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne 100) { throw 'Discount-factor check failed.' }
$weightedFairValue = [decimal]0
$totalProbability = [decimal]0
for ($i = 0; $i -lt $probability.Count; $i++) {
    $weightedFairValue += $probability[$i] * $shareValues[$i]
    $totalProbability += $probability[$i]
}
if ($totalProbability -ne 1 -or $weightedFairValue -ne [decimal]149.9745) { throw 'Final outcome check failed.' }
$marketRate = [Math]::Round(($refinancingCost + $equityRiskAllowance) / [decimal]0.005,0,[MidpointRounding]::AwayFromZero)*[decimal]0.005
"Weighted fair value: $weightedFairValue"
"Rounded fair value: $([Math]::Round($weightedFairValue,0,[MidpointRounding]::AwayFromZero))"
"Discount rate: $($treasury+$marketPremium); market rate: $marketRate; diluted shares in millions: $shares"
foreach ($i in 0,1,2) {
    [pscustomobject]@{
        Segment = $segmentName[$i]
        RevenueShare = ($lastSales[$i]/$totalSales).ToString('0.0%')
        Growth = ($lastSales[$i]/$previousSales[$i] - 1).ToString('0.0%')
        Margin = ($segmentProfit[$i]/$lastSales[$i]).ToString('0.0%')
    }
}
