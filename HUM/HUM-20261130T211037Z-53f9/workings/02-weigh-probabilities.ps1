$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.55' # Underwriting Repair
    B = [decimal]'0.20' # Integrated Advantage
    C = [decimal]'0.15' # Network Erosion
    D = [decimal]'0.08' # Payment Reset
    E = [decimal]'0.02' # Capital Restructuring
}

function Get-ProbabilitySum([decimal[]]$weights) {
    $total = [decimal]0
    foreach ($weight in $weights) {
        $total += $weight
    }
    return $total
}

if ((Get-ProbabilitySum @([decimal]'0.1', [decimal]'0.2')) -ne [decimal]'0.3') {
    throw 'Known decimal addition failed.'
}

foreach ($entry in $probabilities.GetEnumerator()) {
    $weight = $entry.Value
    $step = [decimal]'0.01'
    if ($weight -ge [decimal]'0.10') {
        $step = [decimal]'0.05'
    }
    if ($weight -le 0 -or $weight -gt 1 -or ($weight % $step) -ne 0) {
        throw "Invalid probability for $($entry.Key): $weight"
    }
    '{0} {1:F2}' -f $entry.Key, $weight
}

$total = Get-ProbabilitySum ([decimal[]]$probabilities.Values)
if ($total -ne [decimal]1) {
    throw "Outcome probabilities sum to $total."
}
'Total {0:F2}' -f $total
