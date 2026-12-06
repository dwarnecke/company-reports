# SPCX research-stage baseline calculations
# All financial inputs are USD millions unless stated otherwise.
# Source inputs: SpaceX 2026-06-12 final prospectus (FY 2023-2025)
# and 2026-10-22 Form 10-Q (nine months ended 2026-09-30 and 2025-09-30).

$ErrorActionPreference = 'Stop'

# Decimal arithmetic check required by the analytical policy.
$test = [decimal]10 / [decimal]4
if ($test -ne [decimal]2.5) { throw "Decimal arithmetic test failed" }
Write-Output ("Decimal test: 10 / 4 = {0}" -f $test)

# TTM = latest fiscal year + current YTD - prior-year YTD.
$fy2025 = [ordered]@{
    Revenue            = [decimal]18674
    NetIncomeCommon    = [decimal]-4937
    DandA              = [decimal]6701
    Capex              = [decimal]20737
    SBCExpense         = [decimal]1947
    DebtProceeds       = [decimal]16055
    DebtRepayments     = [decimal]6858
    FinanceLeasePaid   = [decimal]295
    OtherReinvestment  = [decimal]0
}
$ytd2026 = [ordered]@{
    Revenue            = [decimal]27083
    NetIncomeCommon    = [decimal]-1084
    DandA              = [decimal]8934
    Capex              = [decimal]48069
    SBCExpense         = [decimal]3833
    DebtProceeds       = [decimal]51834
    DebtRepayments     = [decimal]39845
    FinanceLeasePaid   = [decimal]270
    OtherReinvestment  = [decimal]866
}
$ytd2025 = [ordered]@{
    Revenue            = [decimal]13714
    NetIncomeCommon    = [decimal]-2590
    DandA              = [decimal]4784
    Capex              = [decimal]13846
    SBCExpense         = [decimal]1044
    DebtProceeds       = [decimal]10947
    DebtRepayments     = [decimal]6014
    FinanceLeasePaid   = [decimal]213
    OtherReinvestment  = [decimal]0
}

# Working-capital cash-flow components. Positive total = cash source;
# working-capital investment is the negative of that total.
$wcFy2025 = [ordered]@{
    AccountsReceivable = [decimal]-543
    Inventory          = [decimal]-413
    PrepaidsOther      = [decimal]-673
    AccountsPayable    = [decimal]709
    DeferredRevenue    = [decimal]1929
    OperatingLeases    = [decimal]-56
    OtherLiabilities   = [decimal]1136
}
$wcYtd2026 = [ordered]@{
    AccountsReceivable = [decimal]-2882
    Inventory          = [decimal]-1381
    PrepaidsOther      = [decimal]-1305
    AccountsPayable    = [decimal]-970
    DeferredRevenue    = [decimal]4922
    OperatingLeases    = [decimal]0
    OtherLiabilities   = [decimal]1991
}
$wcYtd2025 = [ordered]@{
    AccountsReceivable = [decimal]-934
    Inventory          = [decimal]-378
    PrepaidsOther      = [decimal]-427
    AccountsPayable    = [decimal]668
    DeferredRevenue    = [decimal]404
    OperatingLeases    = [decimal]0
    OtherLiabilities   = [decimal]1122
}

function Sum-DecimalMap($map) {
    $sum = [decimal]0
    foreach ($value in $map.Values) { $sum += [decimal]$value }
    return $sum
}

$wcSourceFy2025 = Sum-DecimalMap $wcFy2025
$wcSourceYtd2026 = Sum-DecimalMap $wcYtd2026
$wcSourceYtd2025 = Sum-DecimalMap $wcYtd2025
$wcInvestmentFy2025 = -$wcSourceFy2025
$wcInvestmentYtd2026 = -$wcSourceYtd2026
$wcInvestmentYtd2025 = -$wcSourceYtd2025
$wcInvestmentTtm = $wcInvestmentFy2025 + $wcInvestmentYtd2026 - $wcInvestmentYtd2025

$ttm = [ordered]@{}
foreach ($key in $fy2025.Keys) {
    $ttm[$key] = [decimal]$fy2025[$key] + [decimal]$ytd2026[$key] - [decimal]$ytd2025[$key]
}

