$ErrorActionPreference = 'Stop'

# CoreWeave FY2025 Form 10-K and September 2026 Form 10-Q.
# USD millions, with outflows positive for capex, interest and reinvestment.
$filingInputs = [ordered]@{
    FY2025 = [ordered]@{ Revenue=5131; EBIT=-46; NetIncome=-1167; DA=2454; CashCapex=10309; Receivables=-2749; PrepaidsAndOther=-784; PayablesAndAccruals=253; DeferredRevenue=4174; LeaseLiabilityChange=-262; OtherLiabilities=0; SBC=630; CashAcquisitions=108; OperatingCashFlow=3058; NetInterest=1229; InterestPaid=869; CapInterest=182; CostOfRevenue=1453; TechInfrastructure=2929; FairValueGain=27 }
    FY2024 = [ordered]@{ Revenue=1915; EBIT=324; NetIncome=-863; DA=863; CashCapex=8702; Receivables=-280; PrepaidsAndOther=-514; PayablesAndAccruals=511; DeferredRevenue=2049; LeaseLiabilityChange=-88; OtherLiabilities=0; SBC=31; CashAcquisitions=0; OperatingCashFlow=2749; NetInterest=361; InterestPaid=184; CapInterest=159; CostOfRevenue=493; TechInfrastructure=961; FairValueGain=-756 }
    FY2023 = [ordered]@{ Revenue=229; EBIT=-14; NetIncome=-594; DA=103; CashCapex=2943; Receivables=-162; PrepaidsAndOther=-139; PayablesAndAccruals=27; DeferredRevenue=1986; LeaseLiabilityChange=-9; OtherLiabilities=-1; SBC=15; CashAcquisitions=0; OperatingCashFlow=1833; NetInterest=28; InterestPaid=0; CapInterest=41; CostOfRevenue=69; TechInfrastructure=131; FairValueGain=-534 }
    NineMonths2026 = [ordered]@{ Revenue=8314; EBIT=14; NetIncome=-2075; DA=4429; CashCapex=23558; Receivables=-1134; PrepaidsAndOther=-1053; PayablesAndAccruals=613; DeferredRevenue=3492; LeaseLiabilityChange=-295; OtherLiabilities=0; SBC=478; CashAcquisitions=0; OperatingCashFlow=5638; NetInterest=2022; InterestPaid=1339; CapInterest=230; CostOfRevenue=2778; TechInfrastructure=4805; FairValueGain=0 }
    NineMonths2025 = [ordered]@{ Revenue=3559; EBIT=44; NetIncome=-715; DA=1633; CashCapex=6249; Receivables=-1253; PrepaidsAndOther=-516; PayablesAndAccruals=333; DeferredRevenue=1402; LeaseLiabilityChange=-181; OtherLiabilities=0; SBC=473; CashAcquisitions=56; OperatingCashFlow=1499; NetInterest=841; InterestPaid=557; CapInterest=98; CostOfRevenue=944; TechInfrastructure=1978; FairValueGain=27 }
}

$classA = [decimal]465847732
$classB = [decimal]90277992
$classC = [decimal]0
$grossOptionsMillions = [decimal]23
$optionStrike = [decimal]1.85
$unvestedRsuMillions = [decimal]30
$warrantMillions = [decimal]4
$warrantStrike = [decimal]1.5495
$gaapExcludedRsaMillions = [decimal]1
$priorEquityMillions = [decimal]502
$priorJanuaryClassA = [decimal]419028081
$priorJanuaryClassB = [decimal]106660052
$convertiblePrincipal = [decimal[]]@(2587.5,4000,4200)
$convertibleRates = [decimal[]]@(9.2764,8.3612,10.2194)
$cash = [decimal]4122
$securities = [decimal]62
$restrictedCash = [decimal[]]@(1405,877)
$revolverCapacity = [decimal]2500
$revolverDrawn = [decimal]1200
$lettersOfCredit = [decimal]546
$allUndrawn = [decimal]5653
$recourseDebtCarrying = [decimal]41600
$nonrecourseDebtCarrying = [decimal]5273
$maturities = [decimal[]]@(2433,10974,5479,4727,4247,19645)
$financeLeaseLiabilities = [decimal]649
$operatingLeaseLiabilities = [decimal]18697
$rpo = [decimal]132300
$rpoTimingPercent = [decimal[]]@(36,38,26)
$fy2024NetPpe = [decimal]11915
$fy2025NetPpe = [decimal]30557
$fy2023CommonRepurchaseCash = [decimal]32
$fy2023CommonRepurchaseShares = [decimal]4
$weightsAndBiasesConsideration = [decimal]1029
$otherAcquisitionConsideration = [decimal]348
$quarterYearAgoRevenue = [decimal]1365
$quarterRevenue = [decimal]3661
$quarterCostOfRevenue = [decimal]1183
$quarterTechInfrastructure = [decimal]2025
$quarterEbit = [decimal]207
$quarterInterest = [decimal]846
$quarterAdjustedEbit = [decimal]379
$quarterDepreciation = [decimal]1900
$quarterEndActivePowerMwLowerBound = [decimal]1700
$fy2025Q4CapexManagement = [decimal]8200
$fy2026Q1CapexManagement = [decimal]6800
$fy2026Q2CapexManagement = [decimal]9400
$quarterCapexManagement = [decimal]14500
$quarterCashCapex = [decimal]9441
$fy2025DebtCarryingParts = [decimal[]]@(6708,14665)
$fy2024DebtCarryingParts = [decimal[]]@(2468,5458)
$investeeAndVIEPurchases2026YTD = [decimal]960
$strategicPurchases2026YTD = [decimal]173

$discountFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $discountFactor *= [decimal]1.10 }
if (([decimal]121 / $discountFactor) -ne [decimal]100) { throw 'Known decimal calculation failed.' }
Write-Output 'Known decimal check passed: 121 discounted two periods at 10% equals 100.'

$ttm = [ordered]@{}
foreach ($line in $filingInputs.FY2025.Keys) {
    $ttm[$line] = [decimal]$filingInputs.FY2025[$line] + [decimal]$filingInputs.NineMonths2026[$line] - [decimal]$filingInputs.NineMonths2025[$line]
}
$periods = [ordered]@{ TTM=$ttm; FY2025=$filingInputs.FY2025; FY2024=$filingInputs.FY2024; FY2023=$filingInputs.FY2023; NineMonths2026=$filingInputs.NineMonths2026; NineMonths2025=$filingInputs.NineMonths2025 }
foreach ($period in $periods.Keys) {
    $x = $periods[$period]
    $wcExDeferred = -([decimal]$x.Receivables + [decimal]$x.PrepaidsAndOther + [decimal]$x.PayablesAndAccruals + [decimal]$x.OtherLiabilities)
    $wcNet = $wcExDeferred - [decimal]$x.DeferredRevenue
    $cashFlowAfterCapex = [decimal]$x.OperatingCashFlow - [decimal]$x.CashCapex
    [pscustomobject]@{
        Period = $period
        Revenue = $x.Revenue
        EBIT = $x.EBIT
        NetIncome = $x.NetIncome
        DA = $x.DA
        CashCapex = $x.CashCapex
        ReceivablesCashEffect = $x.Receivables
        PrepaidsAndOtherCashEffect = $x.PrepaidsAndOther
        PayablesAndAccrualsCashEffect = $x.PayablesAndAccruals
        OtherLiabilitiesCashEffect = $x.OtherLiabilities
        WorkingCapitalInvestment = $wcNet
        WorkingCapitalExDeferredRevenue = $wcExDeferred
        DeferredRevenueContribution = $x.DeferredRevenue
        WorkingCapitalIncludingLeaseChange = $wcNet - [decimal]$x.LeaseLiabilityChange
        SBC = $x.SBC
        NetCashAcquisitions = $x.CashAcquisitions
        OperatingCashFlow = $x.OperatingCashFlow
        CashFlowAfterCapex = $cashFlowAfterCapex
        CashFlowAfterCapexExDeferredMovement = $cashFlowAfterCapex - [decimal]$x.DeferredRevenue
        NetInterest = $x.NetInterest
        CostOfRevenue = $x.CostOfRevenue
        TechnologyAndInfrastructure = $x.TechInfrastructure
        InterestPaid = $x.InterestPaid
        CapitalizedInterest = $x.CapInterest
        EBITInterestCoverage = '{0:F2}' -f ([decimal]$x.EBIT / [decimal]$x.NetInterest)
        EBITDAInterestCoverage = '{0:F2}' -f (([decimal]$x.EBIT + [decimal]$x.DA) / [decimal]$x.NetInterest)
        EBITMarginPercent = '{0:F2}' -f (100 * [decimal]$x.EBIT / [decimal]$x.Revenue)
        DirectMarginPercent = '{0:F2}' -f (100 * ([decimal]$x.Revenue - [decimal]$x.CostOfRevenue) / [decimal]$x.Revenue)
        AfterInfrastructureMarginPercent = '{0:F2}' -f (100 * ([decimal]$x.Revenue - [decimal]$x.CostOfRevenue - [decimal]$x.TechInfrastructure) / [decimal]$x.Revenue)
        CashCapexToRevenuePercent = '{0:F2}' -f (100 * [decimal]$x.CashCapex / [decimal]$x.Revenue)
        FairValueGain = $x.FairValueGain
    } | Format-List
}

