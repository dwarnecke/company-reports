$ErrorActionPreference = 'Stop'
$usdPerEur = [decimal]'1.0894'

# EUR millions. Columns are FY25, FY24, FY23, nine months FY26, nine months FY25.
# SAP FY25 Form 20-F and Q3 2026 Quarterly Statement, IFRS statements.
$inputs = [ordered]@{
    Revenue                = 36800, 34176, 31207, 29703, 27116
    Cloud                  = 21023, 17141, 13664, 18911, 15413
    CloudErpSuite          = 18119, 14165, 10626, 16662, 13258
    Licenses               = 990, 1399, 1764, 395, 538
    Support                = 10525, 11290, 11496, 7342, 7969
    Services               = 4262, 4346, 4283, 3055, 3196
    CostOfCloud            = 5480, 4660, 3884, 4867, 3912
    CostOfLicensesSupport  = 1313, 1262, 1383, 822, 909
    CostOfServices         = 3193, 3321, 3407, 2304, 2397
    EBIT                   = 9617, 4665, 5799, 8313, 7276
    ProfitBeforeTax        = 10270, 4764, 5341, 8755, 7715
    IncomeTaxExpense       = 2944, 1614, 1741, 2331, 2119
    NetIncome              = 7326, 3150, 5964, 6424, 5596
    ContinuingNetIncome    = 7326, 3150, 3600, 6424, 5596
    ParentNetIncome        = 7161, 3124, 6139, 6360, 5481
    ContinuingParentIncome = 7161, 3124, 3634, 6360, 5481
    Depreciation           = 1311, 1280, 1373, 954, 986
    Capex                  = 739, 797, 785, 521, 559
    DisposalProceeds       = 121, 122, 99, 85, 110
    AcquisitionCash        = 702, 1114, 1168, 1829, 700
    RAndDExpense           = 6633, 6514, 6324, 5411, 4935
    StockCompExpense       = 1695, 2385, 2220, 1227, 1379
    StockCompCash          = 817, 1282, 1091, 440, 691
    ReceivablesCash        = -388, -247, -393, -142, 679
    OtherAssetsCash        = -1315, -632, -700, -55, -365
    PayablesProvisionsCash = -308, 603, 633, -564, -1676
    ContractLiabilityCash  = 1336, 869, 443, 1371, 1492
    OperatingCash          = 9156, 5207, 6134, 8586, 7859
    LeasePrincipal         = 299, 310, 332, 182, 204
    RestructuringExpense   = 3, 3144, 215, 16, 0
    TeradataExpense        = 387, 0, 0, 29, 0
    USComplianceExpense    = 0, -11, 155, 0, 0
    OperatingCashTax       = 2198, 2277, 2161, 2063, 1280
    SAPReportedFreeCash    = 8239, 4222, 5116, 7968, 7205
    NetEquitySecurityGains = 764, 461, -145, 680, 555
}

# SAP Form 20-F notes C.1-C.2 and D.3. EUR millions.
$segmentInputs = [ordered]@{
    ATSRevenue = 32847, 30248
    ATSProfit = 13345, 11253
    CoreRevenue = 3953, 3927
    CoreProfit = 432, 283
    FY25OtherExpenses = 3358
    FY25AcquisitionCharges = 411
    FY25SoftwareDatabaseOtherAdditions = 30
    FY24SoftwareDatabaseOtherAdditions = 20
    FY23SoftwareDatabaseOtherAdditions = 22
    FY25NonMAndAIntangibleAdditions = 79
    FY24NonMAndAIntangibleAdditions = 89
    FY23NonMAndAIntangibleAdditions = 84
    FY25MAndAIntangibleAdditions = 206
    FY24MAndAIntangibleAdditions = 502
    FY23MAndAIntangibleAdditions = 476
}
# Group and backlog amounts from SAP FY25 reporting and Q3 2026 statement. EUR millions.
$fy25CurrentCloudBacklog = [decimal]21052
$fy24CurrentCloudBacklog = [decimal]18078
$q3CurrentCloudBacklog = [decimal]24144
$priorQ3CurrentCloudBacklog = [decimal]18839
$teradataCashBookedEur = [decimal]408
$teradataCashPaidUsd = [decimal]480

if (([decimal]100 * $usdPerEur) -ne [decimal]'108.94') {
    throw 'Known conversion failed'
}
'Known calculation: EUR 100 x 1.0894 = USD 108.94'

