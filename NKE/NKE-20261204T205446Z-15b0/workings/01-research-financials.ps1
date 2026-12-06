$ErrorActionPreference = 'Stop'

# USD millions except share counts and per-share data. Annual inputs are from
# NIKE's FY2026 and FY2023 Forms 10-K, Item 8 statements of income and cash flows.
# Quarterly inputs are from the August 2026 10-Q, Item 1, pp. 1 and 4.
# Interest income is from FY2026 10-K Note 4 and August 2026 10-Q Note 3.
# Cash-flow working-capital components retain their filed cash-flow signs.
$lineNames = @('Revenue', 'GrossProfit', 'SellingAndAdmin', 'PretaxIncome', 'NetIncome', 'NetInterestExpense', 'InvestmentInterestIncome', 'DA', 'SBC', 'ReceivablesCF', 'InventoryCF', 'OtherAssetsCF', 'LiabilitiesCF', 'CFO', 'CashCapex', 'OtherInvestingCF', 'CashBuybacks', 'CashDividends')
$filed = [ordered]@{
    FY2026 = @(46398, 19911, 16114, 3900, 3108, -50, 278, 747, 715, -1207, -31, 519, -959, 2868, 684, -65, 146, 2407)
    FY2025 = @(46309, 19790, 16088, 3885, 3219, -107, 404, 775, 709, -257, 120, -224, -426, 3698, 430, 8, 2985, 2300)
    FY2024 = @(51362, 22887, 16576, 6700, 5700, -161, 430, 796, 804, -329, 908, -260, 397, 7429, 812, -15, 4250, 2169)
    Q1FY2027 = @(11213, 4798, 3910, 921, 712, -14, 71, 193, 158, 695, -312, -10, -1219, 135, 199, 0, 0, 610)
    Q1FY2026 = @(11720, 4943, 4016, 922, 727, -18, 83, 190, 185, -215, -610, -165, 93, 222, 207, 0, 126, 591)
    FY2023 = @(51217, 22292, 16377, 6201, 5070, -6, $null, $null, 755, 489, -133, -644, -225, 5841, 969, 52, 5480, 2012)
    FY2022 = @(46710, 21479, 14804, 6651, 6046, 205, $null, $null, 638, -504, -1676, -845, 1365, 5188, 758, -19, 4014, 1837)
    FY2021 = @(44538, 19962, 13025, 6661, 5727, 262, $null, $null, 611, -1606, 507, -182, 1326, 6657, 695, 171, 608, 1638)
    # FY2021 10-K, statements of income and cash flows, pp. 57 and 60.
    FY2020 = @(37403, 16241, 13126, 2887, 2539, 89, $null, $null, 429, 1239, -1854, -654, 24, 2485, 1086, 31, 3067, 1452)
    FY2019 = @(39117, 17474, 12702, 4801, 4029, 49, $null, $null, 325, -270, -490, -203, 1525, 5903, 1119, 5, 4286, 1332)
}
$historicalDepreciation = [ordered]@{ FY2023 = 703; FY2022 = 717; FY2021 = 744; FY2020 = 721; FY2019 = 705 }
$historicalAmortizationImpairmentOther = [ordered]@{ FY2023 = 156; FY2022 = 123; FY2021 = 53; FY2020 = 398; FY2019 = 15 }
$annualCashInterest = [ordered]@{ FY2026 = 323; FY2025 = 389; FY2024 = 381 }
$annualDilutedShares = [ordered]@{ FY2026 = [decimal]1481.0; FY2025 = [decimal]1487.6; FY2024 = [decimal]1529.7 }

# FY2026 Form 10-K Items 7 and 8, including Notes 1, 7, 15 and 18.
$severanceFY26 = [decimal]385
$restructuringFY24 = [decimal]443
$tariffRecoveryFY26 = [decimal]986
$tariffRecoveryNorthAmerica = [decimal]965
$tariffRecoveryConverse = [decimal]21
$taxBenefitFY25 = [decimal]133
# August 2026 Form 10-Q, cover, balance sheet, Note 6 and MD&A Capital Resources.
$cash = [decimal]6903
$shortTermInvestments = [decimal]1465
$currentDebt = [decimal]2000
$noncurrentDebt = [decimal]5893
$currentLeaseLiabilities = [decimal]473
$noncurrentLeaseLiabilities = [decimal]2706
$committedUndrawn = [decimal]3000
$classA = [decimal]281387752
$classB = [decimal]1203921077
$latestQuarterBasicShares = [decimal]1483.6
$latestQuarterDilutedShares = [decimal]1484.2
# FY2026, FY2025 and FY2024 Forms 10-K, MD&A Financing Activities.
$buybackAveragePrices = [ordered]@{ FY2026 = [decimal]67.63; FY2025 = [decimal]78.50; FY2024 = [decimal]102.72 }

