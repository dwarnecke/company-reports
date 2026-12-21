$ErrorActionPreference = 'Stop'
$outcomes = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$totalProbability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 6 -or $totalProbability -ne [decimal]1) {
    throw 'Unexpected final outcome table'
}
'Weighted fair value per ordinary share {0:F2}; total probability {1:F2}' -f $weightedValue,$totalProbability
