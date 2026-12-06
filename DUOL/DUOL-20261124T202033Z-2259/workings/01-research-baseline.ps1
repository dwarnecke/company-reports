# Duolingo research-stage baseline calculations.
# Source inputs (USD thousands unless noted):
#   FY 2025/2024/2023: Duolingo 2025 Form 10-K, pp. 84 and 86 and Notes 5, 7 and 10.
#   9M 2026/2025: Duolingo Q3 2026 Form 10-Q, pp. 7 and 10.
# Method: TTM = FY 2025 - 9M 2025 + 9M 2026.

$fy2025 = [ordered]@{
    Revenue = [decimal]1037589
    OperatingIncome = [decimal]135570
    NetIncome = [decimal]414065
    OperatingCashFlow = [decimal]387823
    DA = [decimal]14391
    Capex = [decimal]18096
    SBC = [decimal]137437
    ResearchDevelopment = [decimal]306323
    CapitalizedSoftwareAndIntangibles = [decimal]9303
    Acquisitions = [decimal]33100
    SubscriptionRevenue = [decimal]873442
    AdvertisingRevenue = [decimal]79725
    TestRevenue = [decimal]42006
    IAPRevenue = [decimal]40479
    OtherRevenue = [decimal]1937
    DeferredRevenueCashEffect = [decimal]123321
    AccountsReceivableCashEffect = [decimal]-33904
    DeferredCostCashEffect = [decimal]-22501
    PrepaidsCashEffect = [decimal]-15791
    AccountsPayableCashEffect = [decimal]1617
    AccruedLiabilitiesCashEffect = [decimal]255
}

$fy2024 = [ordered]@{
    Revenue = [decimal]748024
    OperatingIncome = [decimal]62595
    NetIncome = [decimal]88574
    OperatingCashFlow = [decimal]285513
    DA = [decimal]10854
    Capex = [decimal]12116
    SBC = [decimal]110477
    ResearchDevelopment = [decimal]235298
    CapitalizedSoftwareAndIntangibles = [decimal]9024
    Acquisitions = [decimal]6595
    DeferredRevenueCashEffect = [decimal]123692
    AccountsReceivableCashEffect = [decimal]-39917
    DeferredCostCashEffect = [decimal]-26231
    PrepaidsCashEffect = [decimal]-7570
    AccountsPayableCashEffect = [decimal]3934
    AccruedLiabilitiesCashEffect = [decimal]16850
}

$fy2023 = [ordered]@{
    Revenue = [decimal]531109
    OperatingIncome = [decimal]-13259
    NetIncome = [decimal]16067
    OperatingCashFlow = [decimal]153614
    DA = [decimal]7095
    Capex = [decimal]3191
    SBC = [decimal]95221
    ResearchDevelopment = [decimal]194352
    CapitalizedSoftwareAndIntangibles = [decimal]10493
    Acquisitions = [decimal]0
    DeferredRevenueCashEffect = [decimal]91642
    AccountsReceivableCashEffect = [decimal]-42247
    DeferredCostCashEffect = [decimal]-18890
    PrepaidsCashEffect = [decimal]-48
    AccountsPayableCashEffect = [decimal]1261
    AccruedLiabilitiesCashEffect = [decimal]3444
}

$nineMonth2025 = [ordered]@{
    Revenue = [decimal]754721
    OperatingIncome = [decimal]92116
    NetIncome = [decimal]372111
    OperatingCashFlow = [decimal]280545
    DA = [decimal]10583
    Capex = [decimal]7369
    SBC = [decimal]101175
    ResearchDevelopment = [decimal]226767
    CapitalizedSoftwareAndIntangibles = [decimal]6484
    Acquisitions = [decimal]33100
    SubscriptionRevenue = [decimal]631156
    AdvertisingRevenue = [decimal]59504
    TestRevenue = [decimal]31723
    IAPRevenue = [decimal]30928
    OtherRevenue = [decimal]1410
    DeferredRevenueCashEffect = [decimal]68844
    AccountsReceivableCashEffect = [decimal]4434
    DeferredCostCashEffect = [decimal]-14408
    PrepaidsCashEffect = [decimal]-11734
    AccountsPayableCashEffect = [decimal]-2813
    AccruedLiabilitiesCashEffect = [decimal]-5190
}

