$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
$regularSessionClose = [decimal]'137.92'
$tenYearParYield = [decimal]'4.93'
$equityRiskPremium = [decimal]'4.41'
$financingDebt = [decimal]'38.844'
$investedCapital = [decimal]'131.887'
$segments = @(
    @{ Name = 'Space'; Revenue = [decimal]'4086'; PriorRevenue = [decimal]'3796'; OperatingIncome = [decimal]'-657' }
    @{ Name = 'Connectivity'; Revenue = [decimal]'11387'; PriorRevenue = [decimal]'7599'; OperatingIncome = [decimal]'4423' }
    @{ Name = 'Super Intelligence'; Revenue = [decimal]'3201'; PriorRevenue = [decimal]'2620'; OperatingIncome = [decimal]'-6355' }
)

$factor = [decimal]'1.1'
if ([decimal]121 / ($factor * $factor) -ne [decimal]100) {
    throw 'The known discount calculation failed.'
}

function Format-PerShare([decimal]$Amount) {
    if ($Amount -lt 5) { return $Amount.ToString('F2') }
    return $Amount.ToString('F0')
}

$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$outcomeBlock = [regex]::Match($review, '(?s)```json\s*(.*?)\s*```')
if (-not $outcomeBlock.Success) { throw 'The review outcome table is missing.' }
# Keep the literal decimal values instead of converting them through binary floating point.
$outcomes = [regex]::Matches($outcomeBlock.Groups[1].Value, '"name"\s*:\s*"(?<name>[^"]+)"\s*,\s*"probability"\s*:\s*(?<probability>[\d.]+)\s*,\s*"fair_value"\s*:\s*(?<value>[\d.]+)')
if ($outcomes.Count -ne 7) { throw 'Expected seven reviewed outcomes.' }

$weightedFairValue = [decimal]0
$totalProbability = [decimal]0
$minimum = [decimal]::MaxValue
$maximum = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $value = [decimal]$outcome.Groups['value'].Value
    $probability = [decimal]$outcome.Groups['probability'].Value
    $weightedFairValue += $value * $probability
    $totalProbability += $probability
    $minimum = [math]::Min($minimum, $value)
    $maximum = [math]::Max($maximum, $value)
    '{0} | {1:F2} | {2}' -f $outcome.Groups['name'].Value, $probability, (Format-PerShare $value)
}
if ($totalProbability -ne [decimal]1) { throw 'The probabilities must sum to one.' }
'Weighted fair value {0} (display {1})' -f $weightedFairValue, (Format-PerShare $weightedFairValue)
'Range {0} to {1}; regular-session close {2}' -f (Format-PerShare $minimum), (Format-PerShare $maximum), (Format-PerShare $regularSessionClose)
'Discount rate {0:F2}%; debt share {1:F1}%' -f ($tenYearParYield + $equityRiskPremium), (100 * $financingDebt / $investedCapital)

$totalRevenue = [decimal]0
foreach ($segment in $segments) { $totalRevenue += $segment.Revenue }
foreach ($segment in $segments) {
    $share = 100 * $segment.Revenue / $totalRevenue
    $growth = 100 * ($segment.Revenue / $segment.PriorRevenue - 1)
    $margin = 100 * $segment.OperatingIncome / $segment.Revenue
    '{0} | {1:F1}% | {2:F1}% | {3:F2}bn | {4:F1}%' -f $segment.Name, $share, $growth, ($segment.OperatingIncome / 1000), $margin
}

$comparison = Get-Content -LiteralPath $comparePath -Raw -Encoding UTF8
$sensitivitySection = [regex]::Match($comparison, '(?s)## Sensitivities\s+(.*?)\s+## Outcome table')
$sensitivityRows = [regex]::Matches($sensitivitySection.Groups[1].Value, '(?m)^\| ([A-G]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'The sensitivity table must cover every reviewed outcome.' }
for ($index = 0; $index -lt $outcomes.Count; $index++) {
    $cells = foreach ($column in 2..5) { Format-PerShare ([decimal]$sensitivityRows[$index].Groups[$column].Value) }
    '{0} | {1}' -f $outcomes[$index].Groups['name'].Value, ($cells -join ' | ')
}
