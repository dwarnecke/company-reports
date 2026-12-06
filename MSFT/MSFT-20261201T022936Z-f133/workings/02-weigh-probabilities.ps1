$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.40' # Platform Capture
    B = [decimal]'0.35' # Competitive Compute
    C = [decimal]'0.15' # Contract Reset
    D = [decimal]'0.09' # Workflow Unbundling
    E = [decimal]'0.01' # Distressed Restructuring
}

if ([decimal]'0.10' + [decimal]'0.20' -ne [decimal]'0.30') {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    $step = [decimal]'0.05'
    if ($probability -lt [decimal]'0.10') { $step = [decimal]'0.01' }
    if ($probability -le 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for outcome $($outcome.Key): $probability."
    }
    $total += $probability
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) { throw "Probabilities must sum to 1.00. Current total: $total." }
Write-Output ('Total {0:F2}' -f $total)
