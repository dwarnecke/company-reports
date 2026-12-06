# CRISPR Therapeutics research-stage baseline calculations
# Currency inputs are USD millions unless marked otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
$fy2025 = [ordered]@{
    OperatingCashFlow = [decimal]'-345.014'
    Revenue = [decimal]'3.510'
    CollaborationRevenue = [decimal]'0.000'
    OperatingIncome = [decimal]'-664.571'
    NetIncome = [decimal]'-581.599'
    RD = [decimal]'284.806'
    CollaborationExpense = [decimal]'213.480'
    DA = [decimal]'19.479'
    Capex = [decimal]'0.914'
    SBC = [decimal]'72.499'
    AcquiredIPRDExpense = [decimal]'96.253'
    CashIPRDPurchases = [decimal]'25.000'
    AccountsReceivableCashImpact = [decimal]'25.000'
    PrepaidsAndOtherAssetsCashImpact = [decimal]'3.337'
    AccountsPayableAndAccruedCashImpact = [decimal]'44.894'
    DeferredRevenueCashImpact = [decimal]'-0.397'
    OtherLiabilitiesCashImpact = [decimal]'4.258'
}

$fy2024 = [ordered]@{
    OperatingCashFlow = [decimal]'-142.774'
    Revenue = [decimal]'37.314'
    CollaborationRevenue = [decimal]'35.000'
    OperatingIncome = [decimal]'-466.566'
    NetIncome = [decimal]'-366.252'
    RD = [decimal]'310.236'
    CollaborationExpense = [decimal]'120.667'
    DA = [decimal]'19.259'
    Capex = [decimal]'1.901'
    SBC = [decimal]'86.567'
    AcquiredIPRDExpense = [decimal]'0.000'
    CashIPRDPurchases = [decimal]'0.000'
    AccountsReceivableCashImpact = [decimal]'175.000'
    PrepaidsAndOtherAssetsCashImpact = [decimal]'5.285'
    AccountsPayableAndAccruedCashImpact = [decimal]'-27.283'
    DeferredRevenueCashImpact = [decimal]'-1.949'
    OtherLiabilitiesCashImpact = [decimal]'9.624'
}

$fy2023 = [ordered]@{
    OperatingCashFlow = [decimal]'-260.375'
    Revenue = [decimal]'371.206'
    CollaborationRevenue = [decimal]'370.000'
    OperatingIncome = [decimal]'-222.538'
    NetIncome = [decimal]'-153.610'
    RD = [decimal]'387.332'
    CollaborationExpense = [decimal]'130.250'
    DA = [decimal]'19.837'
    Capex = [decimal]'9.470'
    SBC = [decimal]'81.028'
    AcquiredIPRDExpense = [decimal]'0.000'
    CashIPRDPurchases = [decimal]'2.500'
    AccountsReceivableCashImpact = [decimal]'-200.000'
    PrepaidsAndOtherAssetsCashImpact = [decimal]'23.219'
    AccountsPayableAndAccruedCashImpact = [decimal]'-20.247'
    DeferredRevenueCashImpact = [decimal]'5.794'
    OtherLiabilitiesCashImpact = [decimal]'0.110'
}

$nineMonths2026 = [ordered]@{
    OperatingCashFlow = [decimal]'-282.079'
    Revenue = [decimal]'24.308'
    CollaborationRevenue = [decimal]'23.323'
    OperatingIncome = [decimal]'-377.562'
    NetIncome = [decimal]'-325.522'
    RD = [decimal]'207.614'
    CollaborationExpense = [decimal]'127.505'
    DA = [decimal]'12.837'
    Capex = [decimal]'1.566'
    SBC = [decimal]'51.601'
    AcquiredIPRDExpense = [decimal]'14.148'
    CashIPRDPurchases = [decimal]'1.648'
    AccountsReceivableCashImpact = [decimal]'0.000'
    PrepaidsAndOtherAssetsCashImpact = [decimal]'-5.267'
    AccountsPayableAndAccruedCashImpact = [decimal]'2.294'
    DeferredRevenueCashImpact = [decimal]'-13.225'
    OtherLiabilitiesCashImpact = [decimal]'3.980'
}

