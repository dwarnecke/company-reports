[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities are judgments as of 2026-11-24.
[decimal]$productRenewal = 0.30
[decimal]$regionalBifurcation = 0.40
[decimal]$globalErosion = 0.25
[decimal]$forcedRetrenchment = 0.05

# Small known decimal-arithmetic check.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum =
    $productRenewal +
    $regionalBifurcation +
    $globalErosion +
    $forcedRetrenchment

Write-Output ("Known decimal check: {0} + {1} = {2} PASS" -f $knownLeft, $knownRight, $knownActual)
Write-Output ("W1 Product renewal:       {0:P0}" -f $productRenewal)
Write-Output ("W2 Regional bifurcation:  {0:P0}" -f $regionalBifurcation)
Write-Output ("W3 Global erosion:        {0:P0}" -f $globalErosion)
Write-Output ("W4 Forced retrenchment:   {0:P0}" -f $forcedRetrenchment)
Write-Output ("Probability sum:          {0:P0}" -f $probabilitySum)

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}
