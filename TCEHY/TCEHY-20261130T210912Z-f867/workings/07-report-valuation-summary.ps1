$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Market-rate judgment, set before consulting the quote. The company
# benchmark is its trailing normalized return on average funded capital.
$TrailingNormalizedFundedReturn = 11.95d
$PriorFiscalNormalizedFundedReturn = 13.26d
$MarketRateStep = 0.50d

# Final reviewed outcome values, in USD per TCEHY ADR.
$OutcomeProbabilities = @(0.55d, 0.20d, 0.15d, 0.09d, 0.01d)
$OutcomeValues = @(67.35d, 75.46d, 58.55d, 43.17d, 0.00d)

# TCEHY USD regular-session close, November 30, 2026, Yahoo Finance close row.
$RegularClose = 45.01d

# Tencent annual segment revenue, in RMB millions with unchanged currency mix.
$SegmentNames = @('Value-added Services', 'Marketing Services', 'FinTech and Business Services', 'Others')
$LatestSegmentRevenue = @(369281d, 144973d, 229435d, 8077d)
$PriorSegmentRevenue = @(319168d, 121374d, 211956d, 7759d)
$LatestGroupRevenue = 751766d
$PriorGroupRevenue = 660257d

$CheckFactor = 1d
for ($i = 0; $i -lt 2; $i++) { $CheckFactor *= 1.10d }
if (121d / $CheckFactor -ne 100d) { throw 'Known arithmetic check failed.' }

$MarketRate = [decimal]::Round($TrailingNormalizedFundedReturn / $MarketRateStep, 0) * $MarketRateStep
'Market rate {0:F1}%; company anchors {1:F2}% trailing and {2:F2}% FY2025' -f
    $MarketRate, $TrailingNormalizedFundedReturn, $PriorFiscalNormalizedFundedReturn

$ProbabilityTotal = 0d
$FairValue = 0d
for ($i = 0; $i -lt $OutcomeValues.Count; $i++) {
    $ProbabilityTotal += $OutcomeProbabilities[$i]
    $FairValue += $OutcomeProbabilities[$i] * $OutcomeValues[$i]
}
if ($ProbabilityTotal -ne 1d -or $FairValue -ne 64.8023d) { throw 'Reviewed outcomes failed reconciliation.' }
'Weighted USD per ADR on the reviewed table {0:F4}; reported {1:F0}' -f
    $FairValue, [decimal]::Round($FairValue, 0)
if ($RegularClose -le $OutcomeValues[3] -or $RegularClose -ge $OutcomeValues[2] -or $RegularClose -ge $FairValue) {
    throw 'Recheck the written comparison of the close with the outcome values.'
}
'Regular-session close in USD {0:F2}; reported {1:F0}' -f $RegularClose, [decimal]::Round($RegularClose, 0)

$LatestTotal = 0d
$PriorTotal = 0d
for ($i = 0; $i -lt $SegmentNames.Count; $i++) {
    $LatestTotal += $LatestSegmentRevenue[$i]
    $PriorTotal += $PriorSegmentRevenue[$i]
    $RevenueShare = $LatestSegmentRevenue[$i] / $LatestGroupRevenue
    $RevenueGrowth = ($LatestSegmentRevenue[$i] - $PriorSegmentRevenue[$i]) / $PriorSegmentRevenue[$i]
    '{0} | FY2025 share {1:P2} | year-over-year growth {2:P2}' -f $SegmentNames[$i], $RevenueShare, $RevenueGrowth
}
if ($LatestTotal -ne $LatestGroupRevenue -or $PriorTotal -ne $PriorGroupRevenue) {
    throw 'Segment sales do not reconcile to the consolidated totals.'
}
