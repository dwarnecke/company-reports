# Opendoor weigh-stage outcome probabilities.
# Probabilities are judgments, not outputs of a statistical model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the common policy.
[decimal]$check = [decimal]2 + [decimal]3
if ($check -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$probabilities = [ordered]@{
    'O1 Scaled platform' = [decimal]'0.25'
    'O2 Cyclical merchant' = [decimal]'0.45'
    'O3 Asset-light pivot' = [decimal]'0.20'
    'O4 Capital restructuring' = [decimal]'0.10'
}

[decimal]$sum = [decimal]0
foreach ($probability in $probabilities.Values) {
    $sum += [decimal]$probability
}

Write-Output ('Decimal check: 2 + 3 = {0}' -f $check)
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ('{0}: {1:P0}' -f $entry.Key, $entry.Value)
}
Write-Output ('Total: {0:P0}' -f $sum)

if ($sum -ne [decimal]1) {
    throw ('Outcome probabilities must sum to 1.00; actual sum is {0}' -f $sum)
}
