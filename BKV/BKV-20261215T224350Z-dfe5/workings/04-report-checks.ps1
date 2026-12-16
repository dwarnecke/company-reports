$ErrorActionPreference = 'Stop'

# Source inputs copied from the final outcome table and the researched financials.
$outcomeFile = Join-Path $PSScriptRoot '03-refute-checked-outcomes.json'
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath $outcomeFile)
$segmentRevenue = 1530.6d
$reported = @(
    @{Name='Upstream/Midstream'; Current=983.0d; Prior=553.2d; EBIT=274.8d},
    @{Name='Power'; Current=523.5d; Prior=459.9d; EBIT=68.6d}
)
$probability = 0d
$weightedValue = 0d
if (0.25d * 8d + 0.75d * 4d -ne 5d) { throw 'Weighted arithmetic calibration failed.' }
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probability -ne 1d) { throw "Probabilities total $probability." }
'Weighted fair value {0:F4}, displayed {0:F2}' -f $weightedValue
foreach ($segment in $reported) {
    '{0}: revenue share {1:P1}, growth {2:P1}, margin {3:P1}' -f $segment.Name,($segment.Current/$segmentRevenue),($segment.Current/$segment.Prior-1d),($segment.EBIT/$segment.Current)
}
