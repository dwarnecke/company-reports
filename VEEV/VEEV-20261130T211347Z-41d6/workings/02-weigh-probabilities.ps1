# Probability judgments as of 2026-11-30. No operating or valuation inputs.
$probabilities = [ordered]@{
    'A Suite Expansion'        = [decimal]0.45
    'B Labor Automation'       = [decimal]0.15
    'C Commercial Fragmentation' = [decimal]0.25
    'D Workflow Displacement'  = [decimal]0.09
    'E Horizontal CRM'         = [decimal]0.05
    'F Liquidity Failure'      = [decimal]0.01
}

$ErrorActionPreference = 'Stop'
if (([decimal]0.15 + [decimal]0.85) -ne [decimal]1.00) {
    throw 'Known-input decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.Keys) {
    $probability = $probabilities[$outcome]
    if ($probability -le 0 -or $probability -ge 1 -or $probability % [decimal]0.01 -ne 0) {
        throw "Invalid probability for $outcome."
    }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) {
        throw "Probability for $outcome must be a multiple of 0.05."
    }

    $total += $probability
    Write-Output ('{0,-29} {1:0.00}' -f $outcome, $probability)
}

if ($total -ne [decimal]1.00) {
    throw "Probabilities sum to $total."
}
Write-Output ('{0,-29} {1:0.00}' -f 'Total', $total)
