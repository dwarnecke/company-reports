# Nicolet Bankshares. Monetary inputs use USD thousands unless noted.
# Sources: 2025 Form 10-K, Item 8; September 2026 Form 10-Q, Part I;
# September 2025 Form 10-Q, Note 6; 2023 Form 10-K, Item 8.
$symbols = @('FY2025', 'FY2024', 'FY2023', 'FY2022', 'FY2021', '9M2026', '9M2025')
$inputs = [ordered]@{
    GrossInterestIncome         = @(470950, 438365, 382862, 273918, 171559, 559469, 350712)
    InterestExpense             = @(164477, 170300, 141346, 33957, 13604, 166209, 125133)
    NoninterestIncome           = @(85567, 82267, 35972, 57920, 67364, 93773, 62475)
    NoninterestExpense          = @(200833, 191353, 185866, 160644, 129297, 304857, 147794)
    CreditProvision             = @(4250, 3850, 4990, 11500, 14900, 9500, 3500)
    IncomeTax                   = @(36271, 31070, 25116, 31477, 20470, 36851, 26398)
    FiledNetIncome              = @(150686, 124059, 61516, 94260, 60652, 135825, 110362)
    DepAmortAndAccretion        = @(14988, 16952, 18403, 21930, 13857, 4501, 10981)
    PremisesDepAndAmortApprox   = @(8100, 8200, 8200, 7600, 5000, $null, $null)
    IntangibleAmortExpense      = @(5740, 6876, 8072, 6616, 3494, 16211, 4447)
    ServicingRightsAmortization = @(4336, 4282, ([decimal]2965 + [decimal]2208), ([decimal]2883 + [decimal]9016), $null, 4365, 3095)
    GrossPremisesPurchases      = @(4092, 16919, 18567, $null, $null, $null, $null)
    NetPremisesInvestment       = @(1768, 16520, 18202, 12234, 12791, 10987, 1003)
    CashChangeInOtherAssets     = @(-5195, 11737, -5343, 73, -10531, 16608, -2254)
    CashChangeInOtherLiabilities = @(3038, -6215, -5236, -283, 1024, 3157, 9829)
    SBC                         = @(7340, 6635, 6438, 7016, 7307, 12989, 5278)
    NetInvestmentInLoans        = @(206713, 267748, 168801, 731904, 76427, 36731, 245485)
    DepositFundingInflow        = @(327087, 205884, 19045, -147520, 210375, -77306, 207781)
    NetAcquisitionCashReceived  = @(0, 0, 0, -28221, 367797, 165640, 0)
    NetBranchSaleCashReceived   = @(0, 0, 0, 147833, 0, 26056, 0)
    CapitalizedMortgageRights   = @(3771, 2750, 1540, 2327, 0, 3944, 2226)
    MergerExpense               = @(1956, 0, 189, 1664, 5651, 52677, 0)
    ManagementAdjustedNetIncome = @(151324, 120668, 101245, $null, $null, 184372, 109765)
    LoanSaleNetGains            = @(10526, 8030, 4546, 4888, 20468, 8689, 6991)
    LoanSaleProceeds            = @(304395, 253121, 147906, 208296, 650573, 310257, 205786)
}

# Sources: September 2026 Form 10-Q, cover, balance sheet and MD&A Tables 1–3, 6, 10.
$latestBasicShares = [decimal]20789055
$q3AverageBasicShares = [decimal]20934161
$q3AverageDilutedShares = [decimal]21542491
$q3NewLoans = [decimal]10882449
$q3Deposits = [decimal]12596635
$fy25Loans = [decimal]6836345
$fy25Deposits = [decimal]7730771
$acquiredLoans = [decimal]4387000
$acquiredDeposits = [decimal]5321000
$soldLoans = [decimal]390000
$soldDeposits = [decimal]380000
$q3LoanAccretion2026 = [decimal]'0.23'
$q3LoanAccretion2025 = [decimal]'0.07'
$q3Nim2026 = [decimal]'4.19'
$q3Nim2025 = [decimal]'3.86'
$q3AverageInterestBearingDeposits = [decimal]9919339
$q3AverageNoninterestBearingDeposits = [decimal]2821315
$q3InterestBearingDepositRate = [decimal]'2.27'
$q3CoreInterestBearingRate = [decimal]'2.19'
$q3BrokeredRate = [decimal]'4.15'
$q3NetInterestIncome = [decimal]142230
$q3NoninterestIncome = [decimal]32200
$q3NoninterestExpense = [decimal]91298
$q3MergerExpense = [decimal]4588
$q3NetAssetGains = [decimal]'-586'
$q3TangibleCommonEquity = [decimal]1274581
$q3TangibleAssets = [decimal]14105149
$q3BasicEndingShares = [decimal]20845434
$q3SecuritiesAmortizedCost = [decimal]2100041
$q3SecuritiesFairValue = [decimal]1980623

$ErrorActionPreference = 'Stop'

function Get-TrailingValue($annual, $currentYtd, $priorYtd) {
    if ($null -eq $annual -or $null -eq $currentYtd -or $null -eq $priorYtd) {
        return $null
    }
    return ([decimal]$annual + [decimal]$currentYtd - [decimal]$priorYtd)
}

