# Moderna research-stage financial bridge
# All monetary inputs are USD millions; share inputs are millions of MRNA common shares.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check before the company calculations.
[decimal]$checkLeft = 2.00
[decimal]$checkRight = 3.00
[decimal]$checkExpected = 5.00
if (($checkLeft + $checkRight) -ne $checkExpected) {
    throw 'Decimal arithmetic check failed.'
}

# Fiscal-year inputs from Moderna 2025 Form 10-K.
$fy = [ordered]@{
    '2025' = [ordered]@{
        Revenue = [decimal]1944; ProductSales = [decimal]1818; GrossProductSales = [decimal]3304
        OperatingIncome = [decimal]-3074; NetIncome = [decimal]-2822
        DA = [decimal]215; Capex = [decimal]192; SBC = [decimal]483
        AccountsReceivableCashEffect = [decimal]156; PrepaidsCashEffect = [decimal]153
        InventoryCashEffect = [decimal]-34; AccountsPayableCashEffect = [decimal]-92
        AccruedLiabilitiesCashEffect = [decimal]-2; DeferredRevenueCashEffect = [decimal]41
        OtherLiabilitiesCashEffect = [decimal]-6
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]10
        ProductCostOfSales = [decimal]868
    }
    '2024' = [ordered]@{
        Revenue = [decimal]3236; ProductSales = [decimal]3109; GrossProductSales = [decimal]4517
        OperatingIncome = [decimal]-3945; NetIncome = [decimal]-3561
        DA = [decimal]189; Capex = [decimal]1051; SBC = [decimal]429
        AccountsReceivableCashEffect = [decimal]534; PrepaidsCashEffect = [decimal]145
        InventoryCashEffect = [decimal]83; AccountsPayableCashEffect = [decimal]-69
        AccruedLiabilitiesCashEffect = [decimal]-385; DeferredRevenueCashEffect = [decimal]-439
        OtherLiabilitiesCashEffect = [decimal]78
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]0
        ProductCostOfSales = [decimal]1464
    }
    '2023' = [ordered]@{
        Revenue = [decimal]6848; ProductSales = [decimal]6671; GrossProductSales = [decimal]8203
        OperatingIncome = [decimal]-4239; NetIncome = [decimal]-4714
        DA = [decimal]621; Capex = [decimal]707; SBC = [decimal]305
        AccountsReceivableCashEffect = [decimal]493; PrepaidsCashEffect = [decimal]1802
        InventoryCashEffect = [decimal]747; AccountsPayableCashEffect = [decimal]13
        AccruedLiabilitiesCashEffect = [decimal]-340; DeferredRevenueCashEffect = [decimal]-2060
        OtherLiabilitiesCashEffect = [decimal]88
        Acquisitions = [decimal]85; PurchasedIntangibles = [decimal]0
        ProductCostOfSales = [decimal]4693
    }
    '2022' = [ordered]@{
        Revenue = [decimal]19263; ProductSales = [decimal]18435
        OperatingIncome = [decimal]9420; NetIncome = [decimal]8362
        DA = [decimal]348; Capex = [decimal]400; SBC = [decimal]226
        AccountsReceivableCashEffect = [decimal]1790; PrepaidsCashEffect = [decimal]-1699
        InventoryCashEffect = [decimal]492; AccountsPayableCashEffect = [decimal]240
        AccruedLiabilitiesCashEffect = [decimal]612; DeferredRevenueCashEffect = [decimal]-4157
        OtherLiabilitiesCashEffect = [decimal]88
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]0
    }
    '2021' = [ordered]@{
        Revenue = [decimal]18471; ProductSales = [decimal]17675
        OperatingIncome = [decimal]13296; NetIncome = [decimal]12202
        DA = [decimal]232; Capex = [decimal]284; SBC = [decimal]142
        AccountsReceivableCashEffect = [decimal]-1784; PrepaidsCashEffect = [decimal]-489
        InventoryCashEffect = [decimal]-1394; AccountsPayableCashEffect = [decimal]204
        AccruedLiabilitiesCashEffect = [decimal]989; DeferredRevenueCashEffect = [decimal]2824
        OtherLiabilitiesCashEffect = [decimal]123
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]0
    }
}

