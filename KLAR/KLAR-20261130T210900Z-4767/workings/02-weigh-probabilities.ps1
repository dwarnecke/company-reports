# Judgment weights as of 2026-11-30. The PriceRunner event is conditional on
# each going concern and is not an additional operating outcome.
$operatingWeights = [ordered]@{
    'A Integrated Network' = [decimal]0.30
    'B Checkout Services' = [decimal]0.10
    'C Selective Credit' = [decimal]0.35
    'D Payment Utility' = [decimal]0.20
    'E Forced Restructuring' = [decimal]0.05
}
$priceRunnerWeights = [ordered]@{
    'Material net recovery' = [decimal]0.60
    'No material net recovery' = [decimal]0.40
}

function Get-WeightTotal([decimal[]]$Weights) {
    $total = [decimal]0
    foreach ($weight in $Weights) {
        $total += $weight
    }
    $total
}

if ((Get-WeightTotal @(0.25, 0.75)) -ne [decimal]1) {
    throw 'Known check failed: 0.25 + 0.75 should equal 1.'
}
Write-Output 'Known check passed: 0.25 + 0.75 = 1.00.'

foreach ($weights in @($operatingWeights, $priceRunnerWeights)) {
    foreach ($outcome in $weights.Keys) {
        Write-Output ('{0,-30} {1:0.00}' -f $outcome, $weights[$outcome])
    }
    $total = Get-WeightTotal $weights.Values
    Write-Output ('Total                          {0:0.00}' -f $total)
    if ($total -ne [decimal]1) {
        throw 'Weights must sum to 1.00.'
    }
}
