$ErrorActionPreference = 'Stop'

# Moderna 2025 Form 10-K, 2026 Q3 Form 10-Q, and 2022 Form 10-K.
# Income statement and cash flow inputs are USD millions, except where noted.
# The six working capital inputs are the signed cash flow statement changes
# for receivables, prepaids/other assets, inventory, payables, accruals, and deferred revenue.
$periods = [ordered]@{
    'FY2025' = @{
        Revenue = 1944; Product = 1818; OtherRevenue = 126; CostOfSales = 868
        RD = 3132; SGA = 1018; EBIT = -3074; NetIncome = -2822; DA = 215; SBC = 483
        CFO = -1873; Capex = 192; Acquisitions = 0; Intangibles = 10; InterestExpense = 10
        AR = 156; Prepaids = 153; Inventory = -34; AP = -92; Accrued = -2; Deferred = 41
    }
    'FY2024' = @{
        Revenue = 3236; Product = 3109; OtherRevenue = 127; CostOfSales = 1464
        RD = 4543; SGA = 1174; EBIT = -3945; NetIncome = -3561; DA = 189; SBC = 429
        CFO = -3004; Capex = 1051; Acquisitions = 0; Intangibles = 0; InterestExpense = 24
        AR = 534; Prepaids = 145; Inventory = 83; AP = -69; Accrued = -385; Deferred = -439
    }
    'FY2023' = @{
        Revenue = 6848; Product = 6671; OtherRevenue = 177; CostOfSales = 4693
        RD = 4845; SGA = 1549; EBIT = -4239; NetIncome = -4714; DA = 621; SBC = 305
        CFO = -3118; Capex = 707; Acquisitions = 85; Intangibles = 0; InterestExpense = 38
        AR = 493; Prepaids = 1802; Inventory = 747; AP = 13; Accrued = -340; Deferred = -2060
    }
    '9M2026' = @{
        Revenue = 1847; Product = 1719; OtherRevenue = 128; CostOfSales = 1366
        RD = 1883; SGA = 671; EBIT = -2073; NetIncome = -1963; DA = 190; SBC = 351
        CFO = -2715; Capex = 146; Acquisitions = 0; Intangibles = 74; InterestExpense = 52
        AR = -1184; Prepaids = -28; Inventory = -159; AP = -32; Accrued = 35; Deferred = 160
    }
    '9M2025' = @{
        Revenue = 1266; Product = 1172; OtherRevenue = 94; CostOfSales = 416
        RD = 2357; SGA = 710; EBIT = -2217; NetIncome = -1996; DA = 148; SBC = 370
        CFO = -2803; Capex = 153; Acquisitions = 0; Intangibles = 10; InterestExpense = 2
        AR = -703; Prepaids = -84; Inventory = -213; AP = -114; Accrued = -196; Deferred = 108
    }
    'FY2022' = @{
        Revenue = 19263; Product = 18435; OtherRevenue = 828; CostOfSales = 5416
        RD = 3295; SGA = 1132; EBIT = 9420; NetIncome = 8362; DA = 348; SBC = 226
        CFO = 4981; Capex = 400; Acquisitions = 0; Intangibles = 0
        AR = 1790; Prepaids = -1699; Inventory = 492; AP = 240; Accrued = 612; Deferred = -4157
    }
    'FY2021' = @{
        Revenue = 18471; Product = 17675; OtherRevenue = 796; CostOfSales = 2617
        RD = 1991; SGA = 567; EBIT = 13296; NetIncome = 12202; DA = 232; SBC = 142
        CFO = 13620; Capex = 284; Acquisitions = 0; Intangibles = 0
        AR = -1784; Prepaids = -489; Inventory = -1394; AP = 204; Accrued = 989; Deferred = 2824
    }
    'FY2020' = @{
        Revenue = 803; Product = 200; OtherRevenue = 603; CostOfSales = 8
        RD = 1370; SGA = 188; EBIT = -763; NetIncome = -747; DA = 31; SBC = 93
        CFO = 2027; Capex = 68; Acquisitions = 0; Intangibles = 0
        AR = -1385; Prepaids = -241; Inventory = -47; AP = 12; Accrued = 388; Deferred = 3842
    }
}

