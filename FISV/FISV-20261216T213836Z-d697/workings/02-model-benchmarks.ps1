# Sources: Jack Henry FY26 10-K statements; Fiserv FY25 10-K and Sep-26 10-Q.
# USD billions; all arithmetic decimal.
$jDebt = @([decimal]0,[decimal]0.040)
$jEquity = @([decimal]2.130832,[decimal]2.051949)
$jCash = @([decimal]0.101953,[decimal]0.012056)
$jEbit = [decimal]0.635033
$taxProxy = [decimal]0.235
$fiservCashCapex = @([decimal]1.388,[decimal]1.569,[decimal]1.763,[decimal]1.880)
$fiservLeaseAssets = @([decimal]0.279,[decimal]0.221,[decimal]0.924,[decimal]0.758)
$fiservFinancedAssets = @([decimal]0.188,[decimal]0.151,[decimal]0.780,[decimal]0.225)
$fiservSales = @([decimal]19.093,[decimal]20.456,[decimal]21.193,[decimal]20.799)
function Average([decimal]$First,[decimal]$Second) { ($First+$Second)/2 }
if((Average 10 14) -ne 12){throw 'Known-value control failed'}
$jIc25 = $jDebt[0]+$jEquity[0]-$jCash[0]
$jIc26 = $jDebt[1]+$jEquity[1]-$jCash[1]
"Jack Henry FY2026 after-tax accounting ROIC proxy: $('{0:P2}' -f ($jEbit*(1-$taxProxy)/(Average $jIc25 $jIc26)))"
'Fiserv operating capex using the three disclosed cash and financing categories:'
for($i=0;$i -lt 4;$i++){
    $total = $fiservCashCapex[$i]+$fiservLeaseAssets[$i]+$fiservFinancedAssets[$i]
    "$total / $($fiservSales[$i]) = $('{0:P2}' -f ($total/$fiservSales[$i]))"
}

