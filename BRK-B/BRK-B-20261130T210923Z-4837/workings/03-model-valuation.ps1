$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions; raw financial inputs are in the cited Berkshire filings.
$treasury = [decimal]0.0493 # US Treasury 10-year nominal par, 2026-11-30
$erp = [decimal]0.0441 # Damodaran 2026-11-01 adjusted trailing payout
$valuationDate = [datetime]'2026-11-30'
$discountRate = $treasury + $erp
$shares = [decimal]2.124519594
$statutoryTax = [decimal]0.235
$minimumOtherCash = [decimal]30
$estimatedNewRepurchases = [decimal]2.0 # Judgment; latest issuer cover count declined after September.
$repurchaseSettlement = [decimal]14.409 - [decimal]13.757
$outsideInvestmentTax = [decimal]0.7
$newGeicoInvestment = [decimal]0.330
$openedDebt = [decimal]130.783
$assets = [decimal]1303.907
$liabilities = [decimal]540.279
$fixedOperatingAssets = [decimal]246.343 # PP&E and leased equipment
$insuranceFloat = [decimal]178.5
$fundsBackingInsurance = [decimal]215.541 # 230.941 - 15.400, including insurer T-bills
$insuranceBonds = [decimal]16.933
$insuranceEquities = [decimal]333.359
$outsideGross = [decimal]136.739 - $minimumOtherCash + [decimal]2.305 + [decimal]8.831
$outsideLiquidation = [decimal]136.739 - $minimumOtherCash + [decimal]2.305 + [decimal]7.398 - $outsideInvestmentTax
$openingCapital = $assets - $outsideGross - ($liabilities - $openedDebt)
$debtShare = $openedDebt / $openingCapital
$baseCoupon = [decimal]0.041
$refinanceCoupon = [decimal]0.048
$netRepriceYears = [decimal]10
$nciYearOne = [decimal]0.35
$equityMethodYearOne = [decimal]0.95
$equityMethodGrowth = [decimal]0.03
$nonInsuranceCashInterest = [decimal]30
$bondYield = [decimal]0.034
$divQuarter = [decimal]1.10
$dividendOrganic = [decimal]0.035
$insuranceCashYieldStart = [decimal]0.043
$insuranceCashYieldEnd = [decimal]0.035
$directTaxRelief = [decimal]0.42
$lateReinvestmentPhysicalShare = [decimal]0.50
$fixedCost = [decimal]1.55
$fixedElimination = [decimal]1.35
$insuranceCapitalPerPremium = [decimal]0.30
$energyCredits = [decimal[]]@(2.20,2.13,2.02,1.89,1.76,1.61,1.44,1.28,1.12,0.96)
$legacyTaxUse = [decimal[]]@(0.10,0.10,0.08,0.06,0.04,0,0,0,0,0)
$restrictedLegacyTaxUse = [decimal[]]@(0.07,0.05,0.04,0.04,0.03,0.02,0,0,0,0)
$groupCapexQ4 = [decimal]6.90 # 4.70 filed rail and energy; 2.20 other judgment
$groupDaQ4 = [decimal]3.75
$groupWcQ4 = [decimal]0.70
$groupOtherQ4 = [decimal]0.15
$pensionContributionYearOne = [decimal]0.095
$washingtonAssets = [decimal]1.894
$washingtonLiabilities = [decimal]0.247
$washingtonNetBook = $washingtonAssets - $washingtonLiabilities
$washingtonNetProceeds = [decimal]1.700
$washingtonP1RevenueLost = [decimal]0.25
$washingtonP2IncrementalRevenueLost = [decimal]0.30
$washingtonMargin = [decimal]0.20
$history = [ordered]@{
    'FY 2023' = [decimal[]]@(48.341,0.192,567.509,128.271,7.765,120.166)
    'FY 2024' = [decimal[]]@(60.936,0.189,651.655,124.762,28.544,110.376)
    'FY 2025' = [decimal[]]@(58.040,0.184,719.703,129.081,13.978,82.459)
}
$quarterFractionBefore = [decimal]2 / 3
$quarterFractionInP1 = [decimal]1 / 3
$nextFiscalInP1 = [decimal]11 / 12

