$ErrorActionPreference = 'Stop'

# Judgment inputs for the November 30, 2026 Shift4 outcomes.
$probabilities = [ordered]@{
    A = [decimal]0.45  # Embedded Continuity
    B = [decimal]0.20  # Retail Distribution
    C = [decimal]0.20  # Processor Substitution
    D = [decimal]0.10  # Refund Bypass
    E = [decimal]0.05  # Capital Restructuring
}

function Get-ProbabilityTotal {
    param([decimal[]]$Values)
    $total = [decimal]0
    foreach ($value in $Values) {
        $total += $value
    }
    return $total
}

if ((Get-ProbabilityTotal @(0.15d, 0.25d, 0.60d)) -ne [decimal]1) {
    throw 'Known probability sum failed.'
}

foreach ($id in $probabilities.Keys) {
    $probability = $probabilities[$id]
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % $step) -ne 0) {
        throw "Probability outside the permitted range or increments for $id."
    }
    Write-Output "$id $($probability.ToString('0.00'))"
}

$total = Get-ProbabilityTotal @($probabilities.Values)
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}
Write-Output "Total $($total.ToString('0.00'))"
