$ErrorActionPreference = 'Stop'
$companySales = 402.836d
$segments = @(
    @{Name='Google Services'; Revenue=342.721d; Prior=304.930d; OperatingIncome=139.404d},
    @{Name='Google Cloud'; Revenue=58.705d; Prior=43.229d; OperatingIncome=13.910d},
    @{Name='Other Bets'; Revenue=1.537d; Prior=1.648d; OperatingIncome=-7.515d}
)
$figures = @(
    @('Revenue',471.098d,402.836d,350.018d,307.394d),
    @('Operating income',156.976d,129.039d,112.390d,84.293d),
    @('Net income',235.694d,132.170d,100.118d,73.795d),
    @('Depreciation of property and equipment',27.995d,21.136d,15.311d,11.946d),
    @('Cash capital expenditure',159.804d,91.447d,52.535d,32.251d),
    @('Working-capital investment',30.491d,-3.844d,5.988d,4.368d),
    @('Stock-based compensation expense',33.1d,27.1d,22.8d,22.1d),
    @('Stock-based compensation cash-flow addback',30.409d,24.953d,22.785d,22.460d),
    @('Acquisitions net of acquired cash and purchases of intangibles',34.270d,1.592d,2.931d,.495d),
    @('Expensed research and development',74.463d,61.087d,49.326d,45.427d),
    @('Operating cash flow',179.551d,164.713d,125.299d,101.746d)
)
$refuteReport = Get-Content (Join-Path $PSScriptRoot '..\03-refute.md') -Raw -Encoding UTF8
$outcomeBlock = [regex]::Match($refuteReport, '(?s)```json\s*(\[.*?\])\s*```')
if (!$outcomeBlock.Success) { throw 'Final outcomes were not found.' }
$result = ConvertFrom-Json $outcomeBlock.Groups[1].Value
if ([decimal]::Round(100d / (1.1d * 1.1d), 6) -ne 82.644628d) { throw 'Arithmetic check failed.' }

function Amount([decimal]$Number, [int]$Places) {
    $prefix = if ($Number -lt 0) { '-\$' } else { '\$' }
    $rounded = [decimal]::Round([math]::Abs($Number), $Places, [MidpointRounding]::AwayFromZero)
    $prefix + $rounded.ToString("N$Places", [cultureinfo]::InvariantCulture)
}

$weighted = 0d
$probabilities = 0d
foreach ($outcome in $result) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $weighted += $probability * $value
    $probabilities += $probability
    $places = if ($value -lt 5d) { 2 } else { 0 }
    '{0} | {1:P0} | {2}' -f $outcome.name, $probability, (Amount $value $places)
}
if ($probabilities -ne 1d -or [decimal]::Round($weighted,2) -ne 124.33d -or $result.Count -ne 8) {
    throw 'Outcome table total failed.'
}
'Weighted fair value from unrounded inputs {0:N6}; presentation {1}' -f $weighted, (Amount $weighted 0)
foreach ($segment in $segments) {
    '{0} | {1:P1} | {2:P1} | {3} | {4:P1}' -f $segment.Name, ($segment.Revenue/$companySales), ($segment.Revenue/$segment.Prior-1d), (Amount $segment.OperatingIncome 2), ($segment.OperatingIncome/$segment.Revenue)
}
foreach ($value in $figures) {
    '{0} | {1} | {2} | {3} | {4}' -f $value[0], (Amount $value[1] 2), (Amount $value[2] 2), (Amount $value[3] 2), (Amount $value[4] 2)
}
if ((4.90d + 4.62d) -ne 9.52d) { throw 'Discount rate failed.' }

$sensitivitySection = [regex]::Match($refuteReport, '(?ms)^## Sensitivities\s*\n(.*?)^## Outcome table')
$sensitivityRows = [regex]::Matches($sensitivitySection.Groups[1].Value, '(?m)^\| [A-H] \|.*$')
if ($sensitivityRows.Count -ne $result.Count) { throw 'Sensitivity count failed.' }
for ($index = 0; $index -lt $sensitivityRows.Count; $index++) {
    $cells = $sensitivityRows[$index].Value.Split('|')
    $roundedValues = foreach ($column in (2..5)) {
        $value = [decimal]($cells[$column].Trim().TrimStart('$'))
        $places = if ($value -lt 5d) { 2 } else { 0 }
        Amount $value $places
    }
    '{0} | {1}' -f $result[$index].name, ($roundedValues -join ' | ')
}