# Segment inputs: 9M 2026 and Q3 2026 actual revenue, Q4 revenue and normalized
# margin. Annual volume and price/mix anchors (P1, P3, P10), margin anchors
# (P1, P3, P10), then D&A (P1, P10), capex (P1, P3, P10), and working capital
# per additional revenue dollar. Margins include operating lease rent and SBC.
$segmentHeaders = @('Ytd','Q3','Q4','Q4M','V1','P1','V3','P3','V10','P10','M1','M3','M10','D1','D10','C1','C3','C10','WC')
$segmentInputs = [ordered]@{
    GEICO         = [decimal[]]@(33.882,11.405,11.6,0.095, 0.035,-0.01,0.024,0.02,0.012,0.018, 0.105,0.125,0.118, 0.005,0.005,0.004,0.004,0.004,0.00)
    Primary       = [decimal[]]@(13.886,4.622,4.82,0.040, 0.010,0.005,0.02,0.018,0.012,0.016, 0.046,0.055,0.055, 0.005,0.005,0.004,0.004,0.004,0.00)
    Reinsurance   = [decimal[]]@(19.147,6.408,6.54,0.080, 0.020,0.003,0.021,0.018,0.012,0.016, 0.080,0.086,0.083, 0.005,0.005,0.004,0.004,0.004,0.00)
    BNSF          = [decimal[]]@(19.512,6.917,6.7,0.350, 0.022,-0.008,0.017,0.026,0.010,0.018, 0.350,0.358,0.345, 0.110,0.113,0.150,0.150,0.149,0.04)
    BHE           = [decimal[]]@(21.166,7.770,6.7,0.165, 0.041,0.016,0.034,0.020,0.015,0.017, 0.202,0.214,0.207, 0.155,0.160,0.365,0.345,0.286,0.06)
    Manufacturing = [decimal[]]@(67.241,24.001,25.4,0.171, 0.050,0.020,0.023,0.024,0.013,0.017, 0.177,0.184,0.177, 0.036,0.036,0.041,0.041,0.044,0.22)
    ServiceRetail = [decimal[]]@(34.852,11.979,11.7,0.111, 0.035,0.023,0.027,0.020,0.014,0.016, 0.110,0.114,0.108, 0.037,0.038,0.060,0.058,0.054,0.13)
    McLane        = [decimal[]]@(36.381,12.327,12.2,0.014, -0.010,0.022,0.006,0.021,0.006,0.019, 0.014,0.015,0.015, 0.004,0.004,0.004,0.005,0.005,0.10)
    Pilot         = [decimal[]]@(42.322,16.145,14.7,0.014, 0.008,-0.085,0.009,0.024,0.008,0.016, 0.016,0.016,0.015, 0.020,0.021,0.019,0.021,0.022,0.045)
}
$cases = [ordered]@{
    A = @{ Name='Selective Continuity';             Prob=[decimal]0.35; G=[decimal]0.0275; Return=[decimal]0.1000 }
    B = @{ Name='Acquisition Program';               Prob=[decimal]0.15; G=[decimal]0.0300; Return=[decimal]0.1000 }
    C = @{ Name='Contracted Power Buildout';         Prob=[decimal]0.10; G=[decimal]0.0300; Return=[decimal]0.1000 }
    D = @{ Name='Auto Cost Disadvantage';            Prob=[decimal]0.10; G=[decimal]0.0275; Return=[decimal]0.1000 }
    E = @{ Name='Reinsurance Capacity Loss';        Prob=[decimal]0.05; G=[decimal]0.0250; Return=[decimal]0.1000 }
    F = @{ Name='Rail Gateway Erosion';              Prob=[decimal]0.10; G=[decimal]0.0250; Return=[decimal]0.0975 }
    G = @{ Name='Utility Capital Restriction';      Prob=[decimal]0.10; G=[decimal]0.0250; Return=[decimal]0.1000 }
    H = @{ Name='Aerospace Supplier Substitution';  Prob=[decimal]0.04; G=[decimal]0.0265; Return=[decimal]0.1000 }
    I = @{ Name='Parent Financial Distress';         Prob=[decimal]0.01; G=[decimal]0; Return=[decimal]0 }
}

