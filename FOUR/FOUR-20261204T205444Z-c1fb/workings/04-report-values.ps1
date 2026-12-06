$ErrorActionPreference = 'Stop'
$outcomes = @(
    [pscustomobject]@{ Name='Vertical Expansion'; Probability=[decimal]0.45; Value=[decimal]82.25; Sensitivities=[decimal[]](98.69,70.48,60.72,76.36) }
    [pscustomobject]@{ Name='Global Cross-Sell'; Probability=[decimal]0.25; Value=[decimal]134.76; Sensitivities=[decimal[]](164.13,113.78,104.32,123.00) }
    [pscustomobject]@{ Name='Routing Unbundles'; Probability=[decimal]0.15; Value=[decimal]17.62; Sensitivities=[decimal[]](18.78,16.73,9.12,19.00) }
    [pscustomobject]@{ Name='Refund Bypass'; Probability=[decimal]0.07; Value=[decimal]55.51; Sensitivities=[decimal[]](65.94,48.07,39.61,52.62) }
    [pscustomobject]@{ Name='Creditor Restructuring'; Probability=[decimal]0.08; Value=[decimal]0; Sensitivities=[decimal[]](0,0,0,0) }
)
$officialClose = [decimal]43.73
$closeDate = 'December 4, 2026'
$marketReturn = [decimal]0.115

if ([decimal]0.25*[decimal]20 -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
function Format-Dollars([decimal]$Amount) {
    $precision = if ($Amount -eq 0 -or $Amount -ge 5) { 0 } else { 2 }
    '\$'+[math]::Round($Amount,$precision,[System.MidpointRounding]::AwayFromZero).ToString("F$precision")
}

$weighted = [decimal]0
$probabilitySum = [decimal]0
$valuationRows = foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability*$outcome.Value
    $probabilitySum += $outcome.Probability
    '| {0} | {1:0%} | {2} |' -f $outcome.Name,$outcome.Probability,(Format-Dollars $outcome.Value)
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities do not sum to one.' }
$sensitivityRows = foreach ($outcome in $outcomes) {
    $values = foreach ($sensitivity in $outcome.Sensitivities) { Format-Dollars $sensitivity }
    '| {0} | {1} |' -f $outcome.Name,($values -join ' | ')
}
$tables = @(
    ('Weighted value {0} (before display rounding {1})' -f (Format-Dollars $weighted),$weighted)
    ('Regular-session close {0} on {1}; market return {2:0.0%}' -f (Format-Dollars $officialClose),$closeDate,$marketReturn)
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    $valuationRows
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    $sensitivityRows
)
$tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
$tables
