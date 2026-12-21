$ErrorActionPreference='Stop'
# Final per-share figures as used for weighting, and published segment inputs.
$rows=@(
    @{Name='Incumbent Renewals';Probability=[decimal]0.55;Price=[decimal]18.68}
    @{Name='Private Fleet Conversions';Probability=[decimal]0.20;Price=[decimal]37.21}
    @{Name='Anchor Fleet Losses';Probability=[decimal]0.15;Price=[decimal]7.56}
    @{Name='Platform Capture';Probability=[decimal]0.07;Price=[decimal]7.09}
    @{Name='Creditor Restructuring';Probability=[decimal]0.03;Price=[decimal]0}
)
[decimal]$companyRevenue=2974.396
$segmentRows=@(
   @{Name='Truckload Transportation Services';Revenue=[decimal]2051.944;Prior=[decimal]2138.293;OperatingIncome=[decimal]16.426}
   @{Name='Werner Logistics';Revenue=[decimal]856.863;Prior=[decimal]831.337;OperatingIncome=[decimal]6.676}
)
[decimal]$borrowingRate=0.0554
[decimal]$residualEquityPremium=0.045
[decimal]$roundRateTo=0.005
if([decimal]0.5*20 -ne 10){throw 'Known multiplication failed'}
[decimal]$weights=0
[decimal]$value=0
foreach($row in $rows){
    $weights+=$row.Probability
    $value+=$row.Probability*$row.Price
    $price=if($row.Price -lt 5){$row.Price.ToString('F2')}else{$row.Price.ToString('F0')}
    '{0} | {1:P0} | {2}' -f $row.Name,$row.Probability,$price
}
if($weights -ne 1 -or $value -ne [decimal]19.3463){throw 'Outcome reconciliation failed'}
'Weighted fair value, published | {0:F0}' -f $value
'Required market return, published | {0:P1}' -f ([decimal]::Round(($borrowingRate+$residualEquityPremium)/$roundRateTo,0)*$roundRateTo)
foreach($row in $segmentRows){
    '{0} | {1:P1} | {2:P1} | {3:F1} | {4:P1}' -f $row.Name,($row.Revenue/$companyRevenue),($row.Revenue/$row.Prior-1),$row.OperatingIncome,($row.OperatingIncome/$row.Revenue)
}

