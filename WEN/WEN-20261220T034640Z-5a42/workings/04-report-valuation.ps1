$ErrorActionPreference='Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# Inputs from the outcome table, the company investigation and the valuation-date market data.
$outcomePath = Join-Path $PSScriptRoot '..\03-refute.md'
$sensitivityPath = Join-Path $PSScriptRoot '03-refute-schedules.md'
$treasuryYield = 0.0498d
$equityRiskPremium = 0.0462d
$wendysFiveYearBeta = 0.27d
$marketRateIncrement = 0.005d
$segments = @(
    @{Name='Wendy''s U.S.'; Current=1785.1d; Prior=1859.7d; Profit=489.096d},
    @{Name='Wendy''s International'; Current=153.0d; Prior=144.7d; Profit=43.134d},
    @{Name='Global Real Estate & Development'; Current=238.8d; Prior=242.1d; Profit=110.350d}
)
$reportedRevenue = 2176.891d
$bookDebt = 2742.477d
$reportedEquity = 124.453d
$periodTenRevenue = [ordered]@{A=2952.94d; B=3611.69d; C=2038.07d; D=3089.20d}
# The large 2025 program purchase disclosed in Q3 2026 Form 10-Q Note 11.
$buybackCost = 200.000d
$buybackShares = 14.361d

function Format-PerShare([decimal]$Value) {
    $places = if ($Value -lt 5d) {2} else {0}
    '\$' + ([math]::Round($Value,$places,[MidpointRounding]::AwayFromZero)).ToString("F$places")
}

$source = Get-Content -Encoding UTF8 -Raw -LiteralPath $outcomePath
$outcomes = foreach ($line in (($source -split '(?m)^## Outcome table\s*$',2)[1] -split '\r?\n')) {
    if ($line -match '^\|\s*([A-F])\s*\|\s*([^|]+?)\s*\|\s*(\d+)%\s*\|\s*\$(\d+\.\d{2})\s*\|$') {
        [pscustomobject]@{ ID=$Matches[1]; Name=$Matches[2]; Weight=[decimal]$Matches[3]/100d; Value=[decimal]$Matches[4] }
    }
}
if ($outcomes.Count -ne 6) {throw 'Unable to read all outcomes.'}
$weight = ($outcomes.Weight | Measure-Object -Sum).Sum
if ($weight -ne 1) {throw 'Outcome probabilities must sum to one.'}
$weightedValue = 0d
foreach ($outcome in $outcomes) { $weightedValue += $outcome.Weight*$outcome.Value }
$marketRate = [math]::Round(($treasuryYield+$wendysFiveYearBeta*$equityRiskPremium)/$marketRateIncrement,0,[MidpointRounding]::AwayFromZero)*$marketRateIncrement
$sensitivity = @{}
foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $sensitivityPath) {
    if ($line -match '^\| ([A-F]) \| (\d+\.\d{2}) \| (\d+\.\d{2}) \| (\d+\.\d{2}) \| (\d+\.\d{2}) \| (\d+\.\d{2}) \|$') {
        $sensitivity[$Matches[1]] = @([decimal]$Matches[2],[decimal]$Matches[3],[decimal]$Matches[4],[decimal]$Matches[5],[decimal]$Matches[6])
    }
}
$lines = @(
    ('Weighted fair value {0}; market rate {1:P1}; debt share {2:P1}; large FY25 buyback price above fair value {3}' -f (Format-PerShare $weightedValue),$marketRate,($bookDebt/($bookDebt+$reportedEquity)),($buybackCost/$buybackShares -gt $weightedValue))
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    foreach ($row in $outcomes) { '| {0} | {1:P0} | {2} |' -f $row.Name,$row.Weight,(Format-PerShare $row.Value) }
    ''
    '| Segment | Revenue share | Revenue growth | Adjusted operating earnings in USD millions | Margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $segments) {
        '| {0} | {1:P1} | {2:P1} | {3:F1} | {4:P1} |' -f $row.Name,($row.Current/$reportedRevenue),($row.Current/$row.Prior-1d),$row.Profit,($row.Profit/$row.Current)
    }
    ''
    '| Outcome | Year-ten revenue in USD billions |'
    '|---|---:|'
    foreach ($row in $outcomes | Where-Object {$periodTenRevenue.Contains($_.ID)}) {
        '| {0} | {1:F2} |' -f $row.Name,($periodTenRevenue[$row.ID]/1000d)
    }
    ''
    '| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $outcomes) {
        $values=$sensitivity[$row.ID]
        if ($values.Count -ne 5 -or $values[0] -ne $row.Value) {throw "Sensitivity base differs for $($row.Name)."}
        '| {0} | {1} | {2} | {3} | {4} |' -f $row.Name,(Format-PerShare $values[1]),(Format-PerShare $values[2]),(Format-PerShare $values[3]),(Format-PerShare $values[4])
    }
)
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-valuation-tables.md')
$lines
