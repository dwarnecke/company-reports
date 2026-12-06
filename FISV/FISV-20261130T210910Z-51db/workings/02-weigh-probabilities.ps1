$ErrorActionPreference = 'Stop'

$outcomes = [ordered]@{
    A = [decimal]'0.40' # Franchise Repair
    B = [decimal]'0.20' # Workflow Adoption
    C = [decimal]'0.20' # Merchant Commoditization
    D = [decimal]'0.15' # Core Displacement
    E = [decimal]'0.05' # Financing Restructuring
}

if (([decimal]'0.05' + [decimal]'0.15') -ne [decimal]'0.20') {
    throw 'Known decimal sum failed.'
}

[decimal]$total = 0
foreach ($outcome in $outcomes.GetEnumerator()) {
    [decimal]$probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Probability for $($outcome.Key) is out of range."
    }
    [decimal]$step = '0.05'
    if ($probability -lt [decimal]'0.10') { $step = [decimal]'0.01' }
    if ($probability % $step -ne 0) {
        throw "Probability for $($outcome.Key) is off the permitted increment."
    }
    $total += $probability
    '{0} {1:0.00}' -f $outcome.Key, $probability
}

if ($total -ne [decimal]'1.00') { throw "Probabilities sum to $total." }
'Total {0:0.00}' -f $total
