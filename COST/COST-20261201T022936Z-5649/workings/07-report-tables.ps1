$ErrorActionPreference = 'Stop'

# USD millions from FY2026 Note 11, plus the reviewed USD per-share outcomes.
$consolidatedRevenue = 303154d
$segments = @(
    @{Name='United States'; Revenue=219823d; Prior=200046d; OperatingIncome=7647d}
    @{Name='Canada'; Revenue=40561d; Prior=36923d; OperatingIncome=2107d}
    @{Name='Other International'; Revenue=42770d; Prior=38266d; OperatingIncome=1931d}
)
$outcomes = @(
    @{Name='Warehouse Compounding'; Probability=0.60d; Value=316.04d}
    @{Name='International Replication'; Probability=0.20d; Value=322.09d}
    @{Name='Retail Media'; Probability=0.05d; Value=326.10d}
    @{Name='Membership Erosion'; Probability=0.10d; Value=236.90d}
    @{Name='Cost Parity'; Probability=0.04d; Value=192.53d}
    @{Name='Financial Distress'; Probability=0.01d; Value=0.00d}
)
$known = 20d/80d
if ($known -ne 0.25d) { throw 'Known decimal ratio failed.' }
$sum = 0d
$value = 0d
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    $value += $outcome.Probability*$outcome.Value
}
if ($sum -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
"Weighted per-share value $value"
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueShare = $segment.Revenue/$consolidatedRevenue
        Growth = $segment.Revenue/$segment.Prior-1d
        OperatingIncomeBillions = $segment.OperatingIncome/1000d
        OperatingMargin = $segment.OperatingIncome/$segment.Revenue
    }
}
