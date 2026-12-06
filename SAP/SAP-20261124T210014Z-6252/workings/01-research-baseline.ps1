Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# SAP research-stage calculation bridge. All monetary inputs are EUR millions.
# Source inputs: SAP 2025 Form 20-F, pp. F-5 and F-9; SAP Q3 2026
# Quarterly Statement, pp. 9 and 11. Positive capex/acquisition inputs mean cash spent.
$fy2025 = [ordered]@{
    Revenue = [decimal]36800
    CloudRevenue = [decimal]21023
    LicenseSupportRevenue = [decimal]11515
    ServicesRevenue = [decimal]4262
    CostCloud = [decimal]5480
    CostLicenseSupport = [decimal]1313
    CostServices = [decimal]3193
    OperatingIncome = [decimal]9617
    ProfitAfterTax = [decimal]7326
    NetIncomeOwners = [decimal]7161
    DepreciationAmortization = [decimal]1311
    CashCapex = [decimal]739
    ShareBasedCompensation = [decimal]1695
    ResearchDevelopment = [decimal]6633
    Acquisitions = [decimal]702
    OperatingCashFlow = [decimal]9156
    AssetSaleProceeds = [decimal]121
    LeasePayments = [decimal]299
    WorkingCapitalReceivablesCashEffect = [decimal]-388
    WorkingCapitalOtherAssetsCashEffect = [decimal]-1315
    WorkingCapitalPayablesAndOtherLiabilitiesCashEffect = [decimal]-308
    WorkingCapitalContractLiabilitiesCashEffect = [decimal]1336
}

$nineMonths2026 = [ordered]@{
    Revenue = [decimal]29703
    CloudRevenue = [decimal]18911
    LicenseSupportRevenue = [decimal]7736
    ServicesRevenue = [decimal]3055
    CostCloud = [decimal]4867
    CostLicenseSupport = [decimal]822
    CostServices = [decimal]2304
    OperatingIncome = [decimal]8313
    ProfitAfterTax = [decimal]6424
    NetIncomeOwners = [decimal]6360
    DepreciationAmortization = [decimal]954
    CashCapex = [decimal]521
    ShareBasedCompensation = [decimal]1227
    ResearchDevelopment = [decimal]5411
    Acquisitions = [decimal]1829
    OperatingCashFlow = [decimal]8586
    AssetSaleProceeds = [decimal]85
    LeasePayments = [decimal]182
    WorkingCapitalReceivablesCashEffect = [decimal]-142
    WorkingCapitalOtherAssetsCashEffect = [decimal]-55
    WorkingCapitalPayablesAndOtherLiabilitiesCashEffect = [decimal]-564
    WorkingCapitalContractLiabilitiesCashEffect = [decimal]1371
}

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]27116
    CloudRevenue = [decimal]15413
    LicenseSupportRevenue = [decimal]8507
    ServicesRevenue = [decimal]3196
    CostCloud = [decimal]3912
    CostLicenseSupport = [decimal]909
    CostServices = [decimal]2397
    OperatingIncome = [decimal]7276
    ProfitAfterTax = [decimal]5596
    NetIncomeOwners = [decimal]5481
    DepreciationAmortization = [decimal]986
    CashCapex = [decimal]559
    ShareBasedCompensation = [decimal]1379
    ResearchDevelopment = [decimal]4935
    Acquisitions = [decimal]700
    OperatingCashFlow = [decimal]7859
    AssetSaleProceeds = [decimal]110
    LeasePayments = [decimal]204
    WorkingCapitalReceivablesCashEffect = [decimal]679
    WorkingCapitalOtherAssetsCashEffect = [decimal]-365
    WorkingCapitalPayablesAndOtherLiabilitiesCashEffect = [decimal]-1676
    WorkingCapitalContractLiabilitiesCashEffect = [decimal]1492
}

$annualWorkingCapitalInputs = [ordered]@{
    FY2025 = @([decimal]-388, [decimal]-1315, [decimal]-308, [decimal]1336)
    FY2024 = @([decimal]-247, [decimal]-632, [decimal]603, [decimal]869)
    FY2023 = @([decimal]-393, [decimal]-700, [decimal]633, [decimal]443)
}

$bondMaturities = [ordered]@{
    CommercialPaperWithin364Days = [decimal]500
    Notes2027 = [decimal]1000
    Notes2028 = [decimal]1800
    Notes2029 = [decimal]1650
    Notes2030 = [decimal]500
    Notes2031 = [decimal]2100
    Notes2033 = [decimal]1000
}

# Gartner's December 2025 broad enterprise-application forecast. The implied
# 2024 market size is only an orientation because both forecast inputs are rounded.
$enterpriseApplications2029UsdBillions = [decimal]740
$enterpriseApplications2024To2029Cagr = [decimal]0.128
$enterpriseApplicationsGrowthYears = 5

