$ErrorActionPreference = 'Stop'

# USD millions. Fiscal year ends December 31. Values in cash flow rows keep the filing's signs.
# Fiserv 2025 10-K, consolidated income and cash flow statements, Notes 1, 6, 11 and 19.
# Fiserv September 2026 10-Q, consolidated statements, Notes 5, 10, 15, 16 and 18.
# Older inputs are from the 2023 10-K consolidated statements.
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25', 'FY22', 'FY21')
$inputs = [ordered]@{
    Revenue                = @(21193, 20456, 19093, 15515, 15909, 17737, 16226)
    OperatingIncome        = @(5818, 5879, 5014, -3561, 4527, 3740, 2288)
    NetIncome              = @(3490, 3180, 3129, -4736, 2677, 2582, 1403)
    ParentNetIncome        = @(3480, 3131, 3068, -4743, 2669, 2530, 1334)
    OtherDA                = @(1857, 1672, 1479, 1595, 1365, 1320, 1158)
    AcquiredIntangibleDA    = @(1304, 1423, 1642, 923, 993, 1849, 2038)
    FinancingAmortization   = @(46, 43, 41, 36, 34, 43, 52)
    CashCapex               = @(-1763, -1569, -1388, -1438, -1321, -1479, -1160)
    GrossCapitalizedSoftware= @(1100, 942, 870, $null, $null, 807, 613)
    Receivables             = @(-123, -169, 23, 186, -111, -770, -358)
    PrepaidAndOtherAssets   = @(-528, -398, -790, -220, -561, -253, -248)
    ContractCosts           = @(-252, -267, -246, -197, -179, -290, -269)
    PayablesAndOtherLiabs   = @(878, 426, -54, -740, 117, 511, 303)
    ContractLiabilities     = @(16, 70, 155, 12, 24, 58, 77)
    ShareBasedCompensation  = @(357, 367, 342, 345, 302, 323, 239)
    BusinessAcquisitions    = @(-820, 0, -13, 0, -369, -988, -848)
    MerchantAdvanceFunding  = @(-1129, $null, 0, -804, 0, $null, $null)
    MerchantAdvanceReturns  = @(1018, $null, 0, 923, 0, $null, $null)
    SettlementAdvances      = @(-525, -801, 0, 108, -614, $null, $null)
    HeldForSaleFunding      = @(0, 0, 0, -157, 0, $null, $null)
    HeldForSaleReturns      = @(0, 0, 0, 157, 0, $null, $null)
    FinancedSoftware        = @(578, 151, 188, 170, 554, $null, $null)
    FinancedHardware        = @(202, 0, 0, 31, 202, $null, $null)
    NewFinanceLeaseAssets   = @(924, 221, 279, 597, 763, $null, $null)
    OperatingCashFlow       = @(6062, 6631, 5162, 3094, 4118, 4618, 4034)
    DispositionGain         = @(120, 0, 167, 191, 117, 54, 0)
    GoodwillImpairment      = @(0, 0, 0, 6452, 0, 0, 0)
    GoodwillTaxBenefit      = @(0, 0, 0, 50, 0, 0, 0)
    EarlyDebtGain           = @(0, 0, 0, 183, 0, $null, $null)
    MerchantRevenue         = @(10140, 9631, 8722, 7502, 7602, $null, $null)
    FinancialRevenue        = @(9664, 9477, 9101, 6988, 7302, $null, $null)
    CorporateRevenue        = @(1389, 1348, 1270, 1025, 1005, $null, $null)
    MerchantOperatingIncome = @(3502, 3561, 2974, 2131, 2686, $null, $null)
    FinancialOperatingIncome= @(4380, 4485, 4178, 2676, 3383, $null, $null)
    CorporateOperatingIncome= @(-2064, -2167, -2138, -8368, -1542, $null, $null)
}

# September 2026 10-Q, cover, balance sheet and Note 10. Notes are filed USD equivalents.
$sharesAtCoverDate = [decimal]'532.047720'
$quarterGaapDilutedShares = [decimal]'531.8'
$quarterAdjustedDilutedShares = [decimal]'533.6' # November 3 2026 Form 8-K, Ex. 99.1
$cash = [decimal]545
$currentDebt = [decimal]1254
$longTermDebt = [decimal]25809
$commercialPaper = [decimal]1610
$drawnRevolver = [decimal]240
$longTermLeaseAndOtherFinancing = [decimal]1808
$debtDiscountAndDeferredCosts = [decimal]142
$fairValueHedgeReduction = [decimal]99
$noteTranches = [ordered]@{
    '2027' = @(234, 1000, 569)
    '2028' = @(900, 852, 700, 1000)
    '2029' = @(3000)
    '2030' = @(850, 1000, 569, 569)
    '2031' = @(1000, 500, 910, 696)
    '2032' = @(880)
    '2033' = @(900, 1300)
    '2034' = @(750, 569, 900)
    '2035' = @(1000)
    '2036' = @(738)
    '2049' = @(1006)
}

