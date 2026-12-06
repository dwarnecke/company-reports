$ErrorActionPreference = 'Stop'

# IonQ FY2025 Form 10-K, pp. F-7, F-10 and F-46, and Q3 2026 Form 10-Q,
# pp. 2, 6 and 41-44. Values are USD thousands unless specified otherwise.
$inputs = [ordered]@{
    Revenue                         = 130016, 43073, 22042, 318549, 68126
    CostOfRevenueBeforeDA           = 77488, 20597, 8108, 245168, 33895
    OperatingIncome                 = -633715, -232455, -157754, -1041825, -405084
    PretaxIncome                    = -556693, -331588, -157723, -655027, -1285089
    IncomeTaxBenefit                = 44572, -59, -48, 154151, 19695
    ConsolidatedNetIncome           = -512121, -331647, -157771, -500876, -1265394
    ParentNetIncome                 = -510378, -331647, -157771, -498425, -1264045
    DepreciationAndAmortization     = 82004, 18654, 10375, 216858, 41359
    StockCompensationExpense        = 312032, 106878, 69743, 417268, 205366
    StockCompensationIncludingCapitalized = 317280, 112066, 74445, 424414, 209047
    ResearchAndDevelopmentExpense   = 305705, 136827, 92321, 428037, 209610
    CashPPEPurchases                = 16417, 17992, 13703, 34924, 7628
    OperatingCashFlow               = -283187, -105683, -78811, -570318, -208677
    NetAcquisitionCashOutflow       = -523, 15454, 0, 926230, 13100
    AcquisitionEquityIssued         = 2588053, 0, 0, 1158999, 2405998
    IntangiblesEquityIssued         = 48084, 0, 0, 14760, 0
    ResearchArrangementsEquityIssued = 68691, 0, 0, 73046, 0
    PrivateOrStrategicSecurities    = 88500, 0, 0, 150500, 0
    OtherInvestingOutflow            = 4224, 5577, 5846, 3962, 8267
    InternalUseSoftwareCapitalized   = 7000, 6800, 8000, $null, $null
    WarrantFairValueGain             = 66710, -117107, -19206, 304669, -882930
    WarrantOfferingExpense           = 45714, 0, 0, 0, 22847
    NetInterestIncome                = 55997, 18249, 19322, 80057, 26469
    SeparatelyReportedInterestExpense = 0, 0, 0, 2315, 0
    EquityFinancingNetProceeds       = 3312541, 0, 0, 0, 1358254
    # IonQ earnings releases, Exhibit 99.1, adjusted EBITDA reconciliations.
    AcquisitionAndIntegrationCost   = 43479, 1526, $null, 70838, 32303
    ExecutiveCashSeverance          = 9418, 0, $null, 5188, 7392
    NoncashLegalSettlements         = 0, 0, $null, 5525, 0
}

# Order: FY25, FY24, FY23, 9M26, 9M25. These are signed cash-flow effects.
# Any contract assets included in another line are already captured there.
$workingCapital = [ordered]@{
    Receivables       = -37667, 1609, -8175, -18469, -15849
    ContractAssets    = 0, 0, 0, -32018, 0
    PrepaidsAndOther  = -72171, -15200, -14413, -141537, -42572
    Payables          = -7636, -601, 2188, 6114, -17413
    AccruedAndOther   = 7382, -411, 3319, -47398, 27777
    ContractLiabilities = 9285, -1752, 2604, 15098, 268
}
$otherOperatingAssetLiabilityEffect = -8474, 3161, 1865, -7801, -4969
$annualCostsBeforeSbc = @(
    @{ CostOfRevenue = 55682; RAndD = 135877; Sales = 29548; Admin = 148588 },
    @{ CostOfRevenue = 15857; RAndD = 78131; Sales = 14607; Admin = 41401 }
)
$platformRevenueNineMonths2026 = [decimal]235033
$platformSegmentLossNineMonths2026 = [decimal]-297398
$platformSegmentLossNineMonths2025 = [decimal]-84221
$foundryRevenueExternal = [decimal]83516
$foundryRevenueInternal = [decimal]16748
$foundryCostBeforeSbc = [decimal]72142
$foundrySegmentLoss = [decimal]-49907
$segmentEliminations = [decimal]-16748
$consolidatedSegmentLoss = [decimal]-364053
$unallocatedSales = [decimal]56693
$unallocatedAdmin = [decimal]203811
$proFormaRev2025 = [decimal]189267
$proFormaRev2024 = [decimal]144745
$proForma26Acq9M2026 = [decimal]653453
$proForma26Acq9M2025 = [decimal]412862
$proForma26AcqQ32026 = [decimal]215822
$proForma26AcqQ32025 = [decimal]217294
$universityChicagoRevenue9M2026 = [decimal]29500
$universityChicagoRevenueQ32026 = [decimal]16000
$platformRevenueQ32026 = [decimal]90315
$federalQuantumSpending2019 = [decimal]456
$federalQuantumSpending2023 = [decimal]1036