# All scenario deltas are judgment; vectors are periods 1 through 10.
$aboveBase = @{
    B = @{
        DealCash=[decimal[]]@(0,5,6,8,8,7,6,4,2,0)
        SalesPerDealDollar=[decimal]0.85
        SalesOrganic=[decimal]0.04
        Margin=[decimal]0.14
        Da=[decimal]0.033
        CapexRatio=[decimal]0.041
        Wc=[decimal]0.16
    }
    C = @{
        BheVolume=[decimal[]]@(0.004,0.015,0.035,0.040,0.040,0.032,0.024,0.014,0.007,0.003)
        BheMargin=[decimal[]]@(0,0.003,0.005,0.009,0.012,0.013,0.013,0.012,0.010,0.009)
        Capex=[decimal[]]@(1.15,2,2.7,2.85,2.50,1.85,1.25,0.85,0.50,0.35)
        Advances=[decimal]0.45
        Credit=[decimal[]]@(0,0.03,0.05,0.08,0.10,0.13,0.14,0.14,0.14,0.14)
    }
    D = @{
        GeicoVolume=[decimal[]]@(-0.008,-0.020,-0.027,-0.022,-0.015,-0.010,-0.007,-0.004,-0.003,-0.002)
        GeicoPrice=[decimal[]]@(-0.006,-0.010,-0.009,-0.005,-0.003,-0.002,-0.001,-0.001,0,0)
        GeicoMargin=[decimal[]]@(-0.012,-0.029,-0.045,-0.049,-0.050,-0.050,-0.050,-0.049,-0.048,-0.048)
        SystemsCapex=[decimal[]]@(0.15,0.18,0.18,0.12,0.10,0.08,0.06,0.05,0.03,0.03)
    }
    E = @{
        ReVolume=[decimal[]]@(-0.025,-0.160,-0.170,-0.070,-0.035,-0.015,-0.007,0,0,0)
        PrimaryVolume=[decimal[]]@(-0.005,-0.045,-0.040,-0.020,-0.010,-0.005,0,0,0,0)
        ReMargin=[decimal[]]@(-0.015,-0.027,-0.040,-0.043,-0.042,-0.037,-0.033,-0.029,-0.026,-0.025)
        ExtraordinaryClaims=[decimal[]]@(0,8,6,4,1,0,0,0,0,0)
        EquityShock=[decimal[]]@(0,65,0,0,0,0,0,0,0,0)
        DividendLoss=[decimal[]]@(0,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12)
        Capital=[decimal[]]@(0,4,4,3,2,1,0.5,0.5,0.5,0.5)
    }
    F = @{
        RailVolume=[decimal[]]@(0,-0.005,-0.035,-0.047,-0.034,-0.027,-0.019,-0.010,-0.005,-0.004)
        RailPrice=[decimal[]]@(0,-0.003,-0.008,-0.010,-0.008,-0.006,-0.004,-0.002,0,0)
        RailMargin=[decimal[]]@(0,-0.002,-0.015,-0.033,-0.045,-0.048,-0.049,-0.047,-0.045,-0.044)
        Capex=[decimal[]]@(0,0.12,0.23,0.35,0.28,0.18,0.13,0.08,0.03,0)
    }
    G = @{
        BheVolume=[decimal[]]@(-0.005,-0.025,-0.025,-0.023,-0.016,-0.010,-0.007,-0.005,-0.003,-0.002)
        BheMargin=[decimal[]]@(-0.010,-0.022,-0.030,-0.033,-0.034,-0.032,-0.030,-0.030,-0.029,-0.028)
        ExtraordinaryClaims=[decimal[]]@(0,2.4,1.8,0.8,0,0,0,0,0,0)
        Capex=[decimal[]]@(0,-0.3,-0.45,-0.60,-0.60,-0.52,-0.45,-0.38,-0.30,-0.25)
        CreditReduction=[decimal[]]@(0,0.05,0.07,0.09,0.10,0.10,0.10,0.10,0.10,0.10)
        AdditionalSpread=[decimal]0.0025
    }
    H = @{
        MfgVolume=[decimal[]]@(0,-0.001,-0.005,-0.010,-0.012,-0.010,-0.007,-0.004,-0.003,-0.002)
        MfgMargin=[decimal[]]@(0,-0.001,-0.003,-0.006,-0.009,-0.010,-0.011,-0.011,-0.010,-0.010)
        Capex=[decimal[]]@(0,0.06,0.13,0.18,0.17,0.12,0.08,0.04,0.03,0.02)
    }
}

# Stress valuation at the end of period 3: recoveries reference the latest
# marked and carrying assets, with senior obligations and distress costs.
$distressYear = 3
$distressHaircuts = [ordered]@{
    Liquid = [decimal[]]@(394.517,0.98)
    ListedAndAffiliates = [decimal[]]@(356.165,0.48)
    CreditAndInventory = [decimal[]]@(121.866,0.50)
    ProductiveProperty = [decimal[]]@(246.343,0.48)
    GoodwillAndIntangibles = [decimal[]]@(117.673,0)
    Other = [decimal[]]@(67.343,0.45)
}
$distressOperatingClaims = $liabilities - $openedDebt - [decimal]92.322
$distressDebt = $openedDebt
$distressOtherSenior = [decimal]65 # Tax settlement in place of filed tax liability.
$distressCosts = [decimal]25
$distressPriorClaims = [decimal]250

function Get-Interpolated {
    param([decimal]$Start,[decimal]$Middle,[decimal]$End,[int]$Period)
    if ($Period -le 3) { return $Start + ($Middle - $Start) * ($Period - 1) / 2 }
    return $Middle + ($End - $Middle) * ($Period - 3) / 7
}

function Get-Delta {
    param([string]$Id,[string]$Field,[int]$Period)
    if ($aboveBase.ContainsKey($Id) -and $aboveBase[$Id].ContainsKey($Field)) {
        return $aboveBase[$Id][$Field][$Period - 1]
    }
    return [decimal]0
}

function Get-SegmentRate {
    param([hashtable]$Profile,[string]$Prefix,[int]$Period)
    return Get-Interpolated $Profile[$Prefix+'1'] $Profile[$Prefix+'3'] $Profile[$Prefix+'10'] $Period
}

$profileByName = @{}
foreach ($name in $segmentInputs.Keys) {
    $profile = @{}
    for ($i = 0; $i -lt $segmentHeaders.Length; $i++) {
        $profile[$segmentHeaders[$i]] = $segmentInputs[$name][$i]
    }
    $profileByName[$name] = $profile
}

