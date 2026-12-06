# Klarna research-stage baseline reconciliation.
# Inputs: Klarna 2025 Form 20-F and Q3 2026 Form 6-K, USD millions except shares/GMV.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Sanity check: all arithmetic in this script is decimal.
[decimal]$knownA = 2
[decimal]$knownB = 3
if (($knownA + $knownB) -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output 'Known decimal check: 2 + 3 = 5 (PASS)'

function Get-Ttm([decimal]$fy2025, [decimal]$ytd2026, [decimal]$ytd2025) {
    return $fy2025 + $ytd2026 - $ytd2025
}

# Income statement and adjusted metrics.
[decimal]$revenueTtm = Get-Ttm 3509 3063 2427
[decimal]$transactionAndServiceRevenueTtm = Get-Ttm 2500 2061 1757
[decimal]$gainOnReceivableSalesTtm = Get-Ttm 73 179 0
[decimal]$interestIncomeTtm = Get-Ttm 937 823 670
[decimal]$operatingIncomeTtm = Get-Ttm -230 -9 -218
[decimal]$netIncomeTtm = Get-Ttm -273 -55 -246
[decimal]$daCashFlowTtm = Get-Ttm 125 64 102
[decimal]$daAdjustedTtm = Get-Ttm 106 69 78
[decimal]$sbcTtm = Get-Ttm 156 120 125
[decimal]$adjustedOperatingIncomeTtm = Get-Ttm 65 180 18

# Direct reinvestment. There were no cash acquisitions in any of the periods.
[decimal]$ppeCapexTtm = Get-Ttm 3 1 1
[decimal]$intangibleCapexTtm = Get-Ttm 27 25 21
[decimal]$cashAcquisitionsTtm = [decimal]0

# Working capital excluding lending/funding and >90-day liquidity securities.
# Includes notes payable to the U.S. originating bank: the YTD 2025 build and subsequent
# settlement make this volatile, so the report also explains the bridge.
# Cash-flow signs: positive = source of cash; investment is the negative of that impact.
[decimal]$wcCashImpactFy2025 = -32 - 32 - 140
[decimal]$wcCashImpactYtd2026 = -141 - 5 + 212
[decimal]$wcCashImpactYtd2025 = -32 + 1267 - 150
[decimal]$wcInvestmentTtm = -(Get-Ttm $wcCashImpactFy2025 $wcCashImpactYtd2026 $wcCashImpactYtd2025)
[decimal]$wcInvestmentFy2025 = -$wcCashImpactFy2025
[decimal]$wcInvestmentFy2024 = -(197 - 16 - 77)
[decimal]$wcInvestmentFy2023 = -(-172 - 115 + 355)

# Banking reinvestment shown separately: consumer receivables net of deposits,
# other financial assets, and debt securities/treasuries with original maturity >90 days.
[decimal]$loanDepositCashImpactFy2025 = -378 - 413 - 2787 + 2148
[decimal]$loanDepositCashImpactYtd2026 = -930 + 170 - 10 + 700
[decimal]$loanDepositCashImpactYtd2025 = 0 + 0 - 1962 + 3189
[decimal]$loanDepositInvestmentTtm = -(Get-Ttm $loanDepositCashImpactFy2025 $loanDepositCashImpactYtd2026 $loanDepositCashImpactYtd2025)
[decimal]$otherFinancialAssetInvestmentTtm = -(Get-Ttm 0 -568 0)
[decimal]$liquiditySecuritiesInvestmentTtm = -(Get-Ttm -852 -1266 -969)
[decimal]$bankBalanceSheetInvestmentTtm = $loanDepositInvestmentTtm + $otherFinancialAssetInvestmentTtm + $liquiditySecuritiesInvestmentTtm
[decimal]$bankBalanceSheetInvestmentFy2025 = -(-378 - 413 - 2787 + 2148 - 852)
[decimal]$bankBalanceSheetInvestmentFy2024 = -(0 - 2 - 1373 + 820 + 286)
[decimal]$bankBalanceSheetInvestmentFy2023 = -(0 + 0 - 1552 + 1516 + 335)
[decimal]$cfoTtm = Get-Ttm -1032 -383 2006

# Transaction margin dollars: revenue less processing, credit provisions and funding.
[decimal]$processingTtm = Get-Ttm 809 754 559
[decimal]$creditProvisionTtm = Get-Ttm 794 579 545
[decimal]$fundingCostTtm = Get-Ttm 667 524 457
[decimal]$transactionMarginDollarsTtm = $revenueTtm - $processingTtm - $creditProvisionTtm - $fundingCostTtm

# TTM GMV/product mix from Q4 2025 and Q1-Q3 2026 quarterly supplement.
[decimal]$gmvTtm = 38.698 + 33.691 + 36.648 + 36.053
[decimal]$payLaterGmvTtm = 30.467 + 26.089 + 28.347 + 27.296
[decimal]$fairFinancingGmvTtm = 4.500 + 4.103 + 4.691 + 5.243
[decimal]$payInFullGmvTtm = 3.731 + 3.499 + 3.611 + 3.514
[decimal]$revenueYield = $revenueTtm / ($gmvTtm * 1000)
[decimal]$tmdYield = $transactionMarginDollarsTtm / ($gmvTtm * 1000)

# TTM geography (annual 2025 + nine months 2026 - nine months 2025).
[decimal]$usRevenueTtm = Get-Ttm 1243 1170 831
[decimal]$germanyRevenueTtm = Get-Ttm 848 647 613
[decimal]$ukRevenueTtm = Get-Ttm 442 357 310
[decimal]$otherRevenueTtm = Get-Ttm 976 889 673

# Mechanical normalization and latest tangible common equity.
[decimal]$operatingIncomeExReceivableSaleGainsTtm = $operatingIncomeTtm - $gainOnReceivableSalesTtm
[decimal]$fy2024PbtExKcoFxAndFine = 33 - 171 - 18 + 47
[decimal]$liquidAssetsSep2026 = 3536 + 2796
[decimal]$consumerReceivablesSep2026 = 8244 + 1393 + 364
[decimal]$tangibleCommonEquitySep2026 = 2594 - 231 - 659 - 323

# Period-end ordinary shares and potentially dilutive economic instruments (millions).
[decimal]$ordinaryShares = 380.350154
[decimal]$parentRsus = 3.695727
[decimal]$legacyRsuOrdinaryEquivalent = 1.994972
[decimal]$rsuDilutedShares = $ordinaryShares + $parentRsus + $legacyRsuOrdinaryEquivalent
[decimal]$parentOptionsAndWarrants = 30.663423
[decimal]$classCOptionOrdinaryEquivalent = 27.808823 / 2
[decimal]$legacyWarrantOrdinaryEquivalent = 24.452652
[decimal]$grossPotentialShares = $rsuDilutedShares + $parentOptionsAndWarrants + $classCOptionOrdinaryEquivalent + $legacyWarrantOrdinaryEquivalent

# Voting power: one vote/ordinary and ten votes/Class B; Class B has no effective economics.
[decimal]$classBShares = 160.587710
[decimal]$classBVoteShare = (10 * $classBShares) / ($ordinaryShares + (10 * $classBShares))

Write-Output ''
Write-Output 'TTM baseline (USD millions unless stated)'
[ordered]@{
    Revenue = $revenueTtm
    TransactionAndServiceRevenue = $transactionAndServiceRevenueTtm
    GainOnReceivableSales = $gainOnReceivableSalesTtm
    InterestIncome = $interestIncomeTtm
    OperatingIncome = $operatingIncomeTtm
    NetIncome = $netIncomeTtm
    DA_CashFlowStatement = $daCashFlowTtm
    DA_AdjustedMetric = $daAdjustedTtm
    SBC_Expense = $sbcTtm
    AdjustedOperatingIncome = $adjustedOperatingIncomeTtm
    PPE_Capex = $ppeCapexTtm
    IntangibleCapex = $intangibleCapexTtm
    CashAcquisitions = $cashAcquisitionsTtm
    WorkingCapitalInvestment_ExBanking = $wcInvestmentTtm
    WorkingCapitalInvestment_FY2025 = $wcInvestmentFy2025
    WorkingCapitalInvestment_FY2024 = $wcInvestmentFy2024
    WorkingCapitalInvestment_FY2023 = $wcInvestmentFy2023
    ConsumerReceivableInvestment_NetDeposits = $loanDepositInvestmentTtm
    OtherFinancialAssetInvestment = $otherFinancialAssetInvestmentTtm
    LiquiditySecuritiesInvestment = $liquiditySecuritiesInvestmentTtm
    BankBalanceSheetInvestment_Total = $bankBalanceSheetInvestmentTtm
    BankBalanceSheetInvestment_FY2025 = $bankBalanceSheetInvestmentFy2025
    BankBalanceSheetInvestment_FY2024 = $bankBalanceSheetInvestmentFy2024
    BankBalanceSheetInvestment_FY2023 = $bankBalanceSheetInvestmentFy2023
    CashFlowFromOperations = $cfoTtm
    ProcessingCost = $processingTtm
    CreditProvision = $creditProvisionTtm
    FundingCost = $fundingCostTtm
    TransactionMarginDollars = $transactionMarginDollarsTtm
    OperatingIncome_ExReceivableSaleGains = $operatingIncomeExReceivableSaleGainsTtm
    FY2024_PBT_ExKCO_FX_Fine = $fy2024PbtExKcoFxAndFine
    LiquidAssets_Sep2026 = $liquidAssetsSep2026
    ConsumerReceivables_Sep2026 = $consumerReceivablesSep2026
    TangibleCommonEquity_Sep2026 = $tangibleCommonEquitySep2026
} | Format-Table -AutoSize

Write-Output ''
Write-Output 'TTM product economics'
[ordered]@{
    GMV_USD_Billions = $gmvTtm
    PayLater_GMV_USD_Billions = $payLaterGmvTtm
    FairFinancing_GMV_USD_Billions = $fairFinancingGmvTtm
    PayInFull_GMV_USD_Billions = $payInFullGmvTtm
    PayLater_Mix = $payLaterGmvTtm / $gmvTtm
    FairFinancing_Mix = $fairFinancingGmvTtm / $gmvTtm
    PayInFull_Mix = $payInFullGmvTtm / $gmvTtm
    Revenue_Yield_On_GMV = $revenueYield
    TransactionMargin_Yield_On_GMV = $tmdYield
    US_Revenue_USD_Millions = $usRevenueTtm
    Germany_Revenue_USD_Millions = $germanyRevenueTtm
    UK_Revenue_USD_Millions = $ukRevenueTtm
    Other_Revenue_USD_Millions = $otherRevenueTtm
} | Format-Table -AutoSize

Write-Output ''
Write-Output 'Share and control bridge (millions except vote share)'
[ordered]@{
    OrdinaryShares_PeriodEnd = $ordinaryShares
    ParentRSUs = $parentRsus
    LegacyRSU_OrdinaryEquivalent = $legacyRsuOrdinaryEquivalent
    RSU_DilutedShares = $rsuDilutedShares
    ParentOptionsAndWarrants_Gross = $parentOptionsAndWarrants
    ClassCOptions_OrdinaryEquivalent_Gross = $classCOptionOrdinaryEquivalent
    LegacyWarrants_OrdinaryEquivalent_Gross = $legacyWarrantOrdinaryEquivalent
    GrossPotentialShares_NoTreasuryMethod = $grossPotentialShares
    ClassB_VoteShare = $classBVoteShare
} | Format-Table -AutoSize
