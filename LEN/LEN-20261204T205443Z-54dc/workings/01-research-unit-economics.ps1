# Sourced dollar prices, margins, counts and credit commitments.
$prices = 423000, 391000, 372000
$grossMargins = '0.223', '0.177', '0.158'
$q3SellingExpenseRate = [decimal]'0.092'
$lennarFY25Deliveries = [decimal]82583
$industryCalendar25Sales = [decimal]678000
$nineMonthsFY26Deliveries = 58222
$nineMonthsFY25Deliveries = 59549
$augCommitment = [decimal]3125000
$octCommitment = [decimal]3795000
$augDraw = [decimal]650000
$classAPurchaseCost = 1906049, 1624220, 833747
$classBPurchaseCost = 243860, 101779, 106555

for ($i = 0; $i -lt $prices.Count; $i++) {
    $gross = [decimal]$prices[$i] * [decimal]$grossMargins[$i]
    'Price {0:N0} has gross profit {1:N0} and cost {2:N0} per home' -f
        $prices[$i], $gross, ([decimal]$prices[$i] - $gross)
}
'Q3 FY26 home profit after segment SG&A: {0:N0} per home' -f
    ([decimal]$prices[2] * ([decimal]$grossMargins[2] - $q3SellingExpenseRate))
'FY25 deliveries / calendar 2025 US Census new sales: {0:P2}' -f ($lennarFY25Deliveries / $industryCalendar25Sales)
'TTM reported home deliveries: {0:N0}' -f
    ($lennarFY25Deliveries + $nineMonthsFY26Deliveries - $nineMonthsFY25Deliveries)
'Gross revolver headroom in Aug and sensitivity to Oct commitment: {0:N0}m, {1:N0}m' -f
    (($augCommitment - $augDraw) / 1000), (($octCommitment - $augDraw) / 1000)
for ($i = 0; $i -lt 3; $i++) {
    'Cash buybacks FY24 / FY25 / 9M26, observation {0}: {1:N1}m' -f ($i + 1),
        (([decimal]$classAPurchaseCost[$i] + $classBPurchaseCost[$i]) / 1000)
}
