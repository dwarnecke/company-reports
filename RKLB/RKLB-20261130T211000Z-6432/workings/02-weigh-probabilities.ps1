$ErrorActionPreference = 'Stop'

# Research judgments as of 2026-11-30. No financial forecast inputs.
$probabilities = [ordered]@{
    A = [decimal]'0.30'  # Integrated Platform
    B = [decimal]'0.35'  # Network Anchor
    C = [decimal]'0.10'  # Network Buffer
    D = [decimal]'0.10'  # Independent Scale
    E = [decimal]'0.10'  # Specialist Incumbent
    F = [decimal]'0.04'  # Supplier Retreat
    G = [decimal]'0.01'  # Distressed Restructuring
}

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    [decimal]$probability = $entry.Value
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Outcome $($entry.Key) must use increments of 0.05."
    }
    $total += $probability
    '{0}  {1:F2}' -f $entry.Key, $probability
}
if ($total -ne 1) {
    throw "The unscaled probabilities sum to $total instead of 1."
}

'Total  {0:F2}' -f $total
'Going-concern paths with Iridium closing  {0:F2}' -f ($probabilities.A + $probabilities.B + $probabilities.C)
'Going-concern paths without Iridium closing  {0:F2}' -f ($probabilities.D + $probabilities.E + $probabilities.F)
'Commercial Neutron scale  {0:F2}' -f ($probabilities.A + $probabilities.D)
'Going-concern incumbent displacement  {0:F2}' -f ($probabilities.C + $probabilities.F)

