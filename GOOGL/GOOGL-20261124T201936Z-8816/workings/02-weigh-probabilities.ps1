$ErrorActionPreference = 'Stop'

# Inputs: scenario probabilities are judgments as of 2026-11-24.
[decimal]$embeddedAi = 0.35
[decimal]$agentDisplacement = 0.20
[decimal]$computePlatform = 0.15
[decimal]$capacityTrap = 0.15
[decimal]$courtUnbundling = 0.08
[decimal]$autonomyNetwork = 0.05
[decimal]$structuralSplit = 0.02

# Known-value check before the task calculation.
[decimal]$known = [decimal]0.20 + [decimal]0.30
if ($known -ne [decimal]0.50) {
    throw "Decimal arithmetic check failed: expected 0.50, got $known"
}

$probabilities = [ordered]@{
    O1 = $embeddedAi
    O2 = $agentDisplacement
    O3 = $computePlatform
    O4 = $capacityTrap
    O5 = $courtUnbundling
    O6 = $autonomyNetwork
    O7 = $structuralSplit
}

[decimal]$total = 0
foreach ($item in $probabilities.GetEnumerator()) {
    $total += [decimal]$item.Value
    '{0}: {1:N2}' -f $item.Key, $item.Value
}

'Known decimal check: {0:N2}' -f $known
'Probability total: {0:N2}' -f $total

if ($total -ne [decimal]1.00) {
    throw "Probabilities must sum exactly to 1.00; got $total"
}
