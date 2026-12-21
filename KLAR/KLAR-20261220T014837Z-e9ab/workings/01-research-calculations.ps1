$ErrorActionPreference = 'Stop'

# Klarna 20-F F-4/F-8, Q3 2026 interim report pp. 3, 5, 8 and Notes 12/15.
# Signs on cash flow changes are as filed. Positive investment is a use of cash.
$financialInputs = @(
    @{ Period='FY25'; Revenue=3509; Operating=-230; Net=-273; ParentNet=-294; CashDAI=125; CashSBC=157; SBCCost=157; PPE=3; Intangibles=27; Settlement=-32; OtherWC=-140; AC=-2787; OCI=-378; FVTPL=-413; OtherFin=0; Deposits=2148; SaleGains=73; Funding=667; DepositInterest=330; DebtSecuritiesInterest=30; CreditInstitutionInterest=30; SubInterest=19; Pretax=-241 },
    @{ Period='FY24'; Revenue=2811; Operating=-121; Net=21; ParentNet=3; CashDAI=189; CashSBC=92; SBCCost=94; PPE=1; Intangibles=44; Settlement=197; OtherWC=-77; AC=-1373; OCI=0; FVTPL=-2; OtherFin=0; Deposits=820; SaleGains=0; Funding=503; DepositInterest=343; DebtSecuritiesInterest=26; CreditInstitutionInterest=17; SubInterest=17; Pretax=33 },
    @{ Period='FY23'; Revenue=2276; Operating=-323; Net=-244; ParentNet=-249; CashDAI=227; CashSBC=43; SBCCost=44; PPE=1; Intangibles=84; Settlement=-172; OtherWC=355; AC=-1552; OCI=0; FVTPL=0; OtherFin=0; Deposits=1516; SaleGains=0; Funding=297; DepositInterest=190; DebtSecuritiesInterest=24; CreditInstitutionInterest=13; SubInterest=6; Pretax=-304 },
    @{ Period='9M26'; Revenue=3063; Operating=-9; Net=-55; ParentNet=-72; CashDAI=64; CashSBC=120; SBCCost=120; PPE=1; Intangibles=25; Settlement=-141; OtherWC=212; AC=-10; OCI=-930; FVTPL=170; OtherFin=-568; Deposits=700; SaleGains=179; Funding=524; DepositInterest=229; DebtSecuritiesInterest=29; CreditInstitutionInterest=38; SubInterest=14; Pretax=-8 },
    @{ Period='9M25'; Revenue=2427; Operating=-218; Net=-246; ParentNet=-247; CashDAI=102; CashSBC=124; SBCCost=124; PPE=1; Intangibles=21; Settlement=-32; OtherWC=-150; AC=-1962; OCI=0; FVTPL=0; OtherFin=0; Deposits=3189; SaleGains=0; Funding=457; DepositInterest=248; DebtSecuritiesInterest=14; CreditInstitutionInterest=19; SubInterest=14; Pretax=-224 }
)
$netCommonEquity = @{ FY22=2260; FY23=2155; FY24=2086; FY25=2507; Q326=2363; Q325=2449 }
$priorYearFourthQuarterRevenue = 781
$quarterlyGmvBillions = @{ Q425=38.698; Q126=33.691; Q226=36.649; Q326=36.053 }
$basicSharesDecember = 380844527
$basicSharesSeptember = 380350154
$parentRsus = 3695727
$legacyRsuEquivalent = 1994972
$ordinaryOptions = 30663423
$classCOptions = 27808823
$legacyWarrantEquivalent = 24452652
$sekPerUsd = 10.54092
$liquidityReserveSekMillions = 59100
$holdingCET1SekMillions = 14854.264
$holdingRwaSekMillions = 82710.978
$holdingTotalCapitalSekMillions = 18781.744
$holdingOverallRequirement = 0.125
$holdingOverallWithGuidance = 0.175
$courtPrincipalSekMillions = 14300
$courtAwardLocal = @{ PrincipalSEK=1000; InterestSEK=400; PrincipalDKK=675; InterestDKK=250; PrincipalGBP=950; InterestGBP=300 }
$usdPerEuro = 1.0704
$dkkPerEuro = 7.4756
$gbpPerEuro = 0.8365
$germanWarehouseLimitEurMillions = 1400
$germanWarehouseDrawnUsdMillions = 569
$crossDefaultSekMillions = 50
$swedishAmlFineSekMillions = 500
# USD IFRS income history is used where available. 2018-21 use the predecessor's own SEK definition.
$predecessor = @(
    @{ Year=2018; Revenue=5450; Operating=159; Net=103; Loans=19979 },
    @{ Year=2019; Revenue=7202; Operating=-1044; Net=-868; Loans=29655 },
    @{ Year=2020; Revenue=10094; Operating=-1538; Net=-1305; Loans=41718 },
    @{ Year=2021; Revenue=13948; Operating=-6595; Net=-7123; Loans=62085 },
    @{ Year=2022; Revenue=16707; Operating=-10470; Net=-10437; Loans=74151 }
)
# Worldpay 2026 report, Methodology pp. 152 and 154. Extend published 2025-30 growth to 2026,
# use the published 2030 levels as separate anchors, and fade both channels to 4% after 2030.
$marketEcommerce2025 = 7.6
$marketPos2025 = 28.5
$publishedGrowthEcommerce = 0.075
$publishedGrowthPos = 0.034
$marketEcommerce2030 = 11.0
$marketPos2030 = 33.7
$post2030Growth = 0.04

