# Alibaba research-stage baseline calculations.
# Monetary inputs are RMB millions unless explicitly stated otherwise.

# Small known check: two periods discounted/compounded at 0.90 must equal 81.00.
[decimal]$knownFactor = 1.00
[decimal]$knownStep = 0.90
1..2 | ForEach-Object { $knownFactor *= $knownStep }
if ($knownFactor -ne [decimal]81.00 / [decimal]100.00) {
    throw "Decimal repeated-multiplication check failed."
}

# Fiscal-year and interim inputs.
[decimal]$fy26Revenue = 1023670
[decimal]$h1Fy26Revenue = 495447
[decimal]$h1Fy27Revenue = 540472
[decimal]$fy26OperatingIncome = 50150
[decimal]$h1Fy26OperatingIncome = 40353
[decimal]$h1Fy27OperatingIncome = 44277
[decimal]$fy26NetIncome = 102127
[decimal]$h1Fy26NetIncome = 62994
[decimal]$h1Fy27NetIncome = 74864

# D&A-like proxy: depreciation/impairment of PPE plus operating lease cost of
# land-use rights, plus amortization/impairment of intangible assets.
[decimal]$fy26DaProxy = 37067 + 5079
[decimal]$h1Fy26DaProxy = 15074 + 1633
[decimal]$h1Fy27DaProxy = 25233 + 1321

[decimal]$fy26Capex = 126063
[decimal]$q1Fy26Capex = 38676
[decimal]$q2Fy26Capex = 31501
[decimal]$h1Fy27Capex = 118155
[decimal]$fy26SbcTotal = 14821
[decimal]$h1Fy26SbcTotal = 6870
[decimal]$h1Fy27SbcTotal = 6731
[decimal]$fy26ProductDevelopment = 66533
[decimal]$h1Fy26ProductDevelopment = 32096
[decimal]$h1Fy27ProductDevelopment = 45161
[decimal]$fy26AdjustedEbitda = 113483
[decimal]$h1Fy26AdjustedEbitda = 62991
[decimal]$h1Fy27AdjustedEbitda = 85198
[decimal]$fy26AdjustedEbita = 76416
[decimal]$h1Fy26AdjustedEbita = 47917
[decimal]$h1Fy27AdjustedEbita = 59965
[decimal]$fy26NonGaapNetIncome = 60658
[decimal]$h1Fy26NonGaapNetIncome = 43862
[decimal]$h1Fy27NonGaapNetIncome = 40624
[decimal]$fy26InvestmentIncome = 87512
[decimal]$h1Fy26InvestmentIncome = 37468
[decimal]$h1Fy27InvestmentIncome = 82309
[decimal]$fy26GoodwillImpairment = 9515
[decimal]$h1Fy26GoodwillImpairment = 0
[decimal]$h1Fy27GoodwillImpairment = 4458

# Annual cash-flow working-capital inputs. Positive asset changes are uses of
# cash; positive liability changes are sources. Income-tax payable is excluded.
[decimal[]]$assetUses = 37621, 50590, 67931
[decimal[]]$accruedLiabilitySources = 27126, 25873, 37933
[decimal[]]$merchantDepositDecreases = 560, 12463, 38
[decimal[]]$deferredRevenueSources = 2070, 11224, 9462

# TTM balance-sheet proxy, Sep-2025 to Sep-2026. This is not a cash-flow exact
# measure because the condensed interim statement omits line-item changes.
[decimal]$ttmOperatingAssetIncrease = (350307 + 125900) - (232673 + 96927)
[decimal]$ttmAccruedLiabilityIncrease = 412610 - 340769
[decimal]$ttmMerchantDepositDecrease = 251 - 231
[decimal]$ttmDeferredRevenueIncrease = (90805 + 11033) - (71241 + 4496)

# Latest balance sheet and share inputs.
[decimal]$currentBankBorrowings = 23250
[decimal]$noncurrentBankBorrowings = 66241
[decimal]$seniorNotes = 114577
[decimal]$convertibleNotes = 54298
[decimal]$exchangeableNotes = 8843
[decimal]$cashAndLiquidInvestments = 487929
[decimal]$issuedOrdinaryShares = 19901959514
[decimal]$adsRatio = 8
[decimal]$latestQuarterDilutedWeightedAverageOrdinary = 19777000000
[decimal]$maxConvertibleOrdinary = 519056000 + 173801552
[decimal]$outstandingOptionOrdinary = 27424000
[decimal]$outstandingRsuOrdinary = 84019208 + 108244861

