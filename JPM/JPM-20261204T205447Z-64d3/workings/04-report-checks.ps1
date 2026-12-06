$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name='Franchise Compounding'; Probability=[decimal]0.60; Value=[decimal]308.92 }
    @{ Name='Relationship Deepening'; Probability=[decimal]0.20; Value=[decimal]368.37 }
    @{ Name='Deposit Disintermediation'; Probability=[decimal]0.15; Value=[decimal]224.90 }
    @{ Name='Regulatory Retrenchment'; Probability=[decimal]0.04; Value=[decimal]220.00 }
    @{ Name='Parent Resolution'; Probability=[decimal]0.01; Value=[decimal]0.00 }
)
$totalManagedRevenue = [decimal]185.581
$segments = @(
    @{ Name='Consumer & Community Banking'; Revenue=[decimal]76.029; PriorRevenue=[decimal]71.507; Income=[decimal]24.269 }
    @{ Name='Commercial & Investment Bank'; Revenue=[decimal]78.454; PriorRevenue=[decimal]70.114; Income=[decimal]37.623 }
    @{ Name='Asset & Wealth Management'; Revenue=[decimal]24.073; PriorRevenue=[decimal]21.578; Income=[decimal]8.644 }
)
$corporateRevenue = [decimal]7.025
$expectedWeighted = [decimal]301.561

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Decimal arithmetic check failed' }

$probability = [decimal]0
$weighted = [decimal]0
foreach ($case in $outcomes) {
    $weighted += $case.Probability*$case.Value
    $probability += $case.Probability
}
if ($probability -ne 1 -or $weighted -ne $expectedWeighted) { throw 'Valuation check failed' }

$revenueCheck = $corporateRevenue
foreach ($segment in $segments) { $revenueCheck += $segment.Revenue }
if ($revenueCheck -ne $totalManagedRevenue) { throw 'Revenue check failed' }

'Weighted fair value {0:F3}, report value {1:F0}' -f $weighted,$weighted
foreach ($segment in $segments) {
    '{0} revenue share {1:P1}; annual growth {2:P1}; operating margin {3:P1}' -f $segment.Name,($segment.Revenue/$totalManagedRevenue),($segment.Revenue/$segment.PriorRevenue-1),($segment.Income/$segment.Revenue)
}
