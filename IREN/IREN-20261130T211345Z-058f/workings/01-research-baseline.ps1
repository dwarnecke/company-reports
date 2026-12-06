$ErrorActionPreference = 'Stop'

# USD millions. FY26/FY25/FY24: FY26 10-K F-7 and F-10/11.
# September 2026: FY27 Q1 10-Q pp. 10, 12-13, which reports whole millions.
# September 2025: FY26 Q1 10-Q pp. 10 and 12, which reports thousands.
$inputs = [ordered]@{
    Revenue                      = 707.007, 501.023, 187.192, 228, 240.295
    AiServicesRevenue            = 128.795, 16.394, 3.105, 135, 7.347
    AiLeaseRevenue               = 0, 0, 0, 65, 0
    BitcoinRevenue               = 578.212, 484.629, 184.087, 28, 232.948
    OperatingIncome              = -1046.714, 17.327, -27.234, -186, -76.405
    NetIncome                    = -702.621, 86.941, -28.920, -263, 384.611
    DepreciationAndAmortization  = 417.729, 181.136, 50.470, 148, 85.226
    StockBasedCompensation       = 205.023, 42.642, 23.636, 106, 72.405
    NonHardwareCashCapex         = 2998.006, 573.456, 141.855, 2131, 180.307
    HardwareCashCapex            = 1335.081, 799.171, 338.054, 2693, 100.304
    PurchasedIntangiblesCash     = 107.573, 0, 0, 65, 0
    InvestmentDepositsCash       = 203.439, 19.502, 18.600, 337, 0.266
    RightOfUseAssetDeposits      = 10.184, 0, 0, 0, 0
    AcquisitionCashOutflow       = 92.483, 0, 0, -13, 0
    ReceivablesCashEffect        = -29.434, -9.656, -5.588, -205, -13.090
    OperatingOtherAssetsEffect   = 0.494, 0, 0, 4, 0.169
    OperatingPayablesEffect      = 38.017, 16.689, 10.072, -11, 3.489
    OtherLiabilitiesCashEffect   = 49.506, 2.718, 0.409, 53, 48.679
    PrepaymentsCashEffect        = -67.727, -22.227, 2.940, -1, -12.647
    DeferredRevenueCashEffect    = 1841.662, -1.674, 2.558, 645, 22.457
    TaxReceivablesCashEffect     = 0, -2.581, 0, 0, 2.581
    TaxLiabilitiesCashEffect     = -9.136, 4.911, 1.357, 0, 187.943
    FinancialAssetCashEffect     = 0, 6.530, 0, 0, 0
    OperatingLeaseCashEffect     = 1.319, -0.146, -0.384, 1, -0.044
    OperatingCashFlow            = 2100.418, 245.886, 52.219, 529, 142.353
    AssetImpairment              = 638.805, 7.223, 0, 2, 16.257
    AssetDisposalGain            = -24.908, 4.002, 0.043, 8, -0.013
    HeldForSaleValuationLoss     = 110.622, 2.160, 0, 21, 0
    UnrealizedFinancialGain      = 558.541, 77.518, -3.448, -28, 664.993
    DebtInducementExpense        = 111.799, 0, 0, 0, 0
}

# FY24 Form 20-F/A, Item 5, cash flow statement and Note 29. IFRS, USD millions.
$miningHistory = @(
    @{ Period = 'FY23'; Revenue = 75.509; OperatingSubtotal = -153.851; NetIncome = -171.871; DandA = 30.856;
       Sbc = 14.356; PpeCash = 116.064; HardwareCash = 0; InvestingDeposits = 7.363;
       ReceivablesEffect = 17.641; PayablesEffect = -5.800; BenefitsEffect = -1.175;
       ProvisionsEffect = 3.703; PrepaymentsEffect = -6.617; ReportedCfo = -72.378; BitcoinSaleProceeds = 78.423 }
    @{ Period = 'FY22'; Revenue = 59.037; OperatingSubtotal = 0.307; NetIncome = -419.770; DandA = 7.741;
       Sbc = 13.896; PpeCash = 83.654; HardwareCash = 210.593; InvestingDeposits = 22.038;
       ReceivablesEffect = -0.072; PayablesEffect = 6.476; BenefitsEffect = 2.026;
       ProvisionsEffect = 2.469; PrepaymentsEffect = -4.604; ReportedCfo = -37.480; BitcoinSaleProceeds = 59.037 }
)

