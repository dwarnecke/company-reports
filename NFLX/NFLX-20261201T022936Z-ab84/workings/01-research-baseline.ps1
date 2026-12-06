$ErrorActionPreference = 'Stop'

# Netflix FY2025 and FY2024 Forms 10-K and Q3 2026 Form 10-Q, statements
# of operations and cash flows. USD thousands. Cost and investment
# inputs are positive unless their names indicate signed cash flow changes.
$periods = @(
    [ordered]@{ Period = 'FY2025'; Revenue = 45183036; OperatingIncome = 13326603; NetIncome = 10981201; Pretax = 12722552; Tax = 1741351; Interest = 776510; NonContentDA = 333389; Capex = 688220; ContentAdditions = 17096617; ContentLiabilityCashChange = -610838; ContentAmortization = 16422166; OtherCurrentAssetCashChange = -790661; PayableCashChange = -8039; AccruedCashChange = 881218; DeferredRevenueCashChange = 254917; OtherNonCurrentCashChange = -793655; SBC = 368449; Acquisitions = 17194; CFO = 10149273 }
    [ordered]@{ Period = 'FY2024'; Revenue = 39000966; OperatingIncome = 10417614; NetIncome = 8711631; Pretax = 9965657; Tax = 1254026; Interest = 718733; NonContentDA = 328914; Capex = 439538; ContentAdditions = 16223617; ContentLiabilityCashChange = -779135; ContentAmortization = 15301517; OtherCurrentAssetCashChange = 22180; PayableCashChange = 121353; AccruedCashChange = 191899; DeferredRevenueCashChange = 77844; OtherNonCurrentCashChange = -446351; SBC = 272588; Acquisitions = 0; CFO = 7361364 }
    [ordered]@{ Period = 'FY2023'; Revenue = 33723297; OperatingIncome = 6954003; NetIncome = 5407990; Pretax = 6205405; Tax = 797415; Interest = 699826; NonContentDA = 356947; Capex = 348552; ContentAdditions = 12554703; ContentLiabilityCashChange = -585602; ContentAmortization = 14197437; OtherCurrentAssetCashChange = -181003; PayableCashChange = 93502; AccruedCashChange = 103565; DeferredRevenueCashChange = 178708; OtherNonCurrentCashChange = -310920; SBC = 339368; Acquisitions = 0; CFO = 7274301 }
    [ordered]@{ Period = '9M2026'; Revenue = 37683871; OperatingIncome = 12608207; NetIncome = 12348132; Pretax = 14932577; Tax = 2584445; Interest = 622463; NonContentDA = 306205; Capex = 693540; ContentAdditions = 14934230; ContentLiabilityCashChange = -43070; ContentAmortization = 12764663; OtherCurrentAssetCashChange = -729342; PayableCashChange = -111032; AccruedCashChange = 131620; DeferredRevenueCashChange = 3903; OtherNonCurrentCashChange = -699372; SBC = 405440; Acquisitions = 585744; CFO = 10196296 }
    [ordered]@{ Period = '9M2025'; Revenue = 33132274; OperatingIncome = 10369940; NetIncome = 8562680; Pretax = 9954811; Tax = 1392131; Interest = 542115; NonContentDA = 247406; Capex = 448885; ContentAdditions = 12039405; ContentLiabilityCashChange = -601043; ContentAmortization = 11657930; OtherCurrentAssetCashChange = -477647; PayableCashChange = -125929; AccruedCashChange = 746329; DeferredRevenueCashChange = 203862; OtherNonCurrentCashChange = -550473; SBC = 233825; Acquisitions = 0; CFO = 8037631 }
    [ordered]@{ Period = 'FY2022'; Revenue = 31615550; OperatingIncome = 5632831; NetIncome = 4491924; Pretax = 5263929; Tax = 772005; Interest = 706212; NonContentDA = 336682; Capex = 407729; ContentAdditions = 16839038; ContentLiabilityCashChange = 179310; ContentAmortization = 14026132; OtherCurrentAssetCashChange = -353834; PayableCashChange = -158543; AccruedCashChange = -55513; DeferredRevenueCashChange = 27356; OtherNonCurrentCashChange = -217553; SBC = 575452; Acquisitions = 757387; CFO = 2026257 }
)
$warnerFee = [decimal]2800000
$warnerFinancingExpenseFY2025 = [decimal]60000
$warnerFinancingExpense2026 = [decimal]85000
$brazilOperatingCharge = [decimal]619000
$brazilPriorPeriodsPayment = [decimal]729000
$illustrativeTaxRate = [decimal]0.21

