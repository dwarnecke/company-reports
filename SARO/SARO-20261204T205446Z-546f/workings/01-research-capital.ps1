$ErrorActionPreference = 'Stop'

# USD millions except share counts and the contract's historical USD price.
# Q3 2026 Form 10-Q cover, balance sheet and Notes 4, 8, 14 and 20.
$cash = [decimal]191.329
$termDebt = [decimal]2210.625
$revolverDraw = [decimal]270
$financeLeases = [decimal]17.640
$otherDebt = [decimal]0.968
$letterOfCreditUsage = [decimal]14.2
$octoberLegalShares = [decimal]328231433
$q3Dilution = [decimal]6091000
$restrictedSharesAlreadyCounted = [decimal]5823554
$december2025LegalShares = [decimal]334294245
$firstNineMonthsBuybackCash = [decimal]150.131
$firstNineMonthsBuybackShares = [decimal]2008615 + [decimal]1547351 + [decimal]2219460
$septemberNetBorrowings = [decimal]2470.833

# November Forms 8-K, November 5 earnings material, contractual November 13 close.
$termIncrement = [decimal]600
$quarterlyTermAmortizationRate = [decimal]'0.002544529262'
$installmentsBeforeMaturity = [decimal]20
$revolverCommitment = [decimal]1100
$otherPostQuarterRepurchases = [decimal]10
$asrPayment = [decimal]350
$initialDeliveryFraction = [decimal]0.80
$asrContractClose = [decimal]27.73

# FY2024 and FY2025 10-K liquidity tables. Book capital includes acquisition goodwill.
$yearEnd2023Capital = [decimal]1146.7 + [decimal]3198.8 - [decimal]58.0
$yearEnd2024Capital = [decimal]2373.404 + [decimal]2231.426 - [decimal]102.581
$yearEnd2025Capital = [decimal]2667.311 + [decimal]2214.605 - [decimal]289.717
$quarterEnd2026Capital = [decimal]2801.163 + $septemberNetBorrowings - $cash
$operatingIncome2024 = [decimal]403.219
$operatingIncome2025 = [decimal]551.069
$operatingIncomeLtm = [decimal]621.879
$interestLtm = [decimal]161.958
$normalizedTax = [decimal]0.25

if (([decimal]80 / [decimal]20) -ne [decimal]4) { throw 'Decimal check failed.' }

$grossDebt = $termDebt + $revolverDraw + $financeLeases + $otherDebt
$netDebt = $grossDebt - $cash
$asrShares = [decimal]::Round($asrPayment * [decimal]1000000 * $initialDeliveryFraction / $asrContractClose)
$postAsrLegalShares = $octoberLegalShares - $asrShares
$amendedTermPrincipal = $termDebt + $termIncrement
$quarterlyTermInstallment = $amendedTermPrincipal * $quarterlyTermAmortizationRate
[pscustomobject][ordered]@{
    SeptemberGrossDebt = $grossDebt
    SeptemberPrincipalNetDebt = $netDebt
    NovemberTermPrincipalOnSeptemberBase = $amendedTermPrincipal
    AmendedQuarterlyTermInstallment = $quarterlyTermInstallment
    AmendedAnnualTermInstallments = [decimal]4 * $quarterlyTermInstallment
    TermPrincipalBalloonBeforePrepayments = $amendedTermPrincipal - $installmentsBeforeMaturity * $quarterlyTermInstallment
    PostDisclosedFinancingPrincipalNetDebt = $netDebt + $otherPostQuarterRepurchases + $asrPayment
    CurrentCommitmentLessSeptemberDrawingAndLC = $revolverCommitment - $revolverDraw - $letterOfCreditUsage
    CurrentCommitmentLessSeptemberLCOnly = $revolverCommitment - $letterOfCreditUsage
    InitialAsrSharesEstimated = $asrShares
    LegalSharesEstimated = $postAsrLegalShares
    DilutedSharesEstimated = $postAsrLegalShares + $q3Dilution - $restrictedSharesAlreadyCounted
    LegalShareReductionSince2025Percent = ([decimal]1 - $postAsrLegalShares / $december2025LegalShares) * [decimal]100
    AverageFirstNineMonthsBuybackPrice = $firstNineMonthsBuybackCash * [decimal]1000000 / $firstNineMonthsBuybackShares
    EBITToInterestLtm = $operatingIncomeLtm / $interestLtm
    ReturnOnBookCapitalFY2024Percent = [decimal]200 * ([decimal]1 - $normalizedTax) * $operatingIncome2024 / ($yearEnd2023Capital + $yearEnd2024Capital)
    ReturnOnBookCapitalFY2025Percent = [decimal]200 * ([decimal]1 - $normalizedTax) * $operatingIncome2025 / ($yearEnd2024Capital + $yearEnd2025Capital)
    ReturnOnBookCapitalLtmApproxPercent = [decimal]200 * ([decimal]1 - $normalizedTax) * $operatingIncomeLtm / ($yearEnd2025Capital + $quarterEnd2026Capital)
} | Format-List
