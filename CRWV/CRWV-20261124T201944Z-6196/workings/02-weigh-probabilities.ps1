# CoreWeave weigh-stage outcome probabilities.
# Probabilities are judgments informed by the evidence in the stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the run policy.
$knownLeft = [decimal]2
$knownRight = [decimal]3
$knownProduct = $knownLeft * $knownRight
if ($knownProduct -ne [decimal]6) { throw 'Decimal arithmetic check failed.' }

# Outcome probability inputs.
$durablePlatform = [decimal]0.25
$contractedOperator = [decimal]0.40
$capacityReset = [decimal]0.25
$creditorRestructuring = [decimal]0.10

$probabilitySum = $durablePlatform + $contractedOperator + $capacityReset + $creditorRestructuring
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $probabilitySum rather than 1." }

Write-Output "Known decimal check: 2 x 3 = $knownProduct"
Write-Output "Durable Platform: $durablePlatform"
Write-Output "Contracted Operator: $contractedOperator"
Write-Output "Capacity Reset: $capacityReset"
Write-Output "Creditor Restructuring: $creditorRestructuring"
Write-Output "Probability sum: $probabilitySum"
