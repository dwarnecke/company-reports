$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$revenueFY25 = [decimal]'371.444'
$regularClose = [decimal]'581.95'
$segmentInputs = @'
Segment,FY25,FY24,Income
Insurance,104.212,105.069,24.721
BNSF,23.533,23.572,8.273
Berkshire Hathaway Energy,26.297,26.348,4.984
Manufacturing,78.487,77.231,13.782
Service and retailing,42.647,39.874,4.152
McLane,50.998,51.907,0.676
Pilot,42.198,46.891,0.190
'@ | ConvertFrom-Csv
$outcomes = Get-Content -Raw -LiteralPath "$PSScriptRoot/03-refute-final-outcomes.json" | ConvertFrom-Json
$sensitivities = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-sensitivities.csv"

function Dollars([decimal]$Value) {
    if ([math]::Abs($Value) -lt 5) { return '\$' + $Value.ToString('0.00', $culture) }
    return '\$' + [decimal]::Round($Value, 0, [MidpointRounding]::AwayFromZero).ToString('0', $culture)
}

$testFactor = [decimal]'1.10' * [decimal]'1.10'
if (([decimal]121 / $testFactor) -ne 100) { throw 'Discount factor check failed' }
[decimal]$weight = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $weight += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($weight -ne 1 -or $outcomes.Count -ne $sensitivities.Count) { throw 'Outcome table check failed' }

"Weighted fair value $(Dollars $weightedValue)"
"Regular close $(Dollars $regularClose)"
''
'| Outcome | Probability | Value |'
'|---|---:|---:|'
foreach ($outcome in $outcomes) {
    "| $($outcome.name) | $(([decimal]$outcome.probability).ToString('0%', $culture)) | $(Dollars $outcome.fair_value) |"
}
''
'| Segment | Revenue share | Growth | Operating income in billions | Margin |'
'|---|---:|---:|---:|---:|'
foreach ($segment in $segmentInputs) {
    $sales = [decimal]$segment.FY25
    $share = ($sales / $revenueFY25).ToString('0.0%', $culture)
    $growth = ($sales / [decimal]$segment.FY24 - 1).ToString('0.0%', $culture)
    $income = [decimal]$segment.Income
    $margin = ($income / $sales).ToString('0.0%', $culture)
    '| {0} | {1} | {2} | \${3} | {4} |' -f $segment.Segment, $share, $growth, $income.ToString('0.00', $culture), $margin
}
''
'| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
'|---|---:|---:|---:|---:|'
for ($index = 0; $index -lt $sensitivities.Count; $index++) {
    $row = $sensitivities[$index]
    "| $($outcomes[$index].name) | $(Dollars $row.Minus) | $(Dollars $row.Plus) | $(Dollars $row.NoBorrow) | $(Dollars $row.PreFade) |"
}
