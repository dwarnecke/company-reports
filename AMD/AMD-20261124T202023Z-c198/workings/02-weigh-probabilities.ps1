# Inputs: judgmental outcome probabilities for AMD as of 2026-11-24.
# These are scenario weights, not forecast outputs.
$outcomes = [ordered]@{
    "O1 Platform standard"       = [decimal]0.25
    "O2 Merchant challenger"     = [decimal]0.50
    "O3 Capacity overreach"      = [decimal]0.15
    "O4 Architecture erosion"    = [decimal]0.08
    "O5 Financial restructuring" = [decimal]0.02
}

$total = [decimal]0
foreach ($entry in $outcomes.GetEnumerator()) {
    $total += [decimal]$entry.Value
    Write-Output ("{0}: {1:N2}" -f $entry.Key, $entry.Value)
}

Write-Output ("Probability total: {0:N2}" -f $total)
if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00."
}

Write-Output "PASS: probabilities sum to 1.00 using decimal arithmetic."
