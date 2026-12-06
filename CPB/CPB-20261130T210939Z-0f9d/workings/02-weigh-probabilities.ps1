$ErrorActionPreference = 'Stop'

$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Name = 'Shelf Recovery'; Probability = [decimal]'0.25' }
    [pscustomobject]@{ Id = 'B'; Name = 'Cooking Resilience'; Probability = [decimal]'0.45' }
    [pscustomobject]@{ Id = 'C'; Name = 'Retailer Substitution'; Probability = [decimal]'0.20' }
    [pscustomobject]@{ Id = 'D'; Name = 'Snacks Pivot'; Probability = [decimal]'0.05' }
    [pscustomobject]@{ Id = 'E'; Name = 'Financial Restructuring'; Probability = [decimal]'0.03' }
    [pscustomobject]@{ Id = 'F'; Name = 'Sauce Supply Break'; Probability = [decimal]'0.02' }
)

if (([decimal]'0.10' + [decimal]'0.20') -ne [decimal]'0.30') {
    throw 'Decimal check failed.'
}
Write-Output 'Decimal check: 0.10 + 0.20 = 0.30'

[decimal]$total = 0
foreach ($outcome in $outcomes) {
    [decimal]$probability = $outcome.Probability
    if ($probability -le 0 -or $probability -gt 1 -or $probability % [decimal]'0.01' -ne 0) {
        throw "Invalid probability for outcome $($outcome.Id)."
    }
    if ($probability -ge [decimal]'0.10' -and $probability % [decimal]'0.05' -ne 0) {
        throw "Outcome $($outcome.Id) must use a 0.05 probability step."
    }
    $total += $probability
    Write-Output ('{0}  {1}  {2:F2}' -f $outcome.Id, $outcome.Name, $probability)
}

if ($total -ne [decimal]1) {
    throw "Probabilities total $total."
}
Write-Output ('Total  {0:F2}' -f $total)