# Check exact decimal arithmetic, including the repeated-factor convention.
$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Known calculation failed' }

$trailing = [ordered]@{ Period = 'TTM2026-09' }
foreach ($line in $periods[0].Keys | Where-Object { $_ -ne 'Period' }) {
    $trailing[$line] = [decimal]$periods[0][$line] + [decimal]$periods[3][$line] - [decimal]$periods[4][$line]
}

$results = foreach ($period in @($trailing) + $periods) {
    $workingCapital = -([decimal]$period.OtherCurrentAssetCashChange + [decimal]$period.PayableCashChange +
        [decimal]$period.AccruedCashChange + [decimal]$period.DeferredRevenueCashChange)
    $contentCash = [decimal]$period.ContentAdditions - [decimal]$period.ContentLiabilityCashChange
    $cashFlow = [decimal]$period.CFO - [decimal]$period.Capex
    [pscustomobject][ordered]@{
        Period = $period.Period
        Revenue = $period.Revenue
        OperatingIncome = $period.OperatingIncome
        OperatingMarginPct = [decimal]100 * [decimal]$period.OperatingIncome / [decimal]$period.Revenue
        NetIncome = $period.NetIncome
        Pretax = $period.Pretax
        Tax = $period.Tax
        Interest = $period.Interest
        EBITCoverage = [decimal]$period.OperatingIncome / [decimal]$period.Interest
        NonContentDA = $period.NonContentDA
        ContentAmortization = $period.ContentAmortization
        TotalDA = [decimal]$period.NonContentDA + [decimal]$period.ContentAmortization
        Capex = $period.Capex
        ContentAdditions = $period.ContentAdditions
        ContentLiabilityCashChange = $period.ContentLiabilityCashChange
        ContentCash = $contentCash
        CashContentLessAmortization = $contentCash - [decimal]$period.ContentAmortization
        WorkingCapitalInvestment = $workingCapital
        OtherNonCurrentInvestment = -[decimal]$period.OtherNonCurrentCashChange
        SBC = $period.SBC
        Acquisitions = $period.Acquisitions
        CFO = $period.CFO
        FreeCashFlow = $cashFlow
        FreeCashFlowPct = [decimal]100 * $cashFlow / [decimal]$period.Revenue
        CashContentPct = [decimal]100 * $contentCash / [decimal]$period.Revenue
        ContentAmortizationPct = [decimal]100 * [decimal]$period.ContentAmortization / [decimal]$period.Revenue
    }
}
$results | Format-List

$ttm = $results[0]
$fy2025 = $results[1]
$ttmWarnerFinancingExpense = $warnerFinancingExpenseFY2025 + $warnerFinancingExpense2026
[pscustomobject][ordered]@{
    FY2025AdjustedOperatingIncome = [decimal]$fy2025.OperatingIncome + $brazilOperatingCharge
    FY2025AdjustedOperatingMarginPct = [decimal]100 * ([decimal]$fy2025.OperatingIncome + $brazilOperatingCharge) / [decimal]$fy2025.Revenue
    TTMExWarnerPretax = [decimal]$ttm.Pretax - $warnerFee + $ttmWarnerFinancingExpense
    TTMExWarnerIllustrativeNetIncome = [decimal]$ttm.NetIncome - ($warnerFee - $ttmWarnerFinancingExpense) * ([decimal]1 - $illustrativeTaxRate)
    TTMExWarnerIllustrativeInterestCoverage = [decimal]$ttm.OperatingIncome / ([decimal]$ttm.Interest - $ttmWarnerFinancingExpense)
    TTMFreeCashFlowExGrossFee = [decimal]$ttm.FreeCashFlow - $warnerFee
    TTMFreeCashFlowExGrossFeeAndBrazilPayment = [decimal]$ttm.FreeCashFlow - $warnerFee + $brazilPriorPeriodsPayment
    TTMRevenueGrowthVersusFY2025Pct = [decimal]100 * ([decimal]$ttm.Revenue / [decimal]$fy2025.Revenue - [decimal]1)
} | Format-List
