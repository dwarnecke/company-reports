$ErrorActionPreference = 'Stop'

# Judgment inputs for the four mutually exclusive ServiceNow outcomes.
$probabilities = [ordered]@{
    A = [decimal]0.50 # Core Retention
    B = [decimal]0.25 # Workflow Consolidation
    C = [decimal]0.20 # Core Replacement
    D = [decimal]0.05 # Financial Restructuring
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal addition calculation failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $value = $entry.Value
    if ($value -le 0 -or $value -gt 1 -or $value % [decimal]0.01 -ne 0 -or
        ($value -ge [decimal]0.10 -and $value % [decimal]0.05 -ne 0)) {
        throw "Invalid probability or increment for outcome $($entry.Key)."
    }
    $total += $value
    '{0} {1:F2}' -f $entry.Key, $value
}

if ($total -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.00.' }
'Total {0:F2}' -f $total