$allCommonMillions = ($classA + $classB + $classC) / [decimal]1000000
$conversionSharesMillions = [decimal]0
for ($note = 0; $note -lt $convertiblePrincipal.Count; $note++) {
    $conversionSharesMillions += $convertiblePrincipal[$note] * $convertibleRates[$note] / [decimal]1000
}
$grossDebt = [decimal]0
foreach ($amount in $maturities) { $grossDebt += $amount }
$cashAndSecurities = $cash + $securities
$availableRevolver = $revolverCapacity - $revolverDrawn - $lettersOfCredit
[pscustomobject]@{
    AllCommonMillions = $allCommonMillions
    GrossEquityInstrumentSharesMillions = $allCommonMillions + $grossOptionsMillions + $unvestedRsuMillions + $warrantMillions
    GrossShareCountIfRsaIncrementalMillions = $allCommonMillions + $grossOptionsMillions + $unvestedRsuMillions + $warrantMillions + $gaapExcludedRsaMillions
    WeightedAverageOptionExerciseProceedsMillions = $grossOptionsMillions * $optionStrike
    IndicativeWarrantExerciseProceedsMillions = $warrantMillions * $warrantStrike
    ConvertibleSharesBeforeCappedCallsMillions = $conversionSharesMillions
    ConvertibleFacePrincipalMillions = $convertiblePrincipal[0] + $convertiblePrincipal[1] + $convertiblePrincipal[2]
    ClassBVoteSharePercent = '{0:F2}' -f (100 * (10 * $classB) / ($classA + (10 * $classB)))
    ShareGrowthFromDecember2025Percent = '{0:F2}' -f (100 * ($allCommonMillions / $priorEquityMillions - 1))
    ShareGrowthFromJanuary2026Percent = '{0:F2}' -f (100 * (($classA + $classB) / ($priorJanuaryClassA + $priorJanuaryClassB) - 1))
    CashAndSecurities = $cashAndSecurities
    TotalRestrictedCash = $restrictedCash[0] + $restrictedCash[1]
    AvailableRevolver = $availableRevolver
    AvailableDelayedDraws = $allUndrawn - $availableRevolver
    ReportedLiquidity = $cashAndSecurities + $allUndrawn
    DebtCarryingValue = $recourseDebtCarrying + $nonrecourseDebtCarrying
    GrossDebtPrincipal = $grossDebt
    GrossDebtNetCashAndSecurities = $grossDebt - $cashAndSecurities
    GrossDebtPlusFinanceLeasesNetCashAndSecurities = $grossDebt + $financeLeaseLiabilities - $cashAndSecurities
    CombinedLeaseLiabilities = $financeLeaseLiabilities + $operatingLeaseLiabilities
    PrincipalDueThrough2027FromSeptember = $maturities[0] + $maturities[1]
    RpoMonths1To24 = $rpo * $rpoTimingPercent[0] / [decimal]100
    RpoMonths25To48 = $rpo * $rpoTimingPercent[1] / [decimal]100
    RpoMonths49To86 = $rpo * $rpoTimingPercent[2] / [decimal]100
    FY2025EbitOverAverageNetPpePercent = '{0:F2}' -f (100 * [decimal]$filingInputs.FY2025.EBIT / (($fy2024NetPpe + $fy2025NetPpe) / 2))
    FY2025TotalAcquisitionConsideration = $weightsAndBiasesConsideration + $otherAcquisitionConsideration
    FY2023ApproxCommonRepurchasePrice = $fy2023CommonRepurchaseCash / $fy2023CommonRepurchaseShares
    Q3RevenueGrowthPercent = '{0:F2}' -f (100 * ($quarterRevenue / $quarterYearAgoRevenue - 1))
    Q3AnnualizedRevenuePerPeriodEndMwUpperBound = '{0:F2}' -f (4 * $quarterRevenue / $quarterEndActivePowerMwLowerBound)
    Q3AfterInfrastructureMarginPercent = '{0:F2}' -f (100 * ($quarterRevenue - $quarterCostOfRevenue - $quarterTechInfrastructure) / $quarterRevenue)
    Q3EbitInterestCoverage = '{0:F2}' -f ($quarterEbit / $quarterInterest)
    Q3AdjustedEbitInterestCoverage = '{0:F2}' -f ($quarterAdjustedEbit / $quarterInterest)
    Q3DepreciationToRevenuePercentApprox = '{0:F2}' -f (100 * $quarterDepreciation / $quarterRevenue)
    Q3CapexPresentationGap = $quarterCapexManagement - $quarterCashCapex
    NineMonths2026CapexManagement = $fy2026Q1CapexManagement + $fy2026Q2CapexManagement + $quarterCapexManagement
    TtmCapexManagement = $fy2025Q4CapexManagement + $fy2026Q1CapexManagement + $fy2026Q2CapexManagement + $quarterCapexManagement
    FY2025DebtCarryingValue = $fy2025DebtCarryingParts[0] + $fy2025DebtCarryingParts[1]
    FY2024DebtCarryingValue = $fy2024DebtCarryingParts[0] + $fy2024DebtCarryingParts[1]
    NineMonths2026StrategicAndVIEPurchases = $investeeAndVIEPurchases2026YTD + $strategicPurchases2026YTD
} | Format-List
