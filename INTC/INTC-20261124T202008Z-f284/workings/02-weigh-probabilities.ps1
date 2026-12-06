# Intel outcome probabilities for the Weigh stage.
# Inputs are deliberately at the top so later stages can revise and rerun them.

$foundryBreakout = [decimal]'0.25'
$internalIdm = [decimal]'0.40'
$fablessPivot = [decimal]'0.20'
$franchiseErosion = [decimal]'0.10'
$financialRestructuring = [decimal]'0.05'

# Small known calculation: 0.20 + 0.30 must equal 0.50.
$known = [decimal]'0.20' + [decimal]'0.30'
if ($known -ne [decimal]'0.50') {
    throw "Decimal arithmetic check failed: expected 0.50, got $known"
}

$outcomes = [ordered]@{
    O1 = $foundryBreakout
    O2 = $internalIdm
    O3 = $fablessPivot
    O4 = $franchiseErosion
    O5 = $financialRestructuring
}

$total = [decimal]'0.00'
foreach ($entry in $outcomes.GetEnumerator()) {
    $total += [decimal]$entry.Value
    "{0}: {1:P0}" -f $entry.Key, $entry.Value
}

"Known decimal check: {0:N2}" -f $known
"Probability total: {0:N2}" -f $total

if ($total -ne [decimal]'1.00') {
    throw "Probabilities must sum to 1.00; got $total"
}
