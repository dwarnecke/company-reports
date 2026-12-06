$ErrorActionPreference = 'Stop'

# USD millions, except share counts in millions and the named PMPM inputs.
# Annual sources: 2025 Form 10-K, Item 8; 2022: 2024 Form 10-K, Item 8.
# Interim source: September 2026 Form 10-Q, Part I Item 1 and Note 10.
$lines = [ordered]@{
    Revenue =                         @(129664, 117761, 106374, 92870, 121670, 97149)
    Premiums =                        @(122825, 112104, 101272, 87712, 115244, 91941)
    RevenueFromServices =             @(5833, 4431, 4033, 4776, 5582, 4334)
    InvestmentIncome =                @(1006, 1226, 1069, 382, 844, 874)
    OperatingIncome =                 @(2704, 2562, 4013, 3800, 3189, 3512)
    Benefits =                        @(110812, 100664, 88394, 75690, 105401, 82091)
    NetIncomeAttributable =           @(1188, 1207, 2489, 2806, 2042, 1984)
    NetIncomeConsolidated =           @(1203, 1214, 2484, 2802, 2038, 1979)
    IncomeStatementDA =               @(698, 839, 779, 709, 480, 534)
    CashFlowDepreciation =            @(773, 908, 850, 749, 540, 587)
    CashFlowAmortization =            @(51, 60, 67, 96, 29, 43)
    StockCompensation =               @(241, 207, 175, 216, 183, 193)
    GrossCapitalExpenditures =        @(546, 575, 1004, 1137, $null, $null)
    NetCapitalExpenditures =          @(523, 568, 794, 1120, 390, 344)
    AcquisitionsNetOfCash =           @(81, 89, 233, 337, 1007, 5)
    DivestitureProceeds =             @(115, 0, 0, 2701, 40, 115)
    ReceivablesCashEffect =           @(-570, -669, -337, -54, 439, 16)
    OtherAssetsCashEffect =           @(-2173, 1003, -1318, -463, -1274, -1374)
    BenefitsPayableCashEffect =       @(-472, 199, 915, 975, 3160, -351)
    OtherLiabilitiesCashEffect =      @(1322, -373, 841, 44, 221, 1317)
    UnearnedRevenueCashEffect =       @(96, -6, -20, 32, -86, 5)
    CashFlowFromOperations =          @(921, 2966, 3981, 4587, 5383, 2573)
    InterestExpense =                @(631, 660, 493, 401, 607, 485)
    NetContractDepositCashFlow =      @(-1076, -1933, 828, 1993, 1787, -1164)
}
$quarterEndBasicShares = [decimal]120.103250
$quarterAverageBasicShares = [decimal]120.094
$quarterAverageDilutedShares = [decimal]121.828
$individualMAPremiumPMPMNow = [decimal]1485
$individualMAPremiumPMPMPrior = [decimal]1443
$individualMAPremiumsNow = [decimal]85746
$individualMAPremiumsPrior = [decimal]67901
$individualMAEndMembersNow = [decimal]6.4569
$individualMAEndMembersPrior = [decimal]5.2373
$dec2025IndividualMA = [decimal]5.2493
$dec2025GroupMA = [decimal]0.5684
$medpac2025MA = [decimal]34.9
$insuranceBenefitRatioNow = [decimal]91.4
$insuranceBenefitRatioPrior = [decimal]89.5
$centerWellIntersegment2025 = [decimal]17657
$centerWellRevenue2025 = [decimal]22473
$centerWellIncome2025 = [decimal]1339
$centerWellRevenue2024 = [decimal]19936
$centerWellIncome2024 = [decimal]1329
$interimMonths = [decimal]9
$ytdGaapPretax = [decimal]2763
$priorYtdGaapPretax = [decimal]2566
$annualGaapPretax = [decimal]1555
$ytdAdjustedPretax = [decimal]2814
$priorYtdAdjustedPretax = [decimal]3437
$annualAdjustedPretax = [decimal]2841
$centerWellYtdRevenue = [decimal]20047
$priorCenterWellYtdRevenue = [decimal]16511
$centerWellYtdIncome = [decimal]998
$priorCenterWellYtdIncome = [decimal]1041
$centerWellYtdPrimaryCare = [decimal]6076
$centerWellYtdPharmacy = [decimal]11076
$centerWellYtdHome = [decimal]2895
$stateSubsidiaryCapital = [decimal]15700
$stateSubsidiaryMinimum = [decimal]8900

function Get-TrailingValue($year, $currentYtd, $priorYtd) {
    if ($null -eq $year -or $null -eq $currentYtd -or $null -eq $priorYtd) {
        return $null
    }
    return [decimal]$year + [decimal]$currentYtd - [decimal]$priorYtd
}

