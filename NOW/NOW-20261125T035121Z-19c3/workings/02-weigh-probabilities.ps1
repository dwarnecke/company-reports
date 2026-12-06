# Inputs: judgmental probabilities for mutually exclusive dominant outcomes.
[decimal]$controlLayerWinner = 0.30
[decimal]$embeddedIncumbent = 0.45
[decimal]$bundledBypass = 0.15
[decimal]$publicTrustBreak = 0.07
[decimal]$financialRestructuring = 0.03

# Small known calculation required before the stage calculation.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilityTotal =
    $controlLayerWinner +
    $embeddedIncumbent +
    $bundledBypass +
    $publicTrustBreak +
    $financialRestructuring

Write-Output ("Known decimal check: {0} + {1} = {2}" -f $knownLeft, $knownRight, $knownActual)
Write-Output ("Control-layer winner: {0:N2}" -f $controlLayerWinner)
Write-Output ("Embedded incumbent: {0:N2}" -f $embeddedIncumbent)
Write-Output ("Bundled bypass: {0:N2}" -f $bundledBypass)
Write-Output ("Public-trust break: {0:N2}" -f $publicTrustBreak)
Write-Output ("Financial restructuring: {0:N2}" -f $financialRestructuring)
Write-Output ("Probability total: {0:N2}" -f $probabilityTotal)

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must total 1.00; got $probabilityTotal"
}
