# Johnson & Johnson weigh-stage probability and economics checks
# Monetary inputs are USD millions unless stated otherwise.

$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"

# Research-stage TTM anchor.
$ttmRevenue = [decimal]99335
$ttmMechanicalOwnerCashBeforeOtherReinvestment = [decimal]17979
$ttmMechanicalOwnerCashMargin = [decimal]100 * $ttmMechanicalOwnerCashBeforeOtherReinvestment / $ttmRevenue

# The 2025-to-2030 CAGR needed for 2025 Oncology sales of $25.380bn to reach
# management's stated $50bn threshold. This is a scale check, not a forecast.
$oncology2025 = [decimal]25380
$oncology2030Threshold = [decimal]50000
$oncologyGrowthFactor = $oncology2030Threshold / $oncology2025
$annualOncologyFactor = [decimal]1
$low = [decimal]1
$high = [decimal]2
1..100 | ForEach-Object {
    $mid = ($low + $high) / [decimal]2
    $factor = [decimal]1
    1..5 | ForEach-Object { $factor = $factor * $mid }
    if ($factor -lt $oncologyGrowthFactor) { $low = $mid } else { $high = $mid }
}
$annualOncologyFactor = ($low + $high) / [decimal]2
$oncologyCagr = [decimal]100 * ($annualOncologyFactor - [decimal]1)

# Subjective, unconditional outcome probabilities. These are inputs chosen from
# the evidence, not empirical frequencies and not rescaled.
$outcomes = @(
    [ordered]@{ ID='O1'; Name='Portfolio Renewal'; Probability=[decimal]'0.36'; P1P3OwnerCashMargin='17%-21%'; P4P6OwnerCashMargin='20%-24%'; P7P10OwnerCashMargin='20%-23%' },
    [ordered]@{ ID='O2'; Name='Managed Transition'; Probability=[decimal]'0.46'; P1P3OwnerCashMargin='16%-20%'; P4P6OwnerCashMargin='16%-20%'; P7P10OwnerCashMargin='16%-19%' },
    [ordered]@{ ID='O3'; Name='Erosion Dominates'; Probability=[decimal]'0.10'; P1P3OwnerCashMargin='14%-18%'; P4P6OwnerCashMargin='11%-16%'; P7P10OwnerCashMargin='10%-15%' },
    [ordered]@{ ID='O4'; Name='Liability Constraint'; Probability=[decimal]'0.075'; P1P3OwnerCashMargin='4%-13%'; P4P6OwnerCashMargin='5%-14%'; P7P10OwnerCashMargin='10%-17%' },
    [ordered]@{ ID='O5'; Name='Financial Distress'; Probability=[decimal]'0.005'; P1P3OwnerCashMargin='Negative/unstable'; P4P6OwnerCashMargin='Not meaningful'; P7P10OwnerCashMargin='Not meaningful' }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$probabilityDifference = $probabilitySum - [decimal]1
if ([math]::Abs([double]$probabilityDifference) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to 1 within 1e-9: $probabilitySum"
}

Write-Output "`nBaseline scale checks:"
Write-Output ("TTM mechanical owner cash before other reinvestment margin: {0:N6}%" -f $ttmMechanicalOwnerCashMargin)
Write-Output ("2025 Oncology sales {0} to exceed {1} in 2030 requires approximately {2:N6}% five-year CAGR" -f $oncology2025, $oncology2030Threshold, $oncologyCagr)

Write-Output "`nOutcome inputs:"
foreach ($outcome in $outcomes) {
    Write-Output ("{0} {1}: probability {2}; owner-cash margins P1-P3 {3}, P4-P6 {4}, P7-P10 {5}" -f $outcome.ID, $outcome.Name, $outcome.Probability, $outcome.P1P3OwnerCashMargin, $outcome.P4P6OwnerCashMargin, $outcome.P7P10OwnerCashMargin)
}
Write-Output ("Probability sum: {0} (difference from 1: {1})" -f $probabilitySum, $probabilityDifference)

