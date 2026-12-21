# Use the final per-share values at their recorded precision and round only for display.
$ErrorActionPreference = 'Stop'
$invariant = [cultureinfo]::InvariantCulture
$finalTable = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Raw | ConvertFrom-Json
$printedSensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$fairValue = [decimal]0
$probabilities = [decimal]0

function Format-PerShare([decimal]$Value) {
    $digits = if ([math]::Abs($Value) -lt 5) { 2 } else { 0 }
    [math]::Round($Value,$digits,[MidpointRounding]::AwayFromZero).ToString("F$digits",$invariant)
}

if (([decimal]0.25*12+[decimal]0.75*4) -ne 6) { throw 'Weighted value smoke check failed.' }
foreach ($outcome in $finalTable) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probabilities += $probability
    $fairValue += $probability*$value
    $scenario = $printedSensitivities | Where-Object Name -eq $outcome.name
    [pscustomobject]@{
        Name=$outcome.name; Probability=$probability; FairValue=(Format-PerShare $value)
        Less100=(Format-PerShare ([decimal]$scenario.Minus100))
        More100=(Format-PerShare ([decimal]$scenario.Plus100))
        NoNewBorrowing=(Format-PerShare ([decimal]$scenario.NoBorrow))
        PreFade=(Format-PerShare ([decimal]$scenario.Fade))
    }
}
if ($probabilities -ne 1) { throw 'The probability total must be one.' }
"Fair value before rounding is $fairValue. Reported fair value is $(Format-PerShare $fairValue)."
