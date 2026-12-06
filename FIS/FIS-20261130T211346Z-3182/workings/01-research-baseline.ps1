$ErrorActionPreference = 'Stop'

# USD millions except shares where indicated. Annual inputs are FIS FY2025
# Form 10-K, statements of earnings and cash flows and Note 20. Interim
# inputs are FIS Q3 2026 Form 10-Q, corresponding statements and Note 11.
# Cash-flow component inputs retain the sign printed in the filings.
$annual2025 = [ordered]@{
    Revenue = 10677; OperatingIncome = 1741; NetIncome = 385
    NetIncomeFIS = 382; ContinuingNetIncomeFIS = 382; EquityMethod = -526
    DepreciationAmortization = 1883; PurchaseAccountingAmortization = 668
    StockCompensation = 181; OperatingCashFlow = 2608
    PropertyCashFlow = -154; SoftwareCashFlow = -835; TotalCapex = 1174
    AcquisitionsCashFlow = -573; AssetImpairment = 18; AdjustedEBITDA = 4331
    OperatingAdjustments = 689; NetInterestExpense = 367
    TradeReceivables = -246; RelatedReceivables = 44; Settlement = 14
    PrepaidsOtherAssets = -135; DeferredContractCosts = -469
    DeferredRevenue = 64; PayablesOtherLiabilities = 218
}
$annual2024 = [ordered]@{
    Revenue = 10127; OperatingIncome = 1709; NetIncome = 1453
    NetIncomeFIS = 1450; ContinuingNetIncomeFIS = 787; EquityMethod = -145
    DepreciationAmortization = 1737; PurchaseAccountingAmortization = 675
    StockCompensation = 186; OperatingCashFlow = 2175
    PropertyCashFlow = -97; SoftwareCashFlow = -720; TotalCapex = 1004
    AcquisitionsCashFlow = -514; AssetImpairment = 52; AdjustedEBITDA = 4136
    OperatingAdjustments = 624; NetInterestExpense = 250
    TradeReceivables = -94; RelatedReceivables = -84; Settlement = 2
    PrepaidsOtherAssets = -205; DeferredContractCosts = -509
    DeferredRevenue = 31; PayablesOtherLiabilities = 72
}
$annual2023 = [ordered]@{
    Revenue = 9831; OperatingIncome = 1447; NetIncome = -6648
    NetIncomeFIS = -6655; ContinuingNetIncomeFIS = 502; EquityMethod = 0
    DepreciationAmortization = 1744; PurchaseAccountingAmortization = 696
    StockCompensation = 120; OperatingCashFlow = 2078
    PropertyCashFlow = -115; SoftwareCashFlow = -665; TotalCapex = 833
    AcquisitionsCashFlow = -202; AssetImpairment = 113; AdjustedEBITDA = 3952
    OperatingAdjustments = 482; NetInterestExpense = 621
    TradeReceivables = 341; RelatedReceivables = 0; Settlement = -3
    PrepaidsOtherAssets = -155; DeferredContractCosts = -418
    DeferredRevenue = 29; PayablesOtherLiabilities = 91
}
$nineMonths2026 = [ordered]@{
    Revenue = 10126; OperatingIncome = 1590; NetIncome = 2956
    NetIncomeFIS = 2954; ContinuingNetIncomeFIS = 2954; EquityMethod = 2214
    DepreciationAmortization = 1969; PurchaseAccountingAmortization = 931
    StockCompensation = 146; OperatingCashFlow = 2183
    PropertyCashFlow = -142; SoftwareCashFlow = -657; TotalCapex = 1086
    AcquisitionsCashFlow = -7859; AssetImpairment = 104; AdjustedEBITDA = 4195
    OperatingAdjustments = 532; NetInterestExpense = 596
    TradeReceivables = -76; RelatedReceivables = 39; Settlement = 3
    PrepaidsOtherAssets = -169; DeferredContractCosts = -292
    DeferredRevenue = -88; PayablesOtherLiabilities = -238
}
$nineMonths2025 = [ordered]@{
    Revenue = 7865; OperatingIncome = 1212; NetIncome = -126
    NetIncomeFIS = -128; ContinuingNetIncomeFIS = -128; EquityMethod = -692
    DepreciationAmortization = 1415; PurchaseAccountingAmortization = 517
    StockCompensation = 136; OperatingCashFlow = 1850
    PropertyCashFlow = -135; SoftwareCashFlow = -530; TotalCapex = 806
    AcquisitionsCashFlow = -574; AssetImpairment = 4; AdjustedEBITDA = 3134
    OperatingAdjustments = 503; NetInterestExpense = 279
    TradeReceivables = 59; RelatedReceivables = 50; Settlement = 4
    PrepaidsOtherAssets = -1; DeferredContractCosts = -304
    DeferredRevenue = -37; PayablesOtherLiabilities = -101
}