# Nine-month inputs from Moderna Q3 2026 Form 10-Q, with comparative 2025 amounts.
$nineMonth = [ordered]@{
    '2026' = [ordered]@{
        Revenue = [decimal]1847; ProductSales = [decimal]1719; GrossProductSales = [decimal]3069
        OperatingIncome = [decimal]-2073; NetIncome = [decimal]-1963
        DA = [decimal]190; Capex = [decimal]146; SBC = [decimal]351
        AccountsReceivableCashEffect = [decimal]-1184; PrepaidsCashEffect = [decimal]-28
        InventoryCashEffect = [decimal]-159; AccountsPayableCashEffect = [decimal]-32
        AccruedLiabilitiesCashEffect = [decimal]35; DeferredRevenueCashEffect = [decimal]160
        OtherLiabilitiesCashEffect = [decimal]-79
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]74
        ProductCostOfSales = [decimal]1366; SettlementCharge = [decimal]890
    }
    '2025' = [ordered]@{
        Revenue = [decimal]1266; ProductSales = [decimal]1172; GrossProductSales = [decimal]2251
        OperatingIncome = [decimal]-2217; NetIncome = [decimal]-1996
        DA = [decimal]148; Capex = [decimal]153; SBC = [decimal]370
        AccountsReceivableCashEffect = [decimal]-703; PrepaidsCashEffect = [decimal]-84
        InventoryCashEffect = [decimal]-213; AccountsPayableCashEffect = [decimal]-114
        AccruedLiabilitiesCashEffect = [decimal]-196; DeferredRevenueCashEffect = [decimal]108
        OtherLiabilitiesCashEffect = [decimal]-137
        Acquisitions = [decimal]0; PurchasedIntangibles = [decimal]10
        ProductCostOfSales = [decimal]416; SettlementCharge = [decimal]0
    }
}

# Point-in-time balance-sheet, normalization and U.S. vaccination-market inputs.
# Financial inputs are from the Q3 2026 Form 10-Q unless noted. Population is
# from U.S. Census Bureau Vintage 2025 estimates; coverage is CDC as of 2026-10-31.
[decimal]$cash = 1195
[decimal]$currentInvestments = 3976
[decimal]$noncurrentInvestments = 2805
[decimal]$termLoanFace = 600
[decimal]$convertibleNotesFace = 3000
[decimal]$fy2025InventoryWriteDown = 291
[decimal]$nineMonth2025InventoryWriteDown = 147
[decimal]$nineMonth2026InventoryWriteDown = 133
[decimal]$usAdultPopulationMillions = 269.763509
[decimal]$adultCovidCoverage = 0.139
[decimal]$adultFluCoverage = 0.374

function Get-OperatingWorkingCapitalCashEffect($period) {
    return [decimal](
        $period.AccountsReceivableCashEffect +
        $period.PrepaidsCashEffect +
        $period.InventoryCashEffect +
        $period.AccountsPayableCashEffect +
        $period.AccruedLiabilitiesCashEffect +
        $period.DeferredRevenueCashEffect +
        $period.OtherLiabilitiesCashEffect
    )
}

function Get-Ttm([string]$field) {
    return [decimal]($fy.'2025'.$field - $nineMonth.'2025'.$field + $nineMonth.'2026'.$field)
}

$rows = foreach ($year in @('2025', '2024', '2023')) {
    $period = $fy.$year
    [pscustomobject]@{
        Period = $year
        Revenue = $period.Revenue
        OperatingIncome = $period.OperatingIncome
        NetIncome = $period.NetIncome
        DA = $period.DA
        Capex = $period.Capex
        WorkingCapitalInvestment = -(Get-OperatingWorkingCapitalCashEffect $period)
        SBC = $period.SBC
        OtherReinvestment = $period.Acquisitions + $period.PurchasedIntangibles
    }
}

$cycleRows = foreach ($year in @('2022', '2021')) {
    $period = $fy.$year
    [pscustomobject]@{
        Period = $year
        Revenue = $period.Revenue
        OperatingIncome = $period.OperatingIncome
        NetIncome = $period.NetIncome
        DA = $period.DA
        Capex = $period.Capex
        WorkingCapitalInvestment = -(Get-OperatingWorkingCapitalCashEffect $period)
        SBC = $period.SBC
        OtherReinvestment = $period.Acquisitions + $period.PurchasedIntangibles
    }
}

$ttmWorkingCapitalCashEffect = [decimal](
    (Get-OperatingWorkingCapitalCashEffect $fy.'2025') -
    (Get-OperatingWorkingCapitalCashEffect $nineMonth.'2025') +
    (Get-OperatingWorkingCapitalCashEffect $nineMonth.'2026')
)

