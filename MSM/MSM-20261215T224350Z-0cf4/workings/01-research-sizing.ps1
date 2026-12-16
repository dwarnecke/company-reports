$ErrorActionPreference = 'Stop'

# Revenue USD billions; industry denominator and growth are research judgments.
[decimal]$msc2026 = 4.009703
[decimal]$usSalesFraction = 0.95
[decimal]$marketToday = 110
[decimal]$marketRate = 0.025
[decimal]$census2024 = 97.734691
$outcomes = @(
    @{ Id = 'A'; Probability = 0.55d; Year5 = 4.65d; Year10 = 5.55d }
    @{ Id = 'B'; Probability = 0.25d; Year5 = 5.30d; Year10 = 7.10d }
    @{ Id = 'C'; Probability = 0.15d; Year5 = 3.80d; Year10 = 4.05d }
    @{ Id = 'D'; Probability = 0.05d }
)
$historical = @(
    @{ Name = 'MSC FY2016-26'; Start = 2.863505d; End = $msc2026; Years = 10 }
    @{ Name = 'MSC FY2021-26'; Start = 3.243224d; End = $msc2026; Years = 5 }
    @{ Name = 'MSC FY2023-26'; Start = 4.009282d; End = $msc2026; Years = 3 }
    @{ Name = 'Fastenal FY2015-25'; Start = 3.869187d; End = 8.201d; Years = 10 }
)

# Bisection finds the CAGR with decimal compounding, including negative growth.
function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$low = 0
    [decimal]$high = 1d + $end / $start
    foreach ($iteration in 1..70) {
        [decimal]$factor = ($low + $high) / 2
        [decimal]$balance = $start
        foreach ($year in 1..$years) { $balance *= $factor }
        if ($balance -gt $end) { $high = $factor } else { $low = $factor }
    }
    return ($low + $high) / 2 - 1
}

[decimal]$market10 = $marketToday
foreach ($year in 1..10) { $market10 *= 1d + $marketRate }
[decimal]$censusRollforward = $census2024
foreach ($year in 1..2) { $censusRollforward *= 1d + $marketRate }
'Census benchmark rolled forward to 2026 {0:F2}; implied net scope allowance {1:F2}' -f $censusRollforward, ($marketToday - $censusRollforward)
'Market today {0:F2}, period 10 {1:F2}; MSC today US revenue share {2:P2}' -f $marketToday, $market10, ($msc2026 * $usSalesFraction / $marketToday)
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    if ($outcome.ContainsKey('Year5')) {
        '{0}: P5 growth {1:P2}; P10 growth {2:P2}; years 6-10 growth {3:P2}; US share P10 {4:P2}' -f $outcome.Id, (Get-Cagr $msc2026 $outcome.Year5 5), (Get-Cagr $msc2026 $outcome.Year10 10), (Get-Cagr $outcome.Year5 $outcome.Year10 5), ($outcome.Year10 * $usSalesFraction / $market10)
    }
}
if ($probabilityTotal -ne 1d) { throw 'Scenario probabilities do not sum to 1.' }
'Total probability {0:P0}' -f $probabilityTotal
foreach ($comparison in $historical) {
    '{0}: {1:P2}' -f $comparison.Name, (Get-Cagr $comparison.Start $comparison.End $comparison.Years)
}
