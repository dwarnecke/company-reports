# USD millions except per-share prices. Shares in millions except exact cover-page counts.
# Q3 2026 Form 10-Q, cover page, balance sheets, and Notes 5-8 and 10.
[decimal]$classAShares = 1730329427
[decimal]$classBShares = 290118430
[decimal]$sharesPerMillion = 1000000
[decimal]$votesPerClassBShare = 10
[decimal]$restrictedShareUnits = 109
[decimal]$optionsOutstanding = 77
[decimal]$weightedAverageOptionStrike = 2.26
[decimal]$contingentlyForfeitableShares = 5
# Issued sponsor shares are treated as already contained in the cover-page legal count.
# At the valuation date the $11.50 warrants have expired. Exercise updates are unverified.
[decimal]$referenceSharePrice = 5.12 # October 27 last sale reported on Form 424B5 cover, illustrative.
[decimal]$septemberCash = 141
[decimal]$septemberShortTermInvestments = 893
[decimal]$septemberLongTermInvestments = 0
[decimal]$septemberCurrentLeaseLiability = 10
[decimal]$septemberLongTermLeaseLiability = 70
# FY2025 Form 10-K, balance sheet, equity statement, MD&A and Note 8.
[decimal]$decemberCash = 221
[decimal]$decemberShortTermInvestments = 1055
[decimal]$decemberLongTermInvestments = 183
[decimal]$fy2025Shares = 1943
[decimal]$fy2023Shares = 1529
# FY2024 Form 10-K, consolidated balance sheets.
[decimal]$fy2024Cash = 211
[decimal]$fy2024ShortTermInvestments = 1012
[decimal]$fy2024LongTermInvestments = 0
[decimal]$fy2023Cash = 501
[decimal]$fy2023ShortTermInvestments = 699
[decimal]$fy2023LongTermInvestments = 148

$ErrorActionPreference = 'Stop'
if (([decimal]10 * ([decimal]1 - [decimal]2 / [decimal]5)) -ne [decimal]6) {
    throw 'Treasury-stock arithmetic check failed.'
}

$issuedShares = ($classAShares + $classBShares) / $sharesPerMillion
$netOptions = [decimal]0
if ($referenceSharePrice -gt $weightedAverageOptionStrike) {
    $netOptions = $optionsOutstanding * ([decimal]1 - $weightedAverageOptionStrike / $referenceSharePrice)
}
$liquidity = $septemberCash + $septemberShortTermInvestments + $septemberLongTermInvestments
$priorLiquidity = $decemberCash + $decemberShortTermInvestments + $decemberLongTermInvestments
$classBVotes = $classBShares * $votesPerClassBShare

[pscustomobject][ordered]@{
    ReportedSharesClassAEquivalents = $issuedShares
    GrossAwardAdjustedSharesIncludingEarnout = $issuedShares + $restrictedShareUnits + $optionsOutstanding
    GrossAwardAdjustedSharesExcludingEarnout = $issuedShares + $restrictedShareUnits + $optionsOutstanding - $contingentlyForfeitableShares
    TreasuryStockIncrementalOptionShares = $netOptions
    TreasuryStockSharesIncludingEarnout = $issuedShares + $restrictedShareUnits + $netOptions
    TreasuryStockSharesExcludingEarnout = $issuedShares + $restrictedShareUnits + $netOptions - $contingentlyForfeitableShares
    ClassBPercentOfVotes = [decimal]100 * $classBVotes / ($classAShares + $classBVotes)
    ShareCountGrowthSinceFY2023Percent = [decimal]100 * ($issuedShares / $fy2023Shares - [decimal]1)
    ShareCountGrowthSinceFY2025Percent = [decimal]100 * ($issuedShares / $fy2025Shares - [decimal]1)
    SeptemberUnrestrictedCashAndInvestments = $liquidity
    DecemberUnrestrictedCashAndInvestments = $priorLiquidity
    FY2024UnrestrictedCashAndInvestments = $fy2024Cash + $fy2024ShortTermInvestments + $fy2024LongTermInvestments
    FY2023UnrestrictedCashAndInvestments = $fy2023Cash + $fy2023ShortTermInvestments + $fy2023LongTermInvestments
    UnrestrictedCashAndInvestmentsChange = $liquidity - $priorLiquidity
    SeptemberOperatingLeaseLiabilities = $septemberCurrentLeaseLiability + $septemberLongTermLeaseLiability
} | ConvertTo-Json
