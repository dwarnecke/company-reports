$ErrorActionPreference = 'Stop'

# Review outcome table, and annual segment data from Research. USD millions unless per share.
$outcomes = @'
Name,Probability,Price
Del Webb Premium,0.35,153.89
Competitive Builder,0.55,113.15
Contracted Lot Model,0.08,122.49
Credit Restructuring,0.02,0.00
'@ | ConvertFrom-Csv
$segments = @'
Name,FY2025,FY2024,OperatingIncome
Northeast,1242.515,1068.199,300.310
Southeast,2959.063,2880.882,594.577
Florida,4264.540,4706.048,853.071
Midwest,2727.733,2590.309,550.352
Texas,1675.539,2140.699,181.006
West,3876.804,3933.430,417.343
Other Homebuilding and unallocated costs,177.092,194.389,-54.763
Financial Services,388.667,432.994,156.780
'@ | ConvertFrom-Csv
$consolidatedRevenue = [decimal]17311.953
$consolidatedOperatingIncome = [decimal]2998.676
$financingDebt = [decimal]1783.504
$operatingInvestedCapital = [decimal]14058.195

# PHM-specific equity returns from Fundamentalytics and Simply Wall St in the external comparison.
$outsideEquityRates = [decimal[]]@(0.086, 0.0873)
$halfPercentagePoint = [decimal]0.005

# Stock Analysis, PulteGroup Stock Price History, 2026-11-30 Close column.
$regularSessionClose = [decimal]130.36

if ([decimal]150 / [decimal]1000 -ne [decimal]0.15) { throw 'Known ratio check failed.' }
if ([decimal]0.25 * [decimal]40 + [decimal]0.75 * [decimal]20 -ne [decimal]25) { throw 'Known weighting check failed.' }

$equityRateSum = [decimal]0
foreach ($equityRate in $outsideEquityRates) { $equityRateSum += $equityRate }
$midpointEquityRate = $equityRateSum / $outsideEquityRates.Count
$marketRate = [math]::Round($midpointEquityRate / $halfPercentagePoint, 0) * $halfPercentagePoint
'Market rate {0:P1}; midpoint of PHM equity return estimates {1:P3}' -f $marketRate, $midpointEquityRate

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += [decimal]$outcome.Probability
    $weightedValue += [decimal]$outcome.Probability * [decimal]$outcome.Price
    '{0}: probability {1:F2}, display value {2:F2}' -f $outcome.Name, [decimal]$outcome.Probability, [decimal]$outcome.Price
}
if ($probabilityTotal -ne 1) { throw 'Outcome weights do not sum to one.' }
'Weighted value {0:F6}; report value {0:F0}; regular-session close {1:F2}; report close {1:F0}' -f $weightedValue, $regularSessionClose

$segmentRevenueTotal = [decimal]0
$segmentIncomeTotal = [decimal]0
foreach ($segment in $segments) {
    $sales = [decimal]$segment.FY2025
    $priorSales = [decimal]$segment.FY2024
    $operatingIncome = [decimal]$segment.OperatingIncome
    $segmentRevenueTotal += $sales
    $segmentIncomeTotal += $operatingIncome
    $share = $sales / $consolidatedRevenue
    $growth = ($sales - $priorSales) / $priorSales
    $margin = $operatingIncome / $sales
    '{0,-42} | revenue share {1,7:P1} | growth {2,7:P1} | operating income {3,8:F1} | margin {4,7:P1}' -f $segment.Name, $share, $growth, $operatingIncome, $margin
}
if ($segmentRevenueTotal -ne $consolidatedRevenue -or $segmentIncomeTotal -ne $consolidatedOperatingIncome) { throw 'Segments do not sum to the reported consolidated totals.' }
'Financing debt share {0:P1}' -f ($financingDebt / $operatingInvestedCapital)
