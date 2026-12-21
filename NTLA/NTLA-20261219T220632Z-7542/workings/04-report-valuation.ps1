$ErrorActionPreference = 'Stop'

$treasuryYield = [decimal]'0.0498'
$equityRiskPremium = [decimal]'0.0462'
# Demand is noncyclical. Cash flows arrive late and broad shifts in funding
# conditions affect common equity while the company remains cash consuming.
# The exposure is judgmental and excludes trial and approval probabilities.
$marketExposure = [decimal]'1.2'
$roundingStep = [decimal]'0.005'
$outcomes = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json

if (([decimal]121 / ([decimal]'1.10' * [decimal]'1.10')) -ne 100) { throw 'Decimal control failed.' }
$marketRate = [Math]::Round(($treasuryYield + $equityRiskPremium*$marketExposure)/$roundingStep,0)*$roundingStep
[decimal]$probability = 0
[decimal]$fairValue = 0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $fairValue += [decimal]$outcome.probability*[decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 7 -or $probability -ne 1) { throw 'Outcome count or total probability changed.' }
"Company-specific market return $($marketRate.ToString('P1')); weighted fair value $fairValue, reported to the nearest dollar as $([Math]::Round($fairValue,0))."