$factor = [decimal]1
$factor *= [decimal]'1.10'
$factor *= [decimal]'1.10'
if ((Get-TrailingValue 100 38 30) -ne 108 -or ([decimal]121 / $factor) -ne 100) {
    throw 'Known decimal calculation failed.'
}

$series = [ordered]@{}
foreach ($name in $inputs.Keys) {
    $series[$name] = @($inputs[$name] | ForEach-Object {
        if ($null -eq $_) { $null } else { [decimal]$_ }
    })
}

$periods = foreach ($index in 0..6) {
    $period = [ordered]@{}
    foreach ($name in $series.Keys) {
        $period[$name] = $series[$name][$index]
    }

    $period['NetInterestIncome'] = $period.GrossInterestIncome - $period.InterestExpense
    $period['RevenueNetOfInterestExpense'] = $period.NetInterestIncome + $period.NoninterestIncome
    $period['PreProvisionNetRevenue'] = $period.RevenueNetOfInterestExpense - $period.NoninterestExpense
    $period['PretaxIncome'] = $period.PreProvisionNetRevenue - $period.CreditProvision
    $period['NetIncome'] = $period.PretaxIncome - $period.IncomeTax
    $period['OtherOperatingWorkingCapitalInvestment'] = -($period.CashChangeInOtherAssets + $period.CashChangeInOtherLiabilities)
    $period['DepAndAmortBeforeServicingApprox'] = if ($null -ne $period.PremisesDepAndAmortApprox) {
        $period.PremisesDepAndAmortApprox + $period.IntangibleAmortExpense
    }
    if ($period.NetIncome -ne $period.FiledNetIncome) {
        throw "Income statement fails to reconcile for $($symbols[$index])."
    }
    $period
}

$trailing = [ordered]@{}
foreach ($name in $periods[0].Keys) {
    $trailing[$name] = Get-TrailingValue $periods[0][$name] $periods[5][$name] $periods[6][$name]
}

'Financial statement amounts in USD millions. Blank means unavailable.'
$baseline = foreach ($name in $trailing.Keys) {
    $row = [ordered]@{ Line = $name }
    $values = @($trailing[$name]) + @($periods | ForEach-Object { $_[$name] })
    $labels = @('TTM') + $symbols
    for ($index = 0; $index -lt $labels.Count; $index++) {
        $value = $values[$index]
        $row[$labels[$index]] = if ($null -ne $value) { $value / [decimal]1000 }
    }
    [pscustomobject]$row
}
$baseline | Format-Table -AutoSize | Out-String -Width 180

$q3AwardDilution = $q3AverageDilutedShares - $q3AverageBasicShares
$q3Revenue = $q3NetInterestIncome + $q3NoninterestIncome
[pscustomobject][ordered]@{
    PointInTimeDilutedShareProxy = $latestBasicShares + $q3AwardDilution
    Q3IncrementalWeightedDilution = $q3AwardDilution
    LoansNetOfAcquisitionAndSale_USDm = ($q3NewLoans - $fy25Loans - $acquiredLoans + $soldLoans) / [decimal]1000
    DepositsNetOfAcquisitionAndSale_USDm = ($q3Deposits - $fy25Deposits - $acquiredDeposits + $soldDeposits) / [decimal]1000
    Q3LoanToDepositPct = [decimal]100 * $q3NewLoans / $q3Deposits
    Q3AverageBlendedDepositCostPct = $q3InterestBearingDepositRate * $q3AverageInterestBearingDeposits / ($q3AverageInterestBearingDeposits + $q3AverageNoninterestBearingDeposits)
    Q3BrokeredCoreRateGapBps = [decimal]100 * ($q3BrokeredRate - $q3CoreInterestBearingRate)
    Q3NimExcludingLoanAccretionPct = $q3Nim2026 - $q3LoanAccretion2026
    PriorQ3NimExcludingLoanAccretionPct = $q3Nim2025 - $q3LoanAccretion2025
    Q3ReportedExpenseToRevenuePct = [decimal]100 * $q3NoninterestExpense / $q3Revenue
    Q3ExpenseToRevenueExcludingMergerAndAssetMarksPct = [decimal]100 * ($q3NoninterestExpense - $q3MergerExpense) / ($q3Revenue - $q3NetAssetGains)
    Q3TangibleBookValuePerBasicShare = [decimal]1000 * $q3TangibleCommonEquity / $q3BasicEndingShares
    Q3TangibleCommonEquityToTangibleAssetsPct = [decimal]100 * $q3TangibleCommonEquity / $q3TangibleAssets
    Q3SecuritiesNetUnrealizedLoss_USDm = ($q3SecuritiesAmortizedCost - $q3SecuritiesFairValue) / [decimal]1000
    FY25LoanSaleGainToProceedsPct = [decimal]100 * $periods[0].LoanSaleNetGains / $periods[0].LoanSaleProceeds
    YTD26LoanSaleGainToProceedsPct = [decimal]100 * $periods[5].LoanSaleNetGains / $periods[5].LoanSaleProceeds
} | Format-List