# Q4 2025 results slides and May 2026 Investor Day. Rounded issuer KPIs in millions.
$cloverRevenue = [decimal]3300
$cloverQ4AnnualizedGpv = [decimal]329000
$cloverSnapshotGpv = [decimal]300000
$cloverMerchants = [decimal]'0.9'
$coreRevenue = [decimal]1300
$coreCustomers = [decimal]'0.003'
$coreAccounts = [decimal]339
$issuingRevenue = [decimal]3284
$issuerAccounts = [decimal]1800
$q3ReportedGpvGrowth = [decimal]'0.09'
$q3ExGatewayGpvGrowth = [decimal]'0.11'
$q3ProcessingRevenueGrowth = [decimal]'0.12'
$remainingObligations = @(2537, 1952, 1411, 842, 826)
$companyFcf = @(4435, 2039, 2879) # FY25, 9M26, 9M25 earnings releases
$transformationExpense = @(86, 487, 13) # Same period order, earnings releases

[decimal]$factor = 1
$factor *= [decimal]'1.10'
$factor *= [decimal]'1.10'
if (([decimal]121 / $factor) -ne 100 -or ([decimal]100 + 80 - 75) -ne 105) {
    throw 'Known decimal calculation failed.'
}

$results = foreach ($i in 0..($periods.Count - 1)) {
    $row = [ordered]@{ Period = $periods[$i] }
    foreach ($line in $inputs.Keys) {
        $v = $inputs[$line][$i]
        $row[$line] = $null
        if ($null -ne $v) { $row[$line] = [decimal]$v }
    }
    [pscustomobject]$row
}

$ttm = [ordered]@{ Period = 'TTM' }
foreach ($line in $inputs.Keys) {
    $annual = $inputs[$line][0]
    $currentNineMonths = $inputs[$line][3]
    $priorNineMonths = $inputs[$line][4]
    $ttm[$line] = $null
    if ($null -ne $annual -and $null -ne $currentNineMonths -and $null -ne $priorNineMonths) {
        $ttm[$line] = [decimal]$annual + [decimal]$currentNineMonths - [decimal]$priorNineMonths
    }
}
$results = @([pscustomobject]$ttm) + $results

foreach ($row in $results) {
    [decimal]$wc = -($row.Receivables + $row.PrepaidAndOtherAssets + $row.ContractCosts + $row.PayablesAndOtherLiabs + $row.ContractLiabilities)
    [decimal]$da = $row.OtherDA + $row.AcquiredIntangibleDA
    [decimal]$ebitExGoodwill = $row.OperatingIncome + $row.GoodwillImpairment
    [decimal]$ebitExGoodwillAndDispositions = $ebitExGoodwill - $row.DispositionGain
    [pscustomobject]@{
        Period = $row.Period
        Revenue = $row.Revenue
        OperatingIncome = $row.OperatingIncome
        OperatingMarginPct = [decimal]::Round(100 * $row.OperatingIncome / $row.Revenue, 2)
        NetIncome = $row.NetIncome
        ParentNetIncome = $row.ParentNetIncome
        DAExFinancing = $da
        DAIncFinancing = $da + $row.FinancingAmortization
        CashCapex = -$row.CashCapex
        GrossCapitalizedSoftware = $row.GrossCapitalizedSoftware
        WorkingCapitalInvestment = $wc
        WorkingCapitalExContractCosts = $wc + $row.ContractCosts
        SBC = $row.ShareBasedCompensation
        BusinessAcquisitionCash = -$row.BusinessAcquisitions
        OperatingCashFlow = $row.OperatingCashFlow
        OperatingCashFlowLessCapex = $row.OperatingCashFlow + $row.CashCapex
        OperatingIncomeExGoodwill = $ebitExGoodwill
        OperatingIncomeExGoodwillAndDispositionGains = $ebitExGoodwillAndDispositions
        MarginExGoodwillAndDispositionGainsPct = [decimal]::Round(100 * $ebitExGoodwillAndDispositions / $row.Revenue, 2)
        ParentNetIncomeExGoodwillAfterTax = $row.ParentNetIncome + $row.GoodwillImpairment - $row.GoodwillTaxBenefit
        SettlementAdvanceCashFlow = $row.SettlementAdvances
    } | Format-List
    if ($null -ne $row.NewFinanceLeaseAssets) {
        [pscustomobject]@{
            Period = $row.Period
            MerchantAdvanceCashFlow = $row.MerchantAdvanceFunding + $row.MerchantAdvanceReturns
            CombinedAdvanceInvestingCashFlow = $row.MerchantAdvanceFunding + $row.MerchantAdvanceReturns + $row.SettlementAdvances
            HeldForSaleAdvanceCashFlow = $row.HeldForSaleFunding + $row.HeldForSaleReturns
            FinancedSoftwareAndOtherIntangibleAssets = $row.FinancedSoftware
            FinancedHardware = $row.FinancedHardware
            NewFinanceLeaseAssets = $row.NewFinanceLeaseAssets
            CashCapexPlusFinancedAdditions = -$row.CashCapex + $row.FinancedSoftware + $row.FinancedHardware + $row.NewFinanceLeaseAssets
        } | Format-List
    }
}

