$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities. These are judgments, not sourced financial figures.
[decimal]$networkCompounds = 0.30
[decimal]$competitiveUtility = 0.45
[decimal]$creditRetrenchment = 0.20
[decimal]$bankResolution = 0.05

# Small known calculation check before the task calculation.
[decimal]$knownA = 0.10
[decimal]$knownB = 0.20
[decimal]$knownExpected = 0.30
[decimal]$knownActual = $knownA + $knownB
if ($knownActual -ne $knownExpected) {
    throw "Known decimal check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilityTotal =
    $networkCompounds +
    $competitiveUtility +
    $creditRetrenchment +
    $bankResolution

Write-Output "Known decimal check: $knownA + $knownB = $knownActual"
Write-Output "Network compounds: $networkCompounds"
Write-Output "Competitive utility: $competitiveUtility"
Write-Output "Credit retrenchment: $creditRetrenchment"
Write-Output "Bank resolution: $bankResolution"
Write-Output "Probability total: $probabilityTotal"

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilityTotal"
}
