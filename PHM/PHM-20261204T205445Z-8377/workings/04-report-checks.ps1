$ErrorActionPreference = 'Stop'
$segments = @(
    @{ Name = 'Northeast'; Current = 1242.515d; Prior = 1068.199d; Profit = 293.867d }
    @{ Name = 'Southeast'; Current = 2959.063d; Prior = 2880.882d; Profit = 560.480d }
    @{ Name = 'Florida'; Current = 4264.540d; Prior = 4706.048d; Profit = 821.646d }
    @{ Name = 'Midwest'; Current = 2727.733d; Prior = 2590.309d; Profit = 539.061d }
    @{ Name = 'Texas'; Current = 1675.539d; Prior = 2140.699d; Profit = 162.179d }
    @{ Name = 'West'; Current = 3876.804d; Prior = 3933.430d; Profit = 378.997d }
    @{ Name = 'Other and unallocated'; Current = 177.092d; Prior = 194.389d; Profit = -2.939d }
    @{ Name = 'Financial Services'; Current = 388.667d; Prior = 432.994d; Profit = 158.030d }
)
$totalRevenue = 17311.953d
$outcomes = @(
    @{ Probability = 0.65d; PerShare = 108.40d }
    @{ Probability = 0.15d; PerShare = 149.56d }
    @{ Probability = 0.15d; PerShare = 59.63d }
    @{ Probability = 0.05d; PerShare = 0.00d }
)
$matureCash = @(1673d, 1755d, 1734d)
$openingEquity = @(17392d, 18376d, 19282d)
$terminalGrowth = 0.025d
if ((0.1d + 0.2d) -ne 0.3d) { throw 'Decimal arithmetic check failed' }
$probabilitySum = 0d
$weightedValue = 0d
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.PerShare
}
if ($probabilitySum -ne 1d -or $weightedValue -ne 101.8385d) { throw 'Outcome table check failed' }
"Weighted value: $weightedValue"
$segmentSum = 0d
foreach ($segment in $segments) {
    $segmentSum += $segment.Current
    '{0} | {1:P1} | {2:P1} | {3:N1} | {4:P1}' -f $segment.Name, ($segment.Current / $totalRevenue), ($segment.Current / $segment.Prior - 1d), $segment.Profit, ($segment.Profit / $segment.Current)
}
if ($segmentSum -ne $totalRevenue) { throw 'Segment revenue total check failed' }
$cashYield = 0d
for ($i = 0; $i -lt $matureCash.Count; $i++) {
    $cashYield += $matureCash[$i] / $openingEquity[$i]
}
$cashYield /= $matureCash.Count
$marketRate = [math]::Round(($cashYield + $terminalGrowth) / 0.005d) * 0.005d
'Mean cash yield: {0:P4}. Market rate: {1:P1}.' -f $cashYield, $marketRate
