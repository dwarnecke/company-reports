$ErrorActionPreference = 'Stop'

# Sources: FOUR 2025 Form 10-K, Item 8; Q3 2026 Form 10-Q, Item 1 and MD&A;
# FOUR 2022 Form 10-K, Item 8. USD millions unless marked otherwise.
# Period order is FY2025, FY2024, FY2023, 9M2026, 9M2025, FY2022, FY2021, FY2020.
# Investment inputs are positive for outflows. WC components retain cash-flow signs.
$columns = @('FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025', 'FY2022', 'FY2021', 'FY2020')
$inputs = [ordered]@{
    Revenue                  = [decimal[]]@(4180, 3331, 2565, 3735, 2991, 1993.6, 1367.5, 766.9)
    PaymentsRevenue          = [decimal[]]@(3471, 2990, 2386, 3063, 2552, $null, $null, $null)
    TfsRevenue               = [decimal[]]@(255, 0, 0, 358, 130, $null, $null, $null)
    SubscriptionOtherRevenue = [decimal[]]@(454, 341, 179, 314, 309, $null, $null, $null)
    OperatingIncome          = [decimal[]]@(351, 247, 115, 275, 223, 94.7, -49.2, -57.6)
    NetIncome                = [decimal[]]@(147, 295, 123, 76, 94, 86.7, -74.0, -111.4)
    ParentNetIncome          = [decimal[]]@(119, 230, 86, 75, 79, 75.1, -48.2, -18.4)
    InterestExpense          = [decimal[]]@(190, 62, 32, 208, 129, $null, $null, $null)
    DA                       = [decimal[]]@(432, 297, 215, 403, 298, 149.1, 104.4, 84.2)
    AcquiredIntangibleAmort  = [decimal[]]@(253, 167, 128, 227, 171, $null, $null, $null)
    NetworkFees              = [decimal[]]@(2199, 1976, 1624, 1914, 1620, $null, $null, $null)
    OtherCostsOfSales        = [decimal[]]@(553, 382, 253, 524, 393, $null, $null, $null)
    LeaseEquipmentDeprec     = [decimal[]]@(74, 54, 35, 73, 53, $null, $null, $null)
    SbcCashFlow              = [decimal[]]@(82, 65, 57, 66, 57, 49.6, 40.8, 66.2)
    SbcSegmentGAndA          = [decimal[]]@(85, 68, 59, 67, 58, $null, $null, $null)
    CashFromOperations       = [decimal[]]@(634, 500, 346, 418, 410, 275.4, 3.0, 4.0)
    CashEffectReceivables    = [decimal[]]@(5, -75, -53, -13, -7, 4.1, -120.7, -19.3)
    CashEffectPrepaid        = [decimal[]]@(-5, -2, 0, -2, 1, -1.5, -0.7, -1.8)
    CashEffectInventory      = [decimal[]]@(0, 0, 0, 0, 0, 2.8, 1.8, 1.2)
    CashEffectPayables       = [decimal[]]@(4, 25, 15, -35, 0, 37.3, 56.5, -2.0)
    CashEffectAccruals       = [decimal[]]@(-4, 42, 2, 10, -12, 8.1, 5.1, -5.3)
    CashEffectDeferredRev    = [decimal[]]@(-6, -15, -8, 0, 0, -2.2, 0.7, 1.2)
    CustomerAcquisition      = [decimal[]]@(61, 39, 34, 56, 41, 25.2, 26.2, 19.4)
    PpePurchases             = [decimal[]]@(10, 7, 14, 17, 9, 8.0, 8.2, 4.8)
    EquipmentForLease        = [decimal[]]@(125, 101, 78, 96, 89, 53.8, 45.9, 14.5)
    CapitalizedSoftware      = [decimal[]]@(99, 65, 44, 90, 68, 42.7, 21.0, 9.7)
    NetCashAcquisitions      = [decimal[]]@(2745, 555, 170, -42, 2568, 135.3, 54.5, 49.8)
    StandaloneIntangibleBuy  = [decimal[]]@(0, 0, 2, 0, 0, 0, 0, 0)
    ResidualBuyouts          = [decimal[]]@(27, 16, 9, 4, 20, 275.5, 10.4, 3.9)
    SponsorDepositsNet       = [decimal[]]@(16, 73, 0, 13, 27, 0, 0, 0)
    AcquisitionIntegration   = [decimal[]]@(84, 39, 28.3, 66, 68, 28.2, $null, $null)
    AdjustedEbitda            = [decimal[]]@(970, 678, 459.9, 828, 666, 289.7, $null, $null)
    DispositionProceeds      = [decimal[]]@(24, 0, 0, 0, 0, 0, 0, 0)
    VolumeUsdBillions        = [decimal[]]@(209, 165, 109.034, 178, 150, 71.5877, 46.7, 24.3)
}
$balance = [ordered]@{
    CashExcludingSettlement = [decimal]1242
    SettlementCash          = [decimal]396
    CurrentDebtCarrying     = [decimal]650
    NoncurrentDebtCarrying  = [decimal]4833
    Note2027                = [decimal]633
    TermLoan2032            = [decimal]1990
    Note2032                = [decimal]1650
    EuroNote2033ReportedUsd = [decimal]1266
    TraCurrent              = [decimal]14
    TraNoncurrent           = [decimal]213
    NciEquity               = [decimal]122
    NciMezzanine            = [decimal]5
    ParamountInitialCash    = [decimal]143
    ParamountEarnoutMaximum = [decimal]174
    BamboraSettlementCash   = [decimal]185
}
$shares = [ordered]@{
    CommonOct31         = [decimal]74943944
    CommonSep30         = [decimal]74864056
    QuarterBasic        = [decimal]77512381
    QuarterDiluted      = [decimal]78213540
    SepUnvestedAwards   = [decimal]2897424
    SepPreferred        = [decimal]10253296
    PreferredLowerRate  = [decimal]0.9780
    PreferredUpperRate  = [decimal]1.2224
    PreferredFace       = [decimal]100
    PreferredCoupon     = [decimal]0.06
}
$q3 = [ordered]@{
    CurrentGross         = [decimal]1319
    PriorGross           = [decimal]1177
    CurrentVolume        = [decimal]61
    PriorVolume          = [decimal]55
    CurrentPaymentsGross = [decimal]1073
    PriorPaymentsGross   = [decimal]928
    CurrentNetwork       = [decimal]671
    PriorNetwork         = [decimal]588
    CurrentGrlNF         = [decimal]648
    PriorGrlNF           = [decimal]589
    CurrentGrossProfit   = [decimal]434
    PriorGrossProfit     = [decimal]409
    ReportedBlendedBps   = [decimal]64
}
$other = [ordered]@{
    GlobalBlueProFormaFy2025  = [decimal]4468
    GlobalBlueProFormaFy2024  = [decimal]3857
    # Global Blue FY2025 Form 20-F, Item 5. Same-currency revenue per 100 of sales.
    GlobalBlueTfsRevenue2025EurM = [decimal]384.5
    GlobalBlueTfsRevenue2024EurM = [decimal]311.7
    GlobalBlueStoreSales2025EurM = [decimal]24100
    GlobalBlueStoreSales2024EurM = [decimal]19600
    Q4_2025OperatingCash      = [decimal]224
    Q4_2025Capex              = [decimal]68
    Q1_2026OperatingCash      = [decimal]134
    Q1_2026Capex              = [decimal]68
    Q2_2026OperatingCash      = [decimal]63
    Q2_2026Capex              = [decimal]72
    Q3_2026OperatingCash      = [decimal]221
    Q3_2026Capex              = [decimal]63
    AdjustedFcfs              = [decimal[]]@(171, 88, 21, 200)
}

