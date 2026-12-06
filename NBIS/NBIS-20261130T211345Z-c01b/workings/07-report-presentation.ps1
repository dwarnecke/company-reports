# NBIS report presentation. USD per share, except segment sales in USD millions.
$ErrorActionPreference = 'Stop'
$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$segmentSales = @(
    @{ Name='Nebius AI cloud'; Latest=480.3d; Prior=68.3d },
    @{ Name='Avride'; Latest=1.3d; Prior=0.3d },
    @{ Name='TripleTen'; Latest=54.1d; Prior=28.8d }
)
$debt = 14.1908d
$investedCapital = 19.1376d
$refinancingRate = 0.075d
$equityPriorityPremium = 0.030d
$regularClose = 95.33d  # Stock Analysis, Overview, At close, Nov. 30, 2026.

if ([decimal]::Round(100d/(1.10d*1.10d),4) -ne 82.6446d) { throw 'Known decimal calculation failed.' }
function Format-Value([decimal]$value) {
    $format = '0'
    if ([math]::Abs($value) -lt 5d) { $format = '0.00' }
    $value.ToString($format,[cultureinfo]::InvariantCulture)
}

$review = Get-Content -Encoding UTF8 -Raw -LiteralPath $reviewPath
$outcomes = [regex]::Matches($review,'(?m)^\| [A-E] \| ([\w ]+) \| (\d+\.\d+) \| \$(\d+\.\d+) \|\s*$')
if ($outcomes.Count -ne 5) { throw 'Expected five final review outcomes.' }
$weight = 0d
$weightedValue = 0d
$minimum = [decimal]::MaxValue
$maximum = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.Groups[2].Value
    $fairValue = [decimal]$outcome.Groups[3].Value
    $weight += $probability
    $weightedValue += $probability*$fairValue
    $minimum = [math]::Min($minimum,$fairValue)
    $maximum = [math]::Max($maximum,$fairValue)
    '{0}, {1:0.00}, {2}' -f $outcome.Groups[1].Value,$probability,(Format-Value $fairValue)
}
if ($weight -ne 1d) { throw 'Final probabilities do not sum to one.' }
"Weighted full precision: $weightedValue. Report: $(Format-Value $weightedValue)."
"Range: $(Format-Value $minimum) to $(Format-Value $maximum). Close: $(Format-Value $regularClose)."
if ($regularClose -le $weightedValue -or $regularClose -gt $maximum) { throw 'Review the comparison sentence.' }

$total = 0d
foreach ($segment in $segmentSales) { $total += $segment.Latest }
foreach ($segment in $segmentSales) {
    '{0}, gross segment share {1:0.0}%, year-over-year growth {2:0.#}%' -f $segment.Name,
        (100d*$segment.Latest/$total),(100d*($segment.Latest/$segment.Prior-1d))
}
'Debt share {0:0.0}%, market rate {1:0.0}%' -f (100d*$debt/$investedCapital),
    ([decimal]::Round(200d*($refinancingRate+$equityPriorityPremium))/2d)
