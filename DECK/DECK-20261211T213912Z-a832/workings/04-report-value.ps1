$ErrorActionPreference = 'Stop'

# Market return judgment, recorded before obtaining the quote.
# Seasonal discretionary demand and wholesale inventory expose cash flow to broad spending cycles.
# Outsourced production and no funded debt limit the amplification of those shocks.
$marketRate = [decimal]0.09
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes-check.json'
$segments = @(
    @{Name='HOKA'; Current=[decimal]2587.330; Prior=[decimal]2233.090; EBIT=[decimal]910.980},
    @{Name='UGG'; Current=[decimal]2738.758; Prior=[decimal]2531.351; EBIT=[decimal]1045.331},
    @{Name='Other brands'; Current=[decimal]146.208; Prior=[decimal]221.171; EBIT=[decimal]16.365}
)
$consolidatedSales = [decimal]5472.296

if ([decimal]12.5*[decimal]0.20 -ne [decimal]2.50) { throw 'Decimal check failed.' }
$outcomes = Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json
$probabilities = [decimal]0
$value = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilities += [decimal]$outcome.probability
    $value += [decimal]$outcome.probability*[decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 5 -or $probabilities -ne 1 -or [decimal]::Round($value,2) -ne [decimal]102.37) {
    throw 'Outcome values do not match the last review.'
}
'Weighted value {0:F4}; report rounding {1:F0}; market return {2:P1}' -f $value,$value,$marketRate
foreach ($segment in $segments) {
    '{0}: share {1:P1}; growth {2:P1}; operating margin {3:P1}' -f $segment.Name,($segment.Current/$consolidatedSales),($segment.Current/$segment.Prior-1),($segment.EBIT/$segment.Current)
}