# USD billions. P10 monetization is used only to translate revenue anchors into market share.
$scenarios = @(
    @{ Id='A'; Probability=0.45d; P5=7.0; P10=10.5; Monetization=0.030 },
    @{ Id='B'; Probability=0.25d; P5=10.0; P10=18.0; Monetization=0.038 },
    @{ Id='C'; Probability=0.15d; P5=5.8; P10=7.8; Monetization=0.030 },
    @{ Id='D'; Probability=0.10d; P5=4.8; P10=5.8; Monetization=0.024 },
    @{ Id='E'; Probability=0.03d; P5=5.2; P10=7.0; Monetization=0.028 },
    @{ Id='F'; Probability=0.02d }
)
$legalProbabilities = @(0.65d, 0.35d)

$ltm = @{ Period='LTM Sep-26' }
foreach ($line in $financialInputs[0].Keys) {
    if ($line -ne 'Period') {
        $ltm[$line] = $financialInputs[0][$line] + $financialInputs[3][$line] - $financialInputs[4][$line]
    }
}

$financial = foreach ($period in @($ltm) + $financialInputs) {
    $interest = $period.DepositInterest + $period.DebtSecuritiesInterest + $period.CreditInstitutionInterest + $period.SubInterest
    [pscustomobject]@{
        Period = $period.Period
        Revenue = $period.Revenue
        Operating = $period.Operating
        Net = $period.Net
        ParentNet = $period.ParentNet
        DAAndImpairment = $period.CashDAI
        ShareBasedCost = $period.SBCCost
        CashFlowSBC = $period.CashSBC
        PPE = $period.PPE
        Intangibles = $period.Intangibles
        NarrowWorkingCapitalInvestment = -($period.Settlement + $period.OtherWC)
        ConsumerReceivableInvestment = -($period.AC + $period.OCI + $period.FVTPL)
        OtherFinancialAssetInvestment = -$period.OtherFin
        DepositInflow = $period.Deposits
        SaleAndFairValueRevenue = $period.SaleGains
        FundingCost = $period.Funding
        OperatingMarginPct = [math]::Round(100 * $period.Operating / $period.Revenue, 2)
        NamedInterest = $interest
        Coverage = [math]::Round(($period.Pretax + $interest) / $interest, 2)
    }
}
$financial | Format-List | Out-Host