$netBorrowingFy2025 = $fy2025.DebtProceeds - $fy2025.DebtRepayments - $fy2025.FinanceLeasePaid
$netBorrowingYtd2026 = $ytd2026.DebtProceeds - $ytd2026.DebtRepayments - $ytd2026.FinanceLeasePaid
$netBorrowingYtd2025 = $ytd2025.DebtProceeds - $ytd2025.DebtRepayments - $ytd2025.FinanceLeasePaid
$netBorrowingTtm = $netBorrowingFy2025 + $netBorrowingYtd2026 - $netBorrowingYtd2025

# This is a reported, not normalized, owner-cash-flow bridge. SBC is not added back.
$reportedOwnerCashFlowTtm = $ttm.NetIncomeCommon + $ttm.DandA - $ttm.Capex - $wcInvestmentTtm - $ttm.OtherReinvestment + $netBorrowingTtm

Write-Output ""
Write-Output "TTM baseline"
foreach ($line in @('Revenue','NetIncomeCommon','DandA','Capex','SBCExpense','OtherReinvestment')) {
    Write-Output ("{0}: FY2025 {1}; 9M26 {2}; 9M25 {3}; TTM {4}" -f $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm[$line])
}
Write-Output ("Working-capital cash source: FY2025 {0}; 9M26 {1}; 9M25 {2}" -f $wcSourceFy2025, $wcSourceYtd2026, $wcSourceYtd2025)
Write-Output ("Working-capital investment: FY2025 {0}; 9M26 {1}; 9M25 {2}; TTM {3}" -f $wcInvestmentFy2025, $wcInvestmentYtd2026, $wcInvestmentYtd2025, $wcInvestmentTtm)
Write-Output ("Net borrowing: FY2025 {0}; 9M26 {1}; 9M25 {2}; TTM {3}" -f $netBorrowingFy2025, $netBorrowingYtd2026, $netBorrowingYtd2025, $netBorrowingTtm)
Write-Output ("Reported owner cash flow TTM = NI {0} + D&A {1} - capex {2} - WC investment ({3}) - other reinvestment {4} + net borrowing {5} = {6}" -f $ttm.NetIncomeCommon, $ttm.DandA, $ttm.Capex, $wcInvestmentTtm, $ttm.OtherReinvestment, $netBorrowingTtm, $reportedOwnerCashFlowTtm)

# TTM identified non-recurring items. A positive amount is an expense/loss unless labelled a gain/benefit.
$ttmRestructuring = [decimal]487 + [decimal](-6) - [decimal]472
$ttmImpairment = [decimal]38 + [decimal]0 - [decimal]29
$ttmDigitalAssetLoss = [decimal]112 + [decimal]64 - [decimal](-389)
$ttmDebtExtinguishmentLoss = [decimal]1545
$ttmAcquisitionSbc = [decimal]1217
$ttmAcquisitionCosts = [decimal]8
$ttmAffiliateFairValueGain = [decimal]532
$ttmProvisionalTaxBenefit = [decimal]449
$ttmDeemedDividend = [decimal]671

Write-Output ""
Write-Output 'TTM IDENTIFIED NON-RECURRING ITEMS ($m)'
Write-Output "Restructuring expense: $ttmRestructuring"
Write-Output "Impairment expense: $ttmImpairment"
Write-Output "Digital-asset fair-value loss: $ttmDigitalAssetLoss"
Write-Output "Debt-extinguishment loss: $ttmDebtExtinguishmentLoss"
Write-Output "Acquisition-related SBC expense: $ttmAcquisitionSbc"
Write-Output "Acquisition costs: $ttmAcquisitionCosts"
Write-Output "Unconsolidated-affiliate fair-value gain: $ttmAffiliateFairValueGain"
Write-Output "Provisional tax benefit: $ttmProvisionalTaxBenefit"
Write-Output "Deemed dividend to preferred holders: $ttmDeemedDividend"

