$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '07-review.md'
$indicativeSecuredRatePercent = [decimal]8.48
$juniorClaimPremiumPoints = [decimal]2.50
$regularClose = [decimal]238.53
$rounding = [System.MidpointRounding]::AwayFromZero

function Weighted-Value($Outcomes) {
    $value = [decimal]0
    foreach ($outcome in $Outcomes) {
        $value += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    }
    $value
}

function Format-PerShare([decimal]$Value) {
    $digits = 0
    if ([math]::Abs($Value) -lt 5) { $digits = 2 }
    [math]::Round($Value, $digits, $rounding).ToString("F$digits", [cultureinfo]::InvariantCulture)
}

$check = @(@{ probability = .75d; fair_value = 8d }, @{ probability = .25d; fair_value = 4d })
if ((Weighted-Value $check) -ne 7d) { throw 'Weighted sum check failed.' }
$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$finalBlock = [regex]::Match($review, '(?ms)^```json\s*([\s\S]*?)^```\s*\z')
if (!$finalBlock.Success) { throw 'Review outcome block missing.' }
$outcomes = @(ConvertFrom-Json -InputObject $finalBlock.Groups[1].Value | ForEach-Object { $_ })
if ($outcomes.Count -ne 5) { throw 'Expected five outcomes.' }
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.probability
    '{0}: {1}%, {2}' -f $outcome.name, ([decimal]$outcome.probability * 100), (Format-PerShare ([decimal]$outcome.fair_value))
}
if ($totalProbability -ne 1d) { throw 'Probabilities must sum to one.' }
$weightedValue = Weighted-Value $outcomes
$marketRate = [math]::Round(($indicativeSecuredRatePercent + $juniorClaimPremiumPoints) * 2, 0, $rounding) / 2
'Weighted fair value before publication rounding: {0}' -f $weightedValue
'Published fair value: {0}' -f (Format-PerShare $weightedValue)
'Published regular-session close: {0}' -f (Format-PerShare $regularClose)
'Market return estimate: {0:F1}%' -f $marketRate
