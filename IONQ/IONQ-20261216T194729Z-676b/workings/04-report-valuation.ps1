$ErrorActionPreference = 'Stop'
$treasuryYield = [decimal]4.84
$equityRiskPremium = [decimal]4.62
$ionqMarketBeta = [decimal]2.97
$roundingIncrement = [decimal]0.5
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Raw | ConvertFrom-Json
if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Decimal arithmetic test failed.' }
[decimal]$probability = 0
[decimal]$value = 0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $value += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probability -ne 1 -or $outcomes.Count -ne 5) { throw 'Invalid outcome table.' }
$marketRate = $treasuryYield + $ionqMarketBeta * $equityRiskPremium
$reportedMarketRate = [math]::Round($marketRate / $roundingIncrement, 0) * $roundingIncrement
'Weighted fair value USD/share {0}; stated {1:N0}; market rate {2}%; stated {3:N1}%' -f $value,$value,$marketRate,$reportedMarketRate
Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'
