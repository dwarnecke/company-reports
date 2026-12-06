# Micron Technology weigh-stage outcome probabilities
# No financial forecasts are set in this stage. Probabilities are decimal inputs.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$knownA = 3
[decimal]$knownB = 2
if (($knownA + $knownB) -ne [decimal]5) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check: 3 + 2 = 5 (passed)'

$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Name = 'Architectural memory'; Probability = [decimal]0.25 },
    [pscustomobject]@{ ID = 'B'; Name = 'Contracted oligopoly'; Probability = [decimal]0.40 },
    [pscustomobject]@{ ID = 'C'; Name = 'Commodity reset'; Probability = [decimal]0.25 },
    [pscustomobject]@{ ID = 'D'; Name = 'Execution displacement'; Probability = [decimal]0.08 },
    [pscustomobject]@{ ID = 'E'; Name = 'Restructuring'; Probability = [decimal]0.02 }
)

[decimal]$total = 0
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability
    Write-Output ('{0} | {1} | {2:P0}' -f $outcome.ID, $outcome.Name, $outcome.Probability)
}

Write-Output ('Total probability: {0:N2}' -f $total)
if ($total -ne [decimal]1) {
    throw "Outcome probabilities must sum to 1.00; actual total is $total."
}
Write-Output 'Probability sum check passed.'
