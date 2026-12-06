$ErrorActionPreference = 'Stop'

# Inputs: scenario probabilities. Keep these at 0.05 increments unless an
# outcome below 0.10 requires finer increments.
[decimal]$quantumLeadership = 0.20
[decimal]$domesticInfrastructure = 0.25
[decimal]$securityPivot = 0.10
[decimal]$stalledConglomerate = 0.35
[decimal]$restructuring = 0.10

# Known decimal-arithmetic check before the scenario calculation.
[decimal]$knownResult = ([decimal]0.20 + [decimal]0.30)
if ($knownResult -ne [decimal]0.50) {
    throw "Known calculation failed: expected 0.50, got $knownResult"
}

[decimal[]]$probabilities = @(
    $quantumLeadership,
    $domesticInfrastructure,
    $securityPivot,
    $stalledConglomerate,
    $restructuring
)

[decimal]$total = [decimal]0
foreach ($probability in $probabilities) {
    $total += $probability
}

if ($total -ne [decimal]1.00) {
    throw "Probabilities must total 1.00; got $total"
}

"Known decimal check: {0:N2}" -f $knownResult
"Probability total:   {0:N2}" -f $total

