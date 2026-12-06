# NTLA report presentation calculations
# Valuation date: 2026-11-24
# Units: USD per share, probabilities and USD millions as labeled

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$LatestFiscalRevenue = 67.671
[decimal]$PriorFiscalRevenue = 57.877
[decimal]$LatestFiscalOperatingIncome = -440.990
[decimal]$Quote = 10.15
[decimal[]]$Probabilities = @(0.20, 0.35, 0.20, 0.15, 0.10)
[decimal[]]$FairValues = @(50.72, 9.07, 0.00, 24.66, 0.00)

# Small known check.
[decimal]$Known = [decimal]10 / [decimal]4
if ($Known -ne [decimal]2.5) { throw "Known decimal check failed: $Known" }

[decimal]$Growth = ($LatestFiscalRevenue / $PriorFiscalRevenue) - 1
[decimal]$OperatingMargin = $LatestFiscalOperatingIncome / $LatestFiscalRevenue
[decimal]$ProbabilitySum = 0
[decimal]$WeightedValue = 0
[decimal]$MinimumValue = $FairValues[0]
[decimal]$MaximumValue = $FairValues[0]

for ($i = 0; $i -lt $Probabilities.Count; $i++) {
    $ProbabilitySum += $Probabilities[$i]
    $WeightedValue += $Probabilities[$i] * $FairValues[$i]
    if ($FairValues[$i] -lt $MinimumValue) { $MinimumValue = $FairValues[$i] }
    if ($FairValues[$i] -gt $MaximumValue) { $MaximumValue = $FairValues[$i] }
}

if ($ProbabilitySum -ne [decimal]1) { throw "Probability check failed: $ProbabilitySum" }

"KNOWN=$($Known.ToString('0.0'))"
"SEGMENT_GROWTH=$($Growth.ToString('0.000000'))"
"SEGMENT_MARGIN=$($OperatingMargin.ToString('0.000000'))"
"PROBABILITY_SUM=$($ProbabilitySum.ToString('0.00'))"
"WEIGHTED_FROM_PRINTED=$($WeightedValue.ToString('0.0000'))"
"QUOTE=$($Quote.ToString('0.00'))"
"QUOTE_TO_WEIGHTED=$((($WeightedValue / $Quote) - 1).ToString('0.000000'))"
"MODELED_RANGE=$($MinimumValue.ToString('0.00')) to $($MaximumValue.ToString('0.00'))"
