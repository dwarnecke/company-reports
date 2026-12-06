$outcomes = @(
    @{ Name = 'Stage One'; Probability = [decimal]0.35; Value = [decimal]1.21 }
    @{ Name = 'Jujuy Buildout'; Probability = [decimal]0.35; Value = [decimal]5.28 }
    @{ Name = 'Salta Development'; Probability = [decimal]0.15; Value = [decimal]7.13 }
    @{ Name = 'Salar Impairment'; Probability = [decimal]0.05; Value = [decimal]0.44 }
    @{ Name = 'Partner Reset'; Probability = [decimal]0.05; Value = [decimal]0.52 }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.05; Value = [decimal]0.00 }
)
$exarRevenue2025 = [decimal]271.467
$exarRevenue2024 = [decimal]197.685
$exarOperatingIncome2025 = [decimal]1.532
$financingDebt = [decimal]548.54136
$investedCapital = [decimal]1211.255064
$marketReturn = [decimal]10.5

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) {
    throw 'Known decimal calculation failed.'
}

$totalProbability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    $displayValue = if ($outcome.Value -lt 5) { '{0:F2}' -f $outcome.Value } else { '{0:F0}' -f $outcome.Value }
    '{0}: probability {1:F2}, review input {2:F2}, display value {3}' -f $outcome.Name, $outcome.Probability, $outcome.Value, $displayValue
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities must total one.' }
'Weighted fair value before presentation rounding: {0:F5}' -f $weightedValue
'Weighted fair value: {0:F2}' -f $weightedValue
'Exar FY2025 revenue growth: {0:P2}' -f ($exarRevenue2025 / $exarRevenue2024 - 1)
'Exar FY2025 operating margin: {0:P2}' -f ($exarOperatingIncome2025 / $exarRevenue2025)
'Financing debt share: {0:P1}' -f ($financingDebt / $investedCapital)
'Judgment of annual common equity return: {0:F1}%' -f $marketReturn
