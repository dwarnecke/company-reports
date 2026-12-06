$ErrorActionPreference = 'Stop'

# Judgment weights as of November 30, 2026. The IDs match the Weigh document.
$weights = [ordered]@{
    A = [decimal]'0.40' # Durable Workflows
    B = [decimal]'0.20' # Co-Design Standard
    C = [decimal]'0.15' # Custom IP Royalties
    D = [decimal]'0.15' # IP Socket Loss
    E = [decimal]'0.08' # Signoff Substitution
    F = [decimal]'0.02' # Creditor Restructuring
}

$standardStep = [decimal]'0.05'
$minimumStep = [decimal]'0.01'
$rareThreshold = [decimal]'0.10'

if (([decimal]'0.95' + [decimal]'0.05') -ne [decimal]1) {
    throw 'Known decimal sum failed.'
}

$total = [decimal]0
foreach ($entry in $weights.GetEnumerator()) {
    $step = $standardStep
    if ($entry.Value -lt $rareThreshold) {
        $step = $minimumStep
    }

    if ($entry.Value -le 0 -or $entry.Value -gt 1 -or ($entry.Value % $step) -ne 0) {
        throw "Invalid probability or increment for outcome $($entry.Key)."
    }

    $total += $entry.Value
    Write-Output ('{0}  {1:F2}' -f $entry.Key, $entry.Value)
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}

Write-Output ('Total  {0:F2}' -f $total)
