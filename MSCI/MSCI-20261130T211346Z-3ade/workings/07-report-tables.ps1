$ErrorActionPreference = 'Stop'

# USD millions, from MSCI FY2025 Form 10-K, Item 7 and Note 13.
$revenue = 3134.459d
$segments = @(
    @{ Name='Index'; Current=1786.808d; Previous=1596.145d; Profit=1366.008d }
    @{ Name='Analytics'; Current=714.397d; Previous=675.089d; Profit=342.530d }
    @{ Name='Sustainability and Climate'; Current=353.915d; Previous=326.601d; Profit=128.477d }
    @{ Name='All Other - Private Assets'; Current=279.339d; Previous=258.293d; Profit=69.437d }
)
$unallocated = 192.885d
$consolidatedOperatingIncome = 1713.567d

# Final values and weights from the review outcome table, in its published order.
$outcomes = @(
    @{ Name='Benchmark Continuity'; Weight=0.60d; Value=395.34d }
    @{ Name='Total Portfolio Adoption'; Weight=0.20d; Value=471.18d }
    @{ Name='Benchmark Mandate Migration'; Weight=0.10d; Value=218.07d }
    @{ Name='Workflow Displacement'; Weight=0.08d; Value=318.88d }
    @{ Name='Debt Restructuring'; Weight=0.02d; Value=0.00d }
)

# Market return judgment stated before looking up the quote.
$drawnRevolverRate = 0.053d
$equityDurationAndPriorityAllowance = 0.045d
$marketStep = 0.005d

$discountDivisor = 1d
foreach ($year in 1..2) { $discountDivisor *= 1d+0.10d }
if (121d/$discountDivisor -ne 100d) { throw 'Known calculation failed.' }

$weightSum = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $weightSum += $outcome.Weight
    $fairValue += $outcome.Weight*$outcome.Value
    '{0}|{1:F2}|{2:F2}|{3:F0}' -f $outcome.Name,$outcome.Weight,$outcome.Value,$outcome.Value
}
if ($weightSum -ne 1d -or $fairValue -ne 378.7574d) { throw 'Final outcome table mismatch.' }
'Fair value, full precision {0:F4}; published {1:F0}' -f $fairValue,$fairValue

$segmentSales = 0d
$segmentProfit = 0d
'Segment|Revenue share|Revenue growth|Adjusted EBITDA (billions)|Adjusted EBITDA margin'
foreach ($segment in $segments) {
    $segmentSales += $segment.Current
    $segmentProfit += $segment.Profit
    '{0}|{1:P1}|{2:P1}|{3:F2}|{4:P1}' -f $segment.Name,($segment.Current/$revenue),($segment.Current/$segment.Previous-1d),($segment.Profit/1000d),($segment.Profit/$segment.Current)
}
if ($segmentSales -ne $revenue -or $segmentProfit-$unallocated -ne $consolidatedOperatingIncome) {
    throw 'Segment totals did not reconcile.'
}
$marketRate = [math]::Round(($drawnRevolverRate+$equityDurationAndPriorityAllowance)/$marketStep,0,[MidpointRounding]::AwayFromZero)*$marketStep
'Market rate before rounding {0:P1}; market rate rounded to half-percent {1:P1}' -f ($drawnRevolverRate+$equityDurationAndPriorityAllowance),$marketRate
