# Anthropic research-stage historical and capitalization calculations.
# All monetary inputs are USD millions; share inputs are actual shares.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known check required by the run policy.
[decimal]$check = [decimal]2 + [decimal]3
if ($check -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

# Filing inputs: FY 2025, nine months ended September 30, 2025 and 2026.
$fy2025 = [ordered]@{
    Revenue = [decimal]4585
    OperatingIncome = [decimal]-8060
    NetIncome = [decimal]-41965
    DepreciationAndAmortization = [decimal]40
    CapitalExpenditures = [decimal]131
    PrepaymentsForLeasedAssetsAndEquipment = [decimal]54
    StockBasedCompensation = [decimal]1165
    CostOfRevenue = [decimal]2773
    ResearchAndDevelopment = [decimal]6338
    ConsumptionRevenue = [decimal]3796
    SubscriptionRevenue = [decimal]789
    NonCashDonationMatching = [decimal]541
    BartzSettlement = [decimal]1500
    FairValueLosses = [decimal]34308
    CashFromOperations = [decimal]-2637
    OtherInvestingCashOutlays = [decimal]23
    AccountsReceivableCashFlow = [decimal]-834
    PrepaidsAndOtherAssetsCashFlow = [decimal]1771
    AccountsPayableAndOtherLiabilitiesCashFlow = [decimal]2079
    LeaseLiabilitiesCashFlow = [decimal]13
    DeferredRevenueCashFlow = [decimal]241
}
$nineMonths2025 = [ordered]@{
    Revenue = [decimal]2545
    OperatingIncome = [decimal]-5224
    NetIncome = [decimal]-25107
    DepreciationAndAmortization = [decimal]24
    CapitalExpenditures = [decimal]111
    PrepaymentsForLeasedAssetsAndEquipment = [decimal]51
    StockBasedCompensation = [decimal]591
    CostOfRevenue = [decimal]1796
    ResearchAndDevelopment = [decimal]3594
    ConsumptionRevenue = [decimal]2125
    SubscriptionRevenue = [decimal]420
    NonCashDonationMatching = [decimal]0
    BartzSettlement = [decimal]1500
    FairValueLosses = [decimal]20107
    CashFromOperations = [decimal]-2024
    OtherInvestingCashOutlays = [decimal]23
    AccountsReceivableCashFlow = [decimal]-500
    PrepaidsAndOtherAssetsCashFlow = [decimal]779
    AccountsPayableAndOtherLiabilitiesCashFlow = [decimal]1867
    LeaseLiabilitiesCashFlow = [decimal]24
    DeferredRevenueCashFlow = [decimal]194
}
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]33242
    OperatingIncome = [decimal]-1260
    NetIncome = [decimal]-104039
    DepreciationAndAmortization = [decimal]250
    CapitalExpenditures = [decimal]925
    PrepaymentsForLeasedAssetsAndEquipment = [decimal]1955
    StockBasedCompensation = [decimal]3255
    CostOfRevenue = [decimal]4812
    ResearchAndDevelopment = [decimal]19240
    ConsumptionRevenue = [decimal]26306
    SubscriptionRevenue = [decimal]6936
    NonCashDonationMatching = [decimal]2086
    BartzSettlement = [decimal]0
    FairValueLosses = [decimal]94324
    CashFromOperations = [decimal]6569
    OtherInvestingCashOutlays = [decimal]248
    AccountsReceivableCashFlow = [decimal]-7076
    PrepaidsAndOtherAssetsCashFlow = [decimal]1435
    AccountsPayableAndOtherLiabilitiesCashFlow = [decimal]4377
    LeaseLiabilitiesCashFlow = [decimal]-11
    DeferredRevenueCashFlow = [decimal]1702
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = [decimal]$fy2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
}

# Positive working-capital investment is a cash use; cash-flow-statement line
# signs are therefore summed and inverted.
function Get-WorkingCapitalInvestment([System.Collections.IDictionary]$period) {
    [decimal]$cashContribution =
        [decimal]$period.AccountsReceivableCashFlow +
        [decimal]$period.PrepaidsAndOtherAssetsCashFlow +
        [decimal]$period.AccountsPayableAndOtherLiabilitiesCashFlow +
        [decimal]$period.LeaseLiabilitiesCashFlow +
        [decimal]$period.DeferredRevenueCashFlow
    return -$cashContribution
}

# Working-capital cash-flow inputs for years that do not enter the TTM bridge.
$fy2024WorkingCapital = [ordered]@{
    AccountsReceivableCashFlow = [decimal]-90
    PrepaidsAndOtherAssetsCashFlow = [decimal]-3190
    AccountsPayableAndOtherLiabilitiesCashFlow = [decimal]222
    LeaseLiabilitiesCashFlow = [decimal]0
    DeferredRevenueCashFlow = [decimal]21
}
$fy2023WorkingCapital = [ordered]@{
    AccountsReceivableCashFlow = [decimal]-10
    PrepaidsAndOtherAssetsCashFlow = [decimal]-1253
    AccountsPayableAndOtherLiabilitiesCashFlow = [decimal]84
    LeaseLiabilitiesCashFlow = [decimal]-1
    DeferredRevenueCashFlow = [decimal]7
}