$nineMonth2026 = [ordered]@{
    Revenue = [decimal]899428
    OperatingIncome = [decimal]102668
    NetIncome = [decimal]103783
    OperatingCashFlow = [decimal]328475
    DA = [decimal]12718
    Capex = [decimal]18001
    SBC = [decimal]120334
    ResearchDevelopment = [decimal]282917
    CapitalizedSoftwareAndIntangibles = [decimal]8718
    Acquisitions = [decimal]5006
    SubscriptionRevenue = [decimal]778928
    AdvertisingRevenue = [decimal]62486
    TestRevenue = [decimal]31280
    IAPRevenue = [decimal]23328
    OtherRevenue = [decimal]3406
    DeferredRevenueCashEffect = [decimal]17362
    AccountsReceivableCashEffect = [decimal]20771
    DeferredCostCashEffect = [decimal]-3525
    PrepaidsCashEffect = [decimal]449
    AccountsPayableCashEffect = [decimal]5653
    AccruedLiabilitiesCashEffect = [decimal]21330
}

# Potential normalization items. These are kept separate from the GAAP baseline.
$normalizationInputs = [ordered]@{
    Fy2025AcquisitionTransactionIntegrationCosts = [decimal]4847
    NineMonth2025AcquisitionTransactionIntegrationCosts = [decimal]4794
    NineMonth2026AcquisitionTransactionIntegrationCosts = [decimal]257
    Fy2025AcquisitionEarnoutCosts = [decimal]818
    NineMonth2025AcquisitionEarnoutCosts = [decimal]465
    NineMonth2026AcquisitionEarnoutCosts = [decimal]1059
    NineMonth2026CapitalizedSoftwareImpairment = [decimal]2134
    NineMonth2026ProposedLegalSettlementCharge = [decimal]5000
    Fy2025FounderAwardExpense = [decimal]11059
    NineMonth2025FounderAwardExpense = [decimal]9800
    NineMonth2026FounderAwardBenefit = [decimal]-4100
}

$wcKeys = @(
    'DeferredRevenueCashEffect',
    'AccountsReceivableCashEffect',
    'DeferredCostCashEffect',
    'PrepaidsCashEffect',
    'AccountsPayableCashEffect',
    'AccruedLiabilitiesCashEffect'
)

function Get-Ttm([string]$key) {
    return [decimal]($fy2025[$key] - $nineMonth2025[$key] + $nineMonth2026[$key])
}

function Get-WorkingCapitalInvestment($period) {
    [decimal]$cashEffect = 0
    foreach ($key in $wcKeys) {
        $cashEffect += [decimal]$period[$key]
    }
    # Investment is the inverse of the cash-flow-statement cash effect.
    # Thus a negative number denotes a working-capital source of cash.
    return [decimal]-$cashEffect
}

# Small known decimal-arithmetic check required by the stage policy.
$knownCheck = [decimal]1 / [decimal]4
if ($knownCheck -ne [decimal]0.25) {
    throw "Decimal arithmetic check failed."
}

$ttm = [ordered]@{}
foreach ($key in @(
    'Revenue','OperatingIncome','NetIncome','OperatingCashFlow','DA','Capex','SBC',
    'ResearchDevelopment','CapitalizedSoftwareAndIntangibles','Acquisitions',
    'SubscriptionRevenue','AdvertisingRevenue','TestRevenue','IAPRevenue','OtherRevenue'
)) {
    $ttm[$key] = Get-Ttm $key
}

