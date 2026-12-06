$ErrorActionPreference = 'Stop'
$outcomes = @(
    @{Name = 'Bundle Recovery'; Probability = [decimal]0.25; Value = [decimal]724.05},
    @{Name = 'Footprint Stabilization'; Probability = [decimal]0.50; Value = [decimal]392.54},
    @{Name = 'Access Displacement'; Probability = [decimal]0.20; Value = [decimal]0.00},
    @{Name = 'Balance-Sheet Restructuring'; Probability = [decimal]0.05; Value = [decimal]0.00}
)
$dilutedShares = [decimal]164.783045
$treasury = [decimal]5.08
$premium = [decimal]4.62
$sensitivities = @(
    [decimal[]]@(843.06, 632.97, 638.23, 700.51),
    [decimal[]]@(454.89, 350.31, 340.15, 365.17),
    [decimal[]]@(0, 0, 0, 0),
    [decimal[]]@(0, 0, 0, 0)
)

if ([decimal]0.25 * [decimal]8 -ne 2) { throw 'Decimal arithmetic check failed' }
$totalProbability = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
    '{0} | {1:F2} | {2:F0}' -f $outcome.Name, $outcome.Probability, $outcome.Value
}
if ($totalProbability -ne 1 -or [math]::Round($weighted, 2) -ne [decimal]377.28) { throw 'Final valuation table does not reconcile' }
'Weighted {0:F4}, display {0:F0}; discount {1:F2}%; diluted shares {2:F1} million' -f $weighted, ($treasury+$premium), $dilutedShares
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $display = $sensitivities[$i] | ForEach-Object { '{0:F0}' -f $_ }
    '{0} | {1}' -f $outcomes[$i].Name, ($display -join ' | ')
}
