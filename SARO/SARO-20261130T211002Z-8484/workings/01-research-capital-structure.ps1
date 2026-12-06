$ErrorActionPreference = 'Stop'

# USD millions except per-share amounts and share counts.
# Source inputs are from the Q3 2026 Form 10-Q and earnings presentation,
# November 16 and 24 Forms 8-K, and the historical SARO close
# (Stock Analysis, S&P Global Market Intelligence).
$cashAtQuarterEnd = [decimal]191.329
$termPrincipalAtQuarterEnd = [decimal]2210.625
$revolverDrawnAtQuarterEnd = [decimal]270
$financeLeases = [decimal]17.640
$otherDebt = [decimal]0.968
$carryingDebt = [decimal]2470.833
$incrementalTermPrincipal = [decimal]600
$postQuarterOpenMarketBuybacksApprox = [decimal]10
$asrPayment = [decimal]350
$initialDeliveryFraction = [decimal]0.80
$asrReferenceClose = [decimal]27.73
$valuationDateClose = [decimal]27.90
$october30Outstanding = [decimal]328231433
$quarterEndOptions = [decimal]2448870
$weightedOptionStrike = [decimal]23.66
$quarterEndUnvestedRsus = [decimal]1255924
$quarterEndRestrictedStockAwardsAlreadyOutstanding = [decimal]5823554
$dollarsPerMillion = [decimal]1000000

if (([decimal]80 / [decimal]20) -ne [decimal]4) {
    throw 'Share-equivalent division check failed.'
}

$quarterEndGrossDebt = $termPrincipalAtQuarterEnd + $revolverDrawnAtQuarterEnd + $financeLeases + $otherDebt
$quarterEndNetDebt = $quarterEndGrossDebt - $cashAtQuarterEnd
$netDebtAfterDisclosedTransactions = $quarterEndNetDebt + $postQuarterOpenMarketBuybacksApprox + $asrPayment
$initialAsrShares = $asrPayment * $dollarsPerMillion * $initialDeliveryFraction / $asrReferenceClose
$estimatedLegalSharesAfterInitialAsr = $october30Outstanding - $initialAsrShares
$optionSpread = $valuationDateClose - $weightedOptionStrike
if ($optionSpread -lt [decimal]0) {
    $optionSpread = [decimal]0
}
$estimatedOptionDilution = $quarterEndOptions * $optionSpread / $valuationDateClose
$estimatedDilutedShares = $estimatedLegalSharesAfterInitialAsr + $quarterEndUnvestedRsus + $estimatedOptionDilution

[pscustomobject][ordered]@{
    September30GrossDebt = $quarterEndGrossDebt
    September30DebtDiscountsAndFees = $quarterEndGrossDebt - $carryingDebt
    September30NetDebt = $quarterEndNetDebt
    UpdatedTermPrincipalOnSeptemberBase = $termPrincipalAtQuarterEnd + $incrementalTermPrincipal
    NetDebtAfterKnownTransactionsBeforeOtherCashFlowAndFees = $netDebtAfterDisclosedTransactions
    InitialAsrSharesEstimated = [decimal]::Round($initialAsrShares)
    LegalSharesAfterInitialAsrEstimated = [decimal]::Round($estimatedLegalSharesAfterInitialAsr)
    RestrictedStockAwardsIncludedInLegalShares = $quarterEndRestrictedStockAwardsAlreadyOutstanding
    UnvestedRestrictedStockUnits = $quarterEndUnvestedRsus
    TreasuryStockMethodOptionDilutionEstimated = [decimal]::Round($estimatedOptionDilution)
    DilutedSharesEstimated = [decimal]::Round($estimatedDilutedShares)
} | Format-List