$nineMonths2025 = [ordered]@{
    OperatingCashFlow = [decimal]'-252.461'
    Revenue = [decimal]'2.646'
    CollaborationRevenue = [decimal]'0.000'
    OperatingIncome = [decimal]'-509.807'
    NetIncome = [decimal]'-450.986'
    RD = [decimal]'201.280'
    CollaborationExpense = [decimal]'159.777'
    DA = [decimal]'13.818'
    Capex = [decimal]'0.397'
    SBC = [decimal]'54.423'
    AcquiredIPRDExpense = [decimal]'96.253'
    CashIPRDPurchases = [decimal]'25.000'
    AccountsReceivableCashImpact = [decimal]'25.000'
    PrepaidsAndOtherAssetsCashImpact = [decimal]'-0.515'
    AccountsPayableAndAccruedCashImpact = [decimal]'40.473'
    DeferredRevenueCashImpact = [decimal]'-2.550'
    OtherLiabilitiesCashImpact = [decimal]'-9.296'
}

$licensorContingency2025 = [decimal]'13.000'
$licensorContingencyNineMonths2026 = [decimal]'3.800'
$licensorContingencyNineMonths2025 = [decimal]'0.000'

$cashAndMarketableSecurities20260930 = [decimal]'2276.569'
$debtPrincipal20260930 = [decimal]'600.000'
$debtCarryingValue20260930 = [decimal]'586.934'

$commonShares20261030 = [decimal]'97.000813'
$commonShares20231231 = [decimal]'80.044378'
$unvestedRestrictedShares20260930 = [decimal]'1.976199'
$esppShares20260930 = [decimal]'0.005179'
$options20260930 = [decimal]'6.647199'
$averageOptionStrike = [decimal]'56.07'
$convertibleIfConvertedShares = [decimal]'7.837020'
$convertibleMaximumShares = [decimal]'11.363580'
$convertibleInitialConversionPrice = [decimal]'76.56'
# Last completed trading-day close (November 23, 2026); the November 24 market
# was still open at the shell valuation timestamp.
$referenceSharePrice20261123 = [decimal]'43.28'

$casgevyRevenue2025 = [decimal]'115.8'
$casgevyRevenue2024 = [decimal]'10.0'
$casgevyRevenueNineMonths2026 = [decimal]'218.5'
$casgevyRevenueNineMonths2025 = [decimal]'61.5'
$casgevyInfusedPatients2025 = [decimal]'64'

# ---------- Functions ----------
function Get-WorkingCapitalInvestment([System.Collections.IDictionary]$period) {
    # Cash-flow statement signs are cash impacts. Investment is the opposite of
    # the sum. Lease assets/liabilities are excluded as financing-like; the five
    # included lines are the disclosed non-cash operating working-capital items.
    $cashImpact =
        $period.AccountsReceivableCashImpact +
        $period.PrepaidsAndOtherAssetsCashImpact +
        $period.AccountsPayableAndAccruedCashImpact +
        $period.DeferredRevenueCashImpact +
        $period.OtherLiabilitiesCashImpact
    return -$cashImpact
}

function Get-TTM([decimal]$fullYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fullYear + $currentNineMonths - $priorNineMonths
}

# ---------- Decimal sanity check ----------
$known = [decimal]'0.1' + [decimal]'0.2'
if ($known -ne [decimal]'0.3') { throw 'Decimal arithmetic check failed.' }
Write-Output ("Decimal check: 0.1 + 0.2 = {0:N1}" -f $known)

# ---------- Baseline outputs ----------
$wc2025 = Get-WorkingCapitalInvestment $fy2025
$wc2024 = Get-WorkingCapitalInvestment $fy2024
$wc2023 = Get-WorkingCapitalInvestment $fy2023
$wc9m2026 = Get-WorkingCapitalInvestment $nineMonths2026
$wc9m2025 = Get-WorkingCapitalInvestment $nineMonths2025

