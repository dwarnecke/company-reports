$ErrorActionPreference = 'Stop'

$consolidatedRevenue = 28893D
$segments = @(
    @{ Name='Brazil'; Sales=15201D; Prior=11406D; Contribution=2075D }
    @{ Name='Mexico'; Sales=6475D; Prior=4664D; Contribution=1171D }
    @{ Name='Argentina'; Sales=5962D; Prior=3818D; Contribution=2481D }
    @{ Name='Other Countries'; Sales=1255D; Prior=889D; Contribution=176D }
)
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes-checked.json'
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath $outcomePath)
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-summary.csv')
$outcomeNames = @{
    A='Marketplace Lead'; B='Primary Banking'; C='Marketplace Parity'; D='Credit Retrenchment'
}
$tradeClose = 1394.98D # Stock Analysis, regular-session close on December 15, 2026.
$culture = [Globalization.CultureInfo]::InvariantCulture

function Format-ShareValue([decimal]$Amount) {
    if ($Amount -lt 5D) { return '\$' + $Amount.ToString('N2', $culture) }
    return '\$' + $Amount.ToString('N0', $culture)
}
$weightedValue = 0D
$totalProbability = 0D
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1D -or [math]::Round($weightedValue, 2) -ne 3245.47D) { throw 'An input differs from the final outcome table' }
'Weighted fair value at calculation precision: {0}.' -f $weightedValue
'Weighted fair value for publication: {0}. Regular-session close: {1}.' -f (Format-ShareValue $weightedValue),(Format-ShareValue $tradeClose)
foreach ($segment in $segments) {
    $revenueShare = $segment.Sales / $consolidatedRevenue
    $growth = $segment.Sales / $segment.Prior - 1D
    $margin = $segment.Contribution / $segment.Sales
    '{0}: revenue share {1:P1}, revenue growth {2:P1}, margin {3:P1}.' -f $segment.Name, $revenueShare, $growth, $margin
}

$tables = @(
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    foreach ($outcome in $outcomes) {
        '| {0} | {1:P0} | {2} |' -f $outcome.name, [decimal]$outcome.probability, (Format-ShareValue ([decimal]$outcome.fair_value))
    }
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $sensitivities) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $outcomeNames[$row.ID], (Format-ShareValue $row.Minus), (Format-ShareValue $row.Plus), (Format-ShareValue $row.NoBorrow), (Format-ShareValue $row.Held)
    }
    '| Parent Restructuring | — | — | — | — |'
)
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-valuation-tables.md') -Encoding UTF8
$tables
