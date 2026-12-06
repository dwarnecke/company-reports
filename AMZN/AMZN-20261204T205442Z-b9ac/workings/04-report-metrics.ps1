$ErrorActionPreference = 'Stop'

# Final outcomes from the valuation review. Values are USD per common share.
$outcomes = @(
    @{ Name = 'Mixed Cloud Expansion'; Probability = .50d; Value = 246.62d }
    @{ Name = 'Integrated AI Platform'; Probability = .20d; Value = 419.21d }
    @{ Name = 'Portable Cloud Workloads'; Probability = .15d; Value = 166.07d }
    @{ Name = 'Mandated Store Unbundling'; Probability = .09d; Value = 163.85d }
    @{ Name = 'Agent Routed Commerce'; Probability = .05d; Value = 176.63d }
    @{ Name = 'Liquidity Restructuring'; Probability = .01d; Value = 0d }
)

# Amazon FY2025 10-K, Note 10. USD billions.
$consolidatedRevenue = 716.924d
$segments = @(
    @{ Name = 'North America'; Revenue = 426.305d; PriorRevenue = 387.497d; OperatingIncome = 29.619d }
    @{ Name = 'International'; Revenue = 161.894d; PriorRevenue = 142.906d; OperatingIncome = 4.750d }
    @{ Name = 'AWS'; Revenue = 128.725d; PriorRevenue = 107.556d; OperatingIncome = 45.606d }
)

# Final sensitivity values from the review. The unchanged restructuring
# outcome retains the four zero equity recoveries.
$sensitivity = @(
    @(295.49d,211.19d,203.81d,203.40d),
    @(514.90d,350.85d,347.50d,328.16d),
    @(194.57d,145.19d,139.97d,148.63d),
    @(193.79d,141.91d,130.10d,131.07d),
    @(208.52d,153.24d,141.72d,149.68d),
    @(0d,0d,0d,0d)
)
$regularClose = 254.42d     # ChartExchange historical close, 2026-12-04.
$quoteSession = '2026-12-04'
if (10d*.25d+20d*.75d -ne 17.5d) { throw 'Weighted arithmetic check failed.' }

$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Value*$outcome.Probability
}
if ($probability -ne 1d -or $weighted -ne 255.6405d) {
    throw 'The weighted value differs from the valuation review.'
}
'Weighted equity value from final outcomes: {0:F4} USD per share, rounded to {0:F0}' -f $weighted
'| Segment | Revenue share | Growth | Operating income | Operating margin |'
'|---|---:|---:|---:|---:|'
$segmentRevenue = 0d
foreach ($segment in $segments) {
    $segmentRevenue += $segment.Revenue
    $share = $segment.Revenue/$consolidatedRevenue
    $growth = $segment.Revenue/$segment.PriorRevenue-1d
    $margin = $segment.OperatingIncome/$segment.Revenue
    '| {0} | {1:P1} | {2:P1} | {3:F2} | {4:P1} |' -f $segment.Name,$share,$growth,$segment.OperatingIncome,$margin
}
if ($segmentRevenue -ne $consolidatedRevenue) { throw 'Segment revenue does not sum to reported revenue.' }

function Format-PerShare {
    param([decimal]$Amount)
    $format = if ([math]::Abs($Amount) -lt 5d) { 'F2' } else { 'F0' }
    '\$'+$Amount.ToString($format,[cultureinfo]::InvariantCulture)
}

$maximum = 0d
$minimum = $outcomes[0].Value
foreach ($outcome in $outcomes) {
    $maximum = [math]::Max($maximum,$outcome.Value)
    $minimum = [math]::Min($minimum,$outcome.Value)
}
'{0} regular close: {1}. Model range: {2} to {3}.' -f $quoteSession,(Format-PerShare $regularClose),(Format-PerShare $minimum),(Format-PerShare $maximum)
if ($regularClose -lt $minimum -or $regularClose -gt $maximum -or $regularClose -ge $weighted) {
    throw 'The quote comparison differs from the report.'
}

'| Outcome | Probability | Value |'
'|---|---:|---:|'
foreach ($outcome in $outcomes) {
    '| {0} | {1:P0} | {2} |' -f $outcome.Name,$outcome.Probability,(Format-PerShare $outcome.Value)
}

'| Outcome | Discount rate minus 100 bp | Discount rate plus 100 bp | Without new borrowing | Pre-fade ratios held |'
'|---|---:|---:|---:|---:|'
for ($index=0; $index -lt $outcomes.Count; $index++) {
    $display = foreach ($amount in $sensitivity[$index]) { Format-PerShare $amount }
    '| {0} | {1} |' -f $outcomes[$index].Name,($display -join ' | ')
}