function Get-TrailingValue($periodAmounts) {
    if ($null -eq $periodAmounts[0] -or $null -eq $periodAmounts[3] -or $null -eq $periodAmounts[4]) {
        return $null
    }
    return ([decimal]$periodAmounts[0] + [decimal]$periodAmounts[3] - [decimal]$periodAmounts[4])
}

$knownResult = Get-TrailingValue @([decimal]1.1, 0, 0, [decimal]2.2, [decimal]0.3)
if ($knownResult -ne [decimal]3.0) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal bridge check passed: $knownResult"

$wcInvestment = for ($period = 0; $period -lt 5; $period++) {
    [decimal]$change = 0
    foreach ($line in $workingCapital.Values) { $change -= [decimal]$line[$period] }
    $change
}
$inputs['WorkingCapitalInvestment'] = $wcInvestment
$inputs['AllOperatingBalanceInvestment'] = for ($period = 0; $period -lt 5; $period++) {
    [decimal]$wcInvestment[$period] - [decimal]$otherOperatingAssetLiabilityEffect[$period]
}
$inputs['OperatingCashFlowLessCashPPE'] = for ($period = 0; $period -lt 5; $period++) {
    [decimal]$inputs['OperatingCashFlow'][$period] - [decimal]$inputs['CashPPEPurchases'][$period]
}
$inputs['PretaxExWarrantGainAndOfferingExpense'] = for ($period = 0; $period -lt 5; $period++) {
    [decimal]$inputs['PretaxIncome'][$period] - [decimal]$inputs['WarrantFairValueGain'][$period] +
        [decimal]$inputs['WarrantOfferingExpense'][$period]
}
$inputs['OperatingIncomeExIdentifiedCosts'] = for ($period = 0; $period -lt 5; $period++) {
    if ($null -eq $inputs['AcquisitionAndIntegrationCost'][$period]) { ,$null; continue }
    [decimal]$inputs['OperatingIncome'][$period] + [decimal]$inputs['AcquisitionAndIntegrationCost'][$period] +
        [decimal]$inputs['ExecutiveCashSeverance'][$period] + [decimal]$inputs['NoncashLegalSettlements'][$period]
}

$rows = foreach ($entry in $inputs.GetEnumerator()) {
    [pscustomobject][ordered]@{
        Line = $entry.Key
        TTM = Get-TrailingValue $entry.Value
        FY25 = $entry.Value[0]
        FY24 = $entry.Value[1]
        FY23 = $entry.Value[2]
        '9M26' = $entry.Value[3]
        '9M25' = $entry.Value[4]
    }
}
$rows | Format-Table -AutoSize

