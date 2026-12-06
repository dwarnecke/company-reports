$ErrorActionPreference = 'Stop'

# Intellia FY 2025 Form 10-K, F-4, F-6 and Note 16. Q3 2026 Form
# 10-Q, pp. 3-6 and Notes 7, 9-14. Dollar inputs are filed USD thousands.
# Order: FY 2025, FY 2024, FY 2023, nine months 2026, nine months 2025.
$inputs = [ordered]@{
    Revenue = [decimal[]]@(67671, 57877, 36275, 29870, 44654)
    OperatingIncome = [decimal[]]@(-440990, -534263, -515291, -335617, -342280)
    NetIncome = [decimal[]]@(-412694, -519021, -481192, -330350, -316908)
    ResearchAndDevelopment = [decimal[]]@(388861, 466311, 435069, 246678, 300209)
    GeneralAndAdministrative = [decimal[]]@(119800, 125829, 116497, 118809, 86725)
    NexZExternalDevelopment = [decimal[]]@(90458, 69793, 54454, 59961, 67032)
    LonvoZExternalDevelopment = [decimal[]]@(47748, 42173, 24560, 27927, 37790)
    DepreciationAndAmortization = [decimal[]]@(9767, 10285, 8976, 6207, 7387)
    CapitalExpenditure = [decimal[]]@(1129, 5778, 13985, 2776, 1003)
    StockBasedCompensation = [decimal[]]@(80219, 154273, 134050, 45950, 63480)
    AccountsReceivableCashFlow = [decimal[]]@(-951, 27939, -32688, 1969, -2533)
    PrepaidsCashFlow = [decimal[]]@(-26352, 5184, -27168, -11188, -17662)
    AccountsPayableCashFlow = [decimal[]]@(5987, 6800, 2522, -9167, -972)
    AccruedExpensesCashFlow = [decimal[]]@(-5271, -10383, 6024, -3093, -14298)
    DeferredRevenueCashFlow = [decimal[]]@(-28111, -22076, -2778, -7290, -14131)
    OperatingLeaseRightOfUseCashFlow = [decimal[]]@(33086, 21466, 19011, 28251, 24792)
    OperatingLeaseLiabilityCashFlow = [decimal[]]@(-54951, -17969, -16668, -16896, -50315)
    OtherOperatingAssetsCashFlow = [decimal[]]@(2811, 917, -707, 494, 873)
    CashFromOperations = [decimal[]]@(-394736, -348880, -394086, -285889, -325451)
    AcceleratedLeaseAmortizationAndImpairment = [decimal[]]@(6156, 0, 0, 0, 2521)
    InvestmentFairValueGainLoss = [decimal[]]@(-899, -32565, 0, -10961, 2653)
}

# Each exclusion is signed as it affected reported revenue, in USD thousands.
$identifiedRevenueItems = [decimal[]]@(10800, 21000, -10300, 0, 1800)
$identifiedCashPayments = [decimal[]]@(65000, 0, 0, 14000, 65000)
$septemberCashAndEquivalents = [decimal]156098
$septemberCurrentMarketableSecurities = [decimal]318012
$septemberNoncurrentMarketableSecurities = [decimal]140697
$septemberDebtPrincipal = [decimal]75000
$septemberExitFee = [decimal]3563
$septemberUnamortizedDebtCosts = [decimal]4832
$debtSOFRFloor = [decimal]0.03
$debtInterestMargin = [decimal]0.0615
$septemberRestrictedCash = [decimal]15404
$septemberInvestmentsAndOtherAssets = [decimal]29105
# FY 2025 and FY 2024 Form 10-Ks, consolidated balance sheets.
# Order: September 2026, December 2025, December 2024, December 2023.
$periodEndCash = [decimal[]]@(156098, 155464, 189182, 226748)
$periodEndCurrentSecurities = [decimal[]]@(318012, 294420, 412333, 685475)
$periodEndNoncurrentSecurities = [decimal[]]@(140697, 155250, 260215, 99864)
$septemberCommon = [decimal]140253812
$octoberCommon = [decimal]140358512
$septemberRestrictedStockUnits = [decimal]6298156
$septemberOptions = [decimal]5700490
$octoberFirstGrants = [decimal]44450
$octoberChiefMedicalOfficerUnits = [decimal]199822
$octoberChiefMedicalOfficerOptions = [decimal]275061
$novemberGrants = [decimal]12900
$shelfRestrictedStockUnitComponents = [decimal[]]@(2381923, 1000552, 2915681)
$usTreatedAdultsHAE = [decimal]7500
$prophylaxisFractionHAE = [decimal]0.65
$monthlyAttacksLonvoZ = [decimal]0.26
$monthlyAttacksPlacebo = [decimal]2.10
$pooledLonvoZPatients = [decimal]93
$pooledLonvoZSeriousEvents = [decimal]2

