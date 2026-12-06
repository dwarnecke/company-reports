# Inputs: probability judgments for the four mutually exclusive outcomes.
[decimal]$ecosystemCompounds = 0.25
[decimal]$durableMusicUtility = 0.50
[decimal]$competitiveErosion = 0.20
[decimal]$regulatoryRestructure = 0.05

# Small known calculation check required by the run policy.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$probabilitySum =
    $ecosystemCompounds +
    $durableMusicUtility +
    $competitiveErosion +
    $regulatoryRestructure

if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}

Write-Output ("Known decimal check: {0} + {1} = {2}" -f $knownLeft, $knownRight, $knownActual)
Write-Output ("Ecosystem Compounds: {0:P0}" -f $ecosystemCompounds)
Write-Output ("Durable Music Utility: {0:P0}" -f $durableMusicUtility)
Write-Output ("Competitive Erosion: {0:P0}" -f $competitiveErosion)
Write-Output ("Regulatory Restructure: {0:P0}" -f $regulatoryRestructure)
Write-Output ("Probability sum: {0:N2}" -f $probabilitySum)