function Get-OperatingModel {
    param([string]$Id,[decimal]$Rate,[string]$Sensitivity)
    $case = $cases[$Id]
    $openExcess = $outsideLiquidation + $script:excessBridge
    $debt = $openedDebt
    $claims = $insuranceFloat
    $cash = $fundsBackingInsurance - $newGeicoInvestment
    $equities = $insuranceEquities + $newGeicoInvestment
    $fixed = $fixedOperatingAssets
    $otherAssets = $assets - $outsideGross - $fixed - $cash - $equities - $insuranceBonds
    $otherLiabilities = $liabilities - $openedDebt - $claims - $repurchaseSettlement
    $capitalBridge = $script:capBridge
    $fixed += ($groupCapexQ4 - $groupDaQ4) * $quarterFractionBefore
    $otherAssets += ($groupWcQ4 + $groupOtherQ4) * $quarterFractionBefore
    # The cash-flow bridge sweeps free cash to excess at the valuation date.
    # Applying actual/estimated buybacks and settled obligations cuts both cash and equity.
    $equity = $openingCapital - $openedDebt + $capitalBridge + $repurchaseSettlement
    $factor = [decimal]1
    $present = [decimal]0
    $previousRevenue = @{}
    $calendarRevenue = @{}
    $forwards = @{}
    $prevPremiums = [decimal]0
    $acquiredBase = [decimal]0
    $previousAcquiredRevenue = [decimal]0
    $pinned = @{}
    $schedules = [System.Collections.Generic.List[object]]::new()
    $segmentSchedule = [System.Collections.Generic.List[object]]::new()
    $bridgeRows = [System.Collections.Generic.List[object]]::new()
    foreach ($name in $segmentInputs.Keys) {
        $cfg = $profileByName[$name]
        $calendarRevenue[$name] = $cfg.Ytd + $cfg.Q4
        $previousRevenue[$name] = $calendarRevenue[$name]
        if ($name -in @('GEICO','Primary','Reinsurance')) { $prevPremiums += $calendarRevenue[$name] }
    }

    for ($period = 1; $period -le 10; $period++) {
        $revenues = [decimal]0
        $segmentEbit = [decimal]0
        $da = [decimal]0
        $capex = [decimal]0
        $wc = [decimal]0
        $currentPremium = [decimal]0
        $oneOff = (Get-Delta $Id 'ExtraordinaryClaims' $period)
        $pensionFunding = $pensionContributionYearOne * (Get-DecimalFactor $case.G ($period - 1))
        $legacyTaxRecovery = $legacyTaxUse[$period - 1]
        if ($Id -eq 'G') { $legacyTaxRecovery = $restrictedLegacyTaxUse[$period - 1] }
        $disposalLiabilities = [decimal]0
        $disposalGainAfterTax = [decimal]0
        $other = (Get-Delta $Id 'Capital' $period) + $pensionFunding - $legacyTaxRecovery
        if ($period -eq 1) {
            $other -= $washingtonNetProceeds
            $disposalLiabilities = $washingtonLiabilities
            $disposalGainAfterTax = $washingtonNetProceeds - $washingtonNetBook
        }
        $fxLoss = (Get-Delta $Id 'EquityShock' $period)
        $equities -= $fxLoss
        $deferredTaxRelease = $fxLoss * [decimal]0.21
        $otherLiabilities -= $deferredTaxRelease
        $equity -= $fxLoss - $deferredTaxRelease
        foreach ($name in $segmentInputs.Keys) {
            $cfg = $profileByName[$name]
            $units = Get-SegmentRate $cfg 'V' $period
            $price = Get-SegmentRate $cfg 'P' $period
            $margin = Get-SegmentRate $cfg 'M' $period
            switch ($name) {
                GEICO { $units += Get-Delta $Id 'GeicoVolume' $period; $price += Get-Delta $Id 'GeicoPrice' $period; $margin += Get-Delta $Id 'GeicoMargin' $period }
                Primary { $units += Get-Delta $Id 'PrimaryVolume' $period }
                Reinsurance { $units += Get-Delta $Id 'ReVolume' $period; $margin += Get-Delta $Id 'ReMargin' $period }
                BNSF { $units += Get-Delta $Id 'RailVolume' $period; $price += Get-Delta $Id 'RailPrice' $period; $margin += Get-Delta $Id 'RailMargin' $period }
                BHE { $units += Get-Delta $Id 'BheVolume' $period; $margin += Get-Delta $Id 'BheMargin' $period }
                Manufacturing { $units += Get-Delta $Id 'MfgVolume' $period; $margin += Get-Delta $Id 'MfgMargin' $period }
            }
            $growthFactor = (1 + $units) * (1 + $price)
            $segmentRevenue = $previousRevenue[$name] * $growthFactor
            $segmentIncome = $segmentRevenue * $margin
            if ($period -eq 1) {
                $year27 = $segmentRevenue
                if ($name -eq 'BHE') { $year27 -= $washingtonP1RevenueLost / $nextFiscalInP1 }
                $segmentRevenue = $cfg.Q4 * $quarterFractionInP1 + $year27 * $nextFiscalInP1
                $segmentIncome = $cfg.Q4 * $cfg.Q4M * $quarterFractionInP1 + $year27 * $margin * $nextFiscalInP1
                $bridgeRows.Add([pscustomobject]@{ ID=$Id; Segment=$name; Ytd26=$cfg.Ytd; Q3=$cfg.Q3; Q4=$cfg.Q4; Fy26=$calendarRevenue[$name]; Fy27=$year27; P1=$segmentRevenue })
            }
            if ($name -eq 'BHE' -and $period -eq 2) {
                $segmentRevenue -= $washingtonP2IncrementalRevenueLost
                $segmentIncome -= $washingtonP2IncrementalRevenueLost * $washingtonMargin
            }
            $segmentRevenueChange = $segmentRevenue - $previousRevenue[$name]
            $segmentDaRatio = $cfg.D1 + ($cfg.D10 - $cfg.D1) * ($period - 1) / 9
            $segmentCapexRatio = Get-SegmentRate $cfg 'C' $period
            $segmentDa = $segmentRevenue * $segmentDaRatio
            $segmentCap = $segmentRevenue * $segmentCapexRatio
            $segmentWc = $segmentRevenueChange * $cfg.WC
            if ($period -eq 1) {
                $quarterCapex = $segmentCapexRatio * $cfg.Q4
                if ($name -eq 'BNSF') { $quarterCapex = [decimal]1.15 }
                if ($name -eq 'BHE') { $quarterCapex = [decimal]3.55 }
                $segmentCap = $year27 * $segmentCapexRatio * $nextFiscalInP1 + $quarterCapex * $quarterFractionInP1
                $segmentDa = ($year27 * $nextFiscalInP1 + $cfg.Q4 * $quarterFractionInP1) * $segmentDaRatio
            }
            if ($name -in @('GEICO','Primary','Reinsurance')) { $currentPremium += $segmentRevenue }
            $revenues += $segmentRevenue
            $segmentEbit += $segmentIncome
            $da += $segmentDa
            $capex += $segmentCap
            $wc += $segmentWc
            $previousRevenue[$name] = $segmentRevenue
            $segmentSchedule.Add([pscustomobject]@{ ID=$Id; Period=$period; Segment=$name; Revenue=$segmentRevenue; EBIT=$segmentIncome; VolumeGrowth=$units; PriceMixGrowth=$price })
        }
        $projectCapex = (Get-Delta $Id 'Capex' $period) + (Get-Delta $Id 'SystemsCapex' $period)
        $capex += $projectCapex
        $advance = [decimal]0
        if ($Id -eq 'C') { $advance = $projectCapex * $aboveBase.C.Advances; $wc -= $advance }
        $newDeal = (Get-Delta $Id 'DealCash' $period)
        if ($Id -eq 'B') {
            $b = $aboveBase.B
            $acquiredBase *= (1 + $b.SalesOrganic)
            $newSales = $newDeal * $b.SalesPerDealDollar
            $acquiredRevenue = $acquiredBase + $newSales / 2
            $segmentSchedule.Add([pscustomobject]@{ ID=$Id; Period=$period; Segment='NewAcquisitions'; Revenue=$acquiredRevenue; EBIT=$acquiredRevenue*$b.Margin; VolumeGrowth=$b.SalesOrganic; PriceMixGrowth=0 })
            $revenues += $acquiredRevenue
            $segmentEbit += $acquiredRevenue * $b.Margin
            $da += $acquiredRevenue * $b.Da
            $capex += $acquiredRevenue * $b.CapexRatio
            $wc += ($acquiredRevenue - $previousAcquiredRevenue) * $b.Wc
            $other += $newDeal
            $acquiredBase += $newSales
            $previousAcquiredRevenue = $acquiredRevenue
        }
        $floatChange = ($currentPremium - $prevPremiums) * [decimal]1.75
        $prevPremiums = $currentPremium
        $additionalCapital = [math]::Max([decimal]0, $floatChange / [decimal]1.75) * $insuranceCapitalPerPremium
        $other += $additionalCapital
        $cashYield = $insuranceCashYieldStart + ($insuranceCashYieldEnd - $insuranceCashYieldStart) * ($period - 1) / 9
        $dividendIncome = $divQuarter * 4 * (Get-DecimalFactor $dividendOrganic ($period - 1)) * (1 - (Get-Delta $Id 'DividendLoss' $period))
        $portfolioIncome = ($cash + $nonInsuranceCashInterest) * $cashYield + $insuranceBonds * $bondYield + $dividendIncome
        $normalizedRevenue = $revenues + $portfolioIncome - $fixedElimination * (Get-DecimalFactor $case.G ($period - 1))
        $operatingIncome = $segmentEbit + $portfolioIncome - $fixedCost * (Get-DecimalFactor $case.G ($period - 1)) - $oneOff
        $sbc = $normalizedRevenue * [decimal]0.0005
        $operatingIncome -= $sbc
        if ($period -eq 3) {
            $pinned = @{ Margin=($operatingIncome + $oneOff) / $normalizedRevenue; Capex=$capex / $normalizedRevenue; DA=$da / $normalizedRevenue; WC=$wc / $normalizedRevenue }
        }
        if ($Sensitivity -eq 'Pinned' -and $period -gt 3) {
            $operatingIncome = $normalizedRevenue * $pinned.Margin - $oneOff
            $capex = $normalizedRevenue * $pinned.Capex
            $da = $normalizedRevenue * $pinned.DA
            $wc = $normalizedRevenue * $pinned.WC
        }
        $coupon = $baseCoupon + ($refinanceCoupon - $baseCoupon) * ($period - 1) / $netRepriceYears
        if ($Id -eq 'G' -and $period -gt 1) { $coupon += $aboveBase.G.AdditionalSpread }
        $interest = $debt * $coupon
        $taxCredit = $energyCredits[$period-1] + (Get-Delta $Id 'Credit' $period) - (Get-Delta $Id 'CreditReduction' $period)
        $dividendRelief = $directTaxRelief * $dividendIncome / ($divQuarter * 4)
        $beforeTax = $operatingIncome - $interest
        $tax = $beforeTax * $statutoryTax - $taxCredit - $dividendRelief
        $nci = $nciYearOne * (Get-DecimalFactor $case.G ($period - 1))
        $equityIncome = $equityMethodYearOne * (Get-DecimalFactor $equityMethodGrowth ($period - 1))
        $net = $beforeTax - $tax + $equityIncome - $nci
        $nopat = $operatingIncome * (1 - $statutoryTax) + $taxCredit + $dividendRelief + $equityIncome
        $lateReinvestment = [decimal]0
        if ($period -ge 7) {
            $steadyInvestment = $case.G / $case.Return * $nopat
            $bottomUpInvestment = $capex - $da + $wc + $other
            $lateReinvestment = [math]::Max([decimal]0, $steadyInvestment - $bottomUpInvestment) * ($period - 6) / 4
            $physical = [decimal]0
            if ($Sensitivity -ne 'Pinned') { $physical = $lateReinvestment * $lateReinvestmentPhysicalShare }
            $capex += $physical
            $other += $lateReinvestment - $physical
        }
        $netInvestment = $capex - $da + $wc + $other
        $newDebt = $debtShare * $netInvestment
        if ($Sensitivity -eq 'NoDebt') { $newDebt = [decimal]0 }
        $ocf = $net - $netInvestment + $newDebt
        $openingDebt = $debt
        $debt += $newDebt
        $claims += $floatChange
        $cash += $floatChange + $additionalCapital
        $fixed += $capex - $da
        $otherAssets += $wc + $other - $additionalCapital + $advance - $pensionFunding - $disposalLiabilities + $disposalGainAfterTax
        $otherLiabilities += $advance - $pensionFunding - $disposalLiabilities
        $equity += $net + $disposalGainAfterTax - $ocf
        $operatingAssets = $fixed + $cash + $equities + $insuranceBonds + $otherAssets
        $operatingLiabilities = $claims + $otherLiabilities
        $balanceCheck = $operatingAssets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs([decimal]$balanceCheck) -gt [decimal]0.000001) { throw "Balance failure for $Id period $period, $balanceCheck" }
        $factor *= (1 + $Rate)
        $present += $ocf / $factor
        $schedules.Add([pscustomobject][ordered]@{
            ID=$Id; Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$normalizedRevenue; EBIT=$operatingIncome; Margin=$operatingIncome/$normalizedRevenue; SBC=$sbc
            PortfolioIncome=$portfolioIncome; CorporateEBIT=-$fixedCost*(Get-DecimalFactor $case.G ($period-1)); EventCosts=$oneOff
            OpeningDebt=$openingDebt; Interest=$interest; Taxes=$tax; CashTaxes=$tax-$legacyTaxRecovery; Credits=$taxCredit; LegacyTaxRecovery=$legacyTaxRecovery; EqIncome=$equityIncome; NCI=$nci; SaleGain=$disposalGainAfterTax; NetCommon=$net; NOPAT=$nopat
            DA=$da; Capex=$capex; WC=$wc; Other=$other; GrowthInvestmentAdjustment=$lateReinvestment; NetInvestment=$netInvestment; NewDebt=$newDebt; OCF=$ocf
            PPandE=$fixed; InsuranceCash=$cash; InsuranceEquities=$equities; InsuranceBonds=$insuranceBonds; OtherAssets=$otherAssets
            OperatingAssets=$operatingAssets; Float=$claims; OtherLiabilities=$otherLiabilities; OperatingLiabilities=$operatingLiabilities
            Debt=$debt; Equity=$equity; Check=$balanceCheck
        })
    }
    $last = $schedules[9]
    $growth = 1 + $case.G
    $terminalEBIT = $last.EBIT * $growth
    $terminalEqIncome = $last.EqIncome * $growth
    $terminalNCI = $last.NCI * $growth
    $terminalCredit = $last.Credits * $growth
    $terminalDivRelief = $dividendRelief * $growth
    $terminalNopat = $terminalEBIT * (1 - $statutoryTax) + $terminalCredit + $terminalDivRelief + $terminalEqIncome
    $terminalInterestRate = $refinanceCoupon
    if ($Id -eq 'G') { $terminalInterestRate += $aboveBase.G.AdditionalSpread }
    $terminalInterest = $last.Debt * $terminalInterestRate
    $terminalNet = $terminalNopat - $terminalInterest * (1 - $statutoryTax) - $terminalNCI
    $terminalInvestment = ($case.G / $case.Return) * $terminalNopat
    if ([math]::Abs([decimal]($terminalInvestment / $growth - $last.NetInvestment)) -gt [decimal]0.000001) {
        throw "Period 10 reinvestment does not persist for $Id."
    }
    $terminalOther = $terminalInvestment - ($last.Capex - $last.DA + $last.WC) * $growth
    $terminalLoanShare = $debtShare
    if ($Sensitivity -eq 'NoDebt') { $terminalLoanShare = [decimal]0 }
    $terminalCash = $terminalNet - $terminalInvestment * (1 - $terminalLoanShare)
    $terminalValue = $terminalCash / ($Rate - $case.G)
    $terminalPv = $terminalValue / $factor
    $rawEquity = $present + $terminalPv + $openExcess
    $terminalGrowthGap = $last.Revenue / $schedules[8].Revenue - 1 - $case.G
    if ([math]::Abs([decimal]$terminalGrowthGap) -gt [decimal]0.02) { throw "Terminal growth gap for $Id." }
    return [pscustomobject]@{
        DCF=$schedules; Segments=$segmentSchedule; Bridge=$bridgeRows; PV=$present; TV=$terminalValue; TerminalPV=$terminalPv
        TerminalRevenue=$last.Revenue*$growth; TerminalNOPAT=$terminalNopat; TerminalNet=$terminalNet; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalInvestment*$terminalLoanShare; TerminalCash=$terminalCash; TerminalReinvestment=$terminalInvestment/$terminalNopat
        TerminalOther=$terminalOther; TerminalInterest=$terminalInterest
        GrowthTen=$last.Revenue/$schedules[8].Revenue-1; MarginTen=$last.Margin; Pinned=$pinned
        FinalEquity=$rawEquity; Unfloored=$rawEquity/$shares; PerShare=[math]::Max($rawEquity,[decimal]0)/$shares
    }
}

