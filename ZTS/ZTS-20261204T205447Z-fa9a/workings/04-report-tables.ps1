$caseProbabilities = [decimal[]]@(0.25, 0.40, 0.20, 0.09, 0.01, 0.05)
$caseValues = [decimal[]]@(123.49, 96.51, 70.41, 95.44, 0.00, 85.51)
$groupSales = [decimal]9467
$segments = @(
    @{Name='U.S.'; Sales=[decimal]5097; PriorSales=[decimal]5074; OperatingIncome=[decimal]3438},
    @{Name='International'; Sales=[decimal]4254; PriorSales=[decimal]4102; OperatingIncome=[decimal]2265}
)

if (([decimal]'0.25' * [decimal]'8.00') -ne [decimal]2) {
    throw 'Decimal arithmetic check failed.'
}
[decimal]$weighted = 0
[decimal]$probabilityTotal = 0
for ($index=0; $index -lt $caseValues.Count; $index++) {
    $weighted += $caseProbabilities[$index] * $caseValues[$index]
    $probabilityTotal += $caseProbabilities[$index]
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Outcome probabilities do not sum to one.'
}
'Weighted fair value {0:F6}, displayed {0:F0}' -f $weighted
foreach ($segment in $segments) {
    '{0} share {1:P1}, growth {2:P1}, operating margin {3:P1}' -f $segment.Name, ($segment.Sales/$groupSales), ($segment.Sales/$segment.PriorSales-1), ($segment.OperatingIncome/$segment.Sales)
}
