$ErrorActionPreference = 'Stop'

# USD millions except stock prices and ratios. Cash outlays are positive.
# CoreWeave FY 2025 Form 10-K and September 2026 Form 10-Q.
$periods = @(
    [ordered]@{ Period='FY 2025'; Revenue=5131; EBIT=-46; NetLoss=-1167; DA=2454; SBC=630; NetInterest=1229; CashInterest=869; CFO=3058; CashCapex=10309; Receivables=-2749; OtherOperatingAssets=-784; PayablesAndAccruals=253; DeferredRevenue=4174; LeaseLiabilities=-262; OtherOperatingLiabilities=0; CashMA=108; CashNotes=90; CashJV=0; CashStrategic=0; OtherInvesting=14; FinanceLeaseAdditions=343; CapInterest=182; CostOfRevenue=1453; TechAndInfrastructure=2929 }
    [ordered]@{ Period='FY 2024'; Revenue=1915; EBIT=324; NetLoss=-863; DA=863; SBC=31; NetInterest=361; CashInterest=184; CFO=2749; CashCapex=8702; Receivables=-280; OtherOperatingAssets=-514; PayablesAndAccruals=511; DeferredRevenue=2049; LeaseLiabilities=-88; OtherOperatingLiabilities=0; CashMA=0; CashNotes=60; CashJV=0; CashStrategic=0; OtherInvesting=50; FinanceLeaseAdditions=142; CapInterest=159; CostOfRevenue=493; TechAndInfrastructure=961 }
    [ordered]@{ Period='FY 2023'; Revenue=229; EBIT=-14; NetLoss=-594; DA=103; SBC=15; NetInterest=28; CashInterest=0; CFO=1833; CashCapex=2943; Receivables=-162; OtherOperatingAssets=-139; PayablesAndAccruals=27; DeferredRevenue=1986; LeaseLiabilities=-9; OtherOperatingLiabilities=-1; CashMA=0; CashNotes=0; CashJV=0; CashStrategic=0; OtherInvesting=39; FinanceLeaseAdditions=0; CapInterest=41; CostOfRevenue=69; TechAndInfrastructure=131 }
    [ordered]@{ Period='9M 2026'; Revenue=8314; EBIT=14; NetLoss=-2075; DA=4429; SBC=478; NetInterest=2022; CashInterest=1339; CFO=5638; CashCapex=23558; Receivables=-1134; OtherOperatingAssets=-1053; PayablesAndAccruals=613; DeferredRevenue=3492; LeaseLiabilities=-295; OtherOperatingLiabilities=0; CashMA=0; CashNotes=0; CashJV=960; CashStrategic=173; OtherInvesting=44; FinanceLeaseAdditions=432; CapInterest=230; CostOfRevenue=2778; TechAndInfrastructure=4805 }
    [ordered]@{ Period='9M 2025'; Revenue=3559; EBIT=44; NetLoss=-715; DA=1633; SBC=473; NetInterest=841; CashInterest=557; CFO=1499; CashCapex=6249; Receivables=-1253; OtherOperatingAssets=-516; PayablesAndAccruals=333; DeferredRevenue=1402; LeaseLiabilities=-181; OtherOperatingLiabilities=0; CashMA=56; CashNotes=73; CashJV=33; CashStrategic=2; OtherInvesting=15; FinanceLeaseAdditions=0; CapInterest=98; CostOfRevenue=944; TechAndInfrastructure=1978 }
)
# A zero JV or strategic investment entry in an annual period means no separately
# presented line. The combined measure also includes the disclosed other line.
$cash = [decimal]4122
$marketableSecurities = [decimal]62
$restrictedCash = [decimal]2282
$revolverAvailable = [decimal]754
$totalAvailable = [decimal]5653
$principalByYear = [ordered]@{ 'Remaining 2026'=2433; '2027'=10974; '2028'=5479; '2029'=4727; '2030'=4247; 'Thereafter'=19645 }
$recourseCarrying = [decimal]41600
$nonRecourseCarrying = [decimal]5273
$netDebtDiscounts = [decimal]632
$currentCarryingDebt = [decimal]10572
$financeLeaseLiability = [decimal]649
$operatingLeaseLiability = [decimal]18697
$fy2024NetPPE = [decimal]11915
$fy2025NetPPE = [decimal]30557
$sep2026NetPPE = [decimal]56778
$fy2025GrossPPE = [decimal]33941
$sep2026GrossPPE = [decimal]64554
$fy2025IPOAcceleratedSBC = [decimal]177
$classAShares = [decimal]465.847732
$classBShares = [decimal]90.277992
$optionShares = [decimal]23
$optionStrike = [decimal]1.85
$warrantShares = [decimal]4
$warrantStrike = [decimal]1.5495
$unvestedRSUs = [decimal]30
$unvestedRSAs = [decimal]1
$grossConvertibleShares = [decimal]100
$convertiblePrincipal = [decimal]10788
$sharePriceReference = [decimal]48  # Rounded observed market-data range, for treasury stock approximation only.
$rpo = [decimal]132300
$rpoRecognitionFractions = @([decimal]0.36,[decimal]0.38,[decimal]0.26)
$q3Revenue = [decimal]3661
$q3OperatingIncome = [decimal]207
$q3CostOfRevenue = [decimal]1183
$q3TechAndInfrastructure = [decimal]2025
$q3ActivePowerLowerBoundGW = [decimal]1.7
$placedInServiceCapex = [ordered]@{ FY2025=14886; FY2024=8335; NineMonths2026=30650; NineMonths2025=6645 }
$researchAndDevelopment = [ordered]@{ FY2025=352; FY2024=56; FY2023=21; NineMonths2026=375; NineMonths2025=243 }
$acquisitionCosts = [ordered]@{ FY2025=55; NineMonths2026=2; NineMonths2025=47 }
$acquiredIntangibleAmortization = [ordered]@{ FY2025=27; NineMonths2026=34; NineMonths2025=17 }
$capitalizedCompensation = [ordered]@{ FY2025=59; FY2024=7; FY2023=2; NineMonths2026=56; NineMonths2025=43 }
$fy2025AcquisitionConsideration = @([decimal]1029, [decimal]348)
$fy2023RepurchasePricePreSplit = [decimal]143
$fy2023RepurchasedSharesPreSplit = [decimal]224155
$preIPOSplitRatio = [decimal]20
$awsQuarterlySales = [decimal]45984
$awsComparableQuarterSales = [decimal]33006
$nebQuarterlySales = [decimal]980.8
$nebComparableQuarterSales = [decimal]146.1
$publishedH100NodeHourlyRate = [decimal]64.56
$publishedH100GPUsPerNode = [decimal]8
$convertibleTerms = @(
    @{ Principal=[decimal]2588; SharesPerThousand=[decimal]9.2764 },
    @{ Principal=[decimal]4000; SharesPerThousand=[decimal]8.3612 },
    @{ Principal=[decimal]4200; SharesPerThousand=[decimal]10.2194 }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) {
        $factor = $factor * (1 + $Rate)
    }
    return 1 / $factor
}

