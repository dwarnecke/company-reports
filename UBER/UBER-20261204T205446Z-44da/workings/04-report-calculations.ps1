$ErrorActionPreference = 'Stop'
$Inputs = @{
    LongRunBorrowingCost = [decimal]0.057
    CommonDemandRiskAllowance = [decimal]0.035
    MarketRateStep = [decimal]0.005
    SegmentSales = [decimal[]]@(29.670,17.248,5.099)
    SegmentPriorSales = [decimal[]]@(25.087,13.750,5.141)
    SegmentOperatingIncome = [decimal[]]@(7.207,3.153,-0.109)
    GroupSales = [decimal]52.017
}
if (([decimal]110 / (1 + [decimal]0.10)) -ne 100) { throw 'Decimal check failed.' }
$OutcomeTable = (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json') | ConvertFrom-Json)
$Probability = [decimal]0
$FairValue = [decimal]0
foreach ($Outcome in $OutcomeTable) {
    $Probability += [decimal]$Outcome.probability
    $FairValue += [decimal]$Outcome.probability * [decimal]$Outcome.fair_value
}
if ($Probability -ne 1 -or $OutcomeTable.Count -ne 9 -or [decimal]::Round($FairValue, 2) -ne [decimal]97.30) {
    throw 'Outcome table does not reconcile.'
}
$MarketRate = [decimal]::Round(
    ($Inputs.LongRunBorrowingCost + $Inputs.CommonDemandRiskAllowance) / $Inputs.MarketRateStep,
    0, [MidpointRounding]::AwayFromZero
) * $Inputs.MarketRateStep
"Pre-quote market rate is $MarketRate."
"Probability sum is $Probability and weighted value from the final outcome table is $FairValue."
for ($i=0; $i -lt $Inputs.SegmentSales.Count; $i++) {
    $Share = $Inputs.SegmentSales[$i] / $Inputs.GroupSales
    $Growth = $Inputs.SegmentSales[$i] / $Inputs.SegmentPriorSales[$i] - 1
    $Margin = $Inputs.SegmentOperatingIncome[$i] / $Inputs.SegmentSales[$i]
    'Segment {0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f ($i + 1),$Share,$Growth,$Margin
}