function Get-TrailingTotal([decimal]$Annual, [decimal]$NewQuarter, [decimal]$OldQuarter) {
    $Annual + $NewQuarter - $OldQuarter
}

if ((Get-TrailingTotal 100 30 20) -ne 110) { throw 'Trailing-twelve-month check failed.' }
$discountFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $discountFactor *= [decimal]1.1 }
if (([decimal]121 / $discountFactor) -ne 100) { throw 'Decimal discount check failed.' }

function Get-BaselineRow([string]$Name, [decimal[]]$Values) {
    [pscustomobject]@{
        Line = $Name
        LTM = Get-TrailingTotal $Values[0] $Values[3] $Values[4]
        FY26 = $Values[0]
        FY25 = $Values[1]
        FY24 = $Values[2]
        Sep26 = $Values[3]
        Sep25 = $Values[4]
    }
}

$rows = foreach ($line in $inputs.Keys) { Get-BaselineRow $line $inputs[$line] }
$derived = for ($column = 0; $column -lt 5; $column++) {
    $coreCashEffect = [decimal]$inputs.ReceivablesCashEffect[$column] + [decimal]$inputs.OperatingOtherAssetsEffect[$column] +
        [decimal]$inputs.OperatingPayablesEffect[$column] + [decimal]$inputs.OtherLiabilitiesCashEffect[$column] +
        [decimal]$inputs.PrepaymentsCashEffect[$column]
    $deferredRevenue = [decimal]$inputs.DeferredRevenueCashEffect[$column]
    $allCashEffects = $coreCashEffect + $deferredRevenue + [decimal]$inputs.TaxReceivablesCashEffect[$column] +
        [decimal]$inputs.TaxLiabilitiesCashEffect[$column] + [decimal]$inputs.FinancialAssetCashEffect[$column] +
        [decimal]$inputs.OperatingLeaseCashEffect[$column]
    [pscustomobject]@{
        CashPpeCapex = [decimal]$inputs.NonHardwareCashCapex[$column] + [decimal]$inputs.HardwareCashCapex[$column]
        WorkingCapitalInvestmentBeforeDeferredRevenue = -$coreCashEffect
        WorkingCapitalInvestmentWithDeferredRevenue = -($coreCashEffect + $deferredRevenue)
        AllOperatingAssetLiabilityCashEffects = $allCashEffects
        OperatingCashFlowBeforeDeferredRevenueEffect = [decimal]$inputs.OperatingCashFlow[$column] - $deferredRevenue
        OperatingIncomeBeforeImpairmentsAndDisposals = [decimal]$inputs.OperatingIncome[$column] +
            [decimal]$inputs.AssetImpairment[$column] - [decimal]$inputs.AssetDisposalGain[$column]
    }
}
foreach ($name in $derived[0].PSObject.Properties.Name) {
    $rows += Get-BaselineRow $name ($derived | ForEach-Object { $_.$name })
}
$rows | Format-Table -AutoSize

$miningHistory | ForEach-Object {
    $workingCapitalCashEffect = [decimal]$_.ReceivablesEffect + [decimal]$_.PayablesEffect +
        [decimal]$_.BenefitsEffect + [decimal]$_.ProvisionsEffect + [decimal]$_.PrepaymentsEffect
    [pscustomobject]@{
        Period = $_.Period
        Revenue = $_.Revenue
        OperatingSubtotalBeforeInterestFxTaxes = $_.OperatingSubtotal
        NetIncome = $_.NetIncome
        DepreciationAndAmortization = $_.DandA
        StockBasedCompensation = $_.Sbc
        CashPpeCapex = [decimal]$_.PpeCash + [decimal]$_.HardwareCash
        InvestingDeposits = $_.InvestingDeposits
        ApproximateWorkingCapitalInvestment = -$workingCapitalCashEffect
        IFRSOperatingCashFlow = $_.ReportedCfo
        BitcoinSaleProceedsClassifiedInInvesting = $_.BitcoinSaleProceeds
        OperatingCashFlowIncludingBitcoinSaleProceeds = [decimal]$_.ReportedCfo + [decimal]$_.BitcoinSaleProceeds
    }
} | Format-List
