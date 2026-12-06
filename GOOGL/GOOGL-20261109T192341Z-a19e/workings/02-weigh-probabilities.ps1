$ErrorActionPreference = 'Stop'

# Alphabet weigh-stage probability and period checks.
# Probabilities are disclosed judgments; calculations only verify the partition.

if (([decimal]1 / [decimal]4) -ne [decimal]0.25) {
    throw 'Decimal arithmetic self-test failed.'
}

$valuationDate = [datetime]'2026-11-09T00:00:00'

$outcomes = [ordered]@{
    AILedExpansion = [decimal]'0.42'
    CloudLedTransition = [decimal]'0.18'
    CostlyAIDefense = [decimal]'0.25'
    DualFranchiseErosion = [decimal]'0.12'
    ForcedSeparation = [decimal]'0.025'
    FinancialDistress = [decimal]'0.005'
}

# Outcome-sizing assumptions for the later model. Ranges are percentages.
# Owner-cash margins use normalized common net income + D&A - capex -
# working-capital investment - other reinvestment + net borrowing; SBC is not added back.
$economics = @(
    [ordered]@{ ID='O1'; Phase='P1-P3'; RevenueGrowthLow=14; RevenueGrowthHigh=20; OwnerMarginLow=2; OwnerMarginHigh=8; NetBorrowingLow=3; NetBorrowingHigh=7 },
    [ordered]@{ ID='O1'; Phase='P4-P6'; RevenueGrowthLow=10; RevenueGrowthHigh=15; OwnerMarginLow=13; OwnerMarginHigh=19; NetBorrowingLow=0; NetBorrowingHigh=2 },
    [ordered]@{ ID='O1'; Phase='P7-P10'; RevenueGrowthLow=7; RevenueGrowthHigh=11; OwnerMarginLow=19; OwnerMarginHigh=25; NetBorrowingLow=-1; NetBorrowingHigh=1 },
    [ordered]@{ ID='O2'; Phase='P1-P3'; RevenueGrowthLow=9; RevenueGrowthHigh=15; OwnerMarginLow=0; OwnerMarginHigh=6; NetBorrowingLow=4; NetBorrowingHigh=8 },
    [ordered]@{ ID='O2'; Phase='P4-P6'; RevenueGrowthLow=8; RevenueGrowthHigh=13; OwnerMarginLow=8; OwnerMarginHigh=14; NetBorrowingLow=1; NetBorrowingHigh=4 },
    [ordered]@{ ID='O2'; Phase='P7-P10'; RevenueGrowthLow=6; RevenueGrowthHigh=10; OwnerMarginLow=14; OwnerMarginHigh=20; NetBorrowingLow=-1; NetBorrowingHigh=2 },
    [ordered]@{ ID='O3'; Phase='P1-P3'; RevenueGrowthLow=10; RevenueGrowthHigh=16; OwnerMarginLow=-2; OwnerMarginHigh=5; NetBorrowingLow=6; NetBorrowingHigh=12 },
    [ordered]@{ ID='O3'; Phase='P4-P6'; RevenueGrowthLow=5; RevenueGrowthHigh=9; OwnerMarginLow=2; OwnerMarginHigh=8; NetBorrowingLow=2; NetBorrowingHigh=6 },
    [ordered]@{ ID='O3'; Phase='P7-P10'; RevenueGrowthLow=3; RevenueGrowthHigh=7; OwnerMarginLow=6; OwnerMarginHigh=12; NetBorrowingLow=-1; NetBorrowingHigh=2 },
    [ordered]@{ ID='O4'; Phase='P1-P3'; RevenueGrowthLow=-2; RevenueGrowthHigh=7; OwnerMarginLow=-8; OwnerMarginHigh=0; NetBorrowingLow=10; NetBorrowingHigh=20 },
    [ordered]@{ ID='O4'; Phase='P4-P6'; RevenueGrowthLow=-4; RevenueGrowthHigh=4; OwnerMarginLow=-6; OwnerMarginHigh=2; NetBorrowingLow=5; NetBorrowingHigh=10 },
    [ordered]@{ ID='O4'; Phase='P7-P10'; RevenueGrowthLow=-1; RevenueGrowthHigh=4; OwnerMarginLow=0; OwnerMarginHigh=6; NetBorrowingLow=0; NetBorrowingHigh=4 }
)

$sum = [decimal]0
$outcomes.Values | ForEach-Object { $sum += $_ }
if ([math]::Abs([double]($sum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities sum to $sum rather than 1."
}

$operatingMass = $outcomes.AILedExpansion + $outcomes.CloudLedTransition + $outcomes.CostlyAIDefense + $outcomes.DualFranchiseErosion
$searchRetained = $outcomes.AILedExpansion + $outcomes.CostlyAIDefense
$searchEroded = $outcomes.CloudLedTransition + $outcomes.DualFranchiseErosion
$aiCapitalProductive = $outcomes.AILedExpansion + $outcomes.CloudLedTransition
$aiCapitalUnproductive = $outcomes.CostlyAIDefense + $outcomes.DualFranchiseErosion

'DECIMAL TEST: 1 / 4 = 0.25'
'PROBABILITY CHECK'
$outcomes.GetEnumerator() | ForEach-Object { '{0}={1:P3}' -f $_.Key, $_.Value }
'Sum={0:N9}' -f $sum
'OperatingMass={0:P3}' -f $operatingMass
'ConditionalOnNoOverride_SearchRetained={0:P3}' -f ($searchRetained / $operatingMass)
'ConditionalOnNoOverride_SearchEroded={0:P3}' -f ($searchEroded / $operatingMass)
'ConditionalOnNoOverride_AICapitalProductive={0:P3}' -f ($aiCapitalProductive / $operatingMass)
'ConditionalOnNoOverride_AICapitalUnproductive={0:P3}' -f ($aiCapitalUnproductive / $operatingMass)

'FORECAST PERIODS'
1..10 | ForEach-Object {
    $start = $valuationDate.AddYears($_ - 1)
    $end = $valuationDate.AddYears($_)
    'P{0}: [{1:yyyy-MM-dd}, {2:yyyy-MM-dd})' -f $_, $start, $end
}

'OPERATING OUTCOME ECONOMIC RANGES'
$economics | ForEach-Object {
    '{0} {1}: RevenueGrowth={2}% to {3}%; OwnerCashMargin={4}% to {5}%; NetBorrowing/Revenue={6}% to {7}%' -f $_.ID, $_.Phase, $_.RevenueGrowthLow, $_.RevenueGrowthHigh, $_.OwnerMarginLow, $_.OwnerMarginHigh, $_.NetBorrowingLow, $_.NetBorrowingHigh
}
