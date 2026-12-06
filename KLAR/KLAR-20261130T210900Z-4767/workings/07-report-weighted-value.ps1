param([string]$ReviewPath = (Join-Path (Split-Path $PSScriptRoot -Parent) '06-review.md'))
$ErrorActionPreference = 'Stop'

function Get-WeightedValue($Outcomes) {
    $value = [decimal]0
    foreach ($outcome in $Outcomes) {
        $value += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    }
    $value
}

$known = @(
    @{ probability=[decimal]0.25; fair_value=[decimal]80 },
    @{ probability=[decimal]0.75; fair_value=[decimal]40 }
)
if ((Get-WeightedValue $known) -ne 50) { throw 'Known weighted-value check failed.' }

$review = Get-Content -LiteralPath $ReviewPath -Raw -Encoding UTF8
$outcomeBlock = [regex]::Match($review, '(?s)```json\s*(\[.*?\])\s*```\s*$')
if (-not $outcomeBlock.Success) { throw 'The final review outcome array is missing.' }
$outcomes = ConvertFrom-Json -InputObject $outcomeBlock.Groups[1].Value
$probability = [decimal]0
foreach ($outcome in $outcomes) { $probability += [decimal]$outcome.probability }
if ($outcomes.Count -ne 5 -or $probability -ne 1) { throw 'The final outcome count or probability sum failed.' }

$weighted = Get-WeightedValue $outcomes
'Weighted value at input precision: {0:F3}' -f $weighted
'Weighted value at report precision: {0}' -f [math]::Round($weighted,0,[MidpointRounding]::AwayFromZero)
