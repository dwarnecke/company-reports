$ErrorActionPreference = 'Stop'
$valuesPath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$sensitivitiesPath = Join-Path $PSScriptRoot '03-refute-values.csv'
$close = [decimal]'79.49'
$probability = [decimal]0
$weighted = [decimal]0
$outcomes = Get-Content -LiteralPath $valuesPath -Raw | ConvertFrom-Json
$sensitivities = Import-Csv -LiteralPath $sensitivitiesPath

function Format-PerShare([decimal]$value) {
    $digits = if ([Math]::Abs($value) -lt 5) { 2 } else { 0 }
    '\$' + [Math]::Round($value, $digits, [MidpointRounding]::AwayFromZero).ToString(
        "F$digits", [Globalization.CultureInfo]::InvariantCulture)
}

if ((Format-PerShare ([decimal]'79.49')) -ne '\$79' -or (Format-PerShare ([decimal]0)) -ne '\$0.00') {
    throw 'Known display test failed.'
}

$outcomeRows = foreach ($outcome in $outcomes) {
    $weight = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probability += $weight
    $weighted += $weight*$value
    "| $($outcome.name) | $($weight.ToString('P0').Replace(' ', '')) | $(Format-PerShare $value) |"
}
if ($probability -ne 1 -or $weighted -ne [decimal]'120.0902') { throw 'Final fair value or probability check failed.' }
$sensitivityRows = foreach ($outcome in $outcomes) {
    $row = $sensitivities | Where-Object Name -eq $outcome.name
    if (!$row -or [Math]::Round([decimal]$row.Value, 2) -ne [decimal]$outcome.fair_value) {
        throw "Sensitivity run does not match the selected valuation for $($outcome.name)."
    }
    "| $($outcome.name) | $(Format-PerShare $row.Minus100) | $(Format-PerShare $row.Plus100) | $(Format-PerShare $row.NoIssue) | $(Format-PerShare $row.Held) |"
}
Write-Output "Fair value $(Format-PerShare $weighted), from $weighted before rounding"
Write-Output "December 18, 2026 close $(Format-PerShare $close)"
Write-Output $outcomeRows
Write-Output $sensitivityRows
