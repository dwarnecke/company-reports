# Anthropic weigh-stage outcome probabilities.
# Probabilities are the only modeled figures in this stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$check = [decimal]2 + [decimal]3
if ($check -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$outcomes = [ordered]@{
    O1 = [decimal]'0.30' # Frontier compounding
    O2 = [decimal]'0.25' # Enterprise control plane
    O3 = [decimal]'0.20' # Commodity supplier
    O4 = [decimal]'0.10' # Safety brake
    O5 = [decimal]'0.10' # Capacity retrenchment
    O6 = [decimal]'0.05' # Insolvent restructuring
}

[decimal]$total = [decimal]0
foreach ($probability in $outcomes.Values) {
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability outside [0,1]: $probability"
    }
    $total += $probability
}

if ($total -ne [decimal]1) { throw "Probabilities sum to $total, not 1.00" }

Write-Output "Decimal check: $check"
foreach ($id in $outcomes.Keys) {
    Write-Output ("{0}: {1:P0}" -f $id, $outcomes[$id])
}
Write-Output ("Total: {0:P0}" -f $total)
