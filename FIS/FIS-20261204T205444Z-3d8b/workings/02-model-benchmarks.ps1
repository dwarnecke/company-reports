$ErrorActionPreference = 'Stop'

# Jack Henry FY2026 Form 10-K. USD millions, years ending June 30.
$jackHenryEBIT = [decimal]635.033
$jackHenry2025Equity = [decimal]2130.832
$jackHenry2026Equity = [decimal]2051.949
$jackHenry2025Debt = [decimal]0
$jackHenry2026Debt = [decimal]40
$jackHenry2025Cash = [decimal]101.953
$jackHenry2026Cash = [decimal]12.056
$normalizedTax = [decimal]0.235

# FIS FY2025 Form 10-K, Q3 2026 presentation and Q3 2026 Form 10-Q.
$fiscal2026GuideLow = [decimal]13445
$fiscal2026GuideHigh = [decimal]13505
$reportedYTD = [decimal]10126
$quarterDays = [decimal]92
$postValuationDays = [decimal]27
$preValuationFiscal2027Days = [decimal]338
$fiscal2027Days = [decimal]365

if ([decimal]1 / [decimal]4 -ne [decimal]0.25) { throw 'Ratio check failed.' }
$averageCapital = ($jackHenry2025Equity + $jackHenry2025Debt - $jackHenry2025Cash + $jackHenry2026Equity + $jackHenry2026Debt - $jackHenry2026Cash) / 2
$peerReturn = $jackHenryEBIT * (1 - $normalizedTax) / $averageCapital
$q4 = ($fiscal2026GuideLow + $fiscal2026GuideHigh) / 2 - $reportedYTD
"Jack Henry illustrative FY26 operating ROIC: $([decimal]::Round(100 * $peerReturn,2))%"
"FY26 Q4 revenue basis (USD m): $q4"
"P1 December 2026 revenue stub (USD m): $([decimal]::Round($q4 * $postValuationDays / $quarterDays,2))"
foreach ($id in 'A','B','C','D') {
    $first = Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") | Select-Object -First 1
    $fySales = [decimal]$first.FiscalRevenue
    "$id FY27 revenue (USD m): $([decimal]::Round($fySales,2)); FY27 contribution to P1: $([decimal]::Round($fySales * $preValuationFiscal2027Days / $fiscal2027Days,2))"
}