[decimal]$ttmRevenue = $fy26Revenue - $h1Fy26Revenue + $h1Fy27Revenue
[decimal]$ttmOperatingIncome = $fy26OperatingIncome - $h1Fy26OperatingIncome + $h1Fy27OperatingIncome
[decimal]$ttmNetIncome = $fy26NetIncome - $h1Fy26NetIncome + $h1Fy27NetIncome
[decimal]$ttmDaProxy = $fy26DaProxy - $h1Fy26DaProxy + $h1Fy27DaProxy
[decimal]$ttmCapex = $fy26Capex - ($q1Fy26Capex + $q2Fy26Capex) + $h1Fy27Capex
[decimal]$ttmSbcTotal = $fy26SbcTotal - $h1Fy26SbcTotal + $h1Fy27SbcTotal
[decimal]$ttmProductDevelopment = $fy26ProductDevelopment - $h1Fy26ProductDevelopment + $h1Fy27ProductDevelopment
[decimal]$ttmAdjustedEbitda = $fy26AdjustedEbitda - $h1Fy26AdjustedEbitda + $h1Fy27AdjustedEbitda
[decimal]$ttmAdjustedEbita = $fy26AdjustedEbita - $h1Fy26AdjustedEbita + $h1Fy27AdjustedEbita
[decimal]$ttmNonGaapNetIncome = $fy26NonGaapNetIncome - $h1Fy26NonGaapNetIncome + $h1Fy27NonGaapNetIncome
[decimal]$ttmInvestmentIncome = $fy26InvestmentIncome - $h1Fy26InvestmentIncome + $h1Fy27InvestmentIncome
[decimal]$ttmGoodwillImpairment = $fy26GoodwillImpairment - $h1Fy26GoodwillImpairment + $h1Fy27GoodwillImpairment

[decimal[]]$annualNwcInvestment = 0, 0, 0
for ($i = 0; $i -lt 3; $i++) {
    $annualNwcInvestment[$i] = $assetUses[$i] - $accruedLiabilitySources[$i] + $merchantDepositDecreases[$i] - $deferredRevenueSources[$i]
}
[decimal]$ttmNwcProxy = $ttmOperatingAssetIncrease - $ttmAccruedLiabilityIncrease + $ttmMerchantDepositDecrease - $ttmDeferredRevenueIncrease

[decimal]$bookDebt = $currentBankBorrowings + $noncurrentBankBorrowings + $seniorNotes + $convertibleNotes + $exchangeableNotes
[decimal]$netCashVsBookDebt = $cashAndLiquidInvestments - $bookDebt
[decimal]$issuedAdsEquivalent = $issuedOrdinaryShares / $adsRatio
[decimal]$latestQuarterDilutedAdsEquivalent = $latestQuarterDilutedWeightedAverageOrdinary / $adsRatio
[decimal]$maxDisclosedDilutedOrdinary = $issuedOrdinaryShares + $maxConvertibleOrdinary + $outstandingOptionOrdinary + $outstandingRsuOrdinary
[decimal]$maxDisclosedDilutedAdsEquivalent = $maxDisclosedDilutedOrdinary / $adsRatio

Write-Output ("Known decimal factor check: {0:N2}" -f $knownFactor)
Write-Output ("TTM revenue: {0:N0}" -f $ttmRevenue)
Write-Output ("TTM operating income: {0:N0}" -f $ttmOperatingIncome)
Write-Output ("TTM net income: {0:N0}" -f $ttmNetIncome)
Write-Output ("TTM D&A-like proxy: {0:N0}" -f $ttmDaProxy)
Write-Output ("TTM capex: {0:N0}" -f $ttmCapex)
Write-Output ("TTM total SBC: {0:N0}" -f $ttmSbcTotal)
Write-Output ("TTM product-development expense: {0:N0}" -f $ttmProductDevelopment)
Write-Output ("TTM adjusted EBITDA: {0:N0}" -f $ttmAdjustedEbitda)
Write-Output ("TTM adjusted EBITA: {0:N0}" -f $ttmAdjustedEbita)
Write-Output ("TTM non-GAAP net income: {0:N0}" -f $ttmNonGaapNetIncome)
Write-Output ("TTM interest and investment income: {0:N0}" -f $ttmInvestmentIncome)
Write-Output ("TTM goodwill impairment: {0:N0}" -f $ttmGoodwillImpairment)
Write-Output ("FY24/FY25/FY26 NWC investment: {0:N0} / {1:N0} / {2:N0}" -f $annualNwcInvestment[0], $annualNwcInvestment[1], $annualNwcInvestment[2])
Write-Output ("TTM balance-sheet NWC investment proxy: {0:N0}" -f $ttmNwcProxy)
Write-Output ("Sep-2026 book debt: {0:N0}" -f $bookDebt)
Write-Output ("Sep-2026 net cash versus book debt: {0:N0}" -f $netCashVsBookDebt)
Write-Output ("Oct-2026 issued ADS-equivalent: {0:N3} million" -f ($issuedAdsEquivalent / 1000000))
Write-Output ("Sep-quarter diluted weighted-average ADS-equivalent: {0:N3} million" -f ($latestQuarterDilutedAdsEquivalent / 1000000))
Write-Output ("Maximum disclosed spot diluted ADS-equivalent: {0:N3} million" -f ($maxDisclosedDilutedAdsEquivalent / 1000000))
