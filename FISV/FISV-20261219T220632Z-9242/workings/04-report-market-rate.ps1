$ErrorActionPreference = 'Stop'

$combinedCapitalReturn = [decimal]0.070
$companyFinancingCost = [decimal]0.0510
$cashTax = [decimal]0.24
$financingDebt = [decimal]26.422
$operatingCapital = [decimal]46.275
$outcomeFile = '03-refute-validated-outcomes.json'

$debtShare = $financingDebt / $operatingCapital
$afterTaxFinancingCost = $companyFinancingCost*(1-$cashTax)
$equityReturn = ($combinedCapitalReturn - $debtShare*$afterTaxFinancingCost)/(1-$debtShare)
$marketRate = [decimal]::Round($equityReturn/[decimal]0.005)*[decimal]0.005
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in (Get-Content -LiteralPath (Join-Path $PSScriptRoot $outcomeFile) -Raw | ConvertFrom-Json)) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to one' }
'Market rate {0:P1} (unrounded {1:P5}); final weighted fair value {2:F4}, report value {2:F0}' -f $marketRate,$equityReturn,$weighted
