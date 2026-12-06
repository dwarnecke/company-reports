$ErrorActionPreference = 'Stop'

# Alphabet Q3 2026 balance-sheet and share calculations. USD millions except per-share data.
if (([decimal]7 * [decimal]3) -ne [decimal]21) {
    throw 'Decimal arithmetic self-test failed.'
}

$cashAndEquivalents = [decimal]56334
$marketableSecurities = [decimal]208764
$restrictedMarketableEquity = [decimal]75200
$nonmarketableSecurities = [decimal]135230
$minimumOperatingCash = [decimal]30000 # judgment, explained in report
$deferredTaxLiabilities = [decimal]27833
$faceDebt = [decimal]127485
$currentDebt = [decimal]1016
$longTermDebtCarrying = [decimal]125102
$postQuarterWaymoDebtUsd = [decimal]5000
$postQuarterAlphabetEuroDebtEur = [decimal]6000

$grossExcessAssets = $cashAndEquivalents + $marketableSecurities - $restrictedMarketableEquity + $nonmarketableSecurities - $minimumOperatingCash
$conservativeExcessAssetsAfterAllDtl = $grossExcessAssets - $deferredTaxLiabilities
$balanceSheetDebtCarrying = $currentDebt + $longTermDebtCarrying
$netExcessAfterDebt = $grossExcessAssets - $balanceSheetDebtCarrying
$netExcessAfterDebtAndAllDtl = $conservativeExcessAssetsAfterAllDtl - $balanceSheetDebtCarrying

$coverClassA = [decimal]5888
$coverClassB = [decimal]827
$coverClassC = [decimal]5579
$coverOutstanding = $coverClassA + $coverClassB + $coverClassC
$q3DilutedWeightedAverage = [decimal]12368
$q3BasicWeightedAverage = [decimal]12256
$q3DilutiveIncrement = $q3DilutedWeightedAverage - $q3BasicWeightedAverage
$preferredSharesEachSeries = ([decimal]385 / [decimal]20) / [decimal]2
$preferredMinimumConversion = ($preferredSharesEachSeries * [decimal]2.2520) + ($preferredSharesEachSeries * [decimal]2.2740)
$preferredMaximumConversion = ($preferredSharesEachSeries * [decimal]2.8160) + ($preferredSharesEachSeries * [decimal]2.8420)
$estimatedDilutedAtValuationDateLow = $coverOutstanding + $q3DilutiveIncrement + $preferredMinimumConversion
$estimatedDilutedAtValuationDate = $coverOutstanding + $q3DilutiveIncrement + $preferredMaximumConversion

'DECIMAL TEST: 7 * 3 = 21'
'BALANCE SHEET (USD millions)'
'CashAndEquivalents={0:N0}' -f $cashAndEquivalents
'MarketableSecurities={0:N0}' -f $marketableSecurities
'RestrictedMarketableEquityExcluded={0:N0}' -f $restrictedMarketableEquity
'NonmarketableSecurities={0:N0}' -f $nonmarketableSecurities
'MinimumOperatingCashJudgment={0:N0}' -f $minimumOperatingCash
'GrossExcessAssets={0:N0}' -f $grossExcessAssets
'ConservativeExcessAssetsAfterAllDTL={0:N0}' -f $conservativeExcessAssetsAfterAllDtl
'DebtFaceValue={0:N0}' -f $faceDebt
'DebtCarryingCurrentPlusLongTerm={0:N0}' -f $balanceSheetDebtCarrying
'PostQuarterWaymoDebtUSD={0:N0}' -f $postQuarterWaymoDebtUsd
'PostQuarterAlphabetDebtEUR={0:N0}' -f $postQuarterAlphabetEuroDebtEur
'NetExcessAfterDebt={0:N0}' -f $netExcessAfterDebt
'NetExcessAfterDebtAndAllDTL={0:N0}' -f $netExcessAfterDebtAndAllDtl
'SHARES (millions)'
'CoverOutstanding={0:N0}' -f $coverOutstanding
'Q3DilutiveIncrement={0:N0}' -f $q3DilutiveIncrement
'PreferredContractualConversionLow={0:N3}' -f $preferredMinimumConversion
'PreferredContractualConversionHigh={0:N3}' -f $preferredMaximumConversion
'EstimatedDilutedAtValuationDateLow={0:N3}' -f $estimatedDilutedAtValuationDateLow
'EstimatedDilutedAtValuationDateConservative={0:N3}' -f $estimatedDilutedAtValuationDate
'GrossExcessAssetsPerDilutedShare={0:N2}' -f ($grossExcessAssets / $estimatedDilutedAtValuationDate)
'FaceDebtPerDilutedShare={0:N2}' -f ($faceDebt / $estimatedDilutedAtValuationDate)