$ttm = [ordered]@{
    OperatingCashFlow = Get-TTM $fy2025.OperatingCashFlow $nineMonths2026.OperatingCashFlow $nineMonths2025.OperatingCashFlow
    Revenue = Get-TTM $fy2025.Revenue $nineMonths2026.Revenue $nineMonths2025.Revenue
    CollaborationRevenue = Get-TTM $fy2025.CollaborationRevenue $nineMonths2026.CollaborationRevenue $nineMonths2025.CollaborationRevenue
    OperatingIncome = Get-TTM $fy2025.OperatingIncome $nineMonths2026.OperatingIncome $nineMonths2025.OperatingIncome
    NetIncome = Get-TTM $fy2025.NetIncome $nineMonths2026.NetIncome $nineMonths2025.NetIncome
    RD = Get-TTM $fy2025.RD $nineMonths2026.RD $nineMonths2025.RD
    CollaborationExpense = Get-TTM $fy2025.CollaborationExpense $nineMonths2026.CollaborationExpense $nineMonths2025.CollaborationExpense
    DA = Get-TTM $fy2025.DA $nineMonths2026.DA $nineMonths2025.DA
    Capex = Get-TTM $fy2025.Capex $nineMonths2026.Capex $nineMonths2025.Capex
    WorkingCapitalInvestment = Get-TTM $wc2025 $wc9m2026 $wc9m2025
    SBC = Get-TTM $fy2025.SBC $nineMonths2026.SBC $nineMonths2025.SBC
    AcquiredIPRDExpense = Get-TTM $fy2025.AcquiredIPRDExpense $nineMonths2026.AcquiredIPRDExpense $nineMonths2025.AcquiredIPRDExpense
    CashIPRDPurchases = Get-TTM $fy2025.CashIPRDPurchases $nineMonths2026.CashIPRDPurchases $nineMonths2025.CashIPRDPurchases
}

$ttmLicensorContingency = Get-TTM $licensorContingency2025 $licensorContingencyNineMonths2026 $licensorContingencyNineMonths2025
$narrowlyNormalizedTTMOperatingIncome = $ttm.OperatingIncome + $ttm.AcquiredIPRDExpense + $ttmLicensorContingency
$narrowlyNormalizedFY2025OperatingIncome = $fy2025.OperatingIncome + $fy2025.AcquiredIPRDExpense + $licensorContingency2025
$ttmOperatingIncomeBeforeLumpyCollaborationRevenueAndSpecialCharges = $narrowlyNormalizedTTMOperatingIncome - $ttm.CollaborationRevenue
$fy2024OperatingIncomeBeforeCollaborationRevenue = $fy2024.OperatingIncome - $fy2024.CollaborationRevenue
$fy2023OperatingIncomeBeforeCollaborationRevenue = $fy2023.OperatingIncome - $fy2023.CollaborationRevenue

Write-Output "`nBaseline (USD millions; investment/outflow shown positive):"
foreach ($key in $ttm.Keys) {
    Write-Output ("TTM {0}: {1:N3}" -f $key, $ttm[$key])
}
Write-Output ("FY2025 WorkingCapitalInvestment: {0:N3}" -f $wc2025)
Write-Output ("FY2024 WorkingCapitalInvestment: {0:N3}" -f $wc2024)
Write-Output ("FY2023 WorkingCapitalInvestment: {0:N3}" -f $wc2023)
Write-Output ("TTM identified licensor-contingency charge: {0:N3}" -f $ttmLicensorContingency)
Write-Output ("TTM operating income after only AIPR&D and licensor-contingency add-backs: {0:N3}" -f $narrowlyNormalizedTTMOperatingIncome)
Write-Output ("FY2025 operating income after only AIPR&D and licensor-contingency add-backs: {0:N3}" -f $narrowlyNormalizedFY2025OperatingIncome)
Write-Output ("TTM operating income before lumpy collaboration revenue and after special-charge add-backs: {0:N3}" -f $ttmOperatingIncomeBeforeLumpyCollaborationRevenueAndSpecialCharges)
Write-Output ("FY2024 operating income before collaboration revenue: {0:N3}" -f $fy2024OperatingIncomeBeforeCollaborationRevenue)
Write-Output ("FY2023 operating income before collaboration revenue: {0:N3}" -f $fy2023OperatingIncomeBeforeCollaborationRevenue)