if ([decimal]121 * (Get-DiscountFactor -Rate 0.10 -Years 2) -ne [decimal]100) {
    throw 'Discount-factor check failed.'
}
Write-Output 'Known calculation passed: 121 discounted two years at 10% = 100.'

$fy, $prior, $oldest, $nineCurrent, $ninePrior = $periods
$ltm = [ordered]@{ Period='TTM Sep 2026' }
foreach ($name in $fy.Keys | Select-Object -Skip 1) {
    $ltm[$name] = [decimal]$fy[$name] + [decimal]$nineCurrent[$name] - [decimal]$ninePrior[$name]
}

$results = foreach ($period in @($ltm) + $periods) {
    $workingCapitalExDeferred = -([decimal]$period.Receivables + [decimal]$period.OtherOperatingAssets + [decimal]$period.PayablesAndAccruals)
    $workingCapital = $workingCapitalExDeferred - [decimal]$period.DeferredRevenue
    $operatingAssetLiabilityInvestment = $workingCapital - [decimal]$period.LeaseLiabilities - [decimal]$period.OtherOperatingLiabilities
    $otherCashInvestment = [decimal]$period.CashNotes + [decimal]$period.CashJV + [decimal]$period.CashStrategic + [decimal]$period.OtherInvesting
    $ebitda = [decimal]$period.EBIT + [decimal]$period.DA
    [pscustomobject][ordered]@{
        Period = $period.Period
        Revenue = $period.Revenue
        EBIT = $period.EBIT
        NetLoss = $period.NetLoss
        DA = $period.DA
        SBC = $period.SBC
        NetInterest = $period.NetInterest
        CashInterest = $period.CashInterest
        CFO = $period.CFO
        CashCapex = $period.CashCapex
        ReceivablesCashEffect = $period.Receivables
        OtherOperatingAssetsCashEffect = $period.OtherOperatingAssets
        PayablesAndAccrualsCashEffect = $period.PayablesAndAccruals
        DeferredRevenueCashEffect = $period.DeferredRevenue
        WorkingCapitalExDeferred = $workingCapitalExDeferred
        WorkingCapital = $workingCapital
        OperatingAssetLiabilityInvestment = $operatingAssetLiabilityInvestment
        CashMA = $period.CashMA
        OtherCashInvestment = $otherCashInvestment
        FinanceLeaseAdditions = $period.FinanceLeaseAdditions
        CapitalizedInterest = $period.CapInterest
        CFOAfterCashCapex = [decimal]$period.CFO - [decimal]$period.CashCapex
        EBITMarginPct = [decimal]100 * [decimal]$period.EBIT / [decimal]$period.Revenue
        EBITCoverage = [decimal]$period.EBIT / [decimal]$period.NetInterest
        EBITDACoverage = $ebitda / [decimal]$period.NetInterest
        RevenueLessDirectCostAndTechPct = [decimal]100 * ([decimal]$period.Revenue - [decimal]$period.CostOfRevenue - [decimal]$period.TechAndInfrastructure) / [decimal]$period.Revenue
    }
}
$results | Format-List

