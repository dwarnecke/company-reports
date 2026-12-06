$ErrorActionPreference = 'Stop'

$segments = @(
    @{ Name = 'Alibaba China E-commerce Group'; Latest = 554217; Prior = 508380; AdjustedEbita = 107509 }
    @{ Name = 'Alibaba International Digital Commerce Group'; Latest = 144170; Prior = 132300; AdjustedEbita = -2051 }
    @{ Name = 'Cloud Intelligence Group'; Latest = 158132; Prior = 118028; AdjustedEbita = 14265 }
    @{ Name = 'All Others'; Latest = 254367; Prior = 338347; AdjustedEbita = -35737 }
)
$consolidatedRevenue = [decimal]1023670
$outcomeFile = Join-Path $PSScriptRoot '03-refute-final-table.json'
$sensitivityFile = Join-Path $PSScriptRoot '02-model-sensitivities.csv'
$regularSessionClose = [decimal]'85.38'

if ([decimal]'.35' * [decimal]'20.00' -ne [decimal]'7.00') { throw 'Decimal check failed.' }
$outcomes = Get-Content -Raw $outcomeFile | ConvertFrom-Json
$sensitivity = Import-Csv $sensitivityFile
$weight = [decimal]0
$fairValue = [decimal]0
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $outcome = $outcomes[$i]
    $weight += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $decimals = if ([decimal]$outcome.fair_value -lt 5) { 2 } else { 0 }
    $row = $sensitivity[$i]
    '{0} | {1} | {2} | {3} / {4} / {5} / {6}' -f $outcome.name, $outcome.probability,
        ([decimal]$outcome.fair_value).ToString("F$decimals"),
        ([decimal]$row.Minus100).ToString("F$decimals"), ([decimal]$row.Plus100).ToString("F$decimals"),
        ([decimal]$row.NoNewBorrowing).ToString("F$decimals"), ([decimal]$row.PreFadeRatios).ToString("F$decimals")
}
if ($outcomes.Count -ne 8 -or $sensitivity.Count -ne 8 -or $weight -ne 1 -or $fairValue -ne [decimal]'114.16700') {
    throw 'Outcome verification failed.'
}
'Weighted value: {0:F5}. Reported rounded value: {0:F0}. Reported closing quote: {1:F0}.' -f $fairValue, $regularSessionClose

foreach ($segment in $segments) {
    '{0} | Revenue share {1:P1} | Sales growth {2:P1} | Adjusted EBITA margin {3:P1}' -f $segment.Name,
        ([decimal]$segment.Latest / $consolidatedRevenue), ([decimal]$segment.Latest / $segment.Prior - 1),
        ([decimal]$segment.AdjustedEbita / $segment.Latest)
}
