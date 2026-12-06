# Inputs: outcome probabilities. These are judgmental weights, not model outputs.
[decimal]$dualFranchise = 0.20
[decimal]$haeFranchise = 0.35
[decimal]$unprotectedNiche = 0.20
[decimal]$attrPivot = 0.15
[decimal]$restructuringExit = 0.10

# Known calculation check before the report calculation.
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
[decimal]$knownExpected = 1.00
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

[decimal]$total = $dualFranchise + $haeFranchise + $unprotectedNiche + $attrPivot + $restructuringExit

"Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $knownLeft, $knownRight, $knownActual
"Dual franchise: {0:N2}" -f $dualFranchise
"HAE franchise: {0:N2}" -f $haeFranchise
"Unprotected niche: {0:N2}" -f $unprotectedNiche
"ATTR pivot: {0:N2}" -f $attrPivot
"Restructuring exit: {0:N2}" -f $restructuringExit
"Probability sum: {0:N2}" -f $total

if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $total"
}