function Get-DecimalFactor {
    param([decimal]$Rate,[int]$Periods)
    $factor = [decimal]1
    for ($year = 0; $year -lt $Periods; $year++) { $factor *= 1 + $Rate }
    return $factor
}

if (([decimal]121 / (Get-DecimalFactor ([decimal]0.1) 2)) -ne [decimal]100) { throw 'Known decimal check failed.' }
if ($discountRate -ne [decimal]0.0934) { throw 'Discount rate components error.' }
Write-Output 'Decimal check passed. 121 / 1.10 / 1.10 = 100.'
foreach ($fiscal in $history.Keys) {
    $prior = $history[$fiscal]
    Write-Output ('Historical ROIC {0} = {1:P3}; cash tax / reported pre-tax earnings = {2:P3}' -f $fiscal,($prior[0]*(1-$prior[1])/($prior[2]+$prior[3])),($prior[4]/$prior[5]))
}

# October-November movement: model two thirds of the normalized Q4 operating
# owner cash after base financing, then deduct cash used after September for
# repurchases. October 29 GEICO investment is a securities/cash swap.
$quarterOperating = [decimal]0
foreach ($name in $profileByName.Keys) { $quarterOperating += $profileByName[$name].Q4 * $profileByName[$name].Q4M }
$quarterOperating += [decimal]3.50 - $fixedCost / 4
$quarterNet = ($quarterOperating - $openedDebt*$baseCoupon/4) * (1 - $statutoryTax) + [decimal]0.55 + [decimal]0.12 + $equityMethodYearOne/4 - $nciYearOne/4
$quarterNetInvest = $groupCapexQ4 - $groupDaQ4 + $groupWcQ4 + $groupOtherQ4
$quarterDebt = [decimal]0 # No confirmed new group net borrowing is assumed in the stub.
$quarterCash = $quarterNet - $quarterNetInvest + $quarterDebt
$script:capBridge = $quarterNetInvest * $quarterFractionBefore
$script:excessBridge = $quarterCash * $quarterFractionBefore - $estimatedNewRepurchases - $repurchaseSettlement
Write-Output ('r={0:P2}; L={1:P6}; September capital={2:F3}; Sep gross carve-out={3:F3}; Sep net cash/investment add={4:F3}; Q4 normalized EBIT={5:F3}; Q4 net={6:F3}; Oct-Nov cash={7:F3}; stub cap={8:F3}; excess={9:F3}' -f $discountRate,$debtShare,$openingCapital,$outsideGross,$outsideLiquidation,$quarterOperating,$quarterNet,($quarterCash*$quarterFractionBefore),$script:capBridge,($outsideLiquidation+$script:excessBridge))

