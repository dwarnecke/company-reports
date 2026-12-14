$ErrorActionPreference = 'Stop'

$consolidatedRevenue = 6466.491d
$consolidatedOperatingIncome = 965.486d
$reportedSegments = @(
    @{Name='Networking Platforms'; Revenue=5244.7d; Prior=3676.4d; Profit=1447.244d}
    @{Name='Platform Software and Services'; Revenue=383.6d; Prior=363.8d; Profit=251.662d}
    @{Name='Blue Planet Automation Software and Services'; Revenue=91.8d; Prior=115.5d; Profit=-.521d}
    @{Name='Global Services'; Revenue=746.4d; Prior=613.8d; Profit=301.839d}
)
$closingQuote = 243.04d
$outcomes = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$valuations = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.json') | ConvertFrom-Json

$knownDiscount = 1d
foreach ($period in 1..2) { $knownDiscount *= 1.10d }
if (121d / $knownDiscount -ne 100d) { throw 'Decimal arithmetic check failed' }

$sumProbability = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $sumProbability += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($sumProbability -ne 1d) { throw 'Outcome weights must sum to one' }
"Weighted fair value: {0:F4}, displayed {0:F0}; close: {1:F2}, displayed {1:F0}" -f $fairValue,$closingQuote

$unallocated = $consolidatedOperatingIncome
foreach ($segment in $reportedSegments) {
    $unallocated -= $segment.Profit
    '{0}: share {1:P1}, growth {2:P1}, income {3:N1}, margin {4:P1}' -f $segment.Name,($segment.Revenue/$consolidatedRevenue),($segment.Revenue/$segment.Prior-1d),$segment.Profit,($segment.Profit/$segment.Revenue)
}
'Unallocated costs: {0:N1}' -f $unallocated

function ReportPrice([decimal]$price) {
    if ([math]::Abs($price) -lt 5d) { return $price.ToString('0.00') }
    return $price.ToString('0')
}

foreach ($case in $valuations) {
    $lastRevenue = 'recovery only'
    if ($case.Final.Rows) { $lastRevenue = '{0:F2}' -f [decimal]$case.Final.Rows[-1].Revenue }
    '{0}: last revenue {1}; sensitivities {2}, {3}, {4}, {5}' -f $case.Name,$lastRevenue,(ReportPrice $case.Minus),(ReportPrice $case.Plus),(ReportPrice $case.NoNew),(ReportPrice $case.Hold)
}