# Items shown separately by SAP or in its IFRS/non-IFRS reconciliation. These
# are kept outside the core TTM hashtables so the normalization judgment is visible.
$oneOffInputs = [ordered]@{
    Fy2025RestructuringExpense = [decimal]3
    Fy2025TeradataExpense = [decimal]387
    Fy2025AcquisitionRelatedCharges = [decimal]411
    Fy2025NetEquitySecuritiesGain = [decimal]764
    NineMonths2026RestructuringExpense = [decimal]16
    NineMonths2026TeradataExpense = [decimal]29
    NineMonths2026AcquisitionRelatedCharges = [decimal]281
    NineMonths2026NetEquitySecuritiesGain = [decimal]680
    NineMonths2025RestructuringExpense = [decimal]0
    NineMonths2025TeradataExpense = [decimal]0
    NineMonths2025AcquisitionRelatedCharges = [decimal]313
    NineMonths2025NetEquitySecuritiesGain = [decimal]555
    Fy2024OperatingIncome = [decimal]4665
    Fy2024RestructuringExpense = [decimal]3144
    Fy2023OperatingIncome = [decimal]5799
    Fy2023RestructuringExpense = [decimal]215
    Fy2023RegulatoryComplianceExpense = [decimal]155
}

# Known-calculation check required by the common policy.
$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) {
    throw "Decimal arithmetic check failed: expected 5, got $knownCheck"
}

function Get-TtmValue {
    param(
        [Parameter(Mandatory)] [string]$Line
    )
    return [decimal]$fy2025[$Line] + [decimal]$nineMonths2026[$Line] - [decimal]$nineMonths2025[$Line]
}

function Get-WorkingCapitalInvestment {
    param(
        [Parameter(Mandatory)] [decimal[]]$CashEffects
    )
    [decimal]$cashEffect = [decimal]0
    foreach ($cashFlow in $CashEffects) {
        $cashEffect += $cashFlow
    }
    return -$cashEffect
}

function Get-MarginPercent {
    param(
        [Parameter(Mandatory)] [decimal]$Revenue,
        [Parameter(Mandatory)] [decimal]$Cost
    )
    return (($Revenue - $Cost) / $Revenue) * [decimal]100
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = Get-TtmValue -Line $line
}

$ttmWorkingCapitalCashEffects = @(
    $ttm.WorkingCapitalReceivablesCashEffect,
    $ttm.WorkingCapitalOtherAssetsCashEffect,
    $ttm.WorkingCapitalPayablesAndOtherLiabilitiesCashEffect,
    $ttm.WorkingCapitalContractLiabilitiesCashEffect
)
$ttmWorkingCapitalInvestment = Get-WorkingCapitalInvestment -CashEffects $ttmWorkingCapitalCashEffects

$annualWorkingCapitalInvestment = [ordered]@{}
foreach ($period in $annualWorkingCapitalInputs.Keys) {
    $annualWorkingCapitalInvestment[$period] = Get-WorkingCapitalInvestment -CashEffects $annualWorkingCapitalInputs[$period]
}

$ttmFreeCashFlowComponentBridge = $ttm.OperatingCashFlow - $ttm.CashCapex + $ttm.AssetSaleProceeds - $ttm.LeasePayments
$totalNominalDebt = [decimal]0
foreach ($amount in $bondMaturities.Values) {
    $totalNominalDebt += $amount
}

[decimal]$enterpriseApplicationsGrowthFactor = [decimal]1
for ($year = 1; $year -le $enterpriseApplicationsGrowthYears; $year++) {
    $enterpriseApplicationsGrowthFactor *= ([decimal]1 + $enterpriseApplications2024To2029Cagr)
}
$impliedEnterpriseApplications2024UsdBillions = $enterpriseApplications2029UsdBillions / $enterpriseApplicationsGrowthFactor

$ttmRestructuringExpense = $oneOffInputs.Fy2025RestructuringExpense + $oneOffInputs.NineMonths2026RestructuringExpense - $oneOffInputs.NineMonths2025RestructuringExpense
$ttmTeradataExpense = $oneOffInputs.Fy2025TeradataExpense + $oneOffInputs.NineMonths2026TeradataExpense - $oneOffInputs.NineMonths2025TeradataExpense
$ttmAcquisitionRelatedCharges = $oneOffInputs.Fy2025AcquisitionRelatedCharges + $oneOffInputs.NineMonths2026AcquisitionRelatedCharges - $oneOffInputs.NineMonths2025AcquisitionRelatedCharges
$ttmNetEquitySecuritiesGain = $oneOffInputs.Fy2025NetEquitySecuritiesGain + $oneOffInputs.NineMonths2026NetEquitySecuritiesGain - $oneOffInputs.NineMonths2025NetEquitySecuritiesGain
$mechanicalTtmOperatingIncomeBeforeRestructuringAndTeradata = $ttm.OperatingIncome + $ttmRestructuringExpense + $ttmTeradataExpense
$mechanicalFy2025OperatingIncomeBeforeRestructuringAndTeradata = $fy2025.OperatingIncome + $oneOffInputs.Fy2025RestructuringExpense + $oneOffInputs.Fy2025TeradataExpense
$mechanicalFy2024OperatingIncomeBeforeRestructuring = $oneOffInputs.Fy2024OperatingIncome + $oneOffInputs.Fy2024RestructuringExpense
$mechanicalFy2023OperatingIncomeBeforeRestructuringAndRegulatory = $oneOffInputs.Fy2023OperatingIncome + $oneOffInputs.Fy2023RestructuringExpense + $oneOffInputs.Fy2023RegulatoryComplianceExpense

