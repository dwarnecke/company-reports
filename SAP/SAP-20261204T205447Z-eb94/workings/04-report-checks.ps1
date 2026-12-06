$ErrorActionPreference = 'Stop'

# Values and probabilities from the final outcome table.
$outcomes = @(
    @{ Name = 'Cloud Continuity'; Probability = .55d; Value = 208.58d },
    @{ Name = 'Workflow Platform'; Probability = .20d; Value = 212.18d },
    @{ Name = 'Core Unbundling'; Probability = .15d; Value = 89.26d },
    @{ Name = 'Maintenance Bypass'; Probability = .09d; Value = 139.66d },
    @{ Name = 'Financial Restructuring'; Probability = .01d; Value = 0d }
)
# FY2025 reportable segment figures are filed EUR millions.
$companyRevenue = 36800d
$segments = @(
    @{ Name = 'Applications, Technology & Support'; Revenue = 32847d; Prior = 30248d; Income = 13345d },
    @{ Name = 'Core Services'; Revenue = 3953d; Prior = 3927d; Income = 432d }
)
$corporateExpense = -4159d
$fx = 1.0801d
# The common-income consensus proxy and Cloud Continuity inputs are USD billions.
$commonConsensus = @(9.972375d, 11.716216d)
$cloudContinuity = @(9.155630d, 10.544970d)
# ChartExchange, SAP Historical Prices, December 4 regular-session table.
$verifiedClose = 204.52d
$marketRate = .09d

if ((100d * $fx) -ne 108.01d -or (10d * .25d) -ne 2.5d) {
    throw 'Known arithmetic check failed'
}
$weightedValue = 0d
$probabilitySum = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probabilitySum += $outcome.Probability
}
if ($probabilitySum -ne 1d -or $weightedValue -ne 183.1134d) {
    throw 'The final outcome table is inconsistent'
}
if ($verifiedClose -le $weightedValue -or $verifiedClose -ge $outcomes[0].Value) {
    throw 'The closing-price comparison is inconsistent'
}
'Weighted value {0:F4}; reported {1:F0}; probability total {2:F2}' -f $weightedValue,$weightedValue,$probabilitySum
'Regular close {0:F2}; reported {1:F0}; market return {2:P1}' -f $verifiedClose,$verifiedClose,$marketRate
foreach ($segment in $segments) {
    '{0} | Share {1:P1} | Growth {2:P1} | Income USD bn {3:F2} | Margin {4:P1}' -f $segment.Name,($segment.Revenue/$companyRevenue),($segment.Revenue/$segment.Prior-1d),($segment.Income*$fx/1000d),($segment.Income/$segment.Revenue)
}
'Unallocated costs USD bn {0:F2}' -f ($corporateExpense*$fx/1000d)
for ($period=0; $period -lt 2; $period++) {
    'Period {0} common earnings difference USD bn {1:F2}' -f ($period+1),($commonConsensus[$period]-$cloudContinuity[$period])
}
'Outcomes and history are rounded only for presentation.'
