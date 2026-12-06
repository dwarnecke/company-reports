# Adobe report-stage presentation checks.
# Monetary amounts are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) {
    [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture)
}

$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }

$outcomes = @(
    [pscustomobject]@{ Name = 'Agent Platform'; Probability = D '.28'; Value = D '516.95' },
    [pscustomobject]@{ Name = 'Core Compounding'; Probability = D '.42'; Value = D '377.50' },
    [pscustomobject]@{ Name = 'Enterprise Refuge'; Probability = D '.20'; Value = D '257.42' },
    [pscustomobject]@{ Name = 'Interface Displacement'; Probability = D '.10'; Value = D '127.13' }
)

$probabilitySum = D '0'
$weightedValue = D '0'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilitySum -ne (D '1')) { throw 'Probability sum failed.' }

$fy25Revenue = D '23769'
$segments = @(
    [pscustomobject]@{ Name = 'Digital Media'; FY25 = D '17649'; FY24 = D '15864' },
    [pscustomobject]@{ Name = 'Digital Experience'; FY25 = D '5864'; FY24 = D '5366' },
    [pscustomobject]@{ Name = 'Publishing & Advertising'; FY25 = D '256'; FY24 = D '275' }
)

"Decimal test: $($decimalTest.ToString('0.00')) [PASS]"
"Probability sum: $($probabilitySum.ToString('0.0000')) [PASS]"
"Weighted fair value, precise: $($weightedValue.ToString('0.0000'))"
"Weighted fair value, cents: $($weightedValue.ToString('0.00'))"
"Weighted fair value, report dollars: $([decimal]::Round($weightedValue, 0, [MidpointRounding]::AwayFromZero).ToString('0'))"
""
"Segment presentation checks"
foreach ($segment in $segments) {
    $share = $segment.FY25 / $fy25Revenue
    $growth = ($segment.FY25 / $segment.FY24) - (D '1')
    "$($segment.Name): revenue share $((D '100') * $share)% ; growth $((D '100') * $growth)%"
}

$quote = D '238.54'
$lowestValue = ($outcomes | Measure-Object -Property Value -Minimum).Minimum
$highestValue = ($outcomes | Measure-Object -Property Value -Maximum).Maximum
if (($quote -lt $lowestValue) -or ($quote -gt $highestValue)) { throw 'Quote is outside modeled range.' }
"Quote $quote lies within modeled range $lowestValue to $highestValue [PASS]"
"Quote retrieval time: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz')"
