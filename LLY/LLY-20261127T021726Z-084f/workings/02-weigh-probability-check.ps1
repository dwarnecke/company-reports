# Eli Lilly weigh-stage probability check

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: judgmental outcome probabilities.
$probabilities = [ordered]@{
    'W1 Platform compounds'       = [decimal]0.55
    'W2 Regulated volume'         = [decimal]0.20
    'W3 Competitive turnover'     = [decimal]0.10
    'W4 Patent breach'            = [decimal]0.05
    'W5 Capacity misfire'         = [decimal]0.05
    'W6 Safety restriction'       = [decimal]0.04
    'W7 Financial restructuring'  = [decimal]0.01
}

# Small known decimal calculation check required by the run policy.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
if (($knownLeft + $knownRight) -ne [decimal]5) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($probability in $probabilities.Values) {
    $total += $probability
}

Write-Output 'Decimal check: 2 + 3 = 5 (passed)'
foreach ($outcome in $probabilities.GetEnumerator()) {
    Write-Output ('{0,-30} {1:P0}' -f $outcome.Key, $outcome.Value)
}
Write-Output ('{0,-30} {1:P0}' -f 'Total', $total)

if ($total -ne [decimal]1) {
    throw ('Outcome probabilities sum to {0}, not 1.' -f $total)
}