$ttmWcCashEffectPeriod = [ordered]@{}
foreach ($key in $wcKeys) {
    $ttmWcCashEffectPeriod[$key] = Get-Ttm $key
}

$baseline = @(
    [pscustomobject]@{ Line='Revenue'; TTM=$ttm.Revenue; FY2025=$fy2025.Revenue; FY2024=$fy2024.Revenue; FY2023=$fy2023.Revenue },
    [pscustomobject]@{ Line='Operating income'; TTM=$ttm.OperatingIncome; FY2025=$fy2025.OperatingIncome; FY2024=$fy2024.OperatingIncome; FY2023=$fy2023.OperatingIncome },
    [pscustomobject]@{ Line='Net income'; TTM=$ttm.NetIncome; FY2025=$fy2025.NetIncome; FY2024=$fy2024.NetIncome; FY2023=$fy2023.NetIncome },
    [pscustomobject]@{ Line='D&A'; TTM=$ttm.DA; FY2025=$fy2025.DA; FY2024=$fy2024.DA; FY2023=$fy2023.DA },
    [pscustomobject]@{ Line='Capex: property and equipment'; TTM=$ttm.Capex; FY2025=$fy2025.Capex; FY2024=$fy2024.Capex; FY2023=$fy2023.Capex },
    [pscustomobject]@{ Line='Working-capital investment'; TTM=(Get-WorkingCapitalInvestment $ttmWcCashEffectPeriod); FY2025=(Get-WorkingCapitalInvestment $fy2025); FY2024=(Get-WorkingCapitalInvestment $fy2024); FY2023=(Get-WorkingCapitalInvestment $fy2023) },
    [pscustomobject]@{ Line='Stock-based compensation'; TTM=$ttm.SBC; FY2025=$fy2025.SBC; FY2024=$fy2024.SBC; FY2023=$fy2023.SBC },
    [pscustomobject]@{ Line='Expensed R&D'; TTM=$ttm.ResearchDevelopment; FY2025=$fy2025.ResearchDevelopment; FY2024=$fy2024.ResearchDevelopment; FY2023=$fy2023.ResearchDevelopment },
    [pscustomobject]@{ Line='Capitalized software / bought intangibles'; TTM=$ttm.CapitalizedSoftwareAndIntangibles; FY2025=$fy2025.CapitalizedSoftwareAndIntangibles; FY2024=$fy2024.CapitalizedSoftwareAndIntangibles; FY2023=$fy2023.CapitalizedSoftwareAndIntangibles },
    [pscustomobject]@{ Line='Cash acquisitions'; TTM=$ttm.Acquisitions; FY2025=$fy2025.Acquisitions; FY2024=$fy2024.Acquisitions; FY2023=$fy2023.Acquisitions }
)

$streamCheck = $ttm.SubscriptionRevenue + $ttm.AdvertisingRevenue + $ttm.TestRevenue + $ttm.IAPRevenue + $ttm.OtherRevenue
if ($streamCheck -ne $ttm.Revenue) {
    throw "TTM revenue-stream check failed: $streamCheck does not equal $($ttm.Revenue)."
}