function Write-Series($Name, [decimal[]]$Values) {
    $ttm = $Values[0] + $Values[3] - $Values[4]
    $ordered = @($ttm) + $Values
    $dollars = $ordered | ForEach-Object { ($_ * $usdPerEur).ToString('F2') }
    '{0} | {1} | {2}' -f $Name, ($ordered -join ', '), ($dollars -join ', ')
}

[decimal[]]$workingCapital = foreach ($i in 0..4) {
    -([decimal]$inputs.ReceivablesCash[$i] + $inputs.OtherAssetsCash[$i] +
      $inputs.PayablesProvisionsCash[$i] + $inputs.ContractLiabilityCash[$i])
}
[decimal[]]$freeCash = foreach ($i in 0..4) {
    [decimal]$inputs.OperatingCash[$i] - $inputs.Capex[$i] +
        $inputs.DisposalProceeds[$i] - $inputs.LeasePrincipal[$i]
}
[decimal[]]$adjustedEbit = foreach ($i in 0..4) {
    [decimal]$inputs.EBIT[$i] + $inputs.RestructuringExpense[$i] +
        $inputs.TeradataExpense[$i] + $inputs.USComplianceExpense[$i]
}
$inputs['WorkingCapitalInvestment'] = $workingCapital
$inputs['FreeCashFlowFromRoundedLines'] = $freeCash
$inputs['EBITBeforeIdentifiedCharges'] = $adjustedEbit

'Series | EURm TTM, FY25, FY24, FY23, 9M26, 9M25 | USDm, same order'
foreach ($item in $inputs.GetEnumerator()) {
    Write-Series $item.Key $item.Value
}

'Additional inputs and results | EURm | USDm'
foreach ($item in $segmentInputs.GetEnumerator()) {
    [decimal[]]$values = @($item.Value)
    '{0} | {1} | {2}' -f $item.Key, ($values -join ', '),
        (($values | ForEach-Object { ($_ * $usdPerEur).ToString('F2') }) -join ', ')
}
$reconcilingCosts = [decimal]$segmentInputs.ATSProfit[0] + $segmentInputs.CoreProfit[0] - $inputs.EBIT[0]
'FY25 corporate costs and adjustments | {0} | {1:F2}' -f $reconcilingCosts, ($reconcilingCosts * $usdPerEur)
$backlogs = $fy25CurrentCloudBacklog, $fy24CurrentCloudBacklog, $q3CurrentCloudBacklog, $priorQ3CurrentCloudBacklog
'Current cloud backlog FY25, FY24, Q3 26, Q3 25 | {0} | {1}' -f ($backlogs -join ', '),
    (($backlogs | ForEach-Object { ($_ * $usdPerEur).ToString('F2') }) -join ', ')
'Teradata cash in filed EUR at study FX | {0} | {1:F2}' -f $teradataCashBookedEur, ($teradataCashBookedEur * $usdPerEur)
'Teradata cash in the settlement currency | USDm {0}' -f $teradataCashPaidUsd
$ttmFreeCashBeforeSettlement = [decimal]$inputs.SAPReportedFreeCash[0] +
    $inputs.SAPReportedFreeCash[3] - $inputs.SAPReportedFreeCash[4] + $teradataCashBookedEur
'TTM SAP FCF before Teradata cash (only) | EURm {0} | USDm {1:F2}' -f
    $ttmFreeCashBeforeSettlement, ($ttmFreeCashBeforeSettlement * $usdPerEur)

foreach ($i in 0..4) {
    $cloudMargin = 100 * ([decimal]$inputs.Cloud[$i] - $inputs.CostOfCloud[$i]) / $inputs.Cloud[$i]
    $softwareRevenue = [decimal]$inputs.Licenses[$i] + $inputs.Support[$i]
    $softwareMargin = 100 * ($softwareRevenue - $inputs.CostOfLicensesSupport[$i]) / $softwareRevenue
    $servicesMargin = 100 * ([decimal]$inputs.Services[$i] - $inputs.CostOfServices[$i]) / $inputs.Services[$i]
    'Margins for input column {0} | cloud {1:F2}% | license and support {2:F2}% | services {3:F2}%' -f
        $i, $cloudMargin, $softwareMargin, $servicesMargin
}