# Revenue for FY26 and FY25, FY26 gross profit, selling and admin, and filed EBIT.
$segmentInputs = [ordered]@{
    'North America' = @(20511, 19572, 9351, 3989, 5376)
    'EMEA' = @(12572, 12257, 5259, 2841, 2417)
    'Greater China' = @(5847, 6586, 2670, 1448, 1278)
    'APLA' = @(6243, 6251, 2624, 1244, 1387)
    'Global Brand Divisions' = @(49, 48, -604, 4003, -4603)
    'Converse' = @(1174, 1692, 514, 497, 18)
    'Corporate' = @(2, -97, 97, 2092, -2023)
}

if (([decimal]0.1 * [decimal]0.1) -ne [decimal]0.01) {
    throw 'Decimal arithmetic check failed.'
}

$periods = [ordered]@{}
foreach ($period in $filed.Keys) {
    $periods[$period] = [ordered]@{}
    for ($i = 0; $i -lt $lineNames.Count; $i++) {
        $value = $filed[$period][$i]
        $periods[$period][$lineNames[$i]] = $null
        if ($null -ne $value) {
            $periods[$period][$lineNames[$i]] = [decimal]$value
        }
    }
}

$periods['LTM'] = [ordered]@{}
foreach ($line in $lineNames) {
    $periods.LTM[$line] = $periods.FY2026[$line] + $periods.Q1FY2027[$line] - $periods.Q1FY2026[$line]
}

$baseline = foreach ($period in @('LTM', 'FY2026', 'FY2025', 'FY2024', 'Q1FY2027', 'Q1FY2026', 'FY2023', 'FY2022', 'FY2021', 'FY2020', 'FY2019')) {
    $values = $periods[$period]
    $operatingIncome = $values.GrossProfit - $values.SellingAndAdmin
    $interestExpenseProxy = $null
    $interestCoverage = $null
    if ($null -ne $values.InvestmentInterestIncome) {
        $interestExpenseProxy = $values.NetInterestExpense + $values.InvestmentInterestIncome
        $interestCoverage = [decimal]::Round($operatingIncome / $interestExpenseProxy, 2)
    }
    $workingCapitalInvestment = -($values.ReceivablesCF + $values.InventoryCF + $values.OtherAssetsCF + $values.LiabilitiesCF)
    $cfoLessCapex = $values.CFO - $values.CashCapex
    [pscustomobject]@{
        Period                    = $period
        Revenue                   = $values.Revenue
        GrossProfit               = $values.GrossProfit
        GrossMarginPct            = [decimal]::Round(100 * $values.GrossProfit / $values.Revenue, 2)
        SellingAndAdmin           = $values.SellingAndAdmin
        OperatingIncome           = $operatingIncome
        OperatingMarginPct        = [decimal]::Round(100 * $operatingIncome / $values.Revenue, 2)
        NikeReportedEBIT          = $values.PretaxIncome + $values.NetInterestExpense
        NetIncome                 = $values.NetIncome
        DA                        = $values.DA
        HistoricalDepreciation    = $historicalDepreciation[$period]
        HistoricalAmortImpOther   = $historicalAmortizationImpairmentOther[$period]
        SBC                       = $values.SBC
        ReceivablesCF             = $values.ReceivablesCF
        InventoryCF               = $values.InventoryCF
        OtherAssetsCF             = $values.OtherAssetsCF
        LiabilitiesCF             = $values.LiabilitiesCF
        WorkingCapitalInvestment  = $workingCapitalInvestment
        CFO                       = $values.CFO
        CashCapex                 = $values.CashCapex
        CFOLessCapex              = $cfoLessCapex
        CFOLessCapexAndSBC        = $cfoLessCapex - $values.SBC
        OtherInvestingCF          = $values.OtherInvestingCF
        CashBuybacks              = $values.CashBuybacks
        CashDividends             = $values.CashDividends
        CashInterest              = $annualCashInterest[$period]
        NetInterestExpense        = $values.NetInterestExpense
        InvestmentInterestIncome  = $values.InvestmentInterestIncome
        InterestExpenseProxy      = $interestExpenseProxy
        OperatingInterestCoverage = $interestCoverage
    }
}
$baseline | Format-List

