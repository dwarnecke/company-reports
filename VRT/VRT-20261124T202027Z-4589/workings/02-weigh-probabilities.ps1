$ErrorActionPreference = 'Stop'

# Outcome probabilities. These are judgments, not outputs of a valuation model.
[decimal]$integratedStandard = 0.45
[decimal]$competitiveDiffusion = 0.30
[decimal]$orderDigestion = 0.15
[decimal]$executionBreach = 0.09
[decimal]$financialDistress = 0.01

# Known decimal-arithmetic check.
[decimal]$knownCalculation = [decimal]0.40 + [decimal]0.60
if ($knownCalculation -ne [decimal]1.00) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$probabilitySum = $integratedStandard + $competitiveDiffusion + $orderDigestion + $executionBreach + $financialDistress
if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00; sum is $probabilitySum."
}

Write-Output ('Known decimal check: {0:N2}' -f $knownCalculation)
Write-Output ('Integrated standard: {0:P0}' -f $integratedStandard)
Write-Output ('Competitive diffusion: {0:P0}' -f $competitiveDiffusion)
Write-Output ('Order digestion: {0:P0}' -f $orderDigestion)
Write-Output ('Execution breach: {0:P0}' -f $executionBreach)
Write-Output ('Financial distress: {0:P0}' -f $financialDistress)
Write-Output ('Probability sum: {0:N2}' -f $probabilitySum)
