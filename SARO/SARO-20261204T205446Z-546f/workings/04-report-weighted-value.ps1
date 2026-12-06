$ErrorActionPreference = 'Stop'
$outcomeFile = Join-Path $PSScriptRoot '03-refute-checked-outcomes.json'
$known = [decimal]'0.55' * [decimal]'20.00'
if ($known -ne [decimal]'11.00') { throw 'Decimal check failed.' }
$outcomes = Get-Content -LiteralPath $outcomeFile -Raw | ConvertFrom-Json
$probabilitySum = [decimal]0
$value = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $probabilitySum += $probability
    $value += $probability * [decimal]$outcome.fair_value
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
'Weighted value per share: {0:F4}' -f $value
'Displayed value per share: {0:F0}' -f [decimal]::Round($value, 0, [MidpointRounding]::AwayFromZero)