$cash = [decimal]740
$shortTermBorrowings = [decimal]3904
$longTermDebt = [decimal]16865
$longTermPrincipalMaturities = [decimal[]]@(38, 1710, 4301, 3457, 1729, 5904)
$longTermDebtCarryingAdjustment = [decimal]-274
$novemberBasicShares = [decimal]515470244
$thirdQuarterBasicSharesMillions = [decimal]516
$thirdQuarterDilutedSharesMillions = [decimal]517
$sharesPerMillion = [decimal]1000000

$banking2025Revenue = [decimal]7285
$banking2025EBITDA = [decimal]3165
$banking2025DepreciationAmortization = [decimal]740
$capitalMarkets2025Revenue = [decimal]3196
$capitalMarkets2025EBITDA = [decimal]1657
$capitalMarkets2025DepreciationAmortization = [decimal]426
$corporate2025Revenue = [decimal]196
$corporate2025EBITDA = [decimal]-491
$corporate2025DepreciationAmortization = [decimal]717

$issuer2026Revenue = [decimal]1920
$issuer2026ThirdQuarterRevenue = [decimal]662
$issuer2026PreTaxIncome = [decimal]110
$issuer2026ThirdQuarterPreTaxIncome = [decimal]38
$proFormaNineMonths2026Revenue = [decimal]10181
$proFormaNineMonths2025Revenue = [decimal]9718
$proFormaThirdQuarter2026Revenue = [decimal]3454
$proFormaThirdQuarter2025Revenue = [decimal]3357
$issuerPurchaseCash = [decimal]7695
$worldpayStakeConsideration = [decimal]5762
$issuerShareBasedConsideration = [decimal]16
$issuerCashAcquired = [decimal]147
$issuer2025ThirdQuarterRevenue = [decimal]640
$issuer2025FourthQuarterRevenue = [decimal]656
$proFormaFourthQuarter2025Revenue = [decimal]3468
$combinedFourthQuarter2025EBITDA = [decimal]1498
$cashWorldpayDispositionTax2026 = [decimal]477

if ([decimal]100 * [decimal]0.10 -ne [decimal]10) {
    throw 'Known calculation failed: 10% of 100 should equal 10.'
}

$ttm = [ordered]@{}
foreach ($line in $annual2025.Keys) {
    $ttm[$line] = [decimal]$annual2025[$line] + [decimal]$nineMonths2026[$line] -
        [decimal]$nineMonths2025[$line]
}

function Get-PeriodResults($label, $period) {
    $cashCapex = -([decimal]$period.PropertyCashFlow + [decimal]$period.SoftwareCashFlow)
    $coreWorkingCapital = -([decimal]$period.TradeReceivables + [decimal]$period.PrepaidsOtherAssets +
        [decimal]$period.DeferredRevenue + [decimal]$period.PayablesOtherLiabilities)
    $allWorkingCapital = $coreWorkingCapital - [decimal]$period.RelatedReceivables -
        [decimal]$period.Settlement - [decimal]$period.DeferredContractCosts
    [pscustomobject][ordered]@{
        Period = $label
        Revenue = $period.Revenue
        OperatingIncome = $period.OperatingIncome
        NetIncome = $period.NetIncome
        NetIncomeFIS = $period.NetIncomeFIS
        ContinuingNetIncomeFIS = $period.ContinuingNetIncomeFIS
        ContinuingNetIncomeFISExEquityMethod = [decimal]$period.ContinuingNetIncomeFIS - [decimal]$period.EquityMethod
        DepreciationAmortization = $period.DepreciationAmortization
        PurchaseAccountingAmortization = $period.PurchaseAccountingAmortization
        StockCompensation = $period.StockCompensation
        CashPropertyCapex = -[decimal]$period.PropertyCashFlow
        CashSoftwareCapex = -[decimal]$period.SoftwareCashFlow
        CashCapex = $cashCapex
        TotalCapex = $period.TotalCapex
        FinancedOrLongTermPaymentCapex = [decimal]$period.TotalCapex - $cashCapex
        CoreWorkingCapitalInvestment = $coreWorkingCapital
        RelatedReceivablesInvestment = -[decimal]$period.RelatedReceivables
        SettlementInvestment = -[decimal]$period.Settlement
        DeferredContractInvestment = -[decimal]$period.DeferredContractCosts
        AllWorkingCapitalInvestment = $allWorkingCapital
        AcquisitionsCashNet = -[decimal]$period.AcquisitionsCashFlow
        OperatingCashFlow = $period.OperatingCashFlow
        OperatingCashFlowLessCashCapex = [decimal]$period.OperatingCashFlow - $cashCapex
        AssetImpairment = $period.AssetImpairment
        AdjustedEBITDA = $period.AdjustedEBITDA
        OperatingAdjustments = $period.OperatingAdjustments
        NetInterestExpense = $period.NetInterestExpense
    }
}

