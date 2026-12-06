Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Probabilities are judgment inputs for the Weigh stage. They are deliberately
# limited to 0.05 increments and do not contain operating or valuation figures.
$standardEndures = [decimal]'0.35'
$openDuopoly = [decimal]'0.45'
$scoreDisplacement = [decimal]'0.15'
$leveragedRestructuring = [decimal]'0.05'
$requiredTotal = [decimal]'1.00'

# Small known decimal-arithmetic check required before the stage calculation.
$knownLeft = [decimal]'0.20'
$knownRight = [decimal]'0.30'
$knownExpected = [decimal]'0.50'
$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

$probabilityTotal = $standardEndures + $openDuopoly +
    $scoreDisplacement + $leveragedRestructuring
if ($probabilityTotal -ne $requiredTotal) {
    throw "Outcome probabilities must total $requiredTotal; got $probabilityTotal"
}

Write-Output ("Decimal check: 0.20 + 0.30 = {0:N2} [PASS]" -f $knownActual)
Write-Output ("Standard Endures:          {0:P0}" -f $standardEndures)
Write-Output ("Open Duopoly:              {0:P0}" -f $openDuopoly)
Write-Output ("Score Displacement:        {0:P0}" -f $scoreDisplacement)
Write-Output ("Leveraged Restructuring:   {0:P0}" -f $leveragedRestructuring)
Write-Output ("Probability total:         {0:P0} [PASS]" -f $probabilityTotal)
