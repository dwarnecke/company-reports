# Figures from 2024 and 2025 10-K and 2025 and 2026 Q3 10-Q, USD millions.
$period = @('FY24','FY25','TTM')
[decimal[]]$openingEquity = 10383.257,12121.964,12826.037
[decimal[]]$openingDebt = 1962.218,1618.586,1623.338
[decimal[]]$openingCash = 1806.583,1613.327,1451.532
[decimal[]]$openingCapitalInterest = 139.078,139.960,131.564
[decimal[]]$endingEquity = 12121.964,12985.442,13095.961
[decimal[]]$endingDebt = 1618.586,1631.098,1808.896
[decimal[]]$endingCash = 1613.327,1980.869,1369.902
[decimal[]]$endingCapitalInterest = 139.960,122.327,126.222
[decimal[]]$ebit = 3899.929,2998.676,2417.643
[decimal[]]$interestReleased = 111.534,122.112,117.335
[decimal[]]$insurance = 333.9,42.3,47.148
[decimal[]]$optionCharge = 18.266,48.442,45.059
[decimal]$cashFloor=500
[decimal]$normalizedTax=.25
foreach($i in 0..2){
    $begin=$openingEquity[$i]+$openingDebt[$i]-($openingCash[$i]-$cashFloor)-$openingCapitalInterest[$i]
    $end=$endingEquity[$i]+$endingDebt[$i]-($endingCash[$i]-$cashFloor)-$endingCapitalInterest[$i]
    $nopat=($ebit[$i]+$interestReleased[$i]-$insurance[$i]-$optionCharge[$i])*(1-$normalizedTax)
    [pscustomobject]@{Period=$period[$i]; AverageCapital=($begin+$end)/2; NormalizedNOPAT=$nopat; ROIC=$nopat/(($begin+$end)/2)}
}

