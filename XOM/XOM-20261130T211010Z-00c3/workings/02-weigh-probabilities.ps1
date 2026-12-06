$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]'0.60'
    B = [decimal]'0.10'
    C = [decimal]'0.15'
    D = [decimal]'0.06'
    E = [decimal]'0.08'
    F = [decimal]'0.01'
}

if (([decimal]'0.10' + [decimal]'0.20') -ne [decimal]'0.30') {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$total = 0
foreach ($id in $probabilities.Keys) {
    [decimal]$probability = $probabilities[$id]
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % [decimal]'0.01') -ne 0) {
        throw "Invalid probability for outcome $id."
    }
    if ($probability -ge [decimal]'0.10' -and ($probability % [decimal]'0.05') -ne 0) {
        throw "Outcome $id must use a 0.05 increment."
    }
    $total += $probability
    Write-Output ('{0}  {1:F2}' -f $id, $probability)
}

Write-Output ('Total  {0:F2}' -f $total)
if ($total -ne [decimal]'1.00') {
    throw 'Probabilities must sum to 1.00 without rescaling.'
}
