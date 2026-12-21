$ErrorActionPreference = 'Stop'

# Revenue and addressable workflow-spend equivalents in USD billions.
$ttmRevenue = 8.097
$designAndMakeMarketFY29 = 78.0
$operationsMarketFY29 = 40.0
$applicationGrowthForBackcast = 0.05
$yearsToFY29 = 2
$nonSoftwareWorkflowSpend = 15.0
$revenueFY24 = 5.497
$revenueFY26 = 7.206
$revenue9MFY26 = 5.249
$revenue9MFY27 = 6.140
$maintainXPrice = 3.54
$maintainXARRThreshold = 0.135

$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.55; Revenue5 = 12.0; Revenue10 = 16.5; MarketGrowth = 0.05 },
    @{ ID = 'B'; Probability = [decimal]0.20; Revenue5 = 14.5; Revenue10 = 23.0; MarketGrowth = 0.05 },
    @{ ID = 'C'; Probability = [decimal]0.15; Revenue5 = 9.4; Revenue10 = 10.7; MarketGrowth = 0.05 },
    @{ ID = 'D'; Probability = [decimal]0.09; Revenue5 = 10.7; Revenue10 = 12.8; MarketGrowth = 0.03 },
    @{ ID = 'E'; Probability = [decimal]0.01 }
)

$probability = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
if ([math]::Abs($probability - 1) -gt 0.000001) { throw 'Outcome probabilities must sum to one.' }
foreach ($outcome in $outcomes) {
    if ($outcome.Probability -lt 0.01 -or ($outcome.Probability -ge 0.10 -and $outcome.Probability % 0.05 -ne 0)) {
        throw "Invalid probability for outcome $($outcome.ID)"
    }
}

$marketToday = ($designAndMakeMarketFY29 + $operationsMarketFY29) / [math]::Pow(1 + $applicationGrowthForBackcast, $yearsToFY29) + $nonSoftwareWorkflowSpend
'Total probability: {0:N2}. Market today: ${1:N1}bn. Implied share today: {2:P1}.' -f $probability, $marketToday, ($ttmRevenue / $marketToday)
'FY24-FY26 revenue CAGR: {0:P1}. Nine-month reported revenue growth: {1:P1}.' -f ([math]::Sqrt($revenueFY26 / $revenueFY24) - 1), ($revenue9MFY27 / $revenue9MFY26 - 1)
'MaintainX price / management ARR threshold: {0:N1}x (threshold is an expectation, not actual ARR).' -f ($maintainXPrice / $maintainXARRThreshold)
foreach ($outcome in $outcomes) {
    if (-not $outcome.ContainsKey('Revenue5')) { continue }
    $market10 = $marketToday * [math]::Pow(1 + $outcome.MarketGrowth, 10)
    $share10 = $outcome.Revenue10 / $market10
    $cagr5 = [math]::Pow($outcome.Revenue5 / $ttmRevenue, 0.2) - 1
    $cagr10 = [math]::Pow($outcome.Revenue10 / $ttmRevenue, 0.1) - 1
    $secondHalf = [math]::Pow($outcome.Revenue10 / $outcome.Revenue5, 0.2) - 1
    '{0}: P5 ${1:N1}bn; P10 ${2:N1}bn; P10 market ${3:N1}bn; P10 share {4:P1}; P1-P5 CAGR {5:P1}; P1-P10 {6:P1}; P6-P10 {7:P1}.' -f $outcome.ID, $outcome.Revenue5, $outcome.Revenue10, $market10, $share10, $cagr5, $cagr10, $secondHalf
}
