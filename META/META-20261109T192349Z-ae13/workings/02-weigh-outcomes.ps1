$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META weigh-stage reproducibility checks.
# USD amounts are millions unless stated otherwise. All arithmetic that matters
# uses [decimal]; dates are twelve-month anniversaries of the valuation date.

# Arithmetic smoke tests.
$smokeAdd = [decimal]2 + [decimal]3
$smokeDiv = [decimal]1 / [decimal]4
if ($smokeAdd -ne [decimal]5 -or $smokeDiv -ne [decimal]0.25) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Research-stage TTM baseline, September 2026.
$ttmRevenue = [decimal]241605
$ttmNetIncome = [decimal]75249
$ttmDA = [decimal]24920
$ttmCapex = [decimal]107961
$ttmWorkingCapitalInvestment = [decimal]-1007
$ttmOtherReinvestment = [decimal]6614
$ttmNetBorrowing = [decimal]54816

$ownerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$ownerCashBeforeBorrowing = $ownerCash - $ttmNetBorrowing
$ownerCashMargin = $ownerCash / $ttmRevenue
$ownerCashBeforeBorrowingMargin = $ownerCashBeforeBorrowing / $ttmRevenue
$capexMargin = $ttmCapex / $ttmRevenue

# Capital structure developments after September 30, known by valuation date.
$basicShares = [decimal]2556241253
$existingTsmDilution = [decimal]21000000
$preferredDepositaryShares = [decimal]250000000
$depositaryPerPreferred = [decimal]20
$preferredShares = $preferredDepositaryShares / $depositaryPerPreferred
$preferredLiquidationPreferencePerShare = [decimal]1000
$preferredDividendRate = [decimal]0.065
$preferredMinConversionRate = [decimal]1.3620
$preferredMaxConversionRate = [decimal]1.6000
$preferredMinCommonEquivalent = $preferredShares * $preferredMinConversionRate
$preferredMaxCommonEquivalent = $preferredShares * $preferredMaxConversionRate
$forwardSharesInitial = [decimal]40000000
$forwardSharesOption = [decimal]6000000
$forwardSharesTotal = $forwardSharesInitial + $forwardSharesOption
$forwardInitialPrice = [decimal]622.91875
$preferredGrossProceeds = ($preferredShares * $preferredLiquidationPreferencePerShare) / [decimal]1000000
$preferredAnnualDividend = $preferredGrossProceeds * $preferredDividendRate
$forwardIndicativeGrossProceeds = ($forwardSharesTotal * $forwardInitialPrice) / [decimal]1000000
$preAtmDilutedLow = $basicShares + $existingTsmDilution + $preferredMinCommonEquivalent + $forwardSharesTotal
$preAtmDilutedHigh = $basicShares + $existingTsmDilution + $preferredMaxCommonEquivalent + $forwardSharesTotal
$plannedAtmMillions = [decimal]60000

# Outcome judgments. These are unconditional subjective probabilities fixed
# from primary evidence; the script checks but does not rescale them.
$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Agent ecosystem'; Probability = [decimal]0.20; OwnerCashEarlyLow = [decimal]0.00; OwnerCashEarlyHigh = [decimal]0.10; OwnerCashLateLow = [decimal]0.22; OwnerCashLateHigh = [decimal]0.32 },
    [pscustomobject]@{ ID = 'O2'; Name = 'Core compounding'; Probability = [decimal]0.41; OwnerCashEarlyLow = [decimal]0.08; OwnerCashEarlyHigh = [decimal]0.16; OwnerCashLateLow = [decimal]0.18; OwnerCashLateHigh = [decimal]0.26 },
    [pscustomobject]@{ ID = 'O3'; Name = 'Capital sink'; Probability = [decimal]0.24; OwnerCashEarlyLow = [decimal]-0.05; OwnerCashEarlyHigh = [decimal]0.08; OwnerCashLateLow = [decimal]0.03; OwnerCashLateHigh = [decimal]0.12 },
    [pscustomobject]@{ ID = 'O4'; Name = 'Franchise erosion'; Probability = [decimal]0.10; OwnerCashEarlyLow = [decimal]-0.10; OwnerCashEarlyHigh = [decimal]0.05; OwnerCashLateLow = [decimal]0.00; OwnerCashLateHigh = [decimal]0.08 },
    [pscustomobject]@{ ID = 'O5'; Name = 'Forced separation'; Probability = [decimal]0.04; OwnerCashEarlyLow = [decimal]-0.05; OwnerCashEarlyHigh = [decimal]0.08; OwnerCashLateLow = [decimal]0.08; OwnerCashLateHigh = [decimal]0.18 },
    [pscustomobject]@{ ID = 'O6'; Name = 'Funding failure'; Probability = [decimal]0.01; OwnerCashEarlyLow = [decimal]-1.00; OwnerCashEarlyHigh = [decimal]-0.15; OwnerCashLateLow = [decimal]0.00; OwnerCashLateHigh = [decimal]0.00 }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
}
$probabilityTolerance = [decimal]0.000000001
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) {
    $probabilityDifference = -$probabilityDifference
}
if ($probabilityDifference -gt $probabilityTolerance) {
    throw "Probability sum failed: $probabilitySum"
}