if ((Get-TrailingValue 100 80 75) -ne [decimal]105) {
    throw 'Known trailing-twelve-month calculation failed.'
}
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known decimal addition failed.'
}

$workingCapitalLines = @(
    'ReceivablesCashEffect', 'OtherAssetsCashEffect', 'BenefitsPayableCashEffect',
    'OtherLiabilitiesCashEffect', 'UnearnedRevenueCashEffect'
)
$lines['WorkingCapitalInvestment'] = @(for ($i = 0; $i -lt 6; $i++) {
    $cashEffect = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $cashEffect += [decimal]$lines[$line][$i]
    }
    -$cashEffect
})
$lines['CashFlowDA'] = @(for ($i = 0; $i -lt 6; $i++) {
    [decimal]$lines['CashFlowDepreciation'][$i] + [decimal]$lines['CashFlowAmortization'][$i]
})

$results = foreach ($line in $lines.GetEnumerator()) {
    $data = $line.Value
    [pscustomobject]@{
        Line = $line.Key
        TTM = Get-TrailingValue $data[0] $data[4] $data[5]
        FY2025 = $data[0]
        FY2024 = $data[1]
        FY2023 = $data[2]
        FY2022 = $data[3]
        YTD2026 = $data[4]
        YTD2025 = $data[5]
    }
}
$results | Format-Table -AutoSize

$ttmRevenue = ($results | Where-Object Line -eq 'Revenue').TTM
$ttmOperatingIncome = ($results | Where-Object Line -eq 'OperatingIncome').TTM
$ttmOperatingCash = ($results | Where-Object Line -eq 'CashFlowFromOperations').TTM
$ttmNetCapex = ($results | Where-Object Line -eq 'NetCapitalExpenditures').TTM
[pscustomobject]@{
    TTMOperatingMarginPct = 100 * $ttmOperatingIncome / $ttmRevenue
    TTMOperatingCashLessNetCapex = $ttmOperatingCash - $ttmNetCapex
    TTMGaapPretax = Get-TrailingValue $annualGaapPretax $ytdGaapPretax $priorYtdGaapPretax
    TTMCompanyAdjustedPretax = Get-TrailingValue $annualAdjustedPretax $ytdAdjustedPretax $priorYtdAdjustedPretax
    DilutedShareProxyMillions = $quarterEndBasicShares + $quarterAverageDilutedShares - $quarterAverageBasicShares
    IndividualMAPremiumPMPMGrowthPct = 100 * ($individualMAPremiumPMPMNow / $individualMAPremiumPMPMPrior - 1)
    IndividualMAPremiumGrowthPct = 100 * ($individualMAPremiumsNow / $individualMAPremiumsPrior - 1)
    IndividualMAEndMemberGrowthPct = 100 * ($individualMAEndMembersNow / $individualMAEndMembersPrior - 1)
    ApproximateCurrentAverageIndividualMAMembersMillions = $individualMAPremiumsNow / $individualMAPremiumPMPMNow / $interimMonths
    ApproximatePriorAverageIndividualMAMembersMillions = $individualMAPremiumsPrior / $individualMAPremiumPMPMPrior / $interimMonths
    Approximate2025MAMarketSharePct = 100 * ($dec2025IndividualMA + $dec2025GroupMA) / $medpac2025MA
    InsuranceBenefitRatioChangePoints = $insuranceBenefitRatioNow - $insuranceBenefitRatioPrior
    CenterWellIntersegmentRevenuePct2025 = 100 * $centerWellIntersegment2025 / $centerWellRevenue2025
    CenterWellOperatingMarginPct2025 = 100 * $centerWellIncome2025 / $centerWellRevenue2025
    CenterWellOperatingMarginPct2024 = 100 * $centerWellIncome2024 / $centerWellRevenue2024
    CenterWellYtdRevenueGrowthPct = 100 * ($centerWellYtdRevenue / $priorCenterWellYtdRevenue - 1)
    CenterWellYtdOperatingMarginPct = 100 * $centerWellYtdIncome / $centerWellYtdRevenue
    PriorCenterWellYtdOperatingMarginPct = 100 * $priorCenterWellYtdIncome / $priorCenterWellYtdRevenue
    CenterWellYtdServiceRevenueCheck = $centerWellYtdPrimaryCare + $centerWellYtdPharmacy + $centerWellYtdHome
    StatutoryCapitalExcess = $stateSubsidiaryCapital - $stateSubsidiaryMinimum
} | Format-List