$settlementCash = [decimal]950
$settlementCharge = [decimal]876
$settlementAmortization = [decimal]14
$blackstoneCatchUp = [decimal]33
$priorSalesProvisionRelease = [decimal]216
$contractManufacturingTermination = [decimal]238
$recognizedCashAndInvestments = [decimal]7976
$cashAndCurrentInvestments = [decimal]1195 + [decimal]3976
$termPrincipal = [decimal]600
$convertPrincipal = [decimal]3000
$financeLeases = [decimal]27
$termCarrying = [decimal]591
$convertCarrying = [decimal]2958
$termQuarterEndRate = [decimal]9.23
$termMarginReduction = [decimal]0.75
$convertIssueCosts = [decimal]43
$cappedCallPremium = [decimal]329
$convertSharesPerThousand = [decimal]4.7487
$latestBasicShares = [decimal]404620975
$q3AwardDilutionMillions = [decimal]24
$q3Ebit = [decimal]130
$q3InterestExpense = [decimal]18
$grossProductSales = [ordered]@{ FY2025 = 3304; FY2024 = 4517; FY2023 = 8203; '9M2026' = 3069; '9M2025' = 2251 }
$standReadySales = [ordered]@{ FY2025 = 80; '9M2026' = 94; '9M2025' = 49 }
$repurchaseCosts = @(857, 3329, 1153)
$end2021Shares = [decimal]403
$end2023Shares = [decimal]382
$netCovidSales = [ordered]@{ FY2025 = 1810; '9M2026' = 1680; '9M2025' = 1168 }
$netRsvSales = [ordered]@{ FY2025 = 8; '9M2026' = 39; '9M2025' = 4 }
$europeProductSales9M2026 = [decimal]569
$europeProductSales9M2025 = [decimal]16
$guidanceLow = [decimal]0.15
$guidanceHigh = [decimal]0.25

function Get-TrailingValue([decimal]$PriorFullYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return ($PriorFullYear + $CurrentYtd - $PriorYtd)
}

if ((Get-TrailingValue 12 9 7) -ne [decimal]14) {
    throw 'Trailing-value check failed. Expected 12 + 9 - 7 to equal 14.'
}

$trailing = @{}
foreach ($line in $periods['FY2025'].Keys) {
    $trailing[$line] = Get-TrailingValue $periods['FY2025'][$line] $periods['9M2026'][$line] $periods['9M2025'][$line]
}
$periods['TTM2026-09'] = $trailing

foreach ($period in $periods.Keys) {
    $data = $periods[$period]
    $workingCapitalCash = [decimal]$data.AR + $data.Prepaids + $data.Inventory + $data.AP + $data.Accrued + $data.Deferred
    if (([decimal]$data.Product + $data.OtherRevenue) -ne $data.Revenue -or
        ([decimal]$data.Revenue - $data.CostOfSales - $data.RD - $data.SGA) -ne $data.EBIT) {
        throw "Income statement does not reconcile for $period."
    }
    [pscustomobject][ordered]@{
        Period = $period
        Revenue = $data.Revenue; Product = $data.Product; OtherRevenue = $data.OtherRevenue
        CostOfSales = $data.CostOfSales; RD = $data.RD; SGA = $data.SGA; EBIT = $data.EBIT; NetIncome = $data.NetIncome
        DA = $data.DA; SBC = $data.SBC; CFO = $data.CFO; Capex = $data.Capex
        Acquisitions = $data.Acquisitions; Intangibles = $data.Intangibles
        AR = $data.AR; Prepaids = $data.Prepaids; Inventory = $data.Inventory
        AP = $data.AP; Accrued = $data.Accrued; Deferred = $data.Deferred
        WorkingCapitalInvestment = -$workingCapitalCash
        CFOlessCapex = [decimal]$data.CFO - $data.Capex
        CFOlessCapexIntangiblesAndAcquisitions = [decimal]$data.CFO - $data.Capex - $data.Intangibles - $data.Acquisitions
    } | Format-List
}