function Get-Ltm([decimal]$FullYear, [decimal]$NewNineMonths, [decimal]$OldNineMonths) {
    return $FullYear + $NewNineMonths - $OldNineMonths
}
if ((Get-Ltm 100 90 75) -ne [decimal]115) {
    throw 'Known trailing period check failed.'
}

$periods = for ($i = 0; $i -lt $columns.Count; $i++) {
    $row = [ordered]@{ Period = $columns[$i] }
    foreach ($line in $inputs.Keys) {
        $row[$line] = $inputs[$line][$i]
    }
    [pscustomobject]$row
}
$ltm = [ordered]@{ Period = 'LTM Sep-2026' }
foreach ($line in $inputs.Keys) {
    $ltm[$line] = Get-Ltm $inputs[$line][0] $inputs[$line][3] $inputs[$line][4]
}
$periods = @([pscustomobject]$ltm) + $periods
foreach ($period in $periods) {
    $cashCapex = $period.PpePurchases + $period.EquipmentForLease + $period.CapitalizedSoftware
    $wcInvestment = -($period.CashEffectReceivables + $period.CashEffectPrepaid +
        $period.CashEffectInventory + $period.CashEffectPayables + $period.CashEffectAccruals +
        $period.CashEffectDeferredRev)
    [pscustomobject][ordered]@{
        Period                      = $period.Period
        Revenue                     = $period.Revenue
        OperatingIncome             = $period.OperatingIncome
        NetIncome                   = $period.NetIncome
        ParentNetIncome             = $period.ParentNetIncome
        DA                          = $period.DA
        SbcCashFlow                 = $period.SbcCashFlow
        CashFromOperations          = $period.CashFromOperations
        CoreWorkingCapitalInvestment = $wcInvestment
        CustomerAcquisition         = $period.CustomerAcquisition
        PpePurchases                = $period.PpePurchases
        EquipmentForLease           = $period.EquipmentForLease
        CapitalizedSoftware         = $period.CapitalizedSoftware
        CashCapex                   = $cashCapex
        NetCashAcquisitions         = $period.NetCashAcquisitions
        ResidualBuyouts             = $period.ResidualBuyouts
        SponsorDepositsNet          = $period.SponsorDepositsNet
        CashFromOperationsLessCapex = $period.CashFromOperations - $cashCapex
        StandaloneIntangibleBuy     = $period.StandaloneIntangibleBuy
        DispositionProceeds         = $period.DispositionProceeds
        VolumeUsdBillions           = $period.VolumeUsdBillions
    } | Format-List

    if ($period.PaymentsRevenue -gt 0) {
        $netRevenue = $period.Revenue - $period.NetworkFees
        $grossProfit = $netRevenue - $period.OtherCostsOfSales - $period.LeaseEquipmentDeprec
        [pscustomobject][ordered]@{
            PaymentsRevenue             = $period.PaymentsRevenue
            PaymentsLessNetwork         = $period.PaymentsRevenue - $period.NetworkFees
            TaxFreeShopping             = $period.TfsRevenue
            SubscriptionAndOther        = $period.SubscriptionOtherRevenue
            NetworkFees                 = $period.NetworkFees
            RevenueLessNetwork          = $netRevenue
            GrossProfit                 = $grossProfit
            OperatingMarginOnNetPct     = $period.OperatingIncome / $netRevenue * 100
            GrossProfitOnNetPct         = $grossProfit / $netRevenue * 100
            AcquiredIntangibleAmort     = $period.AcquiredIntangibleAmort
            InterestExpense             = $period.InterestExpense
            AcquisitionIntegration      = $period.AcquisitionIntegration
            AdjustedEbitda              = $period.AdjustedEbitda
            SbcSegmentGAndA             = $period.SbcSegmentGAndA
            PaymentsNetPerVolumeBps     = ($period.PaymentsRevenue - $period.NetworkFees) /
                $period.VolumeUsdBillions * 10
        } | Format-List
    }
}

