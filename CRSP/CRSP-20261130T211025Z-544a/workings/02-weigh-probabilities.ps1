$ErrorActionPreference = 'Stop'

# Judgment probabilities for CRISPR Therapeutics as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.40 # Casgevy Franchise
    B = [decimal]0.20 # Two Franchises
    C = [decimal]0.10 # Pipeline Replacement
    D = [decimal]0.25 # Commercial Displacement
    E = [decimal]0.05 # Distressed Recapitalization
}

[decimal]$knownTotal = [decimal]0.40 + [decimal]0.35 + [decimal]0.25
if ($knownTotal -ne [decimal]1) {
    throw 'Known-answer check failed: 0.40 + 0.35 + 0.25 must equal 1.'
}

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $increment = [decimal]0.05
    if ($entry.Value -lt [decimal]0.10) {
        $increment = [decimal]0.01
    }
    if ($entry.Value -lt 0 -or $entry.Value -gt 1 -or $entry.Value % $increment -ne 0) {
        throw "Probability $($entry.Key) must be between zero and one in steps of $increment."
    }
    $total += $entry.Value
    '{0}: {1:F2}' -f $entry.Key, $entry.Value
}

if ($total -ne [decimal]1) {
    throw "The probabilities must total 1.00. Actual total: $total."
}
'Total: {0:F2}' -f $total
