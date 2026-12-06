$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Judgment weights for mutually exclusive outcomes over the explicit model horizon.
$probabilities = [ordered]@{
    A = [decimal]'0.50'  # Repository Anchor
    B = [decimal]'0.25'  # Policy Standard
    C = [decimal]'0.20'  # Repository Displacement
    D = [decimal]'0.04'  # Strategic Sale
    E = [decimal]'0.01'  # Distressed Restructuring
}

[decimal]$total = 0
foreach ($outcome in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$outcome]
    if ($probability -le 0 -or $probability -ge 1) {
        throw "Invalid weight for outcome $outcome."
    }
    [decimal]$step = '0.05'
    if ($probability -lt [decimal]'0.10') {
        $step = [decimal]'0.01'
    }
    if (($probability % $step) -ne 0) {
        throw "Weight for outcome $outcome does not use the permitted increment."
    }
    $total += $probability
    '{0} {1:F2}' -f $outcome, $probability
}
if ($total -ne [decimal]1) {
    throw "Weights sum to $total."
}
'Total {0:F2}' -f $total
