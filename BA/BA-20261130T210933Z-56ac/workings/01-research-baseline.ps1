$ErrorActionPreference = 'Stop'

# USD millions, except deliveries and share data. Fiscal year ends December 31.
# Annual inputs: Boeing 2025 Form 10-K, statements of operations and cash flows.
# Interim inputs: Boeing September 2026 Form 10-Q, comparative statements.
# Cash-flow blanks for separately listed lines are entered as zero.
$columns = @('FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025')
$filed = [ordered]@{
    Revenue                     = [decimal[]](89463, 66517, 77794, 70965, 65515)
    OperatingIncome             = [decimal[]](4281, -10707, -773, 958, -4496)
    NetIncome                   = [decimal[]](2238, -11829, -2242, -551, -5982)
    NetIncomeBoeing             = [decimal[]](2235, -11817, -2222, -564, -5985)
    NetIncomeCommon             = [decimal[]](1890, -11875, -2222, -823, -6244)
    DepreciationAmortization    = [decimal[]](1953, 1836, 1861, 1753, 1417)
    GrossCapex                  = [decimal[]](2942, 2230, 1527, 3040, 1986)
    ShareBasedPlansExpense      = [decimal[]](426, 407, 690, 361, 343)
    StockFunded401k             = [decimal[]](1530, 1601, 1515, 1275, 1173)
    AccountsReceivableCash      = [decimal[]](-95, -37, -128, -1130, -836)
    UnbilledReceivablesCash     = [decimal[]](-677, -60, 321, -1039, -679)
    CustomerAdvancesCash        = [decimal[]](-723, 4069, 3365, 8113, -2065)
    InventoriesCash             = [decimal[]](-1501, -12353, -1681, -6733, -116)
    OtherCurrentAssetsCash      = [decimal[]](155, -16, 389, -127, 227)
    AccountsPayableCash         = [decimal[]](724, -793, 1672, 2436, 539)
    AccruedLiabilitiesCash      = [decimal[]](1341, 1563, 779, -1562, 574)
    BroadAssetsLiabilitiesCash  = [decimal[]](-1002, -8768, 4089, -285, -2543)
    OperatingCashFlow           = [decimal[]](1065, -12080, 5960, 2681, -266)
    CashAcquisitionsNet         = [decimal[]](1248, 50, 70, 0, 0)
    DistributionRights          = [decimal[]](9, 88, 0, 0, 0)
    SupplierNotesNew            = [decimal[]](662, 694, 162, 11, 292)
    SupplierNotesRepaid         = [decimal[]](2, 40, 0, 12, 0)
    ResearchDevelopmentExpense  = [decimal[]](3615, 3812, 3377, 2654, 2651)
    DispositionProceeds         = [decimal[]](10585, 124, 0, 0, 35)
    InterestDebtExpense         = [decimal[]](2771, 2725, 2459, 1789, 2112)
    CommercialReachForward     = [decimal[]](5283, 4079, 0, 86, 5140)
    CommercialRevenue          = [decimal[]](41494, 22861, 33901, 31674, 30115)
    CommercialOperatingIncome  = [decimal[]](-7079, -7969, -1635, -1582, -6447)
    CommercialDeliveries       = [decimal[]](600, 348, 528, 475, 440)
    DefenseRevenue             = [decimal[]](27234, 23918, 24933, 23017, 19817)
    DefenseOperatingIncome     = [decimal[]](-128, -5413, -1764, 710, 379)
    ServicesRevenue            = [decimal[]](20923, 19954, 19127, 16288, 15714)
    ServicesOperatingIncome    = [decimal[]](13474, 3618, 3329, 2958, 2930)
    UnallocatedRevenue         = [decimal[]](-188, -216, -167, -14, -131)
    UnallocatedOperatingIncome = [decimal[]](-3031, -2047, -1759, -1588, -2145)
    PensionServiceAdjustment   = [decimal[]](1045, 1104, 1056, 460, 787)
}

# Capital structure and identified gains, from the same filings.
$basicShares = [decimal]792449940
$preferredShares = [decimal]5750000
$conversionLow = [decimal]5.8280
$conversionHigh = [decimal]6.9940
$preferredLiquidationPreference = [decimal]5750
$preferredCoupon = [decimal]0.06
$quarterLossExcludedPotentialShares = [decimal]36.9 * [decimal]1000000
$currentDebt = [decimal]4569
$longTermDebt = [decimal]41351
$cash = [decimal]9498
$shortTermInvestments = [decimal]11216
$digitalSaleGain = [decimal]9566
$defenseEquitySaleGain = [decimal]252
$digitalRevenue9M2025 = [decimal]969
$digitalOperatingIncome9M2025 = [decimal]229
$airbusDeliveriesFY2025 = [decimal]793

$workingCapitalLines = @(
    'AccountsReceivableCash', 'UnbilledReceivablesCash', 'CustomerAdvancesCash',
    'InventoriesCash', 'OtherCurrentAssetsCash', 'AccountsPayableCash', 'AccruedLiabilitiesCash'
)

$known = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($known, 4) -ne [decimal]82.6446) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output ('Decimal check: {0:N4}' -f $known)

$periods = [ordered]@{}
for ($i = 0; $i -lt $columns.Count; $i++) {
    $period = [ordered]@{}
    foreach ($line in $filed.Keys) {
        $period[$line] = $filed[$line][$i]
    }
    $periods[$columns[$i]] = $period
}