$averagePaidSubscriberMillions = ([decimal]11.5 + [decimal]13.1) / [decimal]2
$ttmSubscriptionRevenuePerAveragePaidSubscriber = ($ttm.SubscriptionRevenue / [decimal]1000) / $averagePaidSubscriberMillions
$q3RevenuePerMau = ([decimal]309007 / [decimal]1000) / [decimal]153.1
$q3CostOfRevenuePerMau = ([decimal]83875 / [decimal]1000) / [decimal]153.1
$q3GrossProfitPerMau = ([decimal]225132 / [decimal]1000) / [decimal]153.1
$q3SubscriptionRevenuePerEndingPaidSubscriber = ([decimal]269985 / [decimal]1000) / [decimal]13.1
$ttmCompanyDefinedFreeCashFlow = $ttm.OperatingCashFlow - $ttm.Capex - $ttm.CapitalizedSoftwareAndIntangibles
$ttmFreeCashFlowAfterAcquisitions = $ttmCompanyDefinedFreeCashFlow - $ttm.Acquisitions
$ttmOperatingMargin = $ttm.OperatingIncome / $ttm.Revenue
$ttmSbcPercentRevenue = $ttm.SBC / $ttm.Revenue
$ttmAcquisitionTransactionIntegrationCosts = $normalizationInputs.Fy2025AcquisitionTransactionIntegrationCosts - $normalizationInputs.NineMonth2025AcquisitionTransactionIntegrationCosts + $normalizationInputs.NineMonth2026AcquisitionTransactionIntegrationCosts
$ttmAcquisitionEarnoutCosts = $normalizationInputs.Fy2025AcquisitionEarnoutCosts - $normalizationInputs.NineMonth2025AcquisitionEarnoutCosts + $normalizationInputs.NineMonth2026AcquisitionEarnoutCosts
$ttmFounderAwardNetBenefit = $normalizationInputs.Fy2025FounderAwardExpense - $normalizationInputs.NineMonth2025FounderAwardExpense + $normalizationInputs.NineMonth2026FounderAwardBenefit
$ttmPotentialNormalizedOperatingIncomeBeforeFounderAward = $ttm.OperatingIncome + $ttmAcquisitionTransactionIntegrationCosts + $ttmAcquisitionEarnoutCosts + $normalizationInputs.NineMonth2026CapitalizedSoftwareImpairment + $normalizationInputs.NineMonth2026ProposedLegalSettlementCharge
$ttmPotentialNormalizedOperatingIncomeAfterFounderAward = $ttmPotentialNormalizedOperatingIncomeBeforeFounderAward + $ttmFounderAwardNetBenefit

"Known decimal check: 1 / 4 = $knownCheck"
"All baseline figures below are USD thousands. Negative working-capital investment denotes a source of cash."
$baseline | Format-Table -AutoSize
"TTM revenue stream check: $streamCheck"
"Approx. TTM subscription revenue per average point-in-time paid subscriber: {0:N2} USD" -f $ttmSubscriptionRevenuePerAveragePaidSubscriber
"Q3 2026 total revenue per average quarterly MAU: {0:N2} USD" -f $q3RevenuePerMau
"Q3 2026 cost of revenue per average quarterly MAU: {0:N2} USD" -f $q3CostOfRevenuePerMau
"Q3 2026 gross profit per average quarterly MAU: {0:N2} USD" -f $q3GrossProfitPerMau
"Q3 2026 subscription revenue per period-end paid subscriber: {0:N2} USD" -f $q3SubscriptionRevenuePerEndingPaidSubscriber
"TTM operating cash flow: $($ttm.OperatingCashFlow) thousand USD"
"TTM company-defined free cash flow: $ttmCompanyDefinedFreeCashFlow thousand USD"
"TTM free cash flow after cash acquisitions: $ttmFreeCashFlowAfterAcquisitions thousand USD"
"TTM operating margin: {0:P2}" -f $ttmOperatingMargin
"TTM stock-based compensation / revenue: {0:P2}" -f $ttmSbcPercentRevenue
"TTM acquisition transaction/integration costs: $ttmAcquisitionTransactionIntegrationCosts thousand USD"
"TTM acquisition earn-out costs: $ttmAcquisitionEarnoutCosts thousand USD"
"TTM net Founder Award benefit (negative expense): $ttmFounderAwardNetBenefit thousand USD"
"Potential normalized TTM operating income before reversing Founder Award benefit: $ttmPotentialNormalizedOperatingIncomeBeforeFounderAward thousand USD"
"Potential normalized TTM operating income after reversing Founder Award benefit: $ttmPotentialNormalizedOperatingIncomeAfterFounderAward thousand USD"
