# Oracle historical baseline. USD and shares in millions unless the inputs say otherwise.
# FY26 10-K, Item 8 financial statements and Notes 6, 10 and 13.
# FY27 Q1 10-Q, Part I Item 1 statements and Notes 1, 6, 7, 10 and 11.
# FY24 10-K, Item 8 and Note 2. FY25 10-K, cash flow statement.
# 2026 proxy, voting rights. November 2026 8-K and final offering supplements.
$ErrorActionPreference = 'Stop'
$data = [ordered]@{
    # Order in each row: FY26, FY25, FY24, August 2026 quarter, August 2025 quarter, FY23, FY22.
    Revenue              = @(67357, 57399, 52961, 19345, 14926, 49954, 42440)
    OperatingIncome      = @(20606, 17678, 15353, 6728, 4277, 13093, 10926)
    NetIncome            = @(17087, 12443, 10467, 4760, 2927, 8503, 6717)
    PreferredDividends   = @(103, 0, 0, 81, 0, 0, 0)
    Depreciation         = @(7623, 3867, 3129, 3156, 1351, 2526, 1972)
    IntangibleAmort      = @(1671, 2307, 3010, 202, 420, 3582, 1150)
    Capex                = @(55663, 21215, 6866, 28499, 8502, 8695, 4511)
    StockComp            = @(4811, 4674, 3974, 1127, 1124, 3547, 2613)
    ResearchExpense      = @(10272, 9860, 8915, 2401, 2491, 8623, 7219)
    ReceivablesCash      = @(-2190, -653, -965, -1009, -245, -151, -874)
    PrepaidsOtherCash    = @(2179, 266, 542, 114, 59, 317, 11)
    PayablesOtherCash    = @(-240, -608, -594, -1076, -334, -281, -733)
    TaxPayablesCash      = @(-256, -659, -127, 546, -391, -153, -398)
    FinancingPrepayments = @(4592, 0, 0, 11363, 0, 0, 0)
    OtherDefRevenueCash  = @(50, 154, 656, 3997, 2550, 781, 7)
    OperatingCashFlow    = @(31977, 20821, 18673, 23103, 8140, 17165, 9539)
    InvestmentAcqCash    = @(2039, 1272, 1066, 306, 471, 28902, 10420)
    InvestingProceeds    = @(5848, 776, 572, 225, 255, 1113, 26151)
    Interest             = @(4599, 3578, 3514, 1428, 923, 3505, 2755)
    RestructuringOther   = @(1838, 374, 718, 94, 415, 680, 4904)
    IncomeTaxes          = @(2467, 1717, 1274, 847, 500, 623, 932)
    PreTaxIncome         = @(19554, 14160, 11741, 5607, 3427, 9126, 7649)
}
$segmentRevenue26 = @(58530, 3084, 5743)
$segmentRevenue25 = @(49230, 2936, 5233)
$segmentMargin26 = @(34468, 2017, 1533)
$segmentMargin25 = @(30930, 1918, 993)
$segmentNames = @('Cloud and software', 'Hardware', 'Services')
# Single fiscal-year reporting amounts. Quarterly cloud amounts use the same categories.
$cloudRows = [ordered]@{
    Infrastructure = @(18101, 10234, 6840, 7388, 3347)
    Applications   = @(15888, 14272, 12934, 4219, 3839)
    TotalCloud     = @(33989, 24506, 19774, 11607, 7186)
    Software       = @(24541, 24724, 24690, 5550, 5721)
}
$yearEndDebt = @(129541, 92568, 86869, 90481)
$yearEndEquity = @(43056, 20969, 9239, 1556)
$yearEndCashSecurities = @(31894, 11203, 10661, 10187)
$roicTaxRate = [decimal]0.21
$buybackSpend = @(93, 600, 1200)
$buybackShares = @(0.4, 3.9, 10.6)
$commonFY24 = [decimal]2755
$commonFY26 = [decimal]2880
$quarterBasicWeighted = [decimal]2966
$quarterDilutedWeighted = [decimal]3000
$augBasic = [decimal]3023726695
$sepBasic = [decimal]3031501149
$novIssueShares = [decimal]86206897
$preferredShares = [decimal]50000
$preferredMinRatio = [decimal]499.8126
$preferredMaxRatio = [decimal]624.7657
$augCurrentDebt = [decimal]7625
$augNonCurrentDebt = [decimal]117712
$augCurrentLiabilities = [decimal]47514
$augNonCurrentLiabilities = [decimal]188549
$augCashSecurities = [decimal]37077
$augOperatingLeases = [decimal]34621
$augFinanceLeases = [decimal]9185
$novBondPrincipal = @(2000, 1750, 2250, 2500, 1500)
$novBondCoupon = @(0.0700, 0.0745, 0.0785, 0.0800, 0.0865)
# USD millions. After underwriting discounts and before other offering expenses.
$novEquityProceeds = [decimal]9878.500051
$novDebtProceeds = [decimal]9957.3225
$cashCapexShortTermFinancingFY26 = [decimal]3345
$cashCapexShortTermFinancingQ126 = [decimal]1958
$cashCapexShortTermFinancingQ127 = [decimal]-830
$augRpo = [decimal]664000
$rpoTiming = @(0.13, 0.37, 0.34, 0.16)
$rpoPeriods = @('Months 1-12', 'Months 13-36', 'Months 37-60', 'After month 60')
$ampereProceeds = [decimal]4300
$ampereGain = [decimal]2700