$ltm = [ordered]@{}
foreach ($line in $filed.Keys) {
    $ltm[$line] = $periods.FY2025[$line] + $periods.'9M2026'[$line] - $periods.'9M2025'[$line]
}
$periods['LTM'] = $ltm

foreach ($period in $periods.Values) {
    $operatingCash = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $operatingCash += $period[$line]
    }
    $period['OperatingWorkingCapitalInvestment'] = -$operatingCash
    $period['BroadAssetsLiabilitiesInvestment'] = -$period.BroadAssetsLiabilitiesCash
    $period['SupplierNotesNetInvestment'] = $period.SupplierNotesNew - $period.SupplierNotesRepaid
    $period['OperatingCashFlowLessCapex'] = $period.OperatingCashFlow - $period.GrossCapex
    $period['CommercialRevenuePerDelivery'] = $period.CommercialRevenue / $period.CommercialDeliveries
    $period['CommercialOperatingIncomePerDelivery'] = $period.CommercialOperatingIncome / $period.CommercialDeliveries
    $period['CommercialImpliedNetOperatingCostPerDelivery'] = ($period.CommercialRevenue - $period.CommercialOperatingIncome) / $period.CommercialDeliveries
    $period['CommercialOperatingIncomeBeforeListedProgramLosses'] = $period.CommercialOperatingIncome + $period.CommercialReachForward
    $period['CommercialMarginPercent'] = [decimal]100 * $period.CommercialOperatingIncome / $period.CommercialRevenue
    $period['DefenseMarginPercent'] = [decimal]100 * $period.DefenseOperatingIncome / $period.DefenseRevenue
    $period['ServicesMarginPercent'] = [decimal]100 * $period.ServicesOperatingIncome / $period.ServicesRevenue

    $segmentRevenue = $period.CommercialRevenue + $period.DefenseRevenue + $period.ServicesRevenue + $period.UnallocatedRevenue
    $segmentOperatingIncome = $period.CommercialOperatingIncome + $period.DefenseOperatingIncome + $period.ServicesOperatingIncome + $period.UnallocatedOperatingIncome + $period.PensionServiceAdjustment
    if ($segmentRevenue -ne $period.Revenue -or $segmentOperatingIncome -ne $period.OperatingIncome) {
        throw 'The segment data does not reconcile to the consolidated figures.'
    }
}

$output = foreach ($periodName in @('LTM') + $columns) {
    $row = [ordered]@{ Period = $periodName }
    foreach ($line in $periods[$periodName].Keys) {
        $row[$line] = $periods[$periodName][$line]
    }
    [pscustomobject]$row
}
$output | Format-List

$grossDebt = $currentDebt + $longTermDebt
$liquidAssets = $cash + $shortTermInvestments
$servicesFY2025WithoutGain = $periods.FY2025.ServicesOperatingIncome - $digitalSaleGain
$comparableServicesRevenue9M2025 = $periods.'9M2025'.ServicesRevenue - $digitalRevenue9M2025
$comparableServicesProfit9M2025 = $periods.'9M2025'.ServicesOperatingIncome - $digitalOperatingIncome9M2025

[pscustomobject][ordered]@{
    GrossDebt = $grossDebt
    CashAndShortTermInvestments = $liquidAssets
    GrossDebtLessCashAndShortTermInvestments = $grossDebt - $liquidAssets
    PreferredAnnualDividend = $preferredLiquidationPreference * $preferredCoupon
    PreferredConversionCommonSharesLow = $preferredShares * $conversionLow
    PreferredConversionCommonSharesHigh = $preferredShares * $conversionHigh
    BasicPlusPreferredConversionLow = $basicShares + $preferredShares * $conversionLow
    BasicPlusPreferredConversionHigh = $basicShares + $preferredShares * $conversionHigh
    BasicPlusQuarterLossExcludedProxy = $basicShares + $quarterLossExcludedPotentialShares
    FY2025OperatingIncomeWithoutDigitalGain = $periods.FY2025.OperatingIncome - $digitalSaleGain
    LTMOperatingIncomeWithoutTwoNamedGains = $ltm.OperatingIncome - $digitalSaleGain - $defenseEquitySaleGain
    ServicesFY2025WithoutDigitalGain = $servicesFY2025WithoutGain
    ServicesFY2025MarginWithoutDigitalGain = [decimal]100 * $servicesFY2025WithoutGain / $periods.FY2025.ServicesRevenue
    ComparableServicesRevenue9M2025 = $comparableServicesRevenue9M2025
    ComparableServicesProfit9M2025 = $comparableServicesProfit9M2025
    ComparableServicesMargin9M2025 = [decimal]100 * $comparableServicesProfit9M2025 / $comparableServicesRevenue9M2025
    ComparableServicesRevenueGrowth9M2026 = [decimal]100 * ($periods.'9M2026'.ServicesRevenue / $comparableServicesRevenue9M2025 - [decimal]1)
    Defense9M2026WithoutEquitySaleGain = $periods.'9M2026'.DefenseOperatingIncome - $defenseEquitySaleGain
    Defense9M2026MarginWithoutEquitySaleGain = [decimal]100 * ($periods.'9M2026'.DefenseOperatingIncome - $defenseEquitySaleGain) / $periods.'9M2026'.DefenseRevenue
    ShareOfBoeingAndAirbusDeliveriesFY2025 = [decimal]100 * $periods.FY2025.CommercialDeliveries / ($periods.FY2025.CommercialDeliveries + $airbusDeliveriesFY2025)
} | Format-List
