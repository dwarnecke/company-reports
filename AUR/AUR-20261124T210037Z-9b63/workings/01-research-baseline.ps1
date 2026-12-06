$ErrorActionPreference = 'Stop'

# Aurora Innovation baseline inputs, USD millions unless noted.
# TTM = FY2025 + 9M2026 - 9M2025.
$fy2025 = [ordered]@{
    Revenue = [decimal]3
    CostOfRevenue = [decimal]17
    OperatingIncome = [decimal]-901
    NetIncome = [decimal]-816
    DepreciationAndAmortization = [decimal]30
    RightOfUseAssetReduction = [decimal]28
    Capex = [decimal]31
    StockBasedCompensation = [decimal]188
    ResearchAndDevelopment = [decimal]745
    OtherOperatingAssetsCashFlowEffect = [decimal]-9
    OtherOperatingLiabilitiesCashFlowEffect = [decimal]67
    OperatingLeaseLiabilitiesCashFlowEffect = [decimal]-29
    CashFromOperations = [decimal]-581
    DerivativeFairValueIncome = [decimal]29
    OtherIncome = [decimal]56
    AcquisitionAndBoughtIntangibleCash = [decimal]0
    CapitalizedSoftwareAndRAndD = [decimal]0
}

$fy2024 = [ordered]@{
    Revenue = [decimal]0
    CostOfRevenue = [decimal]0
    OperatingIncome = [decimal]-786
    NetIncome = [decimal]-748
    DepreciationAndAmortization = [decimal]21
    RightOfUseAssetReduction = [decimal]28
    Capex = [decimal]34
    StockBasedCompensation = [decimal]144
    ResearchAndDevelopment = [decimal]676
    OtherOperatingAssetsCashFlowEffect = [decimal]-22
    OtherOperatingLiabilitiesCashFlowEffect = [decimal]-3
    OperatingLeaseLiabilitiesCashFlowEffect = [decimal]-26
    CashFromOperations = [decimal]-611
    DerivativeFairValueIncome = [decimal]-24
    OtherIncome = [decimal]62
    AcquisitionAndBoughtIntangibleCash = [decimal]0
    CapitalizedSoftwareAndRAndD = [decimal]0
}

$fy2023 = [ordered]@{
    Revenue = [decimal]0
    CostOfRevenue = [decimal]0
    OperatingIncome = [decimal]-835
    NetIncome = [decimal]-796
    DepreciationAndAmortization = [decimal]21
    RightOfUseAssetReduction = [decimal]27
    Capex = [decimal]15
    StockBasedCompensation = [decimal]160
    ResearchAndDevelopment = [decimal]716
    OtherOperatingAssetsCashFlowEffect = [decimal]1
    OtherOperatingLiabilitiesCashFlowEffect = [decimal]22
    OperatingLeaseLiabilitiesCashFlowEffect = [decimal]-25
    CashFromOperations = [decimal]-598
    DerivativeFairValueIncome = [decimal]-20
    OtherIncome = [decimal]59
    AcquisitionAndBoughtIntangibleCash = [decimal]0
    CapitalizedSoftwareAndRAndD = [decimal]0
}

$nineMonths2026 = [ordered]@{
    Revenue = [decimal]6
    CostOfRevenue = [decimal]21
    OperatingIncome = [decimal]-767
    NetIncome = [decimal]-727
    DepreciationAndAmortization = [decimal]18
    RightOfUseAssetReduction = [decimal]20
    Capex = [decimal]92
    StockBasedCompensation = [decimal]160
    ResearchAndDevelopment = [decimal]609
    OtherOperatingAssetsCashFlowEffect = [decimal]-2
    OtherOperatingLiabilitiesCashFlowEffect = [decimal]2
    OperatingLeaseLiabilitiesCashFlowEffect = [decimal]-19
    CashFromOperations = [decimal]-554
    DerivativeFairValueIncome = [decimal]-4
    OtherIncome = [decimal]44
    AcquisitionAndBoughtIntangibleCash = [decimal]0
    CapitalizedSoftwareAndRAndD = [decimal]0
}

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]2
    CostOfRevenue = [decimal]11
    OperatingIncome = [decimal]-663
    NetIncome = [decimal]-610
    DepreciationAndAmortization = [decimal]17
    RightOfUseAssetReduction = [decimal]21
    Capex = [decimal]23
    StockBasedCompensation = [decimal]140
    ResearchAndDevelopment = [decimal]551
    OtherOperatingAssetsCashFlowEffect = [decimal]-6
    OtherOperatingLiabilitiesCashFlowEffect = [decimal]46
    OperatingLeaseLiabilitiesCashFlowEffect = [decimal]-21
    CashFromOperations = [decimal]-435
    DerivativeFairValueIncome = [decimal]12
    OtherIncome = [decimal]41
    AcquisitionAndBoughtIntangibleCash = [decimal]0
    CapitalizedSoftwareAndRAndD = [decimal]0
}

# Known arithmetic check required before the filing-derived calculations.
$knownCheck = [decimal]1 + [decimal]2
if ($knownCheck -ne [decimal]3) { throw 'Decimal arithmetic check failed.' }
Write-Output "Known decimal check: 1 + 2 = $knownCheck"

