$ErrorActionPreference = 'Stop'

# Report judgment: seek a doubling over the period ending in the first annual
# positive owner cash flow in the most likely operating outcome.
$yearsToPositiveOwnerCashFlow = 7
$requiredCapitalMultiple = [decimal]2
$marketRateIncrement = [decimal]0.005
$reviewPath = Join-Path (Split-Path -Parent $PSScriptRoot) '07-review.md'

$knownFactor = [decimal]1
foreach ($year in 1..2) { $knownFactor *= [decimal]1.10 }
if ([decimal]::Round(100 / $knownFactor, 6) -ne [decimal]82.644628) { throw 'Known PV check failed.' }

$lowerRate = [decimal]0
$upperRate = $requiredCapitalMultiple - 1
foreach ($iteration in 1..60) {
    $candidate = ($lowerRate + $upperRate) / 2
    $compounded = [decimal]1
    foreach ($year in 1..$yearsToPositiveOwnerCashFlow) { $compounded *= 1 + $candidate }
    if ($compounded -lt $requiredCapitalMultiple) { $lowerRate = $candidate }
    else { $upperRate = $candidate }
}
$annualReturn = ($lowerRate + $upperRate) / 2
$marketRate = [decimal]::Round($annualReturn / $marketRateIncrement,0) * $marketRateIncrement

$review = Get-Content -Raw -Encoding UTF8 -LiteralPath $reviewPath
$outcomeBlock = [regex]::Match($review,'(?s)```json\s*(\[.*?\])\s*```')
if (-not $outcomeBlock.Success) { throw 'Review outcome array is missing.' }
$outcomes = ConvertFrom-Json -InputObject $outcomeBlock.Groups[1].Value
$totalProbability = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $fairValue = [decimal]$outcome.fair_value
    $totalProbability += $probability
    $weighted += $probability * $fairValue
    [pscustomobject]@{ Name=$outcome.name; Probability=$probability; FairValue=$fairValue }
}
if ($totalProbability -ne 1) { throw 'Review probabilities must sum to one.' }
"Market rate before rounding: $annualReturn"
"Market rate: $marketRate"
"Weighted value from Review outcomes: $weighted"
"Weighted value to cents: $([decimal]::Round($weighted,2))"
