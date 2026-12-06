# Bath & Body Works research-stage accounting baseline
# Units: USD millions, except share data. Inputs are transcribed from the
# 2025 Form 10-K and Q3 2026 Form 10-Q. Positive capex and working-capital
# investment denote cash uses; a negative working-capital investment is a
# cash release. "Other reinvestment" is zero only for separately disclosed
# acquisitions / purchased intangibles / capitalized R&D / cloud costs;
# internal-use software is included in capex and cloud costs were not material.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
$fy2025 = [ordered]@{
    Revenue = [decimal]7291; OperatingIncome = [decimal]1126; NetIncome = [decimal]649
    Depreciation = [decimal]254; Capex = [decimal]237; SBC = [decimal]31
    ARCashEffect = [decimal]25; InventoryCashEffect = [decimal]37; APCashEffect = [decimal]111
    TaxPayableCashEffect = [decimal]-57; OtherAssetsLiabilitiesCashEffect = [decimal]-3
    OtherReinvestment = [decimal]0
}
$fy2024 = [ordered]@{
    Revenue = [decimal]7307; OperatingIncome = [decimal]1266; NetIncome = [decimal]798
    Depreciation = [decimal]282; Capex = [decimal]226; SBC = [decimal]40
    ARCashEffect = [decimal]18; InventoryCashEffect = [decimal]-26; APCashEffect = [decimal]-50
    TaxPayableCashEffect = [decimal]-23; OtherAssetsLiabilitiesCashEffect = [decimal]-12
    OtherReinvestment = [decimal]0
}
$fy2023 = [ordered]@{
    Revenue = [decimal]7429; OperatingIncome = [decimal]1285; NetIncome = [decimal]878
    Depreciation = [decimal]269; Capex = [decimal]298; SBC = [decimal]43
    ARCashEffect = [decimal]2; InventoryCashEffect = [decimal]-2; APCashEffect = [decimal]-109
    TaxPayableCashEffect = [decimal]34; OtherAssetsLiabilitiesCashEffect = [decimal]-7
    OtherReinvestment = [decimal]0
}
$ytd2026 = [ordered]@{
    Revenue = [decimal]4469; OperatingIncome = [decimal]555; NetIncome = [decimal]339
    Depreciation = [decimal]177; Capex = [decimal]155; SBC = [decimal]17
    ARCashEffect = [decimal]3; InventoryCashEffect = [decimal]-582; APCashEffect = [decimal]475
    TaxPayableCashEffect = [decimal]-86; OtherAssetsLiabilitiesCashEffect = [decimal]-44
    OtherReinvestment = [decimal]0
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]4567; OperatingIncome = [decimal]527; NetIncome = [decimal]246
    Depreciation = [decimal]191; Capex = [decimal]174; SBC = [decimal]25
    ARCashEffect = [decimal]36; InventoryCashEffect = [decimal]-516; APCashEffect = [decimal]390
    TaxPayableCashEffect = [decimal]-124; OtherAssetsLiabilitiesCashEffect = [decimal]-23
    OtherReinvestment = [decimal]0
}

# Company-defined adjusted earnings inputs.
$adjusted = [ordered]@{
    FY2025OperatingIncome = [decimal]1156; FY2025NetIncome = [decimal]669
    YTD2026OperatingIncome = [decimal]497; YTD2026NetIncome = [decimal]242
    YTD2025OperatingIncome = [decimal]542; YTD2025NetIncome = [decimal]254
    IEEPAOperatingBenefitTTM = [decimal]80
    IEEPAAfterTaxEstimateTTM = [decimal]64 # judgment: $80m at an illustrative 20% tax rate
}

function Get-CoreWorkingCapitalInvestment([System.Collections.IDictionary]$period) {
    return [decimal]-($period.ARCashEffect + $period.InventoryCashEffect + $period.APCashEffect)
}

function Get-AllReportedBalanceSheetInvestment([System.Collections.IDictionary]$period) {
    return [decimal]-($period.ARCashEffect + $period.InventoryCashEffect + $period.APCashEffect +
        $period.TaxPayableCashEffect + $period.OtherAssetsLiabilitiesCashEffect)
}

function Get-TTM([decimal]$annual, [decimal]$currentYTD, [decimal]$priorYTD) {
    return [decimal]($annual + $currentYTD - $priorYTD)
}

# ---------- Known arithmetic check ----------
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Known decimal check: 2 + 3 = $known"

# ---------- Results ----------
$periods = [ordered]@{ FY2025 = $fy2025; FY2024 = $fy2024; FY2023 = $fy2023 }
foreach ($name in $periods.Keys) {
    $p = $periods[$name]
    $coreWC = Get-CoreWorkingCapitalInvestment $p
    $allWC = Get-AllReportedBalanceSheetInvestment $p
    Write-Output ("{0}: Revenue={1}; OperatingIncome={2}; NetIncome={3}; D&A={4}; Capex={5}; CoreWCInvestment={6}; AllReportedBalanceSheetInvestment={7}; SBC={8}; OtherReinvestment={9}" -f
        $name, $p.Revenue, $p.OperatingIncome, $p.NetIncome, $p.Depreciation, $p.Capex, $coreWC, $allWC, $p.SBC, $p.OtherReinvestment)
}

$ttm = [ordered]@{}
foreach ($key in @('Revenue','OperatingIncome','NetIncome','Depreciation','Capex','SBC','OtherReinvestment')) {
    $ttm[$key] = Get-TTM $fy2025[$key] $ytd2026[$key] $ytd2025[$key]
}
$ttmCoreWC = Get-TTM (Get-CoreWorkingCapitalInvestment $fy2025) (Get-CoreWorkingCapitalInvestment $ytd2026) (Get-CoreWorkingCapitalInvestment $ytd2025)
$ttmAllWC = Get-TTM (Get-AllReportedBalanceSheetInvestment $fy2025) (Get-AllReportedBalanceSheetInvestment $ytd2026) (Get-AllReportedBalanceSheetInvestment $ytd2025)
Write-Output ("TTM: Revenue={0}; OperatingIncome={1}; NetIncome={2}; D&A={3}; Capex={4}; CoreWCInvestment={5}; AllReportedBalanceSheetInvestment={6}; SBC={7}; OtherReinvestment={8}" -f
    $ttm.Revenue, $ttm.OperatingIncome, $ttm.NetIncome, $ttm.Depreciation, $ttm.Capex, $ttmCoreWC, $ttmAllWC, $ttm.SBC, $ttm.OtherReinvestment)

$ttmAdjustedOI = Get-TTM $adjusted.FY2025OperatingIncome $adjusted.YTD2026OperatingIncome $adjusted.YTD2025OperatingIncome
$ttmAdjustedNI = Get-TTM $adjusted.FY2025NetIncome $adjusted.YTD2026NetIncome $adjusted.YTD2025NetIncome
$economicOI = [decimal]($ttmAdjustedOI - $adjusted.IEEPAOperatingBenefitTTM)
$economicNI = [decimal]($ttmAdjustedNI - $adjusted.IEEPAAfterTaxEstimateTTM)
Write-Output "TTM company-defined adjusted operating income=$ttmAdjustedOI; adjusted net income=$ttmAdjustedNI"
Write-Output "TTM adjusted further for one-time IEEPA refund: operating income=$economicOI; net income=$economicNI (net income uses judgmental 20% tax rate)"