Write-Output "Known decimal check: 2 + 3 = $knownCheck"
Write-Output ""
Write-Output "SAP TTM through 2026-09-30 (EUR millions)"
foreach ($line in @('Revenue','OperatingIncome','ProfitAfterTax','NetIncomeOwners','DepreciationAmortization','CashCapex','ShareBasedCompensation','ResearchDevelopment','Acquisitions','OperatingCashFlow')) {
    Write-Output ("{0,-34} {1,12:N0}" -f $line, $ttm[$line])
}
Write-Output ("{0,-34} {1,12:N0}" -f 'WorkingCapitalInvestment', $ttmWorkingCapitalInvestment)
Write-Output ("{0,-34} {1,12:N0}" -f 'FreeCashFlowComponentBridge', $ttmFreeCashFlowComponentBridge)
Write-Output ""
Write-Output "Working-capital investment: positive is a use of cash; negative is a source (EUR millions)"
foreach ($period in $annualWorkingCapitalInvestment.Keys) {
    Write-Output ("{0,-34} {1,12:N0}" -f $period, $annualWorkingCapitalInvestment[$period])
}
Write-Output ("{0,-34} {1,12:N0}" -f 'TTM through 2026-09-30', $ttmWorkingCapitalInvestment)
Write-Output ""
Write-Output "TTM gross margins"
Write-Output ("{0,-34} {1,11:N1}%" -f 'Cloud', (Get-MarginPercent -Revenue $ttm.CloudRevenue -Cost $ttm.CostCloud))
Write-Output ("{0,-34} {1,11:N1}%" -f 'Licenses and support', (Get-MarginPercent -Revenue $ttm.LicenseSupportRevenue -Cost $ttm.CostLicenseSupport))
Write-Output ("{0,-34} {1,11:N1}%" -f 'Services', (Get-MarginPercent -Revenue $ttm.ServicesRevenue -Cost $ttm.CostServices))
Write-Output ""
Write-Output "Nominal bonds and commercial paper at 2026-09-30 (EUR millions)"
foreach ($maturity in $bondMaturities.Keys) {
    Write-Output ("{0,-34} {1,12:N0}" -f $maturity, $bondMaturities[$maturity])
}
Write-Output ("{0,-34} {1,12:N0}" -f 'Total', $totalNominalDebt)
Write-Output ""
Write-Output "Broad enterprise-application market orientation (USD billions)"
Write-Output ("{0,-34} {1,12:N1}" -f 'Implied 2024 market size', $impliedEnterpriseApplications2024UsdBillions)
Write-Output ("{0,-34} {1,12:N1}" -f 'Gartner 2029 forecast', $enterpriseApplications2029UsdBillions)
Write-Output ""
Write-Output "Mechanical normalization diagnostics (EUR millions; not valuation recommendations)"
Write-Output ("{0,-54} {1,12:N0}" -f 'TTM restructuring expense', $ttmRestructuringExpense)
Write-Output ("{0,-54} {1,12:N0}" -f 'TTM Teradata expense', $ttmTeradataExpense)
Write-Output ("{0,-54} {1,12:N0}" -f 'TTM acquisition-related charges (not added back)', $ttmAcquisitionRelatedCharges)
Write-Output ("{0,-54} {1,12:N0}" -f 'TTM net equity-securities gain below operating profit', $ttmNetEquitySecuritiesGain)
Write-Output ("{0,-54} {1,12:N0}" -f 'TTM operating income before restructuring/Teradata', $mechanicalTtmOperatingIncomeBeforeRestructuringAndTeradata)
Write-Output ("{0,-54} {1,12:N0}" -f 'FY2025 operating income before restructuring/Teradata', $mechanicalFy2025OperatingIncomeBeforeRestructuringAndTeradata)
Write-Output ("{0,-54} {1,12:N0}" -f 'FY2024 operating income before restructuring', $mechanicalFy2024OperatingIncomeBeforeRestructuring)
Write-Output ("{0,-54} {1,12:N0}" -f 'FY2023 operating income before restructuring/regulatory', $mechanicalFy2023OperatingIncomeBeforeRestructuringAndRegulatory)