# Filed annual history (only three audited fiscal years have been filed).
$history = @(
    [ordered]@{ Year=2023; Revenue=[decimal]10387; OpIncome=[decimal]-3505; Capex=[decimal]4415; DandA=[decimal]2635; WcInvestment=[decimal]-2006; SBC=[decimal]679 },
    [ordered]@{ Year=2024; Revenue=[decimal]14015; OpIncome=[decimal]466; Capex=[decimal]11163; DandA=[decimal]3824; WcInvestment=[decimal]-1673; SBC=[decimal]784 },
    [ordered]@{ Year=2025; Revenue=[decimal]18674; OpIncome=[decimal]-2589; Capex=[decimal]20737; DandA=[decimal]6701; WcInvestment=$wcInvestmentFy2025; SBC=[decimal]1947 },
    [ordered]@{ Year='TTM'; Revenue=$ttm.Revenue; OpIncome=([decimal]-2589 + [decimal]705 - [decimal]-1216); Capex=$ttm.Capex; DandA=$ttm.DandA; WcInvestment=$wcInvestmentTtm; SBC=$ttm.SBCExpense }
)

Write-Output ""
Write-Output "History ratios (% of revenue; operating margin uses operating income)"
foreach ($row in $history) {
    $opMargin = [decimal]100 * $row.OpIncome / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $daRatio = [decimal]100 * $row.DandA / $row.Revenue
    $wcRatio = [decimal]100 * $row.WcInvestment / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    Write-Output ("{0}: op margin {1:N2}%; capex {2:N2}%; D&A {3:N2}%; WC investment {4:N2}%; SBC {5:N2}%" -f $row.Year, $opMargin, $capexRatio, $daRatio, $wcRatio, $sbcRatio)
}

# Segment revenue and operating income history; TTM derived with the same bridge.
$segments = @(
    [ordered]@{ Period='2023'; SpaceRevenue=[decimal]3557; SpaceOp=[decimal]-1; ConnectivityRevenue=[decimal]3869; ConnectivityOp=[decimal]469; SIRevenue=[decimal]2961; SIOp=[decimal]-3973 },
    [ordered]@{ Period='2024'; SpaceRevenue=[decimal]3796; SpaceOp=[decimal]21; ConnectivityRevenue=[decimal]7599; ConnectivityOp=[decimal]2006; SIRevenue=[decimal]2620; SIOp=[decimal]-1561 },
    [ordered]@{ Period='2025'; SpaceRevenue=[decimal]4086; SpaceOp=[decimal]-657; ConnectivityRevenue=[decimal]11387; ConnectivityOp=[decimal]4423; SIRevenue=[decimal]3201; SIOp=[decimal]-6355 },
    [ordered]@{ Period='9M26'; SpaceRevenue=[decimal]3348; SpaceOp=[decimal]-1211; ConnectivityRevenue=[decimal]12796; ConnectivityOp=[decimal]5211; SIRevenue=[decimal]10939; SIOp=[decimal]-3295 },
    [ordered]@{ Period='9M25'; SpaceRevenue=[decimal]3277; SpaceOp=[decimal]-181; ConnectivityRevenue=[decimal]8159; ConnectivityOp=[decimal]3147; SIRevenue=[decimal]2278; SIOp=[decimal]-4182 }
)
$ttmSegment = [ordered]@{
    Period='TTM'
    SpaceRevenue=$segments[2].SpaceRevenue + $segments[3].SpaceRevenue - $segments[4].SpaceRevenue
    SpaceOp=$segments[2].SpaceOp + $segments[3].SpaceOp - $segments[4].SpaceOp
    ConnectivityRevenue=$segments[2].ConnectivityRevenue + $segments[3].ConnectivityRevenue - $segments[4].ConnectivityRevenue
    ConnectivityOp=$segments[2].ConnectivityOp + $segments[3].ConnectivityOp - $segments[4].ConnectivityOp
    SIRevenue=$segments[2].SIRevenue + $segments[3].SIRevenue - $segments[4].SIRevenue
    SIOp=$segments[2].SIOp + $segments[3].SIOp - $segments[4].SIOp
}
$segments += $ttmSegment

