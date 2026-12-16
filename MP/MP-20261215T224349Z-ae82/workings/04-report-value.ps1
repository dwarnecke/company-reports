$ErrorActionPreference = 'Stop'

# Set before checking the market quote. The common-equity spread is a return judgment,
# based on residual exposure to industrial demand and the timing of distributions.
[decimal]$marketRate = 0.11
[decimal]$seniorRefinancingCost = 0.07
[decimal]$materialsSales = 157.580
[decimal]$priorMaterialsSales = 203.855
[decimal]$magneticsSales = 66.861
[decimal]$materialsAdjustedEbitda = 16.818
[decimal]$magneticsAdjustedEbitda = 26.449
[decimal]$consolidatedOperatingIncome = -149.374
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$outcomes = Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json

[decimal]$weightedValue = 0
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    [decimal]$probability = $outcome.probability
    $probabilityTotal += $probability
    $weightedValue += $probability * [decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 6 -or $probabilityTotal -ne 1) { throw 'The final outcome table does not reconcile.' }
if ([decimal]0.50 * [decimal]4.48 -ne [decimal]2.24) { throw 'Decimal multiplication check failed.' }

'Market return {0:P1}; company senior refinancing anchor {1:P2}' -f $marketRate, $seniorRefinancingCost
'Probability total {0:F9}; weighted value {1:F3}; report value {2:F2}' -f $probabilityTotal, $weightedValue, [math]::Round($weightedValue, 2)
$sales = $materialsSales + $magneticsSales
$operatingIncomeReconciliation = $consolidatedOperatingIncome - $materialsAdjustedEbitda - $magneticsAdjustedEbitda
'Materials {0:P1} of sales and {1:P1} growth; Magnetics {2:P1} of sales; unallocated reconciliation {3:F1} million' -f `
    ($materialsSales / $sales), ($materialsSales / $priorMaterialsSales - 1), ($magneticsSales / $sales), $operatingIncomeReconciliation
