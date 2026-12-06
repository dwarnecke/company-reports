$ErrorActionPreference = 'Stop'

# Values in USD millions except shares, percentages and per-share figures.
# AMD FY2025 Form 10-K, Item 8 statements and Notes 4, 13–14.
# AMD Q3 2026 Form 10-Q, Item 1 statements and Notes 4, 9, 13–14.
$incomeInputs = [ordered]@{
    Revenue          = 34639, 25785, 22680, 35166, 24369
    OperatingIncome  = 3694, 1900, 401, 6298, 1942
    GrossProfit      = 17152, 12725, 10460, 18829, 11575
    NetIncome        = 4335, 1641, 854, 6108, 2824
    ContinuingIncome = 4269, 1641, 854, 6105, 2649
    InterestExpense  = 131, 92, 106, 136, 95
    ResearchExpense  = 8091, 6456, 5872, 7728, 5761
    BaseDA           = 750, 671, 642, 666, 556
    AcquiredAmort    = 2254, 2393, 2811, 1629, 1697
    EmployeeSBC      = 1638, 1407, 1384, 1513, 1152
    CapexContinuing  = 974, 636, 546, 1845, 752
    CapexDisposed    = 38, 0, 0, 0, 30
    AcquisitionsNet  = 1760, 548, 131, 129, 1716
    LongInvestments  = 502, 341, 11, 1082, 432
    RelatedPartyLoanAndInvestment = 0, 117, 0, 0, 0
    CashFromDivestiture = 1356, 0, 0, 0, 0
    DivestitureWorkingCapitalPayment = 0, 0, 0, 243, 0
    ContinuingCFO    = 6493, 3041, 1667, 6523, 4189
    DataCenter       = 16635, 12579, 6496, 21039, 11255
    Client           = 10640, 7054, 4652, 8896, 7543
    Gaming           = 3910, 2595, 6212, 2272, 3067
    Embedded         = 3454, 3557, 5320, 2959, 2504
    DataCenterEBIT   = 3603, 3482, 1267, 6584, 1851
    ClientGamingEBIT = 2855, 1187, 925, 1730, 2130
    EmbeddedEBIT     = 1243, 1421, 2628, 1177, 886
    UnallocatedEBIT  = -4007, -4190, -4419, -3193, -2925
}
$workingCapitalChanges = @(
    @(-121, -2189, -11, 410, -467),
    @(-1865, -1458, 339, 3, 883),
    @(-1339, -580, -390, -519, -221),
    @(-2894, -3543, -2061, 4483, 384),
    @(-7, -1579, -259, 998, -998)
)
# AMD FY2020 and FY2022 Forms 10-K, Item 8, chronological 2018–2022.
$historyRevenue = 6475, 6731, 9763, 16434, 23601
$historyEBIT = 451, 631, 1369, 3648, 1264
$historyNI = 337, 341, 2490, 3162, 1320
$historyDA = 170, 222, 312, 407, 4174
$historyCapex = 163, 217, 294, 301, 450
$historySBC = 137, 197, 274, 379, 1081
$historyWC = @(
    @(-806, -151, -28, -70, 35, 212, 81),
    @(-623, -137, 14, -176, 7, 153, 220),
    @(-219, -417, 10, -231, -135, -513, 574),
    @(-640, -556, 8, -920, 7, 801, 526),
    @(-1091, -1401, -13, -1197, 379, 931, 546)
)
# AMD Q3 2026 Form 10-Q, November 16 Form 8-K/A and November 23 Form S-3ASR.
$lastReportedBasicShares = [decimal]1656317509
$taalasExchangeableShares = [decimal]466267
$taalasContingentShares = [decimal]568128 + [decimal]904980
$employeeShareEquivalents = [decimal]25000000
$maximumWarrantShares = [decimal]320000000
$cashAndShortInvestments = [decimal]7404 + [decimal]8372
$debtPrincipal = 625, 1250, 750, 1500, 500, 1000, 1000, 500
$debtCoupons = '0.04319', '0.046', '0.02375', '0.05', '0.03924', '0.0525', '0.055', '0.04393'
$repurchaseCash = 985, 862, 1316, 221
$repurchasedShares = '9.7', '5.9', '12.4', '1.1'
$embeddedPurchaseReference = [decimal]48514
$embeddedOperatingIncome = 2628, 1421, 1243