$ttm = [pscustomobject]@{
    Period = 'TTM 2026-09-30'
    Revenue = Get-Ttm 'Revenue'
    OperatingIncome = Get-Ttm 'OperatingIncome'
    NetIncome = Get-Ttm 'NetIncome'
    DA = Get-Ttm 'DA'
    Capex = Get-Ttm 'Capex'
    WorkingCapitalInvestment = -$ttmWorkingCapitalCashEffect
    SBC = Get-Ttm 'SBC'
    OtherReinvestment = (Get-Ttm 'Acquisitions') + (Get-Ttm 'PurchasedIntangibles')
}

$ttmProductSales = Get-Ttm 'ProductSales'
$ttmGrossProductSales = Get-Ttm 'GrossProductSales'
$ttmProductCostOfSales = Get-Ttm 'ProductCostOfSales'
$ttmSettlement = $nineMonth.'2026'.SettlementCharge
$ttmReportedProductGrossProfit = [decimal]($ttmProductSales - $ttmProductCostOfSales)
$ttmUnderlyingProductGrossProfit = [decimal]($ttmProductSales - ($ttmProductCostOfSales - $ttmSettlement))
$ttmGrossToNetDeductions = [decimal]($ttmGrossProductSales - $ttmProductSales)
$ttmOperatingLossExSettlement = [decimal]($ttm.OperatingIncome + $ttmSettlement)
$ttmInventoryWriteDown = [decimal](
    $fy2025InventoryWriteDown - $nineMonth2025InventoryWriteDown + $nineMonth2026InventoryWriteDown
)
$cashAndInvestments = [decimal]($cash + $currentInvestments + $noncurrentInvestments)
$faceDebt = [decimal]($termLoanFace + $convertibleNotesFace)
$netFinancialAssetsOverFaceDebt = [decimal]($cashAndInvestments - $faceDebt)
$impliedCovidVaccinatedAdultsMillions = [decimal]($usAdultPopulationMillions * $adultCovidCoverage)
$impliedFluVaccinatedAdultsMillions = [decimal]($usAdultPopulationMillions * $adultFluCoverage)

Write-Output 'Decimal check: 2.00 + 3.00 = 5.00 (passed)'
Write-Output ''
Write-Output 'Baseline (USD millions)'
@($ttm) + @($rows) | Format-Table -AutoSize
Write-Output ''
Write-Output 'Pandemic-cycle context (USD millions)'
$cycleRows | Format-Table -AutoSize
Write-Output ''
Write-Output 'TTM product economics (USD millions)'
[pscustomobject]@{
    GrossProductSales = $ttmGrossProductSales
    GrossToNetDeductions = $ttmGrossToNetDeductions
    GrossToNetDeductionPct = [decimal](100 * $ttmGrossToNetDeductions / $ttmGrossProductSales)
    NetProductSales = $ttmProductSales
    ReportedProductCostOfSales = $ttmProductCostOfSales
    SettlementChargeInCostOfSales = $ttmSettlement
    ReportedProductGrossProfit = $ttmReportedProductGrossProfit
    ReportedProductGrossMarginPct = [decimal](100 * $ttmReportedProductGrossProfit / $ttmProductSales)
    UnderlyingProductGrossProfitExSettlement = $ttmUnderlyingProductGrossProfit
    UnderlyingProductGrossMarginPctExSettlement = [decimal](100 * $ttmUnderlyingProductGrossProfit / $ttmProductSales)
} | Format-List
Write-Output ''
Write-Output 'Normalization, liquidity and market-scale checks'
[pscustomobject]@{
    TtmOperatingLossReportedUsdMillions = $ttm.OperatingIncome
    TtmArbutusSettlementChargeUsdMillions = $ttmSettlement
    TtmOperatingLossExSettlementUsdMillions = $ttmOperatingLossExSettlement
    TtmInventoryWriteDownUsdMillions = $ttmInventoryWriteDown
    CashAndInvestmentsUsdMillions = $cashAndInvestments
    FaceDebtUsdMillions = $faceDebt
    NetFinancialAssetsOverFaceDebtUsdMillions = $netFinancialAssetsOverFaceDebt
    UsAdultPopulationMillions = $usAdultPopulationMillions
    ImpliedCovidVaccinatedAdultsMillions = $impliedCovidVaccinatedAdultsMillions
    ImpliedFluVaccinatedAdultsMillions = $impliedFluVaccinatedAdultsMillions
} | Format-List