$resultRows = [System.Collections.Generic.List[object]]::new()
$annualRows = [System.Collections.Generic.List[object]]::new()
$segmentRows = [System.Collections.Generic.List[object]]::new()
$bridgeOutput = [System.Collections.Generic.List[object]]::new()
$expected = [decimal]0
$probabilityCheck = [decimal]0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $probabilityCheck += $case.Prob
    if ($id -eq 'I') {
        $recovery = [decimal]0
        foreach ($assetName in $distressHaircuts.Keys) {
            $item = $distressHaircuts[$assetName]
            $recovery += [decimal]$item[0] * [decimal]$item[1]
        }
        $claimTotal = $distressOperatingClaims + $distressDebt + $distressOtherSenior + $distressCosts + $distressPriorClaims
        $rawRecovery = $recovery - $claimTotal
        $rawI = $rawRecovery / (Get-DecimalFactor $discountRate $distressYear)
        $perShare = [math]::Max($rawI,[decimal]0) / $shares
        $minusI = [math]::Max($rawRecovery,[decimal]0) / (Get-DecimalFactor ($discountRate-[decimal]0.01) $distressYear) / $shares
        $plusI = [math]::Max($rawRecovery,[decimal]0) / (Get-DecimalFactor ($discountRate+[decimal]0.01) $distressYear) / $shares
        $resultRows.Add([pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.Prob; FinalEquity=$rawI; Unfloored=$rawI/$shares; PerShare=$perShare; Minus=$minusI; Plus=$plusI; NoDebt=$perShare; Pinned=$perShare; Recoveries=$recovery; Claims=$claimTotal; RawRecovery=$rawRecovery })
    } else {
        $base = Get-OperatingModel $id $discountRate 'Base'
        $minus = Get-OperatingModel $id ($discountRate-[decimal]0.01) 'Base'
        $plus = Get-OperatingModel $id ($discountRate+[decimal]0.01) 'Base'
        $noDebt = Get-OperatingModel $id $discountRate 'NoDebt'
        $pinned = Get-OperatingModel $id $discountRate 'Pinned'
        foreach ($row in $base.DCF) { $annualRows.Add($row) }
        foreach ($row in $base.Segments) { $segmentRows.Add($row) }
        foreach ($row in $base.Bridge) { $bridgeOutput.Add($row) }
        $perShare = $base.PerShare
        $resultRows.Add([pscustomobject][ordered]@{
            ID=$id; Name=$case.Name; Probability=$case.Prob; Growth=$case.G; Return=$case.Return; Growth10=$base.GrowthTen; Margin10=$base.MarginTen
            PV=$base.PV; TV=$base.TV; TerminalPV=$base.TerminalPV; TerminalRevenue=$base.TerminalRevenue; TerminalNOPAT=$base.TerminalNOPAT
            TerminalNet=$base.TerminalNet; TerminalInvestment=$base.TerminalInvestment; TerminalBorrowing=$base.TerminalBorrowing
            TerminalCash=$base.TerminalCash; TerminalReinvestment=$base.TerminalReinvestment; TerminalOther=$base.TerminalOther; TerminalInterest=$base.TerminalInterest; FinalEquity=$base.FinalEquity
            Unfloored=$base.Unfloored; PerShare=$perShare; Minus=$minus.PerShare; Plus=$plus.PerShare; NoDebt=$noDebt.PerShare; Pinned=$pinned.PerShare
            PinMargin=$base.Pinned.Margin; PinCapex=$base.Pinned.Capex; PinDA=$base.Pinned.DA; PinWC=$base.Pinned.WC
            PinTerminalOther=$pinned.TerminalOther; Recoveries=$null; Claims=$null; RawRecovery=$null
        })
    }
    $expected += $perShare * $case.Prob
}
if ($probabilityCheck -ne [decimal]1) { throw 'Probabilities must total 1.' }
$annualRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-annual.csv') -NoTypeInformation
$segmentRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-segments.csv') -NoTypeInformation
$bridgeOutput | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-period-one.csv') -NoTypeInformation
$resultRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-values.csv') -NoTypeInformation
$resultRows | Format-Table ID,Probability,@{l='PV';e={'{0:F2}' -f $_.PV}},@{l='TerminalPV';e={'{0:F2}' -f $_.TerminalPV}},@{l='Unfloored';e={'{0:F2}' -f $_.Unfloored}},@{l='PerShare';e={'{0:F2}' -f $_.PerShare}},@{l='Minus';e={'{0:F2}' -f $_.Minus}},@{l='Plus';e={'{0:F2}' -f $_.Plus}},@{l='NoDebt';e={'{0:F2}' -f $_.NoDebt}},@{l='Pinned';e={'{0:F2}' -f $_.Pinned}}
Write-Output ('Probability-weighted value per Class B share: {0:F4}' -f $expected)