# Conditional branch probabilities implied by the stated unconditional choices.
# They are diagnostics for the ordered partition, not empirical frequencies.
$pFunding = [decimal]0.01
$pRemedyGivenNoFunding = [decimal]0.04 / ([decimal]1 - $pFunding)
$pErosionGivenNoHigher = [decimal]0.10 / ([decimal]1 - [decimal]0.01 - [decimal]0.04)
$pAgentGivenNoHigher = [decimal]0.20 / ([decimal]1 - [decimal]0.01 - [decimal]0.04 - [decimal]0.10)
$residualAfterHigher = [decimal]1 - [decimal]0.01 - [decimal]0.04 - [decimal]0.10 - [decimal]0.20
$pCoreGivenResidual = [decimal]0.41 / $residualAfterHigher
$pSinkGivenResidual = [decimal]0.24 / $residualAfterHigher

# Twelve-month period endpoints, not fiscal year-ends.
$valuationDate = [datetime]'2026-11-09'
$periodEnds = 1..10 | ForEach-Object {
    [pscustomobject]@{ Period = $_; EndDate = $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }
}

# Public competitor revenue checks for Q3 2026 versus Q3 2025.
$metaQ3Revenue2026 = [decimal]64601
$metaQ3Revenue2025 = [decimal]51242
$googleAds2026 = [decimal]82012
$googleAds2025 = [decimal]74182
$youtubeAds2026 = [decimal]11207
$youtubeAds2025 = [decimal]10261
$snapRevenue2026 = [decimal]1722.471
$snapRevenue2025 = [decimal]1506.839
$pinterestRevenueGrowth = [decimal]0.12
$metaGrowth = $metaQ3Revenue2026 / $metaQ3Revenue2025 - [decimal]1
$googleAdsGrowth = $googleAds2026 / $googleAds2025 - [decimal]1
$youtubeAdsGrowth = $youtubeAds2026 / $youtubeAds2025 - [decimal]1
$snapGrowth = $snapRevenue2026 / $snapRevenue2025 - [decimal]1

Write-Output 'SMOKE TEST'
Write-Output ("2 + 3 = {0}; 1 / 4 = {1}" -f $smokeAdd, $smokeDiv)
Write-Output ''
Write-Output 'TTM OWNER-CASH BRIDGE'
Write-Output ("Owner cash = {0:N0}; margin = {1:P4}" -f $ownerCash, $ownerCashMargin)
Write-Output ("Before net borrowing = {0:N0}; margin = {1:P4}" -f $ownerCashBeforeBorrowing, $ownerCashBeforeBorrowingMargin)
Write-Output ("Capex / revenue = {0:P4}" -f $capexMargin)
Write-Output ''
Write-Output 'POST-QUARTER FINANCING / DILUTION'
Write-Output ("Preferred gross proceeds = USD {0:N1}m; annual dividend = USD {1:N1}m" -f $preferredGrossProceeds, $preferredAnnualDividend)
Write-Output ("Preferred common-equivalent range = {0:N0} to {1:N0}" -f $preferredMinCommonEquivalent, $preferredMaxCommonEquivalent)
Write-Output ("Forward shares = {0:N0}; indicative proceeds at initial forward price = USD {1:N1}m" -f $forwardSharesTotal, $forwardIndicativeGrossProceeds)
Write-Output ("Pre-ATM economic diluted units = {0:N0} to {1:N0}" -f $preAtmDilutedLow, $preAtmDilutedHigh)
Write-Output ("Prospective ATM capacity (not contracted at valuation date) = USD {0:N0}m" -f $plannedAtmMillions)
Write-Output ''
Write-Output 'PROBABILITY CHECK'
$outcomes | Select-Object ID, Name, Probability, OwnerCashEarlyLow, OwnerCashEarlyHigh, OwnerCashLateLow, OwnerCashLateHigh | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Probability sum = {0:N12}; tolerance = {1}" -f $probabilitySum, $probabilityTolerance)
Write-Output ("Conditional: funding={0:P4}; remedy|no funding={1:P4}; erosion|no higher={2:P4}; agent|no higher={3:P4}; core|residual={4:P4}; sink|residual={5:P4}" -f $pFunding, $pRemedyGivenNoFunding, $pErosionGivenNoHigher, $pAgentGivenNoHigher, $pCoreGivenResidual, $pSinkGivenResidual)
Write-Output ''
Write-Output 'TWELVE-MONTH PERIOD ENDS'
$periodEnds | Format-Table -AutoSize | Out-String | Write-Output
Write-Output 'COMPETITOR REVENUE CHECKS'
Write-Output ("Meta Q3 revenue growth = {0:P4}" -f $metaGrowth)
Write-Output ("Google advertising growth = {0:P4}" -f $googleAdsGrowth)
Write-Output ("YouTube advertising growth = {0:P4}" -f $youtubeAdsGrowth)
Write-Output ("Snap revenue growth = {0:P4}" -f $snapGrowth)
Write-Output ("Pinterest reported revenue growth = {0:P4}" -f $pinterestRevenueGrowth)
Write-Output ''
Write-Output 'PASS'