foreach ($periodResult in @(
    (Get-PeriodResults 'TTM to 2026-09-30' $ttm)
    (Get-PeriodResults 'FY2025' $annual2025)
    (Get-PeriodResults 'FY2024' $annual2024)
    (Get-PeriodResults 'FY2023' $annual2023)
    (Get-PeriodResults '9M2026' $nineMonths2026)
    (Get-PeriodResults '9M2025' $nineMonths2025)
)) {
    $periodResult | Format-List
}

$grossDebt = $shortTermBorrowings + $longTermDebt
$scheduledPrincipal = [decimal]0
foreach ($maturity in $longTermPrincipalMaturities) {
    $scheduledPrincipal += $maturity
}
if ($scheduledPrincipal + $longTermDebtCarryingAdjustment -ne $longTermDebt) {
    throw 'Debt maturity schedule fails to reconcile to carrying value.'
}

$bankingAfterDA = $banking2025EBITDA - $banking2025DepreciationAmortization
$capitalMarketsAfterDA = $capitalMarkets2025EBITDA - $capitalMarkets2025DepreciationAmortization
$corporateAfterDA = $corporate2025EBITDA - $corporate2025DepreciationAmortization
$unallocatedOperatingAdjustments = [decimal]$annual2025.OperatingAdjustments + [decimal]$annual2025.AssetImpairment
if ($bankingAfterDA + $capitalMarketsAfterDA + $corporateAfterDA - $unallocatedOperatingAdjustments -ne $annual2025.OperatingIncome) {
    throw 'FY2025 segment bridge fails to reconcile to GAAP operating income.'
}

[pscustomobject][ordered]@{
    GrossDebt = $grossDebt
    NetDebt = $grossDebt - $cash
    ScheduledLongTermPrincipal = $scheduledPrincipal
    LatestPublicBasicShares = $novemberBasicShares
    EstimatedDilutedSharesMillions = $novemberBasicShares / $sharesPerMillion +
        $thirdQuarterDilutedSharesMillions - $thirdQuarterBasicSharesMillions
    BankingFY2025EBITDAMarginPercent = [decimal]100 * $banking2025EBITDA / $banking2025Revenue
    CapitalMarketsFY2025EBITDAMarginPercent = [decimal]100 * $capitalMarkets2025EBITDA / $capitalMarkets2025Revenue
    CorporateFY2025Revenue = $corporate2025Revenue
    BankingFY2025AdjustedEBITDALessDA = $bankingAfterDA
    CapitalMarketsFY2025AdjustedEBITDALessDA = $capitalMarketsAfterDA
    CorporateFY2025AdjustedEBITDALessDA = $corporateAfterDA
    FY2025UnallocatedOperatingAdjustments = $unallocatedOperatingAdjustments
    IssuerNineMonthPreTaxMarginPercent = [decimal]100 * $issuer2026PreTaxIncome / $issuer2026Revenue
    IssuerThirdQuarterPreTaxMarginPercent = [decimal]100 * $issuer2026ThirdQuarterPreTaxIncome / $issuer2026ThirdQuarterRevenue
    NineMonthProFormaRevenueGrowthPercent = [decimal]100 * ($proFormaNineMonths2026Revenue / $proFormaNineMonths2025Revenue - [decimal]1)
    ThirdQuarterProFormaRevenueGrowthPercent = [decimal]100 * ($proFormaThirdQuarter2026Revenue / $proFormaThirdQuarter2025Revenue - [decimal]1)
    ThirdQuarterIssuerRevenueGrowthPercent = [decimal]100 * ($issuer2026ThirdQuarterRevenue / $issuer2025ThirdQuarterRevenue - [decimal]1)
    TTMRevenueIncludingIssuerFromPeriodStart = $proFormaNineMonths2026Revenue + $proFormaFourthQuarter2025Revenue
    TTMReportedRevenuePlusIssuerFourthQuarter2025 = [decimal]$ttm.Revenue + $issuer2025FourthQuarterRevenue
    TTMEBITDAWithIssuerInFourthQuarter2025 = [decimal]$nineMonths2026.AdjustedEBITDA + $combinedFourthQuarter2025EBITDA
    TTMCashFlowLessCashCapexExDispositionTax = [decimal]$ttm.OperatingCashFlow + [decimal]$ttm.PropertyCashFlow +
        [decimal]$ttm.SoftwareCashFlow + $cashWorldpayDispositionTax2026
    IssuerTotalPurchasePrice = $issuerPurchaseCash + $worldpayStakeConsideration + $issuerShareBasedConsideration
    IssuerCashPurchasePriceNetOfAcquiredCash = $issuerPurchaseCash - $issuerCashAcquired
} | Format-List
