$ErrorActionPreference = 'Stop'

# Duolingo research-stage inputs. Currency: USD millions except per-share/user data.
# Sources: FY2025 Form 10-K and Q3 2026 Form 10-Q. See research deliverable for citations.

# Small known decimal-arithmetic check required by the run policy.
[decimal]$checkA = 1.1
[decimal]$checkB = 2.2
[decimal]$checkExpected = 3.3

# FY financial inputs
$fy2025 = [ordered]@{
    Revenue = [decimal]1037.589; OperatingIncome = [decimal]135.570; NetIncome = [decimal]414.065; RDExpense = [decimal]306.323
    DA = [decimal]14.391; Capex = [decimal]18.096; CapitalizedSoftwareAndIntangibles = [decimal]9.303
    Acquisitions = [decimal]33.100; SBC = [decimal]137.437; OCF = [decimal]387.823
    DeferredRevenueChange = [decimal]123.321; AccountsReceivableChange = [decimal]-33.904
    DeferredCostChange = [decimal]-22.501; PrepaidsChange = [decimal]-15.791
    AccountsPayableChange = [decimal]1.617; AccruedLiabilitiesChange = [decimal]0.255
    NoncurrentOperatingChange = [decimal]-4.031
    SubscriptionRevenue = [decimal]873.442; AdvertisingRevenue = [decimal]79.725
    DETRevenue = [decimal]42.006; IAPRevenue = [decimal]40.479; OtherRevenue = [decimal]1.937
}
$fy2024 = [ordered]@{
    Revenue = [decimal]748.024; OperatingIncome = [decimal]62.595; NetIncome = [decimal]88.574; RDExpense = [decimal]235.298
    DA = [decimal]10.854; Capex = [decimal]12.116; CapitalizedSoftwareAndIntangibles = [decimal]9.024
    Acquisitions = [decimal]6.595; SBC = [decimal]110.477; OCF = [decimal]285.513
    DeferredRevenueChange = [decimal]123.692; AccountsReceivableChange = [decimal]-39.917
    DeferredCostChange = [decimal]-26.231; PrepaidsChange = [decimal]-7.570
    AccountsPayableChange = [decimal]3.934; AccruedLiabilitiesChange = [decimal]16.850
    NoncurrentOperatingChange = [decimal]5.163
}
$fy2023 = [ordered]@{
    Revenue = [decimal]531.109; OperatingIncome = [decimal]-13.259; NetIncome = [decimal]16.067; RDExpense = [decimal]194.352
    DA = [decimal]7.095; Capex = [decimal]3.191; CapitalizedSoftwareAndIntangibles = [decimal]10.493
    Acquisitions = [decimal]0; SBC = [decimal]95.221; OCF = [decimal]153.614
    DeferredRevenueChange = [decimal]91.642; AccountsReceivableChange = [decimal]-42.247
    DeferredCostChange = [decimal]-18.890; PrepaidsChange = [decimal]-0.048
    AccountsPayableChange = [decimal]1.261; AccruedLiabilitiesChange = [decimal]3.444
    NoncurrentOperatingChange = [decimal]-0.264
}

# Nine-month bridge inputs for TTM ended September 30, 2026
$nineMonth2025 = [ordered]@{
    Revenue = [decimal]754.721; OperatingIncome = [decimal]92.116; NetIncome = [decimal]372.111; RDExpense = [decimal]226.767
    DA = [decimal]10.583; Capex = [decimal]7.369; CapitalizedSoftwareAndIntangibles = [decimal]6.484
    Acquisitions = [decimal]33.100; SBC = [decimal]101.175; OCF = [decimal]280.545
    DeferredRevenueChange = [decimal]68.844; AccountsReceivableChange = [decimal]4.434
    DeferredCostChange = [decimal]-14.408; PrepaidsChange = [decimal]-11.734
    AccountsPayableChange = [decimal]-2.813; AccruedLiabilitiesChange = [decimal]-5.190
    NoncurrentOperatingChange = [decimal]-1.513
    SubscriptionRevenue = [decimal]631.156; AdvertisingRevenue = [decimal]59.504
    DETRevenue = [decimal]31.723; IAPRevenue = [decimal]30.928; OtherRevenue = [decimal]1.410
}
$nineMonth2026 = [ordered]@{
    Revenue = [decimal]899.428; OperatingIncome = [decimal]102.668; NetIncome = [decimal]103.783; RDExpense = [decimal]282.917
    DA = [decimal]12.718; Capex = [decimal]18.001; CapitalizedSoftwareAndIntangibles = [decimal]8.718
    Acquisitions = [decimal]5.006; SBC = [decimal]120.334; OCF = [decimal]328.475
    DeferredRevenueChange = [decimal]17.362; AccountsReceivableChange = [decimal]20.771
    DeferredCostChange = [decimal]-3.525; PrepaidsChange = [decimal]0.449
    AccountsPayableChange = [decimal]5.653; AccruedLiabilitiesChange = [decimal]21.330
    NoncurrentOperatingChange = [decimal]4.722
    SubscriptionRevenue = [decimal]778.928; AdvertisingRevenue = [decimal]62.486
    DETRevenue = [decimal]31.280; IAPRevenue = [decimal]23.328; OtherRevenue = [decimal]3.406
}

