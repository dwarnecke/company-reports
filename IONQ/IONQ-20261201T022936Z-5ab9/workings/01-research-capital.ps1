$ErrorActionPreference = 'Stop'

# Dollars in millions and common-share counts in whole units. IonQ Q3 2026
# Form 10-Q cover, balance sheet, Notes 2-3, 6, 13-14, 17 and 23. See the
# November 13 424B3, the October 424B5, and the Elisity closing 8-K for updates.
$cash = [decimal]209.454
$shortTermInvestments = [decimal]788.458
$longTermInvestments = [decimal]664.482
$octoberNetProceeds = [decimal]1990.000
$fundedDebt = [decimal]67.114
$debtMaturities = [decimal[]]@(1.998, 8.557, 8.425, 8.563, 37.265, 2.306)
$cashAndInvestments2025 = [decimal[]]@(1030.865, 1361.291, 944.643)
$cashAndInvestments2024 = [decimal[]]@(54.393, 285.896, 23.545)
$cashAndInvestments2023 = [decimal[]]@(35.665, 319.776, 100.489)
$goodwill = [decimal]3222.103
$intangibleAssets = [decimal]1145.061
$assets = [decimal]7852.952
$skyWaterConsideration = [decimal]1944.382
$skyWaterStandaloneRevenue = [decimal]442.139
$skyWaterOwnAdjustedEbitda = [decimal]53.163
$skyWaterOwnGrossProfit = [decimal]86.928
$skyWaterCashToSellers = [decimal]741.3
$skyWaterDebtRepaidAtClose = [decimal]245.9
$skyWaterTransactionCostsAtClose = [decimal]69.2
$preliminaryAccountingCash = [decimal]986.674
$reportedSkyWaterAcquiredCash = [decimal]92.234

$shareCount2023 = [decimal]206611704
$shareCount2024 = [decimal]221919191
$shareCount2025 = [decimal]362592722
$shareCountSep30 = [decimal]408947279
$shareCountOct28 = [decimal]432462651
$shareCountNov10 = [decimal]462881896
$octoberCommonShares = [decimal]20500000
$elisityClosingShares = [decimal]32233274
$prefundedSharesIssued = [decimal]29500000
$prefundedSharesExercisedInBasicCount = [decimal]0  # Assumption, replace if verified.
$options = [decimal]2783889
$rsus = [decimal]18515487
$psusOutstanding = [decimal]3958189
$psusExpectedToVest = [decimal]8358879
$restrictedStock = [decimal]8703589  # Track separately pending legal share reconciliation.
$customerWarrants = [decimal]543152
$elisityRegistrationTotal = [decimal]1268684
$elisityRegistrationEarnoutShares = [decimal]126013
$elisityEarnoutDollars = [decimal]150000000
$elisityEarnoutSharePrice = [decimal]35.1609
$privateWarrants = @(
    @{ Series = 'A'; Count = [decimal]36042530; Strike = [decimal]99.88; Expiry = '2032-07-09' },
    @{ Series = 'B'; Count = [decimal]43010800; Strike = [decimal]155.00; Expiry = '2032-10-14' },
    @{ Series = 'C'; Count = [decimal]100000000; Strike = [decimal]69.46; Expiry = '2033-10-16' }
)

if (([decimal]1.1 + [decimal]2.2) -ne [decimal]3.3) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal sum check passed: 3.3'

[decimal]$maturityTotal = 0
foreach ($maturity in $debtMaturities) { $maturityTotal += $maturity }
if ($maturityTotal -ne $fundedDebt) { throw 'Debt maturities do not reconcile to principal.' }

$cashAndInvestments = $cash + $shortTermInvestments + $longTermInvestments
$proFormaLiquidity = $cashAndInvestments + $octoberNetProceeds
$commonEquivalents = $shareCountNov10 + $prefundedSharesIssued - $prefundedSharesExercisedInBasicCount
$grossDilutionProxy = $commonEquivalents + $options + $rsus + $psusOutstanding + $customerWarrants
$privateWarrantCount = [decimal]0
$privateWarrantExerciseCash = [decimal]0
foreach ($warrant in $privateWarrants) {
    $privateWarrantCount += $warrant.Count
    $privateWarrantExerciseCash += $warrant.Count * $warrant.Strike
}

[pscustomobject][ordered]@{
    CashAndInvestmentsSep30 = $cashAndInvestments
    CashAndInvestmentsDec2025 = $cashAndInvestments2025[0] + $cashAndInvestments2025[1] + $cashAndInvestments2025[2]
    CashAndInvestmentsDec2024 = $cashAndInvestments2024[0] + $cashAndInvestments2024[1] + $cashAndInvestments2024[2]
    CashAndInvestmentsDec2023 = $cashAndInvestments2023[0] + $cashAndInvestments2023[1] + $cashAndInvestments2023[2]
    ProFormaLiquidityAfterOffering = $proFormaLiquidity
    ProFormaLiquidityLessDebtPrincipal = $proFormaLiquidity - $fundedDebt
    AnnualDebtPrincipalMaturitySum = $maturityTotal
    GoodwillAndIntangiblesPctOfAssets = 100 * ($goodwill + $intangibleAssets) / $assets
    SkyWaterReportedPurchasePriceToFY25Sales = $skyWaterConsideration / $skyWaterStandaloneRevenue
    SkyWaterReportedPurchasePriceToFY25AdjustedEbitda = $skyWaterConsideration / $skyWaterOwnAdjustedEbitda
    SkyWaterOwnFY25GrossMarginPct = 100 * $skyWaterOwnGrossProfit / $skyWaterStandaloneRevenue
    SkyWaterCashAtClosePerMDAndA = $skyWaterCashToSellers + $skyWaterDebtRepaidAtClose + $skyWaterTransactionCostsAtClose
    SkyWaterPreliminaryAccountingCashLessCashToSellers = $preliminaryAccountingCash - $skyWaterCashToSellers
    SkyWaterPreliminaryCashLessAcquiredCash = $preliminaryAccountingCash - $reportedSkyWaterAcquiredCash
    CommonShareGrowthFY24Pct = 100 * ($shareCount2024 / $shareCount2023 - 1)
    CommonShareGrowthFY25Pct = 100 * ($shareCount2025 / $shareCount2024 - 1)
    CommonShareGrowthFromFY25ToNov10Pct = 100 * ($shareCountNov10 / $shareCount2025 - 1)
    SeptemberPlusOfferingCommonResidualAtOct28 = $shareCountOct28 - ($shareCountSep30 + $octoberCommonShares)
    OctoberPlusElisityClosingCommonResidualAtNov10 = $shareCountNov10 - ($shareCountOct28 + $elisityClosingShares)
    CommonEquivalentsIncludingPrefunded = $commonEquivalents
    GrossCurrentAwardShareProxy = $grossDilutionProxy
    ProxyWithManagementExpectedPSUs = $grossDilutionProxy - $psusOutstanding + $psusExpectedToVest
    RestrictedStockForReconciliation = $restrictedStock
    ElisityS8RegistrationExcludingEarnout = $elisityRegistrationTotal - $elisityRegistrationEarnoutShares
    ElisityContingentSharesMaximumApproximate = $elisityEarnoutDollars / $elisityEarnoutSharePrice
    AdditionalPrivateWarrantSharesIfAllExercised = $privateWarrantCount
    GrossPrivateWarrantExerciseCashIfAllPaidUSDm = $privateWarrantExerciseCash / 1000000
} | Format-List

$privateWarrants | ForEach-Object { [pscustomobject]$_ } | Format-Table -AutoSize
