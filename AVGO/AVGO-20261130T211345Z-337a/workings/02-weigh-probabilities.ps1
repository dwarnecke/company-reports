# Broadcom outcome probabilities as of 30 November 2026. All inputs are judgments.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.50' # Renewed Designs
    B = [decimal]'0.15' # Ethernet Expansion
    C = [decimal]'0.15' # Design Displacement
    D = [decimal]'0.10' # VMware Migration
    E = [decimal]'0.08' # Lease Losses
    F = [decimal]'0.02' # Capital Restructuring
}

[decimal]$knownTotal = [decimal]'0.05' + [decimal]'0.02'
if ($knownTotal -ne [decimal]'0.07') {
    throw 'Known decimal calculation failed.'
}

[decimal]$total = 0
foreach ($id in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$id]
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for $id."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Probability for $id must use increments of 0.05."
    }
    $total += $probability
    '{0} {1:F2}' -f $id, $probability
}

if ($total -ne [decimal]1) {
    throw "Probabilities must sum to 1.00. Actual sum: $total"
}

'Total {0:F2}' -f $total