# Share and Q3 operating inputs
[decimal]$classAAtNovember3 = 40.779003
[decimal]$classBAtNovember3 = 6.399257
[decimal]$q3DilutedWeightedAverageShares = 49.930
[decimal]$q3BasicWeightedAverageShares = 46.879
[decimal]$septemberOptionsOutstanding = 0.482
[decimal]$septemberRSUsOutstanding = 2.638
[decimal]$q3Revenue = 309.007
[decimal]$q3SubscriptionRevenue = 269.985
[decimal]$q3GrossProfit = 225.132
[decimal]$q3MAU = 153.1
[decimal]$q3DAU = 64.9
[decimal]$q3PaidSubscribers = 13.1
[decimal]$q3SubscriptionBookings = 278.368

# Potential normalization items used in the TTM bridge
[decimal]$fy2025AcquisitionTransactionAndIntegrationCosts = 4.847
[decimal]$nineMonth2025AcquisitionTransactionAndIntegrationCosts = 4.794
[decimal]$nineMonth2026AcquisitionTransactionAndIntegrationCosts = 0.257
[decimal]$fy2025AcquisitionEarnoutCosts = 0.818
[decimal]$nineMonth2025AcquisitionEarnoutCosts = 0.465
[decimal]$nineMonth2026AcquisitionEarnoutCosts = 1.059
[decimal]$fy2025ValuationAllowanceRelease = 256.728

function Get-WorkingCapitalContribution([System.Collections.IDictionary]$period) {
    return [decimal](
        $period.DeferredRevenueChange + $period.AccountsReceivableChange + $period.DeferredCostChange +
        $period.PrepaidsChange + $period.AccountsPayableChange + $period.AccruedLiabilitiesChange
    )
}

function Get-TTM([string]$key) {
    return [decimal]($fy2025[$key] - $nineMonth2025[$key] + $nineMonth2026[$key])
}

$checkResult = [decimal]($checkA + $checkB)
if ($checkResult -ne $checkExpected) { throw "Decimal arithmetic check failed: $checkResult" }

$ttm = [ordered]@{}
foreach ($key in @('Revenue','OperatingIncome','NetIncome','RDExpense','DA','Capex','CapitalizedSoftwareAndIntangibles','Acquisitions','SBC','OCF','SubscriptionRevenue','AdvertisingRevenue','DETRevenue','IAPRevenue','OtherRevenue')) {
    $ttm[$key] = Get-TTM $key
}

$fy2025WCContribution = Get-WorkingCapitalContribution $fy2025
$fy2024WCContribution = Get-WorkingCapitalContribution $fy2024
$fy2023WCContribution = Get-WorkingCapitalContribution $fy2023
$ttmWCContribution = [decimal]($fy2025WCContribution - (Get-WorkingCapitalContribution $nineMonth2025) + (Get-WorkingCapitalContribution $nineMonth2026))

$ttmFCF = [decimal]($ttm.OCF - $ttm.Capex - $ttm.CapitalizedSoftwareAndIntangibles)
$basicCurrentShares = [decimal]($classAAtNovember3 + $classBAtNovember3)
$grossDilutedCurrentShares = [decimal]($basicCurrentShares + $septemberOptionsOutstanding + $septemberRSUsOutstanding)
$q3IncrementalDilution = [decimal]($q3DilutedWeightedAverageShares - $q3BasicWeightedAverageShares)
$currentDilutedEstimate = [decimal]($basicCurrentShares + $q3IncrementalDilution)