function Get-Ttm([string]$line) {
    return [decimal]$fy2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
}

function Get-OperatingWorkingCapitalInvestment($period) {
    # Positive means a use of cash. Lease-liability cash timing is excluded.
    return -([decimal]$period.OtherOperatingAssetsCashFlowEffect + [decimal]$period.OtherOperatingLiabilitiesCashFlowEffect)
}

function Get-WorkingCapitalInvestmentIncludingLeases($period) {
    # Positive means a use of cash. Shown as a sensitivity because the cash-flow
    # statement aggregates current and non-current operating balances.
    return -([decimal]$period.OtherOperatingAssetsCashFlowEffect +
        [decimal]$period.OtherOperatingLiabilitiesCashFlowEffect +
        [decimal]$period.OperatingLeaseLiabilitiesCashFlowEffect)
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','CostOfRevenue','OperatingIncome','NetIncome','DepreciationAndAmortization','RightOfUseAssetReduction','Capex','StockBasedCompensation','ResearchAndDevelopment','CashFromOperations','DerivativeFairValueIncome','OtherIncome','AcquisitionAndBoughtIntangibleCash','CapitalizedSoftwareAndRAndD')) {
    $ttm[$line] = Get-Ttm $line
}

$ttmNonLeaseWorkingCapitalCashEffect =
    (Get-Ttm 'OtherOperatingAssetsCashFlowEffect') +
    (Get-Ttm 'OtherOperatingLiabilitiesCashFlowEffect')
$ttmWorkingCapitalInvestment = -$ttmNonLeaseWorkingCapitalCashEffect
$ttmWorkingCapitalInvestmentIncludingLeases = -(
    $ttmNonLeaseWorkingCapitalCashEffect +
    (Get-Ttm 'OperatingLeaseLiabilitiesCashFlowEffect')
)
$ttmGrossProfit = $ttm.Revenue - $ttm.CostOfRevenue
$ttmGrossMargin = $ttmGrossProfit / $ttm.Revenue
$ttmFreeCashFlow = $ttm.CashFromOperations - $ttm.Capex
$ttmOperatingLossExSbc = $ttm.OperatingIncome + $ttm.StockBasedCompensation
$ttmNetLossExcludingDerivativeAndOtherIncome =
    $ttm.NetIncome - $ttm.DerivativeFairValueIncome - $ttm.OtherIncome

$output = [ordered]@{
    TTM_Revenue = $ttm.Revenue
    TTM_CostOfRevenue = $ttm.CostOfRevenue
    TTM_GrossProfit = $ttmGrossProfit
    TTM_GrossMarginPercent = $ttmGrossMargin * [decimal]100
    TTM_OperatingIncome = $ttm.OperatingIncome
    TTM_OperatingIncome_ExcludingSBC = $ttmOperatingLossExSbc
    TTM_NetIncome = $ttm.NetIncome
    TTM_DepreciationAndAmortization = $ttm.DepreciationAndAmortization
    TTM_RightOfUseAssetReduction = $ttm.RightOfUseAssetReduction
    TTM_Capex = $ttm.Capex
    TTM_StockBasedCompensation = $ttm.StockBasedCompensation
    TTM_ResearchAndDevelopment = $ttm.ResearchAndDevelopment
    TTM_OperatingWorkingCapitalInvestment_ExLeases = $ttmWorkingCapitalInvestment
    TTM_WorkingCapitalInvestment_IncludingLeases = $ttmWorkingCapitalInvestmentIncludingLeases
    TTM_CashFromOperations = $ttm.CashFromOperations
    TTM_FreeCashFlow = $ttmFreeCashFlow
    TTM_DerivativeFairValueIncome = $ttm.DerivativeFairValueIncome
    TTM_OtherIncome = $ttm.OtherIncome
    TTM_NetLoss_ExcludingDerivativeAndOtherIncome = $ttmNetLossExcludingDerivativeAndOtherIncome
    TTM_AcquisitionAndBoughtIntangibleCash = $ttm.AcquisitionAndBoughtIntangibleCash
    TTM_CapitalizedSoftwareAndRAndD = $ttm.CapitalizedSoftwareAndRAndD
    FY2025_OperatingWorkingCapitalInvestment_ExLeases = Get-OperatingWorkingCapitalInvestment $fy2025
    FY2024_OperatingWorkingCapitalInvestment_ExLeases = Get-OperatingWorkingCapitalInvestment $fy2024
    FY2023_OperatingWorkingCapitalInvestment_ExLeases = Get-OperatingWorkingCapitalInvestment $fy2023
    FY2025_WorkingCapitalInvestment_IncludingLeases = Get-WorkingCapitalInvestmentIncludingLeases $fy2025
    FY2024_WorkingCapitalInvestment_IncludingLeases = Get-WorkingCapitalInvestmentIncludingLeases $fy2024
    FY2023_WorkingCapitalInvestment_IncludingLeases = Get-WorkingCapitalInvestmentIncludingLeases $fy2023
}

$output.GetEnumerator() | ForEach-Object { '{0} = {1}' -f $_.Key, $_.Value }
