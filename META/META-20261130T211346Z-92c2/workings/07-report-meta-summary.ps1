$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$quoteClose = [decimal]633.47
$annualRevenue = [decimal]200.966
$segments = @(
    @{ Name = 'Family of Apps'; Revenue = [decimal]198.759; PriorRevenue = [decimal]162.355; EBIT = [decimal]102.469 }
    @{ Name = 'Reality Labs'; Revenue = [decimal]2.207; PriorRevenue = [decimal]2.146; EBIT = [decimal]-19.193 }
)
$openingDebt = [decimal]84.853
$openingInvestedCapital = [decimal]285.889
$consensusGaps = @([decimal]4.078307, [decimal]13.469887)

$accumulation = [decimal]1
for ($year = 1; $year -le 2; $year++) {
    $accumulation *= [decimal]1.10
}
if ([decimal]::Round([decimal]100 / $accumulation, 4) -ne [decimal]82.6446) {
    throw 'Known present-value check failed.'
}
'Known present-value check: 82.6446'

$review = Get-Content -LiteralPath $reviewPath -Raw
$outcomeJson = [regex]::Match($review, '(?s)```json\s*(\[.+?\])\s*```').Groups[1].Value
if (-not $outcomeJson) { throw 'Review outcome data were not found.' }
$outcomes = ConvertFrom-Json -InputObject $outcomeJson
$weightedValue = [decimal]0
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $fairValue = [decimal]$outcome.fair_value
    $weightedValue += $probability * $fairValue
    $probabilityTotal += $probability
    $precision = 0
    if ($fairValue -lt 5) { $precision = 2 }
    '{0} | probability {1:P0} | printed value {2}' -f $outcome.name, $probability, $fairValue.ToString("F$precision")
}
if ($probabilityTotal -ne 1) { throw 'Probabilities do not sum to 1.' }
'Weighted value from cent-precision outcome values: {0:F6}; report fair value: {0:F0}' -f $weightedValue
'Report close: {0:F0}' -f $quoteClose

foreach ($segment in $segments) {
    $share = $segment.Revenue / $annualRevenue
    $growth = $segment.Revenue / $segment.PriorRevenue - 1
    $margin = $segment.EBIT / $segment.Revenue
    '{0} | revenue share {1:P1} | revenue growth {2:P1} | EBIT {3:F2} | margin {4:P1}' -f $segment.Name, $share, $growth, $segment.EBIT, $margin
}
'Debt share: {0:P1}' -f ($openingDebt / $openingInvestedCapital)
'Outside consensus gaps, USD billions: {0:F2}, {1:F2}' -f $consensusGaps[0], $consensusGaps[1]
