$ErrorActionPreference = 'Stop'
# USD millions except share counts, also in millions. Lilly 2025 10-K and Q3 2026 10-Q.
$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025'
$inputs = [ordered]@{
    Revenue              = [decimal[]](65179, 45043, 34124, 67170, 45887)
    CostOfSales          = [decimal[]](11052, 8418, 7082, 10778, 7680)
    InternalRD           = [decimal[]](13337, 10991, 9313, 11576, 9536)
    SellingAndAdmin      = [decimal[]](11094, 8594, 7404, 9489, 7963)
    AcquiredIPRDExpense  = [decimal[]](2910, 3280, 3800, 7541, 2381)
    SpecialCharges       = [decimal[]](484, 861, 68, 1285, 400)
    NetIncome            = [decimal[]](20640, 10590, 5240, 20942, 14002)
    DA                   = [decimal[]](1997, 1767, 1527, 1588, 1411)
    PropertyCapex        = [decimal[]](7841, 5058, 3448, 8437, 5294)
    LongLivedInvestment  = [decimal[]](8672, 5561, 3830, 8983, 5821)
    SBC                  = [decimal[]](626, 646, 629, 562, 490)
    CashIPRD             = [decimal[]](3008, 3346, 3944, 7548, 2584)
    AcquisitionCash      = [decimal[]](661, 948, 1044, 10692, 549)
    NoncurrentPurchases  = [decimal[]](645, 677, 731, 862, 518)
    OperatingCash        = [decimal[]](16813, 8818, 4240, 27420, 13588)
    BorrowingInterest    = [decimal[]](895, 781, 486, 1055, 672)
    CashRepurchases      = [decimal[]](4108, 2500, 750, 4334, 2600)
}
$annualWorkingCapital = @(
    ,([decimal[]](7000, 4671, 6609, -10187))
    ,([decimal[]](2155, 2507, 3331, -2609))
    ,([decimal[]](2451, 1425, 3453, -4274))
)
$interimWorkingCapital = [decimal[]](1899, 4419)
$fy25ProductRightsGain = [decimal]180
$shareCover = [decimal]940.745031
$trustSharesProxy = [decimal]50
$quarterDiluted = [decimal]893.4
$quarterBasic = [decimal]891.9
$repurchaseCashFY25Equity = [decimal]4105
$repurchasedFY25 = [decimal]4.8
$cashSep26 = [decimal]4885
$debtSep26 = [decimal]49503
$bookCapitalFY25 = [decimal]42503 + [decimal]26535 - [decimal]7268
$bookCapitalFY24 = [decimal]33644 + [decimal]14272 - [decimal]3268
$normalTaxRate = [decimal]0.20
$mounjaroRevenue = [decimal[]](22966, 11540, 29328, 15556)
$zepboundRevenue = [decimal[]](13542, 4926, 14440, 9281)
$areasUSFY25 = [decimal[]](33864, 5352, 2964, 997, 304)
$areasExUSFY25 = [decimal[]](14357, 4024, 2283, 394, 639)
$areasUSFY24 = [decimal[]](21850, 5036, 2458, 780, 251)
$areasExUSFY24 = [decimal[]](7671, 3717, 1935, 694, 652)
$areas = 'Cardiometabolic', 'Oncology', 'Immunology', 'Neuroscience', 'Other'
$activeMonths = [decimal]12
$bridgeMonthlyPrice = [decimal]245

$check = ([decimal]100 + [decimal]70 - [decimal]50) / [decimal]4
if ($check -ne [decimal]30) { throw 'Decimal arithmetic check failed.' }
Write-Output "Check: (100 + 70 - 50) / 4 = $check"