$ttmWorkingCapitalInvestment = Get-WorkingCapitalInvestment $ttm
$fy2025WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2025
$fy2024WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2024WorkingCapital
$fy2023WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2023WorkingCapital
$ttmOtherReinvestment = [decimal]$ttm.PrepaymentsForLeasedAssetsAndEquipment
[decimal]$ttmGrossProfit = [decimal]$ttm.Revenue - [decimal]$ttm.CostOfRevenue
[decimal]$ttmGrossMargin = $ttmGrossProfit / [decimal]$ttm.Revenue
[decimal]$ttmComputeAndInfrastructureExpense =
    [decimal]7326 + [decimal]18808 - [decimal]4381
[decimal]$ttmRevenuePerComputeDollar =
    [decimal]$ttm.Revenue / $ttmComputeAndInfrastructureExpense
[decimal]$ttmConsumptionRevenueShare =
    [decimal]$ttm.ConsumptionRevenue / [decimal]$ttm.Revenue
[decimal]$ttmSubscriptionRevenueShare =
    [decimal]$ttm.SubscriptionRevenue / [decimal]$ttm.Revenue
[decimal]$ttmManagementAdjustedOperatingIncome =
    [decimal]$ttm.OperatingIncome + [decimal]$ttm.StockBasedCompensation +
    [decimal]$ttm.NonCashDonationMatching + [decimal]$ttm.BartzSettlement
[decimal]$ttmManagementAdjustedNetIncome =
    [decimal]-4455 + [decimal]5591 - [decimal]-2911
[decimal]$ttmNetIncomeBeforeFairValueLosses =
    [decimal]$ttm.NetIncome + [decimal]$ttm.FairValueLosses
[decimal]$ttmCashAfterCapexAndLeasedPrepayments =
    [decimal]$ttm.CashFromOperations - [decimal]$ttm.CapitalExpenditures -
    [decimal]$ttm.PrepaymentsForLeasedAssetsAndEquipment

# Customer-cohort and employee metrics. The $100k+ customer count is disclosed
# as "more than" 11,900, so the resulting average is an upper bound.
[decimal]$hundredThousandCustomerRevenue = 26100
[decimal]$minimumHundredThousandCustomerCount = 11900
[decimal]$hundredThousandCustomerAverageRevenueUpperBound =
    $hundredThousandCustomerRevenue / $minimumHundredThousandCustomerCount
[decimal]$approximatelyOtherCustomers = 40000000
[decimal]$otherCustomerAverageRevenue =
    (([decimal]$ttm.Revenue - $hundredThousandCustomerRevenue) * [decimal]1000000) /
    $approximatelyOtherCustomers
[decimal]$employeesAtSeptember = 5300
[decimal]$revenuePerEmployee =
    ([decimal]$ttm.Revenue * [decimal]1000000) / $employeesAtSeptember

# Total purchase-price consideration, not cash paid; equity consideration is
# included because it dilutes owners even though it does not appear in capex.
[decimal]$fy2025AcquisitionConsideration = [decimal]171
[decimal]$nineMonths2025AcquisitionConsideration = [decimal]0
[decimal]$nineMonths2026AcquisitionConsideration = [decimal]306 + [decimal]283
[decimal]$ttmAcquisitionConsideration =
    $fy2025AcquisitionConsideration + $nineMonths2026AcquisitionConsideration -
    $nineMonths2025AcquisitionConsideration

# Pro forma post-offering capitalization from the final prospectus.
[decimal]$basePostOfferingShares = 13219642276
[decimal]$postSeptemberAcquisitionShares = 561963 + 848882
[decimal]$options = 1774342693
[decimal]$unvestedSeptemberRsus = 1026660010
[decimal]$postSeptemberRsus = 47041287
[decimal]$remainingAmazonNoteShares = 1547676309
[decimal]$currentBasicShares = $basePostOfferingShares + $postSeptemberAcquisitionShares
[decimal]$fullyDilutedShares =
    $currentBasicShares + $options + $unvestedSeptemberRsus +
    $postSeptemberRsus + $remainingAmazonNoteShares
[decimal]$ipoPrice = 83
[decimal]$weightedAverageOptionExercisePrice = 2.91
[decimal]$optionExerciseProceeds = $options * $weightedAverageOptionExercisePrice
[decimal]$treasurySharesAtIpoPrice = $optionExerciseProceeds / $ipoPrice
[decimal]$fullyDilutedSharesTreasuryStockMethodAtIpoPrice =
    $fullyDilutedShares - $treasurySharesAtIpoPrice