$q3GrossMarginPct = [decimal](100 * $q3GrossProfit / $q3Revenue)
$q3PaidConversionPct = [decimal](100 * $q3PaidSubscribers / $q3MAU)
$q3EngagementPct = [decimal](100 * $q3DAU / $q3MAU)
$q3AnnualizedSubscriptionRevenuePerEndingPaidSubscriber = [decimal](4 * $q3SubscriptionRevenue / $q3PaidSubscribers)
$q3SubscriptionBookingsPerEndingPaidSubscriber = [decimal]($q3SubscriptionBookings / $q3PaidSubscribers)
$ttmOperatingMarginPct = [decimal](100 * $ttm.OperatingIncome / $ttm.Revenue)
$ttmSBCPct = [decimal](100 * $ttm.SBC / $ttm.Revenue)
$ttmFCFMarginPct = [decimal](100 * $ttmFCF / $ttm.Revenue)
$ttmSubscriptionMixPct = [decimal](100 * $ttm.SubscriptionRevenue / $ttm.Revenue)
$fy2025RevenueGrowthPct = [decimal](100 * ($fy2025.Revenue / $fy2024.Revenue - 1))
$fy2024RevenueGrowthPct = [decimal](100 * ($fy2024.Revenue / $fy2023.Revenue - 1))
$ttmAcquisitionTransactionAndIntegrationCosts = [decimal]($fy2025AcquisitionTransactionAndIntegrationCosts - $nineMonth2025AcquisitionTransactionAndIntegrationCosts + $nineMonth2026AcquisitionTransactionAndIntegrationCosts)
$ttmAcquisitionEarnoutCosts = [decimal]($fy2025AcquisitionEarnoutCosts - $nineMonth2025AcquisitionEarnoutCosts + $nineMonth2026AcquisitionEarnoutCosts)
$fy2025NetIncomeLessValuationAllowanceRelease = [decimal]($fy2025.NetIncome - $fy2025ValuationAllowanceRelease)

"Decimal arithmetic check: {0:N1} + {1:N1} = {2:N1} (PASS)" -f $checkA,$checkB,$checkResult
""
"TTM ended 2026-09-30 (USD millions)"
foreach ($entry in $ttm.GetEnumerator()) { "{0}: {1:N3}" -f $entry.Key,$entry.Value }
"Working-capital investment (negative = cash source): {0:N3}" -f (-$ttmWCContribution)
"Free cash flow before acquisitions: {0:N3}" -f $ttmFCF
"Operating margin: {0:N2}%" -f $ttmOperatingMarginPct
"SBC / revenue: {0:N2}%" -f $ttmSBCPct
"FCF margin before acquisitions: {0:N2}%" -f $ttmFCFMarginPct
"Subscription revenue mix: {0:N2}%" -f $ttmSubscriptionMixPct
"FY2025 revenue growth: {0:N2}%" -f $fy2025RevenueGrowthPct
"FY2024 revenue growth: {0:N2}%" -f $fy2024RevenueGrowthPct
"TTM acquisition transaction/integration costs: {0:N3}" -f $ttmAcquisitionTransactionAndIntegrationCosts
"TTM acquisition earn-out costs: {0:N3}" -f $ttmAcquisitionEarnoutCosts
"FY2025 net income less valuation-allowance release (mechanical, not normalized): {0:N3}" -f $fy2025NetIncomeLessValuationAllowanceRelease
""
"Fiscal-year working-capital investment (negative = cash source, USD millions)"
"2025: {0:N3}" -f (-$fy2025WCContribution)
"2024: {0:N3}" -f (-$fy2024WCContribution)
"2023: {0:N3}" -f (-$fy2023WCContribution)
""
"Share counts (millions of Class A equivalents)"
"Basic outstanding at 2026-11-03: {0:N3}" -f $basicCurrentShares
"Q3 2026 GAAP diluted weighted average: {0:N3}" -f $q3DilutedWeightedAverageShares
"Current diluted estimate using Q3 incremental dilution: {0:N3}" -f $currentDilutedEstimate
"Gross current diluted estimate using 2026-09-30 awards: {0:N3}" -f $grossDilutedCurrentShares
""
"Q3 2026 unit indicators (derived; ending-period stocks are imperfect denominators)"
"Gross margin: {0:N2}%" -f $q3GrossMarginPct
"Paid subscribers / MAU: {0:N2}%" -f $q3PaidConversionPct
"DAU / MAU: {0:N2}%" -f $q3EngagementPct
'Annualized subscription revenue / ending paid subscriber: ${0:N2}' -f $q3AnnualizedSubscriptionRevenuePerEndingPaidSubscriber
'Quarterly subscription bookings / ending paid subscriber: ${0:N2}' -f $q3SubscriptionBookingsPerEndingPaidSubscriber