$results | Format-Table Period, Receivables, PrepaidAndOtherAssets, ContractCosts, PayablesAndOtherLiabs, ContractLiabilities
$results | Format-Table Period, MerchantRevenue, FinancialRevenue, CorporateRevenue, MerchantOperatingIncome, FinancialOperatingIncome, CorporateOperatingIncome

[decimal]$notePrincipal = 0
foreach ($year in $noteTranches.Keys) {
    [decimal]$bucket = 0
    foreach ($tranche in $noteTranches[$year]) { $bucket += [decimal]$tranche }
    $notePrincipal += $bucket
    [pscustomobject]@{ Maturity = $year; SeniorNotes = $bucket }
}
[decimal]$debt = $currentDebt + $longTermDebt
$reconciledDebt = $currentDebt + $notePrincipal + $commercialPaper + $drawnRevolver + $longTermLeaseAndOtherFinancing - $debtDiscountAndDeferredCosts - $fairValueHedgeReduction
if ($reconciledDebt -ne $debt) { throw "Debt terms sum to $reconciledDebt versus carrying amount $debt." }

[decimal]$rpoTotal = 0
foreach ($amount in $remainingObligations) { $rpoTotal += [decimal]$amount }
[pscustomobject]@{
    TotalSeniorNotes = $notePrincipal
    GrossCarryingDebt = $debt
    DebtLessCash = $debt - $cash
    PointInTimeDilutedShareProxy = $sharesAtCoverDate + ($quarterAdjustedDilutedShares - $quarterGaapDilutedShares)
    CloverFyRevenueToQ4AnnualizedGpvBps = [decimal]::Round(10000 * $cloverRevenue / $cloverQ4AnnualizedGpv, 2)
    CloverFyRevenueToSnapshotGpvBps = [decimal]::Round(10000 * $cloverRevenue / $cloverSnapshotGpv, 2)
    CloverAnnualRevenuePerMerchant = [decimal]::Round($cloverRevenue / $cloverMerchants, 2)
    CloverSnapshotGpvPerMerchant = [decimal]::Round($cloverSnapshotGpv / $cloverMerchants, 2)
    CoreAnnualRevenuePerCustomer = [decimal]::Round($coreRevenue / $coreCustomers, 2)
    CoreAnnualRevenuePerAccount = [decimal]::Round($coreRevenue / $coreAccounts, 2)
    IssuingAnnualRevenuePerAccount = [decimal]::Round($issuingRevenue / $issuerAccounts, 2)
    Q3ProcessingYieldGrowthReportedGpvPct = [decimal]::Round(100 * ((1 + $q3ProcessingRevenueGrowth) / (1 + $q3ReportedGpvGrowth) - 1), 2)
    Q3ProcessingYieldGrowthExGatewayGpvPct = [decimal]::Round(100 * ((1 + $q3ProcessingRevenueGrowth) / (1 + $q3ExGatewayGpvGrowth) - 1), 2)
    FixedOrMinimumRpoTotal = $rpoTotal
    TtmCompanyFcf = [decimal]$companyFcf[0] + [decimal]$companyFcf[1] - [decimal]$companyFcf[2]
    TtmTransformationExpense = [decimal]$transformationExpense[0] + [decimal]$transformationExpense[1] - [decimal]$transformationExpense[2]
} | Format-List
