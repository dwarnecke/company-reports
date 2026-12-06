# BBW report-stage presentation calculations
# Monetary inputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$outcomes = @(
    [pscustomobject]@{Name='Destination revival';Probability=[decimal]0.28;Value=[decimal]57.55},
    [pscustomobject]@{Name='Partner platform';Probability=[decimal]0.24;Value=[decimal]53.51},
    [pscustomobject]@{Name='Mature plateau';Probability=[decimal]0.36;Value=[decimal]31.68},
    [pscustomobject]@{Name='Brand erosion';Probability=[decimal]0.12;Value=[decimal]7.36}
)

$segments = @(
    [pscustomobject]@{Name='Direct-to-Consumer';LatestRevenue=[decimal]485.956;PriorRevenue=[decimal]460.325;Income=[decimal]125.995},
    [pscustomobject]@{Name='Commercial';LatestRevenue=[decimal]38.750;PriorRevenue=[decimal]31.387;Income=[decimal]20.589},
    [pscustomobject]@{Name='International franchising';LatestRevenue=[decimal]5.126;PriorRevenue=[decimal]4.692;Income=[decimal]1.351}
)
$totalRevenue = [decimal]529.832

$knownValue = [decimal]1 / [decimal]8
if ($knownValue -ne [decimal]0.125) { throw 'Decimal known-value test failed.' }

$probabilityTotal = [decimal](($outcomes | Measure-Object Probability -Sum).Sum)
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total failed.' }
if ($weightedValue -ne [decimal]41.2444) { throw 'Weighted value failed.' }

"Known-value test: 1/8 = $knownValue"
"Probability total: {0:N9}" -f $probabilityTotal
"Weighted fair value from final table: {0:N9}; displayed whole-dollar value: {1:N0}" -f $weightedValue,$weightedValue
foreach ($segment in $segments) {
    $share = $segment.LatestRevenue / $totalRevenue
    $growth = $segment.LatestRevenue / $segment.PriorRevenue - [decimal]1
    $margin = $segment.Income / $segment.LatestRevenue
    "SEGMENT|{0}|share {1:P4}|growth {2:P4}|margin {3:P4}" -f $segment.Name,$share,$growth,$margin
}

$quote = [decimal]29.40
"Quote input: {0:C2}; whole-dollar display: {1:C0}" -f $quote,$quote