$netCashAtPrincipal = $cashAndMarketableSecurities20260930 - $debtPrincipal20260930
$netCashAtCarryingValue = $cashAndMarketableSecurities20260930 - $debtCarryingValue20260930
Write-Output "`nCapitalization (USD millions):"
Write-Output ("Cash and marketable securities: {0:N3}" -f $cashAndMarketableSecurities20260930)
Write-Output ("Net cash less debt principal: {0:N3}" -f $netCashAtPrincipal)
Write-Output ("Net cash less debt carrying value: {0:N3}" -f $netCashAtCarryingValue)

$incrementalOptions = [decimal]'0.000000'
if ($referenceSharePrice20261123 -gt $averageOptionStrike) {
    $incrementalOptions = $options20260930 * (($referenceSharePrice20261123 - $averageOptionStrike) / $referenceSharePrice20261123)
}
$incrementalConvert = [decimal]'0.000000'
if ($referenceSharePrice20261123 -gt $convertibleInitialConversionPrice) {
    $incrementalConvert = $convertibleIfConvertedShares
}
$valuationDilutedShares = $commonShares20261030 + $unvestedRestrictedShares20260930 + $esppShares20260930 + $incrementalOptions + $incrementalConvert
$allAwardsAndInitialConversionShares = $commonShares20261030 + $unvestedRestrictedShares20260930 + $esppShares20260930 + $options20260930 + $convertibleIfConvertedShares
$maximumPotentialShares = $commonShares20261030 + $unvestedRestrictedShares20260930 + $esppShares20260930 + $options20260930 + $convertibleMaximumShares
$shareGrowthSince2023 = ($commonShares20261030 / $commonShares20231231) - [decimal]'1.0'

Write-Output "`nShare count (millions):"
Write-Output ("Common shares outstanding: {0:N6}" -f $commonShares20261030)
Write-Output ("Incremental restricted shares and ESPP: {0:N6}" -f ($unvestedRestrictedShares20260930 + $esppShares20260930))
Write-Output ("Incremental options under treasury-stock method: {0:N6}" -f $incrementalOptions)
Write-Output ("Incremental convertible shares at reference price: {0:N6}" -f $incrementalConvert)
Write-Output ("Valuation diluted shares: {0:N6}" -f $valuationDilutedShares)
Write-Output ("All awards plus initial note conversion (not treasury-stock diluted): {0:N6}" -f $allAwardsAndInitialConversionShares)
Write-Output ("Maximum potential including maximum note conversion: {0:N6}" -f $maximumPotentialShares)
Write-Output ("Common-share growth since 2023 year-end: {0:P1}" -f $shareGrowthSince2023)

$casgevyTTMRevenue = Get-TTM $casgevyRevenue2025 $casgevyRevenueNineMonths2026 $casgevyRevenueNineMonths2025
$revenuePerInfusedPatient2025 = $casgevyRevenue2025 / $casgevyInfusedPatients2025
Write-Output "`nCASGEVY system economics (Vertex-reported, USD millions):"
Write-Output ("2024 revenue: {0:N1}" -f $casgevyRevenue2024)
Write-Output ("2025 revenue: {0:N1}" -f $casgevyRevenue2025)
Write-Output ("TTM revenue: {0:N1}" -f $casgevyTTMRevenue)
Write-Output ("2025 revenue per infused patient: {0:N6}" -f $revenuePerInfusedPatient2025)