$discountFactor = [decimal]1
for ($i = 0; $i -lt 2; $i++) {
    $discountFactor *= [decimal]1.10
}
if ([decimal]121 / $discountFactor -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
'Decimal check passed. 121 discounted twice at 10% = 100.'

$periods = @('TTM', 'FY26', 'FY25', 'FY24', 'Aug26Q', 'Aug25Q', 'FY23', 'FY22')
$baseline = foreach ($i in 0..7) {
    $row = [ordered]@{ Period = $periods[$i] }
    foreach ($key in $data.Keys) {
        $values = $data[$key]
        if ($i -eq 0) {
            $row[$key] = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
        } else {
            $row[$key] = [decimal]$values[$i - 1]
        }
    }

    $regularWorkingCapitalCash = $row.ReceivablesCash + $row.PrepaidsOtherCash +
        $row.PayablesOtherCash + $row.OtherDefRevenueCash
    $row['NetIncomeCommon'] = $row.NetIncome - $row.PreferredDividends
    $row['DA'] = $row.Depreciation + $row.IntangibleAmort
    $row['CoreWorkingCapitalInvestment'] = -$regularWorkingCapitalCash
    $row['ReportedWorkingCapitalInvestment'] = -($regularWorkingCapitalCash +
        $row.TaxPayablesCash + $row.FinancingPrepayments)
    $row['CashFlowAfterCapex'] = $row.OperatingCashFlow - $row.Capex
    $row['CashFlowAfterCapexExPrepayments'] = $row.CashFlowAfterCapex - $row.FinancingPrepayments
    $row['OperatingMarginPct'] = [decimal]100 * $row.OperatingIncome / $row.Revenue
    $row['EbitGrossInterestCoverage'] = $row.OperatingIncome / $row.Interest
    $row['EbitdaGrossInterestCoverage'] = ($row.OperatingIncome + $row.DA) / $row.Interest
    $row['EffectiveTaxRatePct'] = [decimal]100 * $row.IncomeTaxes / $row.PreTaxIncome
    [pscustomobject]$row
}
$baseline | Format-Table Period, Revenue, OperatingIncome, NetIncome, NetIncomeCommon, Depreciation, IntangibleAmort, DA, Capex, StockComp, ResearchExpense, InvestmentAcqCash, InvestingProceeds -AutoSize
$baseline | Format-Table Period, CoreWorkingCapitalInvestment, ReportedWorkingCapitalInvestment, FinancingPrepayments, OperatingCashFlow, CashFlowAfterCapex, CashFlowAfterCapexExPrepayments -AutoSize
$baseline | Format-Table Period, Interest, RestructuringOther, OperatingMarginPct, EbitGrossInterestCoverage, EbitdaGrossInterestCoverage, EffectiveTaxRatePct -AutoSize

$investedCapital = foreach ($i in 0..3) {
    [decimal]$yearEndDebt[$i] + [decimal]$yearEndEquity[$i] - [decimal]$yearEndCashSecurities[$i]
}
$capitalReturns = foreach ($i in 0..2) {
    $averageCapital = ($investedCapital[$i] + $investedCapital[$i + 1]) / [decimal]2
    $operatingIncome = [decimal]$data.OperatingIncome[$i]
    [pscustomobject]@{
        FiscalYear              = 2026 - $i
        InvestedCapitalEnd      = $investedCapital[$i]
        InvestedCapitalStart    = $investedCapital[$i + 1]
        NopatAtConstantTax      = $operatingIncome * ([decimal]1 - $roicTaxRate)
        IllustrativeRoicPct     = [decimal]100 * $operatingIncome * ([decimal]1 - $roicTaxRate) / $averageCapital
        ApproxBuybackSharePrice = [decimal]$buybackSpend[$i] / [decimal]$buybackShares[$i]
    }
}
$capitalReturns | Format-Table -AutoSize

$segments = foreach ($i in 0..2) {
    $revenue26 = [decimal]$segmentRevenue26[$i]
    $revenue25 = [decimal]$segmentRevenue25[$i]
    $margin26 = [decimal]$segmentMargin26[$i]
    $margin25 = [decimal]$segmentMargin25[$i]
    [pscustomobject]@{
        Segment      = $segmentNames[$i]
        Revenue26    = $revenue26
        Revenue25    = $revenue25
        DirectCost26 = $revenue26 - $margin26
        DirectCost25 = $revenue25 - $margin25
        Margin26     = $margin26
        Margin25     = $margin25
        MarginPct26  = [decimal]100 * $margin26 / $revenue26
        MarginPct25  = [decimal]100 * $margin25 / $revenue25
    }
}
$segments | Format-Table -AutoSize
$unallocated26 = [decimal]$data.OperatingIncome[0] - [decimal]34468 - [decimal]2017 - [decimal]1533
$cloudChanges = foreach ($key in $cloudRows.Keys) {
    $values = $cloudRows[$key]
    [pscustomobject]@{
        Offering  = $key
        TTM       = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
        FYGrowth  = [decimal]100 * ([decimal]$values[0] / [decimal]$values[1] - [decimal]1)
        QGrowth   = [decimal]100 * ([decimal]$values[3] / [decimal]$values[4] - [decimal]1)
    }
}
$cloudChanges | Format-Table -AutoSize

$novAnnualCoupon = [decimal]0
$novTotalPrincipal = [decimal]0
for ($i = 0; $i -lt $novBondPrincipal.Count; $i++) {
    $novAnnualCoupon += [decimal]$novBondPrincipal[$i] * [decimal]$novBondCoupon[$i]
    $novTotalPrincipal += [decimal]$novBondPrincipal[$i]
}
$augDebt = $augNonCurrentDebt + $augCurrentDebt
$augNetDebt = $augDebt - $augCashSecurities
$latestCommon = $sepBasic + $novIssueShares
$approxDiluted = $latestCommon + ($quarterDilutedWeighted - $quarterBasicWeighted) * [decimal]1000000
$prefMin = $preferredShares * $preferredMinRatio
$prefMax = $preferredShares * $preferredMaxRatio
$quarterOutlay26 = [decimal]$data.Capex[4] - $cashCapexShortTermFinancingQ126 - [decimal]$data.FinancingPrepayments[4]
$quarterOutlay27 = [decimal]$data.Capex[3] - $cashCapexShortTermFinancingQ127 - [decimal]$data.FinancingPrepayments[3]
$yearOutlay26 = [decimal]$data.Capex[0] - $cashCapexShortTermFinancingFY26 - [decimal]$data.FinancingPrepayments[0]

[pscustomobject]@{
    UnallocatedFY26                   = $unallocated26
    BasicProFormaAugustPlusNovember   = $augBasic + $novIssueShares
    BasicProFormaSeptemberPlusNovember = $latestCommon
    DilutedProxyExPreferred           = $approxDiluted
    PreferredConversionMin            = $prefMin
    PreferredConversionMax            = $prefMax
    DilutedProxyAsConvertedMin        = $approxDiluted + $prefMin
    DilutedProxyAsConvertedMax        = $approxDiluted + $prefMax
    FY24toFY26CommonShareGrowthPct     = [decimal]100 * ($commonFY26 / $commonFY24 - [decimal]1)
    AugustBorrowings                 = $augDebt
    AugustTotalLiabilities           = $augCurrentLiabilities + $augNonCurrentLiabilities
    AugustNetBorrowings              = $augNetDebt
    AugustNetBorrowingsPlusFinLeases = $augNetDebt + $augFinanceLeases
    AugustNetBorrowingsPlusAllLeases = $augNetDebt + $augFinanceLeases + $augOperatingLeases
    NovemberNewAnnualCoupon         = $novAnnualCoupon
    NovemberWeightedCouponPct       = [decimal]100 * $novAnnualCoupon / $novTotalPrincipal
    StaticCashAfterBothRaises       = $augCashSecurities + $novEquityProceeds + $novDebtProceeds
    StaticBorrowingsAfterNewNotes   = $augDebt + $novTotalPrincipal
    StaticNetBorrowingsAfterRaises  = $augDebt + $novTotalPrincipal - $augCashSecurities - $novEquityProceeds - $novDebtProceeds
    FY26NetCashOutlay               = $yearOutlay26
    Q1FY27NetCashOutlay             = $quarterOutlay27
    TTMNetCashOutlay                = $yearOutlay26 + $quarterOutlay27 - $quarterOutlay26
    AmpereImpliedBookBasis          = $ampereProceeds - $ampereGain
    AmpereProceedsToBookBasis       = $ampereProceeds / ($ampereProceeds - $ampereGain)
} | Format-List

for ($i = 0; $i -lt $rpoTiming.Count; $i++) {
    '{0} RPO at disclosed recognition shares: {1} USDm' -f $rpoPeriods[$i], ($augRpo * [decimal]$rpoTiming[$i])
}