$grossDebt = $balance.Note2027 + $balance.TermLoan2032 + $balance.Note2032 + $balance.EuroNote2033ReportedUsd
$netDebt = $grossDebt - $balance.CashExcludingSettlement
[pscustomobject][ordered]@{
    DebtPrincipal                    = $grossDebt
    DebtCarrying                     = $balance.CurrentDebtCarrying + $balance.NoncurrentDebtCarrying
    NetDebtPrincipalBasis            = $netDebt
    CashOnClosingOnlyParamountBridge = $balance.CashExcludingSettlement - $balance.ParamountInitialCash
    NetDebtOnSameBridge              = $netDebt + $balance.ParamountInitialCash
    TraLiability                     = $balance.TraCurrent + $balance.TraNoncurrent
    NciBookValue                     = $balance.NciEquity + $balance.NciMezzanine
    ParamountMaxTotalConsideration   = $balance.ParamountInitialCash + $balance.ParamountEarnoutMaximum
    LtmAcquisitionCashExBamboraSettlement = $ltm.NetCashAcquisitions + $balance.BamboraSettlementCash
} | Format-List

$preferredLow = $shares.SepPreferred * $shares.PreferredLowerRate
$preferredHigh = $shares.SepPreferred * $shares.PreferredUpperRate
$quarterIncrement = $shares.QuarterDiluted - $shares.QuarterBasic
[pscustomobject][ordered]@{
    CommonOct31                          = $shares.CommonOct31
    Q3AwardIncrementProxy                = $quarterIncrement
    CommonPlusQ3AwardIncrementProxy       = $shares.CommonOct31 + $quarterIncrement
    GrossAwardDilutedCommonSep30          = $shares.CommonSep30 + $shares.SepUnvestedAwards
    GrossAwardDilutedCommonOct31Proxy     = $shares.CommonOct31 + $shares.SepUnvestedAwards
    PreferredCommonEquivalentsLow        = $preferredLow
    PreferredCommonEquivalentsHigh       = $preferredHigh
    DilutedProxyWithPreferredLow         = $shares.CommonOct31 + $quarterIncrement + $preferredLow
    DilutedProxyWithPreferredHigh        = $shares.CommonOct31 + $quarterIncrement + $preferredHigh
    GrossAwardsAndPreferredLow           = $shares.CommonOct31 + $shares.SepUnvestedAwards + $preferredLow
    GrossAwardsAndPreferredHigh          = $shares.CommonOct31 + $shares.SepUnvestedAwards + $preferredHigh
    PreferredLiquidationPreferenceUsdM   = $shares.SepPreferred * $shares.PreferredFace / 1000000
    AnnualPreferredDividendUsdM          = $shares.SepPreferred * $shares.PreferredFace * $shares.PreferredCoupon / 1000000
} | Format-List

