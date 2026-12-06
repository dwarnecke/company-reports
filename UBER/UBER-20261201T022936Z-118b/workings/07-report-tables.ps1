$ErrorActionPreference = 'Stop'

# Inputs from the final Review outcome table and Research's FY2025 segment table.
$outcomes = @(
    @{ Name = 'Local Networks Hold'; Probability = 0.45d; FairValue = 118.01d }
    @{ Name = 'Uber Aggregates Autonomy'; Probability = 0.25d; FairValue = 126.51d }
    @{ Name = 'Fleets Control Distribution'; Probability = 0.20d; FairValue = 42.76d }
    @{ Name = 'Rival Marketplace Parity'; Probability = 0.08d; FairValue = 45.75d }
    @{ Name = 'Creditor Restructuring'; Probability = 0.02d; FairValue = 0.00d }
)
$segments = @(
    @{ Name = 'Mobility'; Revenue = 29670d; PreviousRevenue = 25087d; OperatingIncome = 7207d }
    @{ Name = 'Delivery'; Revenue = 17248d; PreviousRevenue = 13750d; OperatingIncome = 3153d }
    @{ Name = 'Freight'; Revenue = 5099d; PreviousRevenue = 5141d; OperatingIncome = -109d }
)
$consolidatedRevenue = 52017d
$unallocatedCosts = -4686d
$consolidatedOperatingIncome = 5565d
$marketClose = 65.84d

if (((10d - 8d) / 8d) -ne 0.25d -or ((0.25d * 12d) + (0.75d * 4d)) -ne 6d) {
    throw 'Known growth and weighted-value checks failed.'
}

$probabilityTotal = 0d
$weightedFairValue = 0d
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
    '{0} | Probability {1:0.00} | Reviewed {2:0.00} | Report {2:0}' -f `
        $outcome.Name, $outcome.Probability, $outcome.FairValue
}
if ($probabilityTotal -ne 1d) { throw 'Outcome probabilities must sum to one.' }
'Weighted fair value {0:0.000000} | Report {0:0}' -f $weightedFairValue
'Regular-session close {0:0.00} | Report {0:0}' -f $marketClose

$segmentRevenueTotal = 0d
$operatingIncomeTotal = $unallocatedCosts
foreach ($segment in $segments) {
    $segmentRevenueTotal += $segment.Revenue
    $operatingIncomeTotal += $segment.OperatingIncome
    $share = $segment.Revenue / $consolidatedRevenue
    $growth = ($segment.Revenue - $segment.PreviousRevenue) / $segment.PreviousRevenue
    $margin = $segment.OperatingIncome / $segment.Revenue
    '{0} | Revenue share {1:P1} | Growth {2:P1} | Margin {3:P1}' -f $segment.Name, $share, $growth, $margin
}
if ($segmentRevenueTotal -ne $consolidatedRevenue -or $operatingIncomeTotal -ne $consolidatedOperatingIncome) {
    throw 'Segment totals do not match the consolidated amounts.'
}