$annualSegmentRows = for ($period = 0; $period -lt 2; $period++) {
    $cost = $annualCostsBeforeSbc[$period]
    $revenue = [decimal]$inputs['Revenue'][$period]
    $platformIncome = $revenue - [decimal]$cost.CostOfRevenue - [decimal]$cost.RAndD -
        [decimal]$inputs['DepreciationAndAmortization'][$period]
    $unallocated = -[decimal]$cost.Sales - [decimal]$cost.Admin - [decimal]$inputs['StockCompensationExpense'][$period]
    if ($platformIncome + $unallocated -ne [decimal]$inputs['OperatingIncome'][$period]) {
        throw 'Annual segment allocation does not reconcile to operating income.'
    }
    [pscustomobject]@{ FiscalYear = 2025 - $period; PlatformRevenue = $revenue; PlatformSegmentIncome = $platformIncome; UnallocatedOperatingCosts = $unallocated }
}
$annualSegmentRows | Format-Table -AutoSize

if ($platformSegmentLossNineMonths2026 + $foundrySegmentLoss + $segmentEliminations -ne $consolidatedSegmentLoss -or
    $consolidatedSegmentLoss - $unallocatedSales - $unallocatedAdmin - [decimal]$inputs['StockCompensationExpense'][3] -ne [decimal]$inputs['OperatingIncome'][3]) {
    throw 'Interim segment allocation does not reconcile to operating income.'
}
$ttmRevenue = Get-TrailingValue $inputs['Revenue']
$ttmCost = Get-TrailingValue $inputs['CostOfRevenueBeforeDA']
$ttmPlatformRevenue = $platformRevenueNineMonths2026 + [decimal]$inputs['Revenue'][0] - [decimal]$inputs['Revenue'][4]
$ttmPlatformOperatingIncome = $annualSegmentRows[0].PlatformSegmentIncome + $platformSegmentLossNineMonths2026 - $platformSegmentLossNineMonths2025
$ttmUnallocated = (Get-TrailingValue $inputs['OperatingIncome']) - $ttmPlatformOperatingIncome - $foundrySegmentLoss - $segmentEliminations
$foundryRevenue = $foundryRevenueExternal + $foundryRevenueInternal
[pscustomobject][ordered]@{
    TTMPlatformRevenue = $ttmPlatformRevenue
    TTMPlatformSegmentIncome = $ttmPlatformOperatingIncome
    TTMUnallocatedOperatingCosts = $ttmUnallocated
    TTMRevenueLessCostOfRevenueBeforeDApct = 100 * ($ttmRevenue - $ttmCost) / $ttmRevenue
    FY25RevenueLessCostOfRevenueBeforeDApct = 100 * (1 - [decimal]$inputs['CostOfRevenueBeforeDA'][0] / [decimal]$inputs['Revenue'][0])
    FY24RevenueLessCostOfRevenueBeforeDApct = 100 * (1 - [decimal]$inputs['CostOfRevenueBeforeDA'][1] / [decimal]$inputs['Revenue'][1])
    FY23RevenueLessCostOfRevenueBeforeDApct = 100 * (1 - [decimal]$inputs['CostOfRevenueBeforeDA'][2] / [decimal]$inputs['Revenue'][2])
    FoundryRevenueLessCostOfRevenueBeforeDaAndSbcPct = 100 * ($foundryRevenue - $foundryCostBeforeSbc) / $foundryRevenue
    FY25ScopeAdjustedRevenueGrowthPct = 100 * ($proFormaRev2025 / $proFormaRev2024 - 1)
    NineMonths26AcquisitionsProFormaGrowthPct = 100 * ($proForma26Acq9M2026 / $proForma26Acq9M2025 - 1)
    Q326AcquisitionsProFormaGrowthPct = 100 * ($proForma26AcqQ32026 / $proForma26AcqQ32025 - 1)
    ChicagoShareOfPlatformRevenue9M2026Pct = 100 * $universityChicagoRevenue9M2026 / $platformRevenueNineMonths2026
    ChicagoShareOfPlatformRevenueQ32026Pct = 100 * $universityChicagoRevenueQ32026 / $platformRevenueQ32026
    FederalQuantumSpending2023To2019 = $federalQuantumSpending2023 / $federalQuantumSpending2019
    TTMOperatingIncomeToStatedInterestExpense = (Get-TrailingValue $inputs['OperatingIncome']) / (Get-TrailingValue $inputs['SeparatelyReportedInterestExpense'])
} | Format-List