$ttmGross = Get-TrailingValue $grossProductSales['FY2025'] $grossProductSales['9M2026'] $grossProductSales['9M2025']
$ttmStandReady = Get-TrailingValue $standReadySales['FY2025'] $standReadySales['9M2026'] $standReadySales['9M2025']
$adjustedTtmEbit = $trailing.EBIT + $settlementCharge
$principalDebt = $termPrincipal + $convertPrincipal
$interestRateIllustration = $termQuarterEndRate - $termMarginReduction
$estimatedAwardDilutedShares = $latestBasicShares / 1000000 + $q3AwardDilutionMillions
[pscustomobject][ordered]@{
    TtmEBITWithoutSettlementCharge = $adjustedTtmEbit
    TtmEBITWithoutSettlementChargeOrBlackstoneCatchUp = $adjustedTtmEbit - $blackstoneCatchUp
    TtmCFOWithoutSettlement = $trailing.CFO + $settlementCharge
    TtmCFOlessCapexIntangiblesAndAcquisitionsWithoutSettlement = $trailing.CFO - $trailing.Capex - $trailing.Intangibles - $trailing.Acquisitions + $settlementCash
    FY2024RevenueWithoutPriorPeriodProvisionRelease = [decimal]$periods['FY2024'].Revenue - $priorSalesProvisionRelease
    FY2024EBITWithoutProvisionReleaseOrTermination = [decimal]$periods['FY2024'].EBIT - $priorSalesProvisionRelease + $contractManufacturingTermination
    TtmNetCovidSales = Get-TrailingValue $netCovidSales['FY2025'] $netCovidSales['9M2026'] $netCovidSales['9M2025']
    TtmNetRsvSales = Get-TrailingValue $netRsvSales['FY2025'] $netRsvSales['9M2026'] $netRsvSales['9M2025']
    EuropeProductSalesGrowth9M = $europeProductSales9M2026 - $europeProductSales9M2025
    TtmGrossProductSales = $ttmGross
    TtmGrossToNetDeductionsPct = 100 * ($ttmGross - $trailing.Product) / $ttmGross
    FY2025GrossToNetDeductionsPct = 100 * ([decimal]$grossProductSales['FY2025'] - $periods['FY2025'].Product) / $grossProductSales['FY2025']
    FY2024GrossToNetDeductionsPct = 100 * ([decimal]$grossProductSales['FY2024'] - $periods['FY2024'].Product) / $grossProductSales['FY2024']
    FY2023GrossToNetDeductionsPct = 100 * ([decimal]$grossProductSales['FY2023'] - $periods['FY2023'].Product) / $grossProductSales['FY2023']
    TtmStandReadyRevenue = $ttmStandReady
    TtmCombinedGrossMarginExSettlementChargePct = 100 * (1 - ($trailing.CostOfSales - $settlementCharge) / ($trailing.Product + $ttmStandReady))
    TtmCombinedGrossMarginExSettlementChargeAndAmortizationPct = 100 * (1 - ($trailing.CostOfSales - $settlementCharge - $settlementAmortization) / ($trailing.Product + $ttmStandReady))
    FY2025CombinedGrossMarginPct = 100 * (1 - [decimal]$periods['FY2025'].CostOfSales / ($periods['FY2025'].Product + $standReadySales['FY2025']))
    FY2021And2022CFOlessCapex = [decimal]$periods['FY2021'].CFO - $periods['FY2021'].Capex + $periods['FY2022'].CFO - $periods['FY2022'].Capex
    FY2023ThroughFY2025CFOlessCapex = [decimal]$periods['FY2023'].CFO - $periods['FY2023'].Capex +
        $periods['FY2024'].CFO - $periods['FY2024'].Capex + $periods['FY2025'].CFO - $periods['FY2025'].Capex
    CashAndCurrentInvestments = $cashAndCurrentInvestments
    GrossDebtPrincipal = $principalDebt
    GrossDebtCarryingAmount = $termCarrying + $convertCarrying
    NetCashAgainstPrincipal = $recognizedCashAndInvestments - $principalDebt
    NetCashAgainstPrincipalAndFinanceLeases = $recognizedCashAndInvestments - $principalDebt - $financeLeases
    NetConvertibleProceedsAfterCalls = $convertPrincipal - $convertIssueCosts - $cappedCallPremium
    TermIllustrativeRatePct = $interestRateIllustration
    TermIllustrativeAnnualCashInterest = $termPrincipal * $interestRateIllustration / 100
    TtmInterestExpense = $trailing.InterestExpense
    TtmReportedEBITInterestCoverage = $trailing.EBIT / $trailing.InterestExpense
    TtmAdjustedEBITInterestCoverage = $adjustedTtmEbit / $trailing.InterestExpense
    Q3EBITInterestCoverage = $q3Ebit / $q3InterestExpense
    AwardDilutedSharesProxyMillions = $estimatedAwardDilutedShares
    GrossInitialConvertibleSharesMillions = $convertPrincipal * $convertSharesPerThousand / 1000
    RepurchaseCosts2021Through2023 = [decimal]$repurchaseCosts[0] + $repurchaseCosts[1] + $repurchaseCosts[2]
    CurrentShareGrowthFromEnd2021Pct = 100 * ($latestBasicShares / 1000000 / $end2021Shares - 1)
    CurrentShareGrowthFromEnd2023Pct = 100 * ($latestBasicShares / 1000000 / $end2023Shares - 1)
    FY2026GuidanceRevenueLow = $periods['FY2025'].Revenue * (1 + $guidanceLow)
    FY2026GuidanceRevenueHigh = $periods['FY2025'].Revenue * (1 + $guidanceHigh)
} | Format-List