# Debt remaining after the disclosed $612.7 million IPO conversion.
[decimal]$amazonNotesAtSeptember = 6203
[decimal]$amazonNotesConvertedAtIpo = 612.7
[decimal]$amazonRolloverNotesPostIpo = $amazonNotesAtSeptember - $amazonNotesConvertedAtIpo
[decimal]$proFormaCashAndShortTermInvestments = 232351
[decimal]$financeLeaseLiabilities = 1674
[decimal]$proFormaNetCash =
    $proFormaCashAndShortTermInvestments - $amazonRolloverNotesPostIpo -
    $financeLeaseLiabilities

# Disclosed fixed contractual obligations at September 30 plus subsequent
# agreements. These are economic commitments, not balance-sheet debt.
[decimal]$operatingLeaseCommitments = 4224
[decimal]$financeLeaseCommitmentsUndiscounted = 1950
[decimal]$purchaseCommitmentsAtSeptember = 313819
[decimal]$shortTermCommitmentsAtSeptember = 17400
[decimal]$leasesNotYetCommencedAtSeptember = 451200
[decimal]$postSeptemberMinimumCommitments = 105700
[decimal]$postSeptemberShortTermCommitments = 6600
[decimal]$aggregateFixedCommitments =
    $operatingLeaseCommitments + $financeLeaseCommitmentsUndiscounted +
    $purchaseCommitmentsAtSeptember + $shortTermCommitmentsAtSeptember +
    $leasesNotYetCommencedAtSeptember + $postSeptemberMinimumCommitments +
    $postSeptemberShortTermCommitments

Write-Output "Decimal check: $check"
Write-Output 'TTM through September 30, 2026 (USD millions):'
foreach ($line in $ttm.Keys) {
    Write-Output ("  {0}: {1}" -f $line, $ttm[$line])
}
Write-Output ("  WorkingCapitalInvestment (positive = cash use): {0}" -f $ttmWorkingCapitalInvestment)
Write-Output ("  FY2025 working-capital investment (positive = cash use): {0}" -f $fy2025WorkingCapitalInvestment)
Write-Output ("  FY2024 working-capital investment (positive = cash use): {0}" -f $fy2024WorkingCapitalInvestment)
Write-Output ("  FY2023 working-capital investment (positive = cash use): {0}" -f $fy2023WorkingCapitalInvestment)
Write-Output ("  OtherReinvestment (leased asset/equipment prepayments): {0}" -f $ttmOtherReinvestment)
Write-Output ("  Acquisition consideration (cash, stock, and assumed liabilities): {0}" -f $ttmAcquisitionConsideration)
Write-Output ("  Gross profit (supplemental functional presentation): {0}" -f $ttmGrossProfit)
Write-Output ("  Gross margin (supplemental functional presentation): {0:P2}" -f $ttmGrossMargin)
Write-Output ("  Compute and infrastructure expense: {0}" -f $ttmComputeAndInfrastructureExpense)
Write-Output ("  Revenue per dollar of compute/infrastructure expense: {0:N3}" -f $ttmRevenuePerComputeDollar)
Write-Output ("  Consumption revenue share: {0:P2}" -f $ttmConsumptionRevenueShare)
Write-Output ("  Subscription revenue share: {0:P2}" -f $ttmSubscriptionRevenueShare)
Write-Output ("  Management-style adjusted operating income: {0}" -f $ttmManagementAdjustedOperatingIncome)
Write-Output ("  Management-style adjusted net income: {0}" -f $ttmManagementAdjustedNetIncome)
Write-Output ("  Net income before fair-value losses only: {0}" -f $ttmNetIncomeBeforeFairValueLosses)
Write-Output ("  Cash from operations less capex and leased-asset prepayments: {0}" -f $ttmCashAfterCapexAndLeasedPrepayments)
Write-Output ('  $100k+ customer average revenue upper bound (USD millions): {0:N3}' -f $hundredThousandCustomerAverageRevenueUpperBound)
Write-Output ("  Approximate other-customer average revenue (USD): {0:N0}" -f $otherCustomerAverageRevenue)
Write-Output ("  Revenue per September employee (USD): {0:N0}" -f $revenuePerEmployee)
Write-Output 'Capitalization (actual shares):'
Write-Output ("  Current basic economic shares, pro forma: {0}" -f $currentBasicShares)
Write-Output ("  Fully diluted shares, gross method: {0}" -f $fullyDilutedShares)
Write-Output ("  Fully diluted shares, treasury-stock method at IPO price: {0:N0}" -f $fullyDilutedSharesTreasuryStockMethodAtIpoPrice)
Write-Output ("  Amazon rollover-note principal after IPO conversion (USD millions): {0}" -f $amazonRolloverNotesPostIpo)
Write-Output ("  Pro forma cash and short-term investments (USD millions): {0}" -f $proFormaCashAndShortTermInvestments)
Write-Output ("  Finance-lease liabilities at September 30 (USD millions): {0}" -f $financeLeaseLiabilities)
Write-Output ("  Pro forma net cash after note principal and finance leases (USD millions): {0}" -f $proFormaNetCash)
Write-Output ("  Aggregate disclosed fixed commitments, including leases (USD millions): {0}" -f $aggregateFixedCommitments)