$maxRsuOverlap = $basicSharesDecember - $basicSharesSeptember
$fullyReservedRsus = $basicSharesDecember + $parentRsus + $legacyRsuEquivalent
$minRsuAdjusted = $fullyReservedRsus - $maxRsuOverlap
$grossShareEquivalent = $fullyReservedRsus + $ordinaryOptions + ($classCOptions / 2) + $legacyWarrantEquivalent
$ltmGmv = ($quarterlyGmvBillions.Values | Measure-Object -Sum).Sum

[pscustomobject]@{
    BasicSharesDecember = $basicSharesDecember
    RsuAdjustedLow = $minRsuAdjusted
    RsuAdjustedHigh = $fullyReservedRsus
    RsuAdjustedMidpoint = ($minRsuAdjusted + $fullyReservedRsus) / 2
    GrossSharesWithAllAwardsBeforeExerciseProceeds = [math]::Round($grossShareEquivalent)
    LiquidityReserveUSDm = $liquidityReserveSekMillions / $sekPerUsd
    HoldingCET1USDm = $holdingCET1SekMillions / $sekPerUsd
    HoldingRwaUSDm = $holdingRwaSekMillions / $sekPerUsd
    TotalCapitalHeadroomToOCRUSDm = ($holdingTotalCapitalSekMillions - $holdingRwaSekMillions * $holdingOverallRequirement) / $sekPerUsd
    TotalCapitalHeadroomIncludingGuidanceUSDm = ($holdingTotalCapitalSekMillions - $holdingRwaSekMillions * $holdingOverallWithGuidance) / $sekPerUsd
    LtmDepositInterest = $ltm.DepositInterest
    ApproxDepositCostPct = 100 * ($financialInputs[3].DepositInterest * 4 / 3) / ((13003 + 12733) / 2)
    ParentROEFY24Pct = 100 * $financialInputs[1].ParentNet / (($netCommonEquity.FY23 + $netCommonEquity.FY24) / 2)
    ParentROEFY23Pct = 100 * $financialInputs[2].ParentNet / (($netCommonEquity.FY22 + $netCommonEquity.FY23) / 2)
    ParentROEFY25Pct = 100 * $financialInputs[0].ParentNet / (($netCommonEquity.FY24 + $netCommonEquity.FY25) / 2)
    ParentROELtmPct = 100 * $ltm.ParentNet / (($netCommonEquity.Q325 + $netCommonEquity.Q326) / 2)
    GmvLtmBillions = $ltmGmv
    LtmReportedMonetizationPct = 100 * ($ltm.Revenue / 1000) / $ltmGmv
    LtmRevenueExSaleLineMonetizationPct = 100 * (($ltm.Revenue - $ltm.SaleGains) / 1000) / $ltmGmv
    FY23ToFY25RevenueCagrPct = 100 * ([math]::Pow($financialInputs[0].Revenue / $financialInputs[2].Revenue, 0.5) - 1)
    LtmRevenueYoYPct = 100 * ($ltm.Revenue / ($priorYearFourthQuarterRevenue + $financialInputs[4].Revenue) - 1)
    LtmRevenueExSaleLineYoYPct = 100 * (($ltm.Revenue - $ltm.SaleGains) / ($priorYearFourthQuarterRevenue + $financialInputs[4].Revenue) - 1)
    CourtPrincipalUsdMillions = $courtPrincipalSekMillions / $sekPerUsd
    CourtPrincipalAtNativeSpotUSDm = ($courtAwardLocal.PrincipalSEK / $sekPerUsd) + ($courtAwardLocal.PrincipalDKK * $usdPerEuro / $dkkPerEuro) + ($courtAwardLocal.PrincipalGBP * $usdPerEuro / $gbpPerEuro)
    CourtInterestAtNativeSpotUSDm = ($courtAwardLocal.InterestSEK / $sekPerUsd) + ($courtAwardLocal.InterestDKK * $usdPerEuro / $dkkPerEuro) + ($courtAwardLocal.InterestGBP * $usdPerEuro / $gbpPerEuro)
    SwedishAmlFineUsdMillions = $swedishAmlFineSekMillions / $sekPerUsd
    GermanWarehouseNominalHeadroomUsdMillions = $germanWarehouseLimitEurMillions * $usdPerEuro - $germanWarehouseDrawnUsdMillions
    SwedishCrossDefaultUsdMillions = $crossDefaultSekMillions / $sekPerUsd
    FY24To9M26CycleOperatingMarginPct = 100 * ($financialInputs[0].Operating + $financialInputs[1].Operating + $financialInputs[3].Operating) / ($financialInputs[0].Revenue + $financialInputs[1].Revenue + $financialInputs[3].Revenue)
    CovidRevolvingCreditDeclinePct = 100 * (951410.10 / 1081538.96 - 1)
} | Format-List | Out-Host