$inputs['WorkingCapitalProxy'] = [decimal[]]@(
    foreach ($components in $annualWorkingCapital) {
        $components[0] + $components[1] + $components[2] + $components[3]
    }
    $interimWorkingCapital[0]
    $interimWorkingCapital[1]
)
$inputs['OperatingIncome'] = [decimal[]]@(
    for ($i = 0; $i -lt $periods.Count; $i++) {
        $inputs.Revenue[$i] - $inputs.CostOfSales[$i] - $inputs.InternalRD[$i] -
            $inputs.SellingAndAdmin[$i] - $inputs.AcquiredIPRDExpense[$i] - $inputs.SpecialCharges[$i]
    }
)
$inputs['ImpliedSoftware'] = [decimal[]]@(
    for ($i = 0; $i -lt $periods.Count; $i++) {
        $inputs.LongLivedInvestment[$i] - $inputs.PropertyCapex[$i]
    }
)
$lines = @{}
$inputs.GetEnumerator() | ForEach-Object {
    $line = $_.Value
    $ttm = $line[0] + $line[3] - $line[4]
    $lines[$_.Key] = $ttm
    [pscustomobject][ordered]@{
        Line = $_.Key
        TTM = $ttm
        FY2025 = $line[0]
        FY2024 = $line[1]
        FY2023 = $line[2]
        NineMonths2026 = $line[3]
        NineMonths2025 = $line[4]
    }
} | Format-Table -AutoSize

$fy25BeforeExternalRD = $inputs.OperatingIncome[0] + $inputs.AcquiredIPRDExpense[0] +
    $inputs.SpecialCharges[0] - $fy25ProductRightsGain
$adjustedReturn = ($fy25BeforeExternalRD - $inputs.CashIPRD[0]) * (1 - $normalTaxRate) /
    (($bookCapitalFY25 + $bookCapitalFY24) / [decimal]2)
$tirzepatideFY25 = $mounjaroRevenue[0] + $zepboundRevenue[0]
$tirzepatideTTM = $tirzepatideFY25 + $mounjaroRevenue[2] + $zepboundRevenue[2] -
    $mounjaroRevenue[3] - $zepboundRevenue[3]
[pscustomobject][ordered]@{
    TTMOperatingMarginPercent = [decimal]::Round(100 * $lines.OperatingIncome / $lines.Revenue, 2)
    TTMInterestCoverage = [decimal]::Round($lines.OperatingIncome / $lines.BorrowingInterest, 2)
    Sep2026NetDebt = $debtSep26 - $cashSep26
    FY25BookReturnProxyPercent = [decimal]::Round(100 * $adjustedReturn, 2)
    FY25RepurchaseAverage = [decimal]::Round($repurchaseCashFY25Equity / $repurchasedFY25, 2)
    QuarterEPSBasisDiluted = $quarterDiluted
    CoverBasisDiluted = $shareCover + ($quarterDiluted - $quarterBasic)
    CoverLessTrustPlusDilution = $shareCover - $trustSharesProxy + ($quarterDiluted - $quarterBasic)
    TirzepatideRevenueFY25 = $tirzepatideFY25
    TirzepatideRevenueFY24 = $mounjaroRevenue[1] + $zepboundRevenue[1]
    TirzepatideRevenueTTM = $tirzepatideTTM
    TirzepatideTTMSharePercent = [decimal]::Round(100 * $tirzepatideTTM / $lines.Revenue, 2)
    TTMGrossMarginPercent = [decimal]::Round(100 * ($lines.Revenue - $lines.CostOfSales) / $lines.Revenue, 2)
    BridgeAnnualPrice = $activeMonths * $bridgeMonthlyPrice
    BusinessDevelopmentCashNineMonths2026 = $inputs.CashIPRD[3] + $inputs.AcquisitionCash[3]
} | Format-List

$areaRows = for ($i = 0; $i -lt $areas.Count; $i++) {
    [pscustomobject][ordered]@{
        Area = $areas[$i]
        FY2025 = $areasUSFY25[$i] + $areasExUSFY25[$i]
        FY2024 = $areasUSFY24[$i] + $areasExUSFY24[$i]
    }
}
$areaRows | Format-Table -AutoSize