[pscustomobject][ordered]@{
    Q3CurrentGrossUpPct        = ($q3.CurrentGross / $q3.PriorGross - 1) * 100
    Q3CurrentVolumeUpPct       = ($q3.CurrentVolume / $q3.PriorVolume - 1) * 100
    Q3CurrentGrossProfitOnNetPct = $q3.CurrentGrossProfit / $q3.CurrentGrlNF * 100
    Q3PriorGrossProfitOnNetPct = $q3.PriorGrossProfit / $q3.PriorGrlNF * 100
    Q3CurrentPaymentsNetBps    = ($q3.CurrentPaymentsGross - $q3.CurrentNetwork) / $q3.CurrentVolume * 10
    Q3PriorPaymentsNetBps      = ($q3.PriorPaymentsGross - $q3.PriorNetwork) / $q3.PriorVolume * 10
    Q3ReportedBlendedBps       = $q3.ReportedBlendedBps
    GlobalBlueProFormaRevenueGrowthPct = ($other.GlobalBlueProFormaFy2025 /
        $other.GlobalBlueProFormaFy2024 - 1) * 100
    GlobalBlueTfsRevenuePer100Sales2025 = $other.GlobalBlueTfsRevenue2025EurM /
        $other.GlobalBlueStoreSales2025EurM * 100
    GlobalBlueTfsRevenuePer100Sales2024 = $other.GlobalBlueTfsRevenue2024EurM /
        $other.GlobalBlueStoreSales2024EurM * 100
    LtmAdjustedFreeCashFlow    = $other.AdjustedFcfs[0] + $other.AdjustedFcfs[1] +
        $other.AdjustedFcfs[2] + $other.AdjustedFcfs[3]
} | Format-List

$quarterCapex = $other.Q4_2025Capex + $other.Q1_2026Capex + $other.Q2_2026Capex + $other.Q3_2026Capex
$quarterOperatingCash = $other.Q4_2025OperatingCash + $other.Q1_2026OperatingCash +
    $other.Q2_2026OperatingCash + $other.Q3_2026OperatingCash
if ($quarterCapex -ne ($ltm.PpePurchases + $ltm.EquipmentForLease + $ltm.CapitalizedSoftware) -or
    $quarterOperatingCash -ne $ltm.CashFromOperations) {
    throw 'Trailing cash flows failed the four-quarter cross-check.'
}
Write-Output "Four-quarter cash flow cross-check passed: operating cash $quarterOperatingCash, capex $quarterCapex."
