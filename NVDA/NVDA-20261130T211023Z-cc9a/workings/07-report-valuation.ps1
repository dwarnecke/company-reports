$ErrorActionPreference = 'Stop'

# Review's final per-share values and probabilities as printed.
$outcomes = @(
    @('Integrated Platform',0.50d,392.74d),
    @('Custom Silicon',0.20d,239.94d),
    @('Portable Workloads',0.10d,141.53d),
    @('Project Credit Losses',0.10d,139.05d),
    @('Restricted Market Access',0.09d,152.48d),
    @('Financial Restructuring',0.01d,0d)
)

# Company-specific real return judgment before the quote, with longer-run
# inflation from the Federal Reserve projection already cited in Model.
$realMarketReturn = 0.07d
$inflation = 0.02d

# FY26 Form 10-K reportable segments, USD billions.
$companyRevenue = 215.938d
$segments = @(
    @('Compute & Networking',193.479d,116.193d,130.141d),
    @('Graphics',22.459d,14.304d,9.156d)
)
$unallocated = -8.910d
$calendarDebt = 32.371d
$operatingInvestedCapital = 144.095d

# Post-close observation from the MarketScreener Nasdaq quote, November 30.
$closePrice = 152.55d
$sensitivities = @(
    @(476.41d,333.59d,382.52d,421.34d),
    @(283.52d,208.17d,233.89d,259.32d),
    @(158.42d,128.11d,137.16d,168.88d),
    @(163.78d,121.05d,135.27d,133.76d),
    @(177.77d,133.81d,148.73d,156.95d),
    @(0d,0d,0d,0d)
)

function Display-Price([decimal]$value) {
    if ([math]::Abs($value) -lt 5d) { return $value.ToString('F2') }
    return ([math]::Round($value,0,[MidpointRounding]::AwayFromZero)).ToString('F0')
}

$knownWeightedAverage = 0.25d*40d+0.75d*80d
if ($knownWeightedAverage -ne 70d) { throw 'Known weighted-average check failed.' }
$nominalMarketReturn = (1d+$realMarketReturn)*(1d+$inflation)-1d
$marketRateRounded = [math]::Round($nominalMarketReturn/0.005d)*0.005d
'Market rate before obtaining a quote: real {0:P1}, inflation {1:P1}, nominal {2:P2}, rounded {3:P1}' -f $realMarketReturn,$inflation,$nominalMarketReturn,$marketRateRounded

[decimal]$totalWeight = 0d
[decimal]$weighted = 0d
foreach ($outcome in $outcomes) {
    $totalWeight += $outcome[1]
    $weighted += $outcome[1]*$outcome[2]
    '{0} | {1:F2} | {2}' -f $outcome[0],$outcome[1],(Display-Price $outcome[2])
}
if ($totalWeight -ne 1d -or [math]::Round($weighted,2) -ne 286.14d) { throw 'Weighted value differs from Review.' }
'Weighted fair value {0:F4}, displayed to whole dollars {1:F0}' -f $weighted,$weighted

[decimal]$segmentRevenue = 0d
[decimal]$operatingIncome = $unallocated
foreach ($segment in $segments) {
    $segmentRevenue += $segment[1]
    $operatingIncome += $segment[3]
    '{0} | FY26 revenue share {1:P2} | growth {2:P2} | operating income {3:F2} | margin {4:P2}' -f $segment[0],($segment[1]/$companyRevenue),($segment[1]/$segment[2]-1d),$segment[3],($segment[3]/$segment[1])
}
if ($segmentRevenue -ne $companyRevenue -or $operatingIncome -ne 130.387d) { throw 'Segment totals do not reconcile.' }
'Debt share {0:P1}' -f ($calendarDebt/$operatingInvestedCapital)

$lowest = 0d
$highest = 0d
foreach ($outcome in $outcomes) {
    $lowest = [math]::Min($lowest,$outcome[2])
    $highest = [math]::Max($highest,$outcome[2])
}
'Regular-session close {0:F2}, displayed {1}, range {2} to {3}, in lower half {4}' -f $closePrice,(Display-Price $closePrice),(Display-Price $lowest),(Display-Price $highest),($closePrice -ge $lowest -and $closePrice -lt ($lowest+$highest)/2d)
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $displayed = $sensitivities[$i] | ForEach-Object { Display-Price $_ }
    '{0} | {1}' -f $outcomes[$i][0],($displayed -join ' | ')
}