Write-Output ""
Write-Output "Segment history and operating margins"
foreach ($row in $segments) {
    $spaceMargin = [decimal]100 * $row.SpaceOp / $row.SpaceRevenue
    $connectivityMargin = [decimal]100 * $row.ConnectivityOp / $row.ConnectivityRevenue
    $siMargin = [decimal]100 * $row.SIOp / $row.SIRevenue
    Write-Output ("{0}: Space rev/op {1}/{2} ({3:N2}%); Connectivity {4}/{5} ({6:N2}%); SI {7}/{8} ({9:N2}%)" -f $row.Period, $row.SpaceRevenue, $row.SpaceOp, $spaceMargin, $row.ConnectivityRevenue, $row.ConnectivityOp, $connectivityMargin, $row.SIRevenue, $row.SIOp, $siMargin)
}

# Balance sheet and dilution at the valuation date.
$unrestrictedCash = [decimal]51294
$currentMarketableSecurities = [decimal]38561
$longTermMarketableSecurities = [decimal]297
$minimumOperatingLiquidity = [decimal]25000
$excessLiquidAssets = $unrestrictedCash + $currentMarketableSecurities + $longTermMarketableSecurities - $minimumOperatingLiquidity
$bitcoin = [decimal]1573
$unconsolidatedAffiliates = [decimal]653
$restrictedCashExcluded = [decimal]2092
$grossDebtPrincipal = [decimal]38006
$financeLeaseLiability = [decimal]983

$classAOutstanding = [decimal]8246.541218
$classBOutstanding = [decimal]5334.522491
$q3DilutiveOptions = [decimal]457
$q3DilutiveRsus = [decimal]75
$q3DilutiveEspp = [decimal]1
$dilutedShares = $classAOutstanding + $classBOutstanding + $q3DilutiveOptions + $q3DilutiveRsus + $q3DilutiveEspp

# Q3 cash operating and capital outlay supports the $25bn minimum-liquidity judgment.
$q3TotalCosts = [decimal]11784
$q3DandA = [decimal]3644
$q3Sbc = [decimal]2363
$q3Capex = [decimal]19593
$q3CashOperatingAndCapex = $q3TotalCosts - $q3DandA - $q3Sbc + $q3Capex

Write-Output ""
Write-Output "Balance sheet and shares"
Write-Output ("Liquid assets {0} + {1} + {2} - minimum operating liquidity {3} = excess liquid assets {4}" -f $unrestrictedCash, $currentMarketableSecurities, $longTermMarketableSecurities, $minimumOperatingLiquidity, $excessLiquidAssets)
Write-Output ("Minimum-liquidity cross-check: Q3 costs {0} - D&A {1} - SBC {2} + capex {3} = {4}" -f $q3TotalCosts, $q3DandA, $q3Sbc, $q3Capex, $q3CashOperatingAndCapex)
Write-Output ("Other separately valued assets: Bitcoin {0}; unconsolidated affiliates {1}; restricted cash excluded {2}" -f $bitcoin, $unconsolidatedAffiliates, $restrictedCashExcluded)
Write-Output ("Debt principal {0}; finance leases {1}; combined {2}" -f $grossDebtPrincipal, $financeLeaseLiability, ($grossDebtPrincipal + $financeLeaseLiability))
Write-Output ("Diluted shares (millions): Class A {0} + Class B {1} + options {2} + RSUs {3} + ESPP {4} = {5}" -f $classAOutstanding, $classBOutstanding, $q3DilutiveOptions, $q3DilutiveRsus, $q3DilutiveEspp, $dilutedShares)

# Selected derived unit economics.
$launchServices9m26 = [decimal]2108
$customerLaunches9m26 = [decimal]29
$launchServicesQ326 = [decimal]1130
$customerLaunchesQ326 = [decimal]12
Write-Output ""
Write-Output "Selected derived unit indicators"
Write-Output ("9M26 launch-services revenue / customer launch = {0:N2}" -f ($launchServices9m26 / $customerLaunches9m26))
Write-Output ("Q3 2026 launch-services revenue / customer launch = {0:N2}" -f ($launchServicesQ326 / $customerLaunchesQ326))