$predecessor | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        FiledSekRevenueMillions = $_.Revenue
        FiledSekOperatingMillions = $_.Operating
        FiledSekNetMillions = $_.Net
        USDRevenueMillions = [math]::Round($_.Revenue / $sekPerUsd)
        USDOperatingMillions = [math]::Round($_.Operating / $sekPerUsd)
        USDNetMillions = [math]::Round($_.Net / $sekPerUsd)
        USDLoansMillions = [math]::Round($_.Loans / $sekPerUsd)
        OperatingMarginPct = [math]::Round(100 * $_.Operating / $_.Revenue, 2)
    }
} | Format-Table -AutoSize | Out-Host
Write-Output ('Predecessor 2018-22 mean margin %: {0:N2}' -f (($predecessor | ForEach-Object { 100 * $_.Operating / $_.Revenue } | Measure-Object -Average).Average))

$marketNow = $marketEcommerce2025 * (1 + $publishedGrowthEcommerce) + $marketPos2025 * (1 + $publishedGrowthPos)
$marketP10 = ($marketEcommerce2030 + $marketPos2030) * [math]::Pow(1 + $post2030Growth, 6)
$sum = ($scenarios.Probability | Measure-Object -Sum).Sum
if ([math]::Abs($sum - 1.0) -gt 0.0000001) { throw "Probabilities sum to $sum" }
$legalSum = ($legalProbabilities | Measure-Object -Sum).Sum
if ([math]::Abs($legalSum - 1.0) -gt 0.0000001) { throw "Legal probabilities sum to $legalSum" }
Write-Output ('Market now USDtn: {0:N2}. P10: {1:N2}. Current share: {2:N3}%. Operating weights: {3:N2}. Legal weights: {4:N2}.' -f $marketNow, $marketP10, (100 * $ltmGmv / ($marketNow * 1000)), $sum, $legalSum)

foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.P10) { continue }
    $gmv = $scenario.P10 / $scenario.Monetization
    [pscustomobject]@{
        Id = $scenario.Id
        Probability = $scenario.Probability
        P5RevenueBillions = $scenario.P5
        P10RevenueBillions = $scenario.P10
        P5RevenueCagrPct = [math]::Round(100 * ([math]::Pow($scenario.P5 / ($ltm.Revenue / 1000), 0.2) - 1), 1)
        P6ToP10RevenueCagrPct = [math]::Round(100 * ([math]::Pow($scenario.P10 / $scenario.P5, 0.2) - 1), 1)
        P10RevenueCagrPct = [math]::Round(100 * ([math]::Pow($scenario.P10 / ($ltm.Revenue / 1000), 0.1) - 1), 1)
        P10ImpliedGmvBillions = [math]::Round($gmv)
        P10GmvSharePct = [math]::Round(100 * $gmv / ($marketP10 * 1000), 2)
    } | Format-List | Out-Host
}