$grossDebt = $recourseCarrying + $nonRecourseCarrying + $netDebtDiscounts
$scheduledPrincipal = [decimal]0
foreach ($principal in $principalByYear.Values) {
    $scheduledPrincipal += [decimal]$principal
}
if ($scheduledPrincipal -ne $grossDebt) { throw 'Reported principal and carrying debt bridge do not reconcile.' }
$principalByYear | Format-Table
$basicShares = $classAShares + $classBShares
$grossNonNoteShares = $basicShares + $optionShares + $warrantShares + $unvestedRSUs + $unvestedRSAs
# One million restricted shares can overlap outstanding shares. Use 30mn RSUs for the working count.
$treasuryOptions = $optionShares * (1 - $optionStrike / $sharePriceReference)
$treasuryWarrants = $warrantShares * (1 - $warrantStrike / $sharePriceReference)
$workingDilutedShares = $basicShares + $treasuryOptions + $treasuryWarrants + $unvestedRSUs
$initialConvertibleShares = [decimal]0
foreach ($note in $convertibleTerms) {
    $initialConvertibleShares += $note.Principal * $note.SharesPerThousand / 1000
}
[pscustomobject][ordered]@{
    GrossDebt = $grossDebt
    CarryingDebt = $recourseCarrying + $nonRecourseCarrying
    CashAndSecurities = $cash + $marketableSecurities
    RestrictedCash = $restrictedCash
    ReportedLiquidity = $cash + $marketableSecurities + $totalAvailable
    CashSecuritiesAndUndrawnRevolver = $cash + $marketableSecurities + $revolverAvailable
    CurrentCarryingDebtLessReportedLiquidity = $currentCarryingDebt - ($cash + $marketableSecurities + $totalAvailable)
    GrossNetDebtBeforeLeases = $grossDebt - $cash - $marketableSecurities
    GrossNetDebtWithFinanceLeases = $grossDebt - $cash - $marketableSecurities + $financeLeaseLiability
    OperatingLeaseLiability = $operatingLeaseLiability
    BasicClassAEquivalents = $basicShares
    FY2025IncreaseToLatestBasicPct = 100 * ($basicShares / 502 - 1)
    TreasuryOptionIncrement = $treasuryOptions
    TreasuryWarrantIncrement = $treasuryWarrants
    WorkingDilutedShares = $workingDilutedShares
    GrossNonNoteSharesUpperBound = $grossNonNoteShares
    GrossAllInShareReference = $grossNonNoteShares + $grossConvertibleShares
    ConvertiblePrincipal = $convertiblePrincipal
    InitialConvertibleSharesBeforeCappedCalls = $initialConvertibleShares
    TTMManagementCapex = [decimal]$placedInServiceCapex.FY2025 + $placedInServiceCapex.NineMonths2026 - $placedInServiceCapex.NineMonths2025
    TTMResearchAndDevelopment = [decimal]$researchAndDevelopment.FY2025 + $researchAndDevelopment.NineMonths2026 - $researchAndDevelopment.NineMonths2025
    TTMAcquisitionCosts = [decimal]$acquisitionCosts.FY2025 + $acquisitionCosts.NineMonths2026 - $acquisitionCosts.NineMonths2025
    TTMAcquiredIntangibleAmortization = [decimal]$acquiredIntangibleAmortization.FY2025 + $acquiredIntangibleAmortization.NineMonths2026 - $acquiredIntangibleAmortization.NineMonths2025
    TTMCapitalizedCompensation = [decimal]$capitalizedCompensation.FY2025 + $capitalizedCompensation.NineMonths2026 - $capitalizedCompensation.NineMonths2025
    FY2025AcquisitionConsideration = $fy2025AcquisitionConsideration[0] + $fy2025AcquisitionConsideration[1]
    FY2023SplitAdjustedPricePaidPerRepurchasedShare = $fy2023RepurchasePricePreSplit / $preIPOSplitRatio
    FY2023SplitAdjustedRepurchasedShares = $fy2023RepurchasedSharesPreSplit * $preIPOSplitRatio
    AWSQuarterlySalesGrowthPct = 100 * ($awsQuarterlySales / $awsComparableQuarterSales - 1)
    NebiusQuarterlySalesGrowthPct = 100 * ($nebQuarterlySales / $nebComparableQuarterSales - 1)
    PostedH100HourlyPerGPUEquiv = $publishedH100NodeHourlyRate / $publishedH100GPUsPerNode
    FY2025EBITBeforeIPOAcceleration = [decimal]$fy.EBIT + $fy2025IPOAcceleratedSBC
    FY2025EBITOverAverageNetPPEPct = 100 * [decimal]$fy.EBIT / (($fy2024NetPPE + $fy2025NetPPE) / 2)
    FY2025EBITBeforeIPOAccelerationOverAverageNetPPEPct = 100 * ([decimal]$fy.EBIT + $fy2025IPOAcceleratedSBC) / (($fy2024NetPPE + $fy2025NetPPE) / 2)
    EndingNetPPEGrowth9MPct = 100 * ($sep2026NetPPE / $fy2025NetPPE - 1)
    GrossPPEMovement9M = $sep2026GrossPPE - $fy2025GrossPPE
    Q3EBITMarginPct = 100 * $q3OperatingIncome / $q3Revenue
    Q3RevenueLessDirectCostAndTechPct = 100 * ($q3Revenue - $q3CostOfRevenue - $q3TechAndInfrastructure) / $q3Revenue
    Q3RevenuePerEndingActiveMWUpperBound = $q3Revenue / (1000 * $q3ActivePowerLowerBoundGW)
    First24MonthRPO = $rpo * $rpoRecognitionFractions[0]
    Months25to48RPO = $rpo * $rpoRecognitionFractions[1]
    LaterRPO = $rpo * $rpoRecognitionFractions[2]
} | Format-List
