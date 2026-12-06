$ErrorActionPreference = 'Stop'

# Reviewed per-share values and FY2025 filings. All amounts are in USD.
$outcomes = @(
    @{ Name='Service Advantage'; Probability=0.55d; Value=190.12d },
    @{ Name='Open Sourcing'; Probability=0.25d; Value=100.28d },
    @{ Name='Investment Reset'; Probability=0.15d; Value=59.64d },
    @{ Name='Financial Restructuring'; Probability=0.05d; Value=0.00d }
)
$segments = @(
    @{ Name='Americas'; Sales=6386.3d; PriorSales=4500.6d; OperatingIncome=1714.3d },
    @{ Name='Asia Pacific'; Sales=2019.2d; PriorSales=1717.8d; OperatingIncome=222.1d },
    @{ Name='Europe, Middle East & Africa'; Sales=1824.4d; PriorSales=1793.4d; OperatingIncome=377.4d }
)
$totalSales = 10229.9d
$unallocated = -484.1d
$debtCarrying = 2928.5d
$investedCapital = 5177.092d
$sessionClose = 187.74d

if (2.50d * 0.40d -ne 1d) { throw 'Decimal calculation check failed.' }

$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1d) { throw 'Outcome weights do not sum to one.' }
'Weighted value {0:F3} -> report {0:F0}' -f $weighted
'NYSE regular-session close {0:F2} -> report {0:F0}' -f $sessionClose

'Segment | Revenue share | Annual revenue growth | Operating income, billions | Operating margin'
foreach ($segment in $segments) {
    '{0} | {1:P1} | {2:P1} | {3:F2} | {4:P1}' -f $segment.Name,($segment.Sales/$totalSales),($segment.Sales/$segment.PriorSales-1d),($segment.OperatingIncome/1000d),($segment.OperatingIncome/$segment.Sales)
}
'Unallocated {0:F2} billion | Debt share {1:P1}' -f ($unallocated/1000d),($debtCarrying/$investedCapital)