$segmentRows = foreach ($segment in $segmentInputs.Keys) {
    $x = $segmentInputs[$segment]
    [pscustomobject]@{
        Segment = $segment
        RevenueFY26 = [decimal]$x[0]
        RevenueFY25 = [decimal]$x[1]
        OperatingIncomeFY26 = [decimal]$x[2] - [decimal]$x[3]
        FiledEBITFY26 = [decimal]$x[4]
    }
}
$segmentRows | Format-Table -AutoSize
$segmentOperatingIncome = [decimal]0
$segmentEBIT = [decimal]0
$segmentRevenueFY26 = [decimal]0
$segmentRevenueFY25 = [decimal]0
foreach ($row in $segmentRows) {
    $segmentOperatingIncome += $row.OperatingIncomeFY26
    $segmentEBIT += $row.FiledEBITFY26
    $segmentRevenueFY26 += $row.RevenueFY26
    $segmentRevenueFY25 += $row.RevenueFY25
}
$fy26 = $baseline | Where-Object Period -eq 'FY2026'
$ltm = $baseline | Where-Object Period -eq 'LTM'
if ($segmentOperatingIncome -ne $fy26.OperatingIncome) { throw 'Segment operating income does not reconcile.' }
if ($segmentEBIT -ne $fy26.NikeReportedEBIT) { throw 'Segment EBIT does not reconcile.' }
if ($segmentRevenueFY26 -ne $fy26.Revenue -or $segmentRevenueFY25 -ne $periods.FY2025.Revenue) {
    throw 'Segment revenue does not reconcile.'
}

[pscustomobject]@{
    SegmentOperatingIncomeSum = $segmentOperatingIncome
    NorthAmericaEBITLessTariffRecovery = [decimal]$segmentInputs['North America'][4] - $tariffRecoveryNorthAmerica
    ConverseEBITLessTariffRecovery = [decimal]$segmentInputs['Converse'][4] - $tariffRecoveryConverse
    FY26OperatingIncomePlusSeverance = $fy26.OperatingIncome + $severanceFY26
    FY26OperatingIncomePlusSeveranceLessRecovery = $fy26.OperatingIncome + $severanceFY26 - $tariffRecoveryFY26
    LTMOperatingIncomePlusSeverance = $ltm.OperatingIncome + $severanceFY26
    LTMOperatingIncomePlusSeveranceLessRecovery = $ltm.OperatingIncome + $severanceFY26 - $tariffRecoveryFY26
    FY24OperatingIncomePlusRestructuring = ($periods.FY2024.GrossProfit - $periods.FY2024.SellingAndAdmin) + $restructuringFY24
    FY25NetIncomeLessOneTimeTaxBenefit = $periods.FY2025.NetIncome - $taxBenefitFY25
    FY25EffectiveTaxRateExcludingOneTimeBenefit = [decimal]::Round(100 * ($periods.FY2025.PretaxIncome - $periods.FY2025.NetIncome + $taxBenefitFY25) / $periods.FY2025.PretaxIncome, 2)
    CashPlusShortTermInvestments = $cash + $shortTermInvestments
    DebtCarryingValue = $currentDebt + $noncurrentDebt
    NetCashExcludingLeaseLiabilities = $cash + $shortTermInvestments - $currentDebt - $noncurrentDebt
    OperatingLeaseLiabilities = $currentLeaseLiabilities + $noncurrentLeaseLiabilities
    CashInvestmentsAndUndrawnCommittedCredit = $cash + $shortTermInvestments + $committedUndrawn
    BasicSharesInClassBEquivalents = $classA + $classB
    DilutedShareProxyInClassBEquivalents = $classA + $classB + (($latestQuarterDilutedShares - $latestQuarterBasicShares) * [decimal]1000000)
    FY24ToFY26DilutedWeightedAverageSharesDeclinePct = [decimal]::Round(100 * ($annualDilutedShares.FY2024 - $annualDilutedShares.FY2026) / $annualDilutedShares.FY2024, 2)
    LTMCFOLessCapexAfterCashDividends = $ltm.CFOLessCapex - $ltm.CashDividends
} | Format-List
$annualDilutedShares | Format-Table -AutoSize
$buybackAveragePrices | Format-Table -AutoSize
