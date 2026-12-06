$ErrorActionPreference = 'Stop'

# Judgment weights as of November 30, 2026. No automatic rescaling.
$weights = [ordered]@{
    A = [decimal]'0.55'  # Qualified Workflows
    B = [decimal]'0.20'  # Integrated Systems
    C = [decimal]'0.15'  # Workflow Displacement
    D = [decimal]'0.09'  # China Access Loss
    E = [decimal]'0.01'  # Financial Restructuring
}
$standardStep = [decimal]'0.05'
$rareStep = [decimal]'0.01'
$rareThreshold = [decimal]'0.10'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Known decimal addition failed.'
}

$total = [decimal]0
foreach ($id in $weights.Keys) {
    $weight = $weights[$id]
    $step = $standardStep
    if ($weight -lt $rareThreshold) { $step = $rareStep }
    if ($weight -le 0 -or $weight -gt 1 -or ($weight % $step) -ne 0) {
        throw "Invalid probability for outcome $id."
    }
    $total += $weight
    '{0} {1:0.00}' -f $id, $weight
}

if ($total -ne [decimal]1) { throw 'The probabilities must sum to 1.' }
'Total {0:0.00}' -f $total
