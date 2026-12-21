$ErrorActionPreference = 'Stop'

# USD millions. FY25, FY24 and FY23 from FY25 Form 10-K, pp. 47 and 51.
# Nine-month columns from Q3 2026 Form 10-Q, pp. 1 and 4.
# Cash outflows are positive for capex, acquisitions, working capital and advances.
$inputs = [ordered]@{
    Revenue                    = [decimal[]] (21193, 20456, 19093, 15515, 15909)
    OperatingIncome            = [decimal[]] (5818, 5879, 5014, -3561, 4527)
    NetIncome                  = [decimal[]] (3490, 3180, 3129, -4736, 2677)
    ParentNetIncome            = [decimal[]] (3480, 3131, 3068, -4743, 2669)
    DepreciationAndOther       = [decimal[]] (1857, 1672, 1479, 1595, 1365)
    AcquisitionAmortization    = [decimal[]] (1304, 1423, 1642, 923, 993)
    FinancingAmortization      = [decimal[]] (46, 43, 41, 36, 34)
    CashCapex                  = [decimal[]] (1763, 1569, 1388, 1438, 1321)
    FinancedSoftwareHardware   = [decimal[]] (780, 151, 188, 201, 756)
    FinanceLeaseAssetsAdded    = [decimal[]] (924, 221, 279, 597, 763)
    ReceivablesCashFlow        = [decimal[]] (-123, -169, 23, 186, -111)
    PrepaidsCashFlow           = [decimal[]] (-528, -398, -790, -220, -561)
    ContractCostsCashFlow      = [decimal[]] (-252, -267, -246, -197, -179)
    PayablesCashFlow           = [decimal[]] (878, 426, -54, -740, 117)
    ContractLiabilitiesCF      = [decimal[]] (16, 70, 155, 12, 24)
    SBC                        = [decimal[]] (357, 367, 342, 345, 302)
    AcquisitionCash            = [decimal[]] (820, 0, 13, 0, 369)
    MerchantAdvancesMade       = [decimal[]] (1129, 0, 0, 804, 0)
    MerchantAdvancesRecovered  = [decimal[]] (1018, 0, 0, 923, 0)
    SettlementAdvancesNet      = [decimal[]] (525, 801, 0, -108, 614)
    EquityInvestmentsPurchased = [decimal[]] (81, 155, 39, 28, 78)
    OperatingCash              = [decimal[]] (6062, 6631, 5162, 3094, 4118)
    NetInterestExpense         = [decimal[]] (1493, 1195, 976, 1050, 1118)
    GoodwillImpairment         = [decimal[]] (0, 0, 0, 6452, 0)
    DispositionGain            = [decimal[]] (120, 0, 167, 191, 117)
    MerchantRevenue            = [decimal[]] (10140, 9631, 8722, 7502, 7602)
    FinancialRevenue           = [decimal[]] (9664, 9477, 9101, 6988, 7302)
    CorporateRevenue           = [decimal[]] (1389, 1348, 1270, 1025, 1005)
}

function Get-Ltm([decimal[]] $Values) {
    $Values[0] + $Values[3] - $Values[4]
}

if ((Get-Ltm @(100, 0, 0, 60, 50)) -ne 110) { throw 'LTM arithmetic check failed.' }

$inputs.OperatingDA = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.DepreciationAndOther[$i] + $inputs.AcquisitionAmortization[$i]
})
$inputs.WorkingCapital = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
    -($inputs.ReceivablesCashFlow[$i] + $inputs.PrepaidsCashFlow[$i] + $inputs.ContractCostsCashFlow[$i] +
        $inputs.PayablesCashFlow[$i] + $inputs.ContractLiabilitiesCF[$i])
})
$inputs.MerchantAdvancesNet = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.MerchantAdvancesMade[$i] - $inputs.MerchantAdvancesRecovered[$i]
})
$inputs.OperatingCashLessCapexAndAdvances = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.OperatingCash[$i] - $inputs.CashCapex[$i] - $inputs.MerchantAdvancesNet[$i] - $inputs.SettlementAdvancesNet[$i]
})
$inputs.OperatingIncomeBeforeImpairmentAndGains = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
    $inputs.OperatingIncome[$i] + $inputs.GoodwillImpairment[$i] - $inputs.DispositionGain[$i]
})

$inputs.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{
        Line = $_.Key
        LTM = Get-Ltm $_.Value
        FY25 = $_.Value[0]
        FY24 = $_.Value[1]
        FY23 = $_.Value[2]
        '9M26' = $_.Value[3]
        '9M25' = $_.Value[4]
    }
} | Format-Table -AutoSize

$earnings = Get-Ltm $inputs.OperatingIncomeBeforeImpairmentAndGains
$interest = Get-Ltm $inputs.NetInterestExpense
'LTM EBIT before impairment/disposition gains / net interest = {0:N2}x' -f ($earnings / $interest)