function Get-TrailingTwelveMonths([decimal]$annual, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    $annual + $currentNineMonths - $priorNineMonths
}

if ((Get-TrailingTwelveMonths 12.5 9.5 8.5) -ne [decimal]13.5) {
    throw 'Trailing-period arithmetic check failed.'
}

$inputs['WorkingCapitalInvestment'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['AllOperatingAssetAndLiabilityInvestment'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['CashFromOperationsLessCapex'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['CashFromOperationsExcludingIdentifiedPayments'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['RevenueExcludingIdentifiedItems'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['OperatingIncomeExcludingIdentifiedItems'] = [decimal[]]@(0, 0, 0, 0, 0)
$inputs['OperatingCostsNotAssignedToLeadPrograms'] = [decimal[]]@(0, 0, 0, 0, 0)

for ($period = 0; $period -lt 5; $period++) {
    $inputs.WorkingCapitalInvestment[$period] = -(
        $inputs.AccountsReceivableCashFlow[$period] + $inputs.PrepaidsCashFlow[$period] +
        $inputs.AccountsPayableCashFlow[$period] + $inputs.AccruedExpensesCashFlow[$period] +
        $inputs.DeferredRevenueCashFlow[$period])
    $inputs.AllOperatingAssetAndLiabilityInvestment[$period] = $inputs.WorkingCapitalInvestment[$period] -
        $inputs.OperatingLeaseRightOfUseCashFlow[$period] - $inputs.OperatingLeaseLiabilityCashFlow[$period] -
        $inputs.OtherOperatingAssetsCashFlow[$period]
    $inputs.CashFromOperationsLessCapex[$period] = $inputs.CashFromOperations[$period] - $inputs.CapitalExpenditure[$period]
    $inputs.CashFromOperationsExcludingIdentifiedPayments[$period] = $inputs.CashFromOperations[$period] + $identifiedCashPayments[$period]
    $inputs.RevenueExcludingIdentifiedItems[$period] = $inputs.Revenue[$period] - $identifiedRevenueItems[$period]
    $inputs.OperatingIncomeExcludingIdentifiedItems[$period] = $inputs.OperatingIncome[$period] -
        $identifiedRevenueItems[$period] + $inputs.AcceleratedLeaseAmortizationAndImpairment[$period]
    $inputs.OperatingCostsNotAssignedToLeadPrograms[$period] = $inputs.ResearchAndDevelopment[$period] +
        $inputs.GeneralAndAdministrative[$period] - $inputs.NexZExternalDevelopment[$period] -
        $inputs.LonvoZExternalDevelopment[$period]
    if (($inputs.Revenue[$period] - $inputs.ResearchAndDevelopment[$period] -
            $inputs.GeneralAndAdministrative[$period]) -ne $inputs.OperatingIncome[$period]) {
        throw "Operating income does not reconcile in period index $period."
    }
}

$rows = foreach ($line in $inputs.Keys) {
    $value = $inputs[$line]
    [pscustomobject][ordered]@{
        Line = $line
        TTM = (Get-TrailingTwelveMonths $value[0] $value[3] $value[4]) / 1000
        FY2025 = $value[0] / 1000
        FY2024 = $value[1] / 1000
        FY2023 = $value[2] / 1000
        NineMonths2026 = $value[3] / 1000
        NineMonths2025 = $value[4] / 1000
    }
}

$shelfRestrictedStockUnitTotal = [decimal]0
foreach ($component in $shelfRestrictedStockUnitComponents) {
    $shelfRestrictedStockUnitTotal += $component
}
if ($shelfRestrictedStockUnitTotal -ne $septemberRestrictedStockUnits) {
    throw 'Shelf stock unit components do not reconcile to the quarterly award roll-forward.'
}

$liquidity = $septemberCashAndEquivalents + $septemberCurrentMarketableSecurities + $septemberNoncurrentMarketableSecurities
$disclosedSubsequentUnits = $octoberFirstGrants + $octoberChiefMedicalOfficerUnits + $novemberGrants
$septemberCommonPlusUnits = $septemberCommon + $septemberRestrictedStockUnits
$commonPlusUnitsSettlementProxy = $septemberCommonPlusUnits + $disclosedSubsequentUnits
$commonPlusUnitsNoSettlementProxy = $octoberCommon + $septemberRestrictedStockUnits + $disclosedSubsequentUnits

'Financial flows in USD millions'
$rows | Format-Table -AutoSize

$balanceLabels = @('September 2026', 'December 2025', 'December 2024', 'December 2023')
$balanceRows = for ($dateIndex = 0; $dateIndex -lt $balanceLabels.Count; $dateIndex++) {
    [pscustomobject][ordered]@{
        Date = $balanceLabels[$dateIndex]
        CashAndMarketableSecuritiesUSDm = ($periodEndCash[$dateIndex] + $periodEndCurrentSecurities[$dateIndex] +
            $periodEndNoncurrentSecurities[$dateIndex]) / 1000
    }
}
$balanceRows | Format-Table -AutoSize

[pscustomobject][ordered]@{
    SeptemberCashAndMarketableSecuritiesUSDm = $liquidity / 1000
    SeptemberCashAndMarketableSecuritiesLessPrincipalUSDm = ($liquidity - $septemberDebtPrincipal) / 1000
    SeptemberCashAndMarketableSecuritiesLessPrincipalAndExitFeeUSDm = ($liquidity - $septemberDebtPrincipal - $septemberExitFee) / 1000
    SeptemberDebtCarryingValueUSDm = ($septemberDebtPrincipal + $septemberExitFee - $septemberUnamortizedDebtCosts) / 1000
    MinimumContractualDebtCouponPct = ($debtSOFRFloor + $debtInterestMargin) * 100
    SeptemberRestrictedCashUSDm = $septemberRestrictedCash / 1000
    SeptemberInvestmentsAndOtherAssetsLessRestrictedCashUSDm = ($septemberInvestmentsAndOtherAssets - $septemberRestrictedCash) / 1000
    OctoberChangeInBasicShares = $octoberCommon - $septemberCommon
    SeptemberCommonPlusRestrictedStockUnits = $septemberCommonPlusUnits
    SeptemberGrossCommonPlusAwards = $septemberCommonPlusUnits + $septemberOptions
    DisclosedSubsequentRestrictedStockUnits = $disclosedSubsequentUnits
    CommonPlusUnitsAssumingOctoberShareChangeWasAwardSettlement = $commonPlusUnitsSettlementProxy
    CommonPlusUnitsBeforeAdjustingForOctoberAwardSettlement = $commonPlusUnitsNoSettlementProxy
    GrossCommonPlusAwardsBeforeAdjustingForOctoberAwardSettlement = $commonPlusUnitsNoSettlementProxy + $septemberOptions + $octoberChiefMedicalOfficerOptions
    ApproximateUSTreatedHAEAdultsOnProphylaxis = $usTreatedAdultsHAE * $prophylaxisFractionHAE
    ApproximateUSTreatedHAEAdultsOnDemandOnly = $usTreatedAdultsHAE * (1 - $prophylaxisFractionHAE)
    RoundedHAELOAttackRateRelativeReductionPct = [decimal]::Round((1 - $monthlyAttacksLonvoZ / $monthlyAttacksPlacebo) * 100, 1)
    PooledLonvoZSeriousEventsPer100Patients = [decimal]::Round($pooledLonvoZSeriousEvents / $pooledLonvoZPatients * 100, 2)
} | Format-List
