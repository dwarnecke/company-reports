# Bloom Energy (BE) outcome-probability audit
# Valuation date: 2026-11-24
# All inputs are judgments from the weigh stage. Decimal arithmetic is used throughout.

$probabilities = [ordered]@{
    "O1 Onsite Standard"      = [decimal]0.25
    "O2 Competitive Supplier" = [decimal]0.45
    "O3 Gas Retreat"          = [decimal]0.15
    "O4 Hydrogen Pivot"       = [decimal]0.05
    "O5 Restructuring"        = [decimal]0.10
}

# Small known calculation required by the common policy.
$knownLeft = [decimal]0.20
$knownRight = [decimal]0.30
$knownExpected = [decimal]0.50
$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}

$total = [decimal]0.00
foreach ($item in $probabilities.GetEnumerator()) {
    $total += $item.Value
    "{0}: {1:P0}" -f $item.Key, $item.Value
}

"Known decimal check: {0} + {1} = {2}" -f $knownLeft, $knownRight, $knownActual
"Probability sum: {0:P0}" -f $total

if ($total -ne [decimal]1.00) {
    throw "Probabilities must sum to 1.00; actual total is $total"
}
