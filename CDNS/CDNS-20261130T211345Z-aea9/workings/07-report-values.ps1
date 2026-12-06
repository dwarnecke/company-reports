$ErrorActionPreference = 'Stop'

# Mature Qualified Workflows investment assumptions from the reviewed analysis.
$incrementalReturn = [decimal]'0.14'
$reinvestmentShare = [decimal]'0.25'
$halfPercentagePoint = [decimal]'0.005'
# Stock Analysis, CDNS history, November 30, 2026 Close column, as checked against MarketWatch.
$regularClose = [decimal]'306.92'
$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '06-review.md'
$invariant = [Globalization.CultureInfo]::InvariantCulture

$testDivisor = [decimal]1
foreach ($year in 1..2) { $testDivisor *= [decimal]'1.10' }
if ([decimal]121 / $testDivisor -ne [decimal]100) {
    throw 'Known decimal check failed.'
}

# Use the approved table's as-printed values, before display rounding in the report.
$rows = @(Select-String -LiteralPath $reviewPath -Encoding UTF8 -Pattern '^\|\s*[A-E]\s*\|[^|]+\|\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|$')
if ($rows.Count -ne 5) { throw 'Expected five review outcome rows.' }
$probabilitySum = [decimal]0
$weighted = [decimal]0
$scenarioValues = [System.Collections.Generic.List[decimal]]::new()
foreach ($row in $rows) {
    $probability = [decimal]::Parse($row.Matches[0].Groups[1].Value, $invariant)
    $value = [decimal]::Parse($row.Matches[0].Groups[2].Value, $invariant)
    $probabilitySum += $probability
    $weighted += $probability * $value
    $scenarioValues.Add($value)
}
if ($probabilitySum -ne 1) { throw 'Review outcome weights must sum to one.' }

# Judgment anchor for the market rate, calculated before obtaining the quote.
$distributableReturn = $incrementalReturn * (1 - $reinvestmentShare)
$marketRate = $halfPercentagePoint * [decimal]::Round($distributableReturn / $halfPercentagePoint, 0, [MidpointRounding]::AwayFromZero)
'Market rate judgment: {0:P1}' -f $marketRate
'Weighted value on review table: {0:F4}' -f $weighted
'Report fair value: ${0:F0} per share' -f $weighted
$sortedValues = @($scenarioValues | Sort-Object)
if ($regularClose -le $sortedValues[-1]) { throw 'Recheck the closing price comparison in the report.' }
'Report range: ${0:F0} to ${1:F0}; closing quote: ${2:F0}' -f $sortedValues[0],$sortedValues[-1],$regularClose
