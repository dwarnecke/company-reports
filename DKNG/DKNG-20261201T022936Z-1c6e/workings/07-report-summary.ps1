$ErrorActionPreference = 'Stop'

$known = [decimal]'0.25' * [decimal]'4.00' + [decimal]'0.75' * [decimal]'8.00'
if ($known -ne [decimal]'7.00') {
    throw 'Weighted-average arithmetic check failed.'
}

$outcomes = @(
    [pscustomobject]@{ Name = 'Exchange Franchise'; Probability = [decimal]'0.15'; Value = [decimal]'26.28' }
    [pscustomobject]@{ Name = 'Rival Venues'; Probability = [decimal]'0.25'; Value = [decimal]'11.14' }
    [pscustomobject]@{ Name = 'Licensed Core'; Probability = [decimal]'0.45'; Value = [decimal]'23.18' }
    [pscustomobject]@{ Name = 'License Erosion'; Probability = [decimal]'0.10'; Value = [decimal]'3.29' }
    [pscustomobject]@{ Name = 'Financial Restructuring'; Probability = [decimal]'0.05'; Value = [decimal]'0.00' }
)
$regularSessionClose = [decimal]'17.83'
$treasuryYield = [decimal]'0.0493'
$equityRiskPremium = [decimal]'0.0462'
$carryingDebt = [decimal]'2193.480'
$bookEquity = [decimal]'179.636'

$weightedValue = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne [decimal]1) {
    throw 'The outcome probabilities must sum to one.'
}

$discountRate = $treasuryYield + $equityRiskPremium
$debtShare = $carryingDebt / ($carryingDebt + $bookEquity)
$midpointRule = [MidpointRounding]::AwayFromZero

$reportOutcomes = foreach ($outcome in $outcomes) {
    $precision = if ($outcome.Value -lt [decimal]5) { 2 } else { 0 }
    [pscustomobject]@{
        Outcome = $outcome.Name
        Probability = $outcome.Probability
        ReviewValue = $outcome.Value
        ReportValue = [decimal]::Round($outcome.Value, $precision, $midpointRule)
    }
}
$reportOutcomes | Format-Table -AutoSize
[pscustomobject]@{
    ProbabilityTotal = $totalProbability
    UnroundedWeightedValue = $weightedValue
    ReportWeightedValue = [decimal]::Round($weightedValue, 0, $midpointRule)
    ReportClose = [decimal]::Round($regularSessionClose, 0, $midpointRule)
    CloseAboveWeightedValue = $regularSessionClose -gt $weightedValue
    DiscountRatePercent = $discountRate * [decimal]100
    ReportDebtSharePercent = [decimal]::Round($debtShare * [decimal]100, 1, $midpointRule)
} | Format-List