$factor = [decimal]1
for ($year = 0; $year -lt 2; $year++) { $factor *= [decimal]'1.10' }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Decimal check failed' }
Write-Output 'Decimal check: 121 discounted two periods at 10% equals 100.'

$incomeInputs.WorkingCapitalInvestment = @(foreach ($changes in $workingCapitalChanges) {
    $investment = [decimal]0
    foreach ($change in $changes) { $investment -= [decimal]$change }
    $investment
})
$incomeInputs.TotalDA = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$incomeInputs.BaseDA[$i] + [decimal]$incomeInputs.AcquiredAmort[$i]
})
$ttm = @{}
Write-Output '| Line | TTM September 2026 | FY2025 | FY2024 | FY2023 |'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($item in $incomeInputs.GetEnumerator()) {
    $values = $item.Value
    $ttm[$item.Key] = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    Write-Output ("| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |" -f $item.Key, $ttm[$item.Key], $values[0], $values[1], $values[2])
}
if (($ttm.DataCenter + $ttm.Client + $ttm.Gaming + $ttm.Embedded) -ne $ttm.Revenue) { throw 'TTM revenue reconciliation failed' }
if (($ttm.DataCenterEBIT + $ttm.ClientGamingEBIT + $ttm.EmbeddedEBIT + $ttm.UnallocatedEBIT) -ne $ttm.OperatingIncome) { throw 'TTM EBIT reconciliation failed' }

Write-Output ''
Write-Output '| FY | Revenue | Operating income | Net income | D&A | Capex | WC investment | SBC |'
Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|'
for ($i = 0; $i -lt $historyRevenue.Count; $i++) {
    $investment = [decimal]0
    foreach ($change in $historyWC[$i]) { $investment -= [decimal]$change }
    Write-Output ("| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} |" -f (2018 + $i), $historyRevenue[$i], $historyEBIT[$i], $historyNI[$i], $historyDA[$i], $historyCapex[$i], $investment, $historySBC[$i])
}

$annualCoupon = [decimal]0
$principal = [decimal]0
for ($i = 0; $i -lt $debtPrincipal.Count; $i++) {
    $principal += [decimal]$debtPrincipal[$i]
    $annualCoupon += [decimal]$debtPrincipal[$i] * [decimal]$debtCoupons[$i]
}
$basic = $lastReportedBasicShares
$diluted = $basic + $taalasExchangeableShares + $employeeShareEquivalents
Write-Output ''
Write-Output ("Pro forma basic {0:N0}; diluted proxy {1:N0}; maximum contingent issuance {2:N0}, or {3:P2} of diluted proxy." -f $basic, $diluted, $maximumWarrantShares, ($maximumWarrantShares / $diluted))
Write-Output ("Maximum additional Taalas contingent shares registered for resale: {0:N0}." -f $taalasContingentShares)
Write-Output ("Cash and short investments {0:N0}; principal {1:N0}; net cash before leases and commitments {2:N0}." -f $cashAndShortInvestments, $principal, ($cashAndShortInvestments - $principal))
Write-Output ("TTM EBIT to trailing interest {0:N1}x; current annual note coupon {1:N2}; TTM EBIT to current coupon {2:N1}x." -f ($ttm.OperatingIncome / $ttm.InterestExpense), $annualCoupon, ($ttm.OperatingIncome / $annualCoupon))
for ($i = 0; $i -lt $repurchaseCash.Count; $i++) {
    Write-Output ("FY {0} repurchase average from rounded shares and cash: {1:N2}." -f (2023 + $i), ([decimal]$repurchaseCash[$i] / [decimal]$repurchasedShares[$i]))
}
foreach ($income in $embeddedOperatingIncome) {
    Write-Output ("Embedded segment operating income divided by stock consideration issued for Xilinx: {0:P2}." -f ([decimal]$income / $embeddedPurchaseReference))
}
