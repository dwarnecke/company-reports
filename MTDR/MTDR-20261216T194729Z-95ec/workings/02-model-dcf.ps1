param(
    [ValidateSet('Full','Base','One')][string]$Mode = 'Full',
    [string]$Assumption,
    [decimal]$InputValue,
    [int]$Digits = 3
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Units are nominal USD billions, except per-unit prices, shares and stated volume rates.
# All scenario price and physical-cost inputs are in 2026 USD before escalation.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$sharesBillions = [decimal]0.123827774
$excessAssets = [decimal]0
$cashFloor = [decimal]0.015
$restrictedCash = [decimal]0.058357
$shareOfJV = [decimal]0.51
$minority = 1 - $shareOfJV
$jvShareOfSegment = [decimal]0.93
$outsideShareOfSegment = $minority * $jvShareOfSegment
$filedDebt = [decimal]5.003 + [decimal]0.023316 + [decimal]0.002288
$filedEquity = [decimal]6.415262
$L = $filedDebt / ($filedDebt + $filedEquity - $excessAssets)

$parentRevolverNovember = [decimal]2.25
$quarterRepaymentAfterNovember = [decimal]0.225
$preValuationRepayment = [decimal]0.170
$jvRevolverNovember = [decimal]0.842
$jvNotesNovember = [decimal]0.850
$jvDebtFace = $jvRevolverNovember + $jvNotesNovember
$ownerJVDebt = $shareOfJV * $jvDebtFace
$remainingRevolver = $parentRevolverNovember - $preValuationRepayment
$parentNotes = [decimal]2.400
$openingDebt = $parentRevolverNovember - $preValuationRepayment + $parentNotes +
    $shareOfJV * ($jvRevolverNovember + $jvNotesNovember) + [decimal]0.025604
$openingPPETotal = [decimal]13.10
$openingWorkingCapital = [decimal]-0.230
$openingDeferredTax = [decimal]1.205997
$openingEquity = [decimal]6.150
$openingOtherOperating = $openingDebt + $openingEquity - $openingPPETotal -
    $openingWorkingCapital + $openingDeferredTax - $cashFloor - $restrictedCash
$remainingQuarterRepayment = $quarterRepaymentAfterNovember - $preValuationRepayment
$cashQ4Days = [decimal]15
$days2027 = [decimal]350
$annualDays = [decimal]365
$q4Oil = [decimal]137
$q4Gas = [decimal]0.618
$q4Wti = [decimal]78
$q4GasRealized = [decimal]2.75
$q4HenryHub = [decimal]3.05
$q4WahaDiff = [decimal]-2.75
$houstonSwapDifferential = [decimal]-0.37
$houstonAssumedDifferential = [decimal]-0.25
$houstonSwapAnnualMillions = [decimal]41.648
$q4CallAccruedPremium = [decimal]0.020884
$initialRevenue = [decimal]4.315113
$preFade = 5
$inflation = [decimal]0.02
$years = 10
$renewalRamp = @(0,0,0,0.22,0.42,0.60,0.76,0.89,1,1)
$otherCapex = [decimal]0.005

# Starting assumptions and source-based bounds. Dollar prices are in 2026 USD.
$inputs = [ordered]@{
    CoreWTI = [decimal]68
    CheapWTI = [decimal]55
    TightWTI = [decimal]85
    NearWti = [decimal]78.85
    NearGas = [decimal]2.80
    NetOilBasis = [decimal]1
    GasNetbackChange = [decimal]0.20
    LegacyOilRetention = [decimal]0.79
    FirstYearOilKb = [decimal]0.315
    FirstYearGasBcf = [decimal]0.00116
    NetWellShift = [decimal]0
    YearTwoOilRetention = [decimal]0.88
    YearTwoGasRetention = [decimal]0.93
    CostPerFoot = [decimal]805
    LateralFeet = [decimal]12000
    DceOtherFixed = [decimal]0.13
    DceOtherPerWell = [decimal]0.0022
    LOEPerBoe = [decimal]5.55
    ExternalTransportPerBoe = [decimal]0.90
    SeveranceShare = [decimal]0.083
    FutureLand = [decimal]0.11
    MatureRenewalPerBoe = [decimal]4.30
    MidGasFee = [decimal]0.90
    MidWaterFee = [decimal]1.02
    MidMerchantSpread = [decimal]0.66
    MidExternalBase = [decimal]0.32
    MidExpansionCapex = [decimal]0.28
    MidVariableGasCost = [decimal]0.29
    UpstreamDDAPerBoe = [decimal]15.50
    WCShare = [decimal]-0.045
    TaxShieldStart = [decimal]0.49
    TaxRate = [decimal]0.24
    RefinanceRate = [decimal]0.066
    TroughOilFactor = [decimal]0.46
    TroughGasFactor = [decimal]0.58
    TroughVolumeFactor = [decimal]0.93
    TerminalG = [decimal]0.02
    WoodfordCost = [decimal]1.19
    WaterPenalty = [decimal]1.85
    DistressParentGross = [decimal]3.90
}
$ranges = [ordered]@{
    CoreWTI = @(61,75)
    CheapWTI = @(50,59)
    TightWTI = @(77,94)
    NearWti = @(70.94,85.32)
    NearGas = @(2.35,3.40)
    NetOilBasis = @(-0.20,2.50)
    GasNetbackChange = @(-0.80,0.75)
    LegacyOilRetention = @(0.72,0.85)
    FirstYearOilKb = @(0.26,0.37)
    FirstYearGasBcf = @(0.00090,0.00147)
    NetWellShift = @(-12,10)
    YearTwoOilRetention = @(0.74,0.96)
    YearTwoGasRetention = @(0.845,1.01)
    CostPerFoot = @(735,925)
    LateralFeet = @(10800,13700)
    DceOtherFixed = @(0.075,0.19)
    DceOtherPerWell = @(0.0017,0.0030)
    LOEPerBoe = @(4.85,6.40)
    ExternalTransportPerBoe = @(0.65,1.25)
    SeveranceShare = @(0.071,0.099)
    FutureLand = @(0.055,0.20)
    MatureRenewalPerBoe = @(2.10,5.50)
    MidGasFee = @(0.67,1.14)
    MidWaterFee = @(0.78,1.28)
    MidMerchantSpread = @(0.33,0.94)
    MidExternalBase = @(0.24,0.43)
    MidExpansionCapex = @(0.19,0.39)
    MidVariableGasCost = @(0.23,0.37)
    UpstreamDDAPerBoe = @(13.8,17.2)
    WCShare = @(-0.075,0.010)
    TaxShieldStart = @(0.26,0.68)
    TaxRate = @(0.23,0.26)
    RefinanceRate = @(0.058,0.082)
    TroughOilFactor = @(0.37,0.46)
    TroughGasFactor = @(0.34,0.79)
    TroughVolumeFactor = @(0.90,0.97)
    TerminalG = @(0.005,0.024)
    WoodfordCost = @(1.06,1.34)
    WaterPenalty = @(1.0,3.30)
    DistressParentGross = @(3.30,4.80)
}

$probabilities = [ordered]@{ A=[decimal]0.45; B=[decimal]0.20; C=[decimal]0.15
    D=[decimal]0.10; E=[decimal]0.07; F=[decimal]0.03 }
$profiles = [ordered]@{
    A=@{ Name='Shale Replacement'; Wti='CoreWTI'; Gas=2.85; Wells=@(114,120,74,117,113,108,103,100,97,97); P5=5.262; P10=5.221 }
    B=@{ Name='Cheap Replacement'; Wti='CheapWTI'; Gas=2.65; Wells=@(114,87,47,67,61,56,48,43,41,45); P5=3.534; P10=2.992 }
    C=@{ Name='Scarce Replacement'; Wti='TightWTI'; Gas=3.10; Wells=@(114,137,88,141,145,143,139,135,130,129); P5=7.304; P10=7.987 }
    D=@{ Name='Woodford Commercialization'; Wti='CoreWTI'; Gas=2.85; Wells=@(114,120,74,117,113,108,103,100,97,97); P5=5.915; P10=7.232 }
    E=@{ Name='Disposal Constraint'; Wti='CoreWTI'; Gas=2.85; Wells=@(114,72,45,62,56,50,43,40,38,42); P5=3.785; P10=3.202 }
}
$woodfordWells = @(0,8,5,12,16,20,22,24,23,20)
$legacyOilFactors = @(1,0.82,0.85,0.87,0.88,0.89,0.90,0.90,0.90,0.90)
$legacyGasFactors = @(0.83,0.86,0.875,0.895,0.905,0.91,0.92,0.92,0.92,0.92)
$cohortOilFactors = @(1,0.85,0.62,0.75,0.82,0.86,0.89,0.90,0.90,0.90)
$cohortGasFactors = @(1,0.93,0.68,0.78,0.83,0.87,0.90,0.91,0.91,0.91)
# Weights on each outcome's equilibrium price after the common first period.
$oilCycle = @(1,1.04,1,0.91,1.02,0.98,1.04,0.98,1,1)
$gasCycle = @(1,1.00,0.58,0.82,1.02,0.96,1.04,0.97,1,1)
$shieldFade = @(1,0.76,0.25,0.46,0.39,0.28,0.17,0.10,0.04,0)
$maintenanceLendingHeadroom = [decimal]0.60

function Min-Decimal([decimal]$Left, [decimal]$Right) {
    if ($Left -lt $Right) { return $Left }
    return $Right
}
function Max-Decimal([decimal]$Left, [decimal]$Right) {
    if ($Left -gt $Right) { return $Left }
    return $Right
}
function Get-Power([decimal]$Number, [int]$Periods) {
    [decimal]$result = 1
    for ($j = 0; $j -lt $Periods; $j++) { $result *= $Number }
    return $result
}
function Get-Collar([decimal]$Price, [decimal]$Floor, [decimal]$Ceiling, [decimal]$VolumeMillions) {
    return ((Max-Decimal ($Floor - $Price) 0) - (Max-Decimal ($Price - $Ceiling) 0)) * $VolumeMillions / 1000
}
function Get-InterestRate([int]$Period, [string]$Id, $Settings) {
    [decimal]$couponBlend = 0.0635
    if ($Period -eq 1) { return $couponBlend }
    if ($Period -eq 2) { return ($couponBlend + $Settings.RefinanceRate) / 2 }
    [decimal]$margin = 0
    if ($Id -in @('B','E')) { $margin = [decimal]0.008 }
    if ($Period -eq 3) { $margin += [decimal]0.007 }
    return $Settings.RefinanceRate + $margin
}

function Get-Path([string]$Id, $Settings, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$Freeze) {
    $profile = $profiles[$Id]
    [decimal]$benchmark = $Settings[$profile.Wti]
    [decimal]$taxRate = $Settings.TaxRate
    [decimal]$legacyOil = $q4Oil
    [decimal]$legacyGas = $q4Gas
    [decimal[]]$oilCohorts = New-Object 'decimal[]' $years
    [decimal[]]$gasCohorts = New-Object 'decimal[]' $years
    [decimal]$debt = $openingDebt
    [decimal]$revolver = $remainingRevolver
    [decimal]$jvRevolver = $jvRevolverNovember
    [decimal]$trappedJV = 0
    [decimal]$ppe = $openingPPETotal
    [decimal]$wc = $openingWorkingCapital
    [decimal]$dtl = $openingDeferredTax
    [decimal]$equity = $openingEquity
    [decimal]$discountFactor = 1
    [decimal]$pv = 0
    [decimal]$previousRevenue = $initialRevenue
    # Allow the modeled parent deductions after 2026, explicitly below the latest filed tax attributes.
    [decimal]$nol = 0.050
    [decimal]$taxCredit = 0.006
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt $years; $i++) {
        $period = $i + 1
        [decimal]$scale = Get-Power (1 + $inflation) $period
        [decimal]$stubFraction = 0
        if ($period -eq 1) { $stubFraction = $cashQ4Days / $annualDays }
        [decimal]$calendarFraction = 1 - $stubFraction
        [decimal]$wells = $profile.Wells[$i]
        if ($period -gt 1) { $wells += $Settings.NetWellShift }
        [decimal]$deepWells = 0
        if ($Id -eq 'D') { $deepWells = $woodfordWells[$i] }
        [decimal]$waterAdder = 0
        if ($Id -eq 'E' -and $period -ge 2) { $waterAdder = $Settings.WaterPenalty }
        [decimal]$oilRetention = $legacyOilFactors[$i]
        if ($period -eq 1) { $oilRetention = $Settings.LegacyOilRetention }
        $legacyOil *= $oilRetention
        $legacyGas *= [decimal]$legacyGasFactors[$i]

        # Cohort means for the onstream calendar period and each successive age.
        $oilCohorts[$i] = ($wells + [decimal]1.02 * $deepWells) * $Settings.FirstYearOilKb
        $gasCohorts[$i] = ($wells * (1 + [decimal]0.011 * $i) + [decimal]2.15 * $deepWells) *
            $Settings.FirstYearGasBcf
        [decimal]$rawOil = $legacyOil
        [decimal]$rawGas = $legacyGas
        for ($cohort = 0; $cohort -le $i; $cohort++) {
            $age = $i - $cohort
            if ($age -eq 1) {
                $oilCohorts[$cohort] *= $Settings.YearTwoOilRetention
                $gasCohorts[$cohort] *= $Settings.YearTwoGasRetention
            } else {
                $oilCohorts[$cohort] *= [decimal]$cohortOilFactors[$age]
                $gasCohorts[$cohort] *= [decimal]$cohortGasFactors[$age]
            }
            $rawOil += $oilCohorts[$cohort]
            $rawGas += $gasCohorts[$cohort]
        }
        [decimal]$curtail = 1
        [decimal]$throughputFactor = 1
        if ($period -eq 3) {
            $curtail = $Settings.TroughVolumeFactor
            $throughputFactor = 0.88
        }
        if ($Id -eq 'E' -and $period -ge 2) { $curtail *= [decimal]0.95 }
        [decimal]$oil = $rawOil * $curtail * $calendarFraction + $q4Oil * $stubFraction
        [decimal]$gas = $rawGas * $curtail * $calendarFraction + $q4Gas * $stubFraction
        [decimal]$boe = ($oil + $gas * 1000 / 6) * $annualDays / 1000000

        [decimal]$wti = $benchmark * [decimal]$oilCycle[$i] * $scale
        [decimal]$netGas = ([decimal]$profile.Gas + $Settings.GasNetbackChange) * [decimal]$gasCycle[$i] * $scale
        if ($period -eq 1) {
            $wti = $Settings.NearWti
            $netGas = $Settings.NearGas
        }
        if ($period -eq 3) {
            $wti = $benchmark * $Settings.TroughOilFactor * $scale
            $netGas = ([decimal]$profile.Gas + $Settings.GasNetbackChange) * $Settings.TroughGasFactor * $scale
        }
        [decimal]$blendedWti = $wti * $calendarFraction + $q4Wti * $stubFraction
        [decimal]$realGas = $netGas * $calendarFraction + $q4GasRealized * $stubFraction
        [decimal]$oilRevenue = (
            $rawOil * $curtail * ($wti - $Settings.NetOilBasis * $scale) * $calendarFraction +
            $q4Oil * ($q4Wti - $Settings.NetOilBasis) * $stubFraction
        ) * $annualDays / 1000000
        [decimal]$gasRevenue = (
            $rawGas * $curtail * $netGas * $calendarFraction + $q4Gas * $q4GasRealized * $stubFraction
        ) * $annualDays / 1000
        [decimal]$productionRevenue = $oilRevenue + $gasRevenue

        # Midstream connected volumes, capacity limit, fee revenues, merchant pass-through and costs.
        [decimal]$capacity = 1.04
        if ($period -ge 3) { $capacity += [decimal]0.30 }
        [decimal]$newExternal = 0
        if ($period -ge 2) { $newExternal = 0.09 }
        if ($period -ge 4) { $newExternal = 0.15 }
        [decimal]$mateoGasOwn = Min-Decimal ($gas * [decimal]0.79) ($capacity * [decimal]0.83)
        [decimal]$gasOut = Min-Decimal ($capacity - $mateoGasOwn) (
            ($Settings.MidExternalBase + $newExternal + [decimal]0.105 * ($gas - [decimal]0.64)) * $throughputFactor
        )
        [decimal]$waterOut = [decimal]0.15 + [decimal]0.40 * ($gas - [decimal]0.64)
        [decimal]$waterOwn = $oil * [decimal]0.00240
        if ($Id -eq 'E' -and $period -ge 2) { $waterOut *= [decimal]0.59; $waterOwn *= [decimal]0.65 }
        [decimal]$oilOut = [decimal]0.018 * $throughputFactor
        [decimal]$feeOut = ($gasOut * $Settings.MidGasFee + $waterOut * $Settings.MidWaterFee * $throughputFactor +
            $oilOut * [decimal]2.30) * [decimal]0.365 * $scale
        [decimal]$feeOwn = ($mateoGasOwn * [decimal]1.45 + $waterOwn * [decimal]1.18 +
            $oil * [decimal]0.00031) * [decimal]0.365 * $scale
        [decimal]$merchantVolume = ([decimal]0.32 + [decimal]0.40 * ($gas - [decimal]0.64) + [decimal]0.25 * $newExternal) *
            $throughputFactor
        [decimal]$merchantGross = $merchantVolume * (Max-Decimal ($realGas + [decimal]0.12 * $scale) ([decimal]1.15 * $scale)) * [decimal]0.365
        [decimal]$merchantCost = $merchantGross - $merchantVolume * $Settings.MidMerchantSpread * [decimal]0.365 * $scale
        [decimal]$midCost = ([decimal]0.104 + ($mateoGasOwn + $gasOut) * [decimal]0.365 * $Settings.MidVariableGasCost +
            ($waterOwn + $waterOut) * [decimal]0.365 * [decimal]0.19) * $scale

        [decimal]$hedge = 0
        if ($period -le 3) {
            [decimal]$houstonYear = 1
            if ($period -eq 3) { $houstonYear = [decimal]288 / 365 }
            $hedge = ($houstonSwapDifferential - $houstonAssumedDifferential) *
                $houstonSwapAnnualMillions * $houstonYear / 1000
        }
        if ($period -eq 1) {
            $hedge += (Get-Collar $q4Wti 52.75 66.36 6.164) * $cashQ4Days / 92 +
                (Get-Collar $q4HenryHub 3.50 6.70 13.8) * $cashQ4Days / 92 +
                ([decimal]-2.52 - $q4WahaDiff) * [decimal]0.0138 * $cashQ4Days / 92 +
                (Get-Collar $Settings.NearWti 55 76 3.65) * $calendarFraction -
                $q4CallAccruedPremium * $cashQ4Days / 92
        }
        [decimal]$revenue = $productionRevenue + $feeOut + $merchantGross
        [decimal]$loe = $boe * ($Settings.LOEPerBoe + $waterAdder) * $scale
        if ($period -eq 3) { $loe *= [decimal]1.055 }
        [decimal]$transport = ($boe * $Settings.ExternalTransportPerBoe + [decimal]0.020) * $scale
        [decimal]$prodTax = $productionRevenue * $Settings.SeveranceShare
        [decimal]$cashRetire = ([decimal]0.009 + [decimal]0.08 * $boe) * $scale
        [decimal]$sbc = ([decimal]0.024 + [decimal]0.065 * $boe) * $scale
        [decimal]$cashOverhead = ([decimal]0.099 + [decimal]0.21 * $boe) * $scale
        [decimal]$corpCost = $cashOverhead + $sbc

        [decimal]$unitDD = $Settings.UpstreamDDAPerBoe
        if ($Id -eq 'B') { $unitDD -= [decimal]1.75 * [decimal]$renewalRamp[$i] }
        if ($Id -eq 'E') { $unitDD -= [decimal]0.65 * [decimal]$renewalRamp[$i] }
        [decimal]$upDD = $boe * $unitDD * $scale
        [decimal]$midDD = ([decimal]0.076 + [decimal]0.020 * $newExternal + [decimal]0.015 * ($gasOut + $mateoGasOwn)) * $scale
        [decimal]$corpDD = [decimal]0.002 * $scale
        [decimal]$upEbit = $productionRevenue - $feeOwn - $loe - $transport - $prodTax - $cashRetire - $upDD
        [decimal]$midEbit = $feeOut + $feeOwn + $merchantGross - $merchantCost - $midCost - $midDD
        [decimal]$corpEbit = -$corpCost - $corpDD
        [decimal]$ebit = $upEbit + $midEbit + $corpEbit
        [decimal]$outsideEbit = $midEbit * $outsideShareOfSegment
        [decimal]$attributedEbit = $ebit - $outsideEbit
        [decimal]$dda = $upDD + $midDD * (1 - $outsideShareOfSegment) + $corpDD

        [decimal]$paidFoot = $Settings.CostPerFoot
        if ($Id -eq 'C' -and $period -ge 2) { $paidFoot += [decimal]35 }
        if ($Id -eq 'B' -and $period -ge 2) { $paidFoot -= [decimal]25 }
        if ($period -eq 3) { $paidFoot *= [decimal]0.93 }
        [decimal]$effectiveFeet = $Settings.LateralFeet + [decimal]600 * [decimal]$renewalRamp[$i]
        [decimal]$dce = (($wells + $deepWells * $Settings.WoodfordCost) *
            $effectiveFeet * $paidFoot / 1000000000 + $Settings.DceOtherFixed +
            ($wells + $deepWells) * $Settings.DceOtherPerWell) * $scale
        if ($period -eq 1) { $dce = $dce * $calendarFraction + [decimal]1.52 * $stubFraction }
        if ($Id -eq 'E' -and $period -ge 2) { $dce += [decimal]0.060 * $scale }
        [decimal]$expansion = 0
        if ($period -eq 1) { $expansion = $Settings.MidExpansionCapex * [decimal]0.57 }
        if ($period -eq 2) { $expansion = $Settings.MidExpansionCapex * [decimal]0.43 }
        if ($Id -in @('C','D') -and $period -ge 4 -and $period -le 7) { $expansion += [decimal]0.045 }
        [decimal]$midCapex = ([decimal]0.064 + [decimal]0.081 * ($mateoGasOwn + $gasOut) + $expansion) * $scale
        [decimal]$capex = $dce + $midCapex * (1 - $outsideShareOfSegment) + $otherCapex * $scale
        [decimal]$land = ($Settings.FutureLand + $Settings.MatureRenewalPerBoe * $boe * [decimal]$renewalRamp[$i]) * $scale
        if ($Id -eq 'B') { $land *= [decimal]0.85 }
        if ($Id -eq 'C') { $land *= [decimal]1.35 }
        if ($Id -eq 'D') { $land *= [decimal]0.92 }
        if ($Id -eq 'E') { $land *= [decimal]0.80 }
        if ($period -eq 3) { $land *= [decimal]0.38 }
        [decimal]$endWC = $revenue * $Settings.WCShare

        if ($Freeze -and $period -gt $preFade) {
            $anchor = $rows[$preFade - 1]
            $ebit = $anchor.Ebit / $anchor.Revenue * $revenue
            $attributedEbit = $anchor.CommonEbit / $anchor.Revenue * $revenue
            $dda = $anchor.DDA / $anchor.Revenue * $revenue
            $capex = $anchor.Capex / $anchor.Revenue * $revenue
            $endWC = $anchor.EndWC / $anchor.Revenue * $revenue
        }
        [decimal]$jvEBITDA = ($midEbit + $midDD) * $jvShareOfSegment
        [decimal]$jvOpenDebt = $jvNotesNovember + $jvRevolver
        [decimal]$jvGrossInterest = $jvNotesNovember * [decimal]0.07125 + $jvRevolver * [decimal]0.0691
        [decimal]$jvDistribution = $shareOfJV * (Max-Decimal ($jvEBITDA - $jvGrossInterest - $midCapex * $jvShareOfSegment) 0)
        [decimal]$jvPaydownShare = 0
        if ($jvOpenDebt / $jvEBITDA -gt [decimal]4.50 -or $jvEBITDA / $jvGrossInterest -lt [decimal]2.50) {
            [decimal]$jvCure = Max-Decimal ($jvOpenDebt - [decimal]4.50 * $jvEBITDA) 0
            $jvPaydownShare = Min-Decimal ($jvDistribution + $trappedJV) ($shareOfJV * (Min-Decimal $jvCure $jvRevolver))
            $trappedJV += $jvDistribution - $jvPaydownShare
            $jvDistribution = 0
        } else {
            $jvDistribution += $trappedJV
            $trappedJV = 0
        }
        $endWC += $trappedJV
        [decimal]$deltaWC = $endWC - $wc
        [decimal]$netInvest = $capex - $dda + $deltaWC + $land
        [decimal]$interestRate = Get-InterestRate $period $Id $Settings
        [decimal]$interest = $debt * $interestRate
        [decimal]$bookTax = ($attributedEbit + $hedge - $interest) * $taxRate
        [decimal]$preTax = $attributedEbit + $hedge - $interest
        [decimal]$cashTaxable = $preTax - $Settings.TaxShieldStart * [decimal]$shieldFade[$i] * $scale
        if ($cashTaxable -lt 0) {
            $nol -= $cashTaxable
            $cashTaxable = 0
        }
        [decimal]$useNol = Min-Decimal ($cashTaxable * [decimal]0.80) $nol
        $nol -= $useNol
        [decimal]$taxBeforeCredit = ($cashTaxable - $useNol) * $taxRate
        [decimal]$useCredit = Min-Decimal $taxBeforeCredit $taxCredit
        $taxCredit -= $useCredit
        [decimal]$cashTax = $taxBeforeCredit - $useCredit
        [decimal]$bookNI = $preTax - $bookTax
        [decimal]$cashNI = $preTax - $cashTax

        [decimal]$parentEBITDA = $ebit - $midEbit * $jvShareOfSegment + $upDD + $corpDD +
            $midDD * (1 - $jvShareOfSegment) + $hedge + $jvDistribution
        [decimal]$borrowing = $L * $netInvest
        [decimal]$refinancePaydown = 0
        if ($period -eq 1) { $borrowing = $borrowing * $calendarFraction - $remainingQuarterRepayment }
        if ($period -eq 3 -or ($Id -in @('B','E') -and $period -le 4)) {
            $borrowing = Min-Decimal $borrowing 0
        }
        if ($period -eq 3) {
            [decimal]$lenderLimit = [decimal]3.5 * (Max-Decimal $parentEBITDA 0)
            $refinancePaydown = Min-Decimal $revolver (Max-Decimal ($debt - $shareOfJV * $jvOpenDebt - $lenderLimit) 0)
            $borrowing = Min-Decimal $borrowing (-$refinancePaydown)
        }
        $borrowing = Min-Decimal $borrowing (Max-Decimal 0 ($openingDebt + $maintenanceLendingHeadroom - $debt))
        if ($NoBorrow) { $borrowing = Min-Decimal $borrowing 0 }
        $borrowing = Max-Decimal $borrowing ($shareOfJV * $jvOpenDebt - $debt)
        $revolver = Max-Decimal 0 ($revolver + $borrowing)
        $jvRevolver -= $jvPaydownShare / $shareOfJV
        $borrowing -= $jvPaydownShare

        [decimal]$fcfe = $cashNI + $dda - $capex - $deltaWC - $land + $borrowing
        $ppe += $capex + $land - $dda
        $dtl += $bookTax - $cashTax
        $equity += $bookNI - $fcfe
        [decimal]$endDebt = $debt + $borrowing
        [decimal]$noa = $ppe + $endWC + $openingOtherOperating + $cashFloor + $restrictedCash - $dtl
        [decimal]$errorCheck = $noa - $endDebt - $equity
        if ([Math]::Abs($errorCheck) -gt [decimal]0.000000001) { throw "Balance check failed for $Id period $period" }
        $discountFactor /= 1 + $DiscountRate
        $pv += $fcfe * $discountFactor

        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; P=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Wells=$wells; Woodford=$deepWells; Oil=$oil; Gas=$gas; BOE=$boe
            WTI=$blendedWti; GasPrice=$realGas; OilRevenue=$oilRevenue; GasRevenue=$gasRevenue
            ExtGas=$gasOut; ConnectedGas=$mateoGasOwn; ExtWater=$waterOut; ExtFees=$feeOut
            InternalFees=$feeOwn; MerchantSales=$merchantGross; MerchantCost=$merchantCost; Revenue=$revenue
            RealRevenue=$revenue/$scale; Growth=$revenue/$previousRevenue-1; Hedge=$hedge
            LOE=$loe; Transport=$transport; ProdTax=$prodTax; RetirementCash=$cashRetire; MidCashCost=$midCost
            CashOverhead=$cashOverhead; SBC=$sbc; UpstreamEbit=$upEbit; MidstreamEbit=$midEbit; CorpEbit=$corpEbit
            Ebit=$ebit; Margin=$ebit/$revenue; CommonEbit=$attributedEbit; OutsideEbit=$outsideEbit
            ParentEBITDA=$parentEBITDA; JVEBITDA=$jvEBITDA; TrappedJV=$trappedJV; JVPaydown=$jvPaydownShare
            RemainingRevolver=$revolver; RefinancePaydown=$refinancePaydown
            OpenDebt=$debt; Interest=$interest; EBT=$preTax; BookTax=$bookTax; CashTax=$cashTax
            BookNI=$bookNI; CashNI=$cashNI; DDA=$dda; DCE=$dce; TotalMidCapex=$midCapex; Capex=$capex
            DeltaWC=$deltaWC; OtherInvestment=$land; NetInvestment=$netInvest; Borrowing=$borrowing; FCFE=$fcfe
            NetPPE=$ppe; EndWC=$endWC; OtherOperating=$openingOtherOperating; Cash=$cashFloor
            RestrictedCash=$restrictedCash; DeferredTax=$dtl; OperatingCapital=$noa
            EndDebt=$endDebt; Equity=$equity; BalanceError=$errorCheck
            Factor=$discountFactor; PV=$fcfe*$discountFactor
        })
        $wc = $endWC
        $debt = $endDebt
        $previousRevenue = $revenue
    }
    $last = $rows[$years-1]
    [decimal]$g = $Settings.TerminalG
    [decimal]$newCapitalReturn = $DiscountRate
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalEbit = $last.CommonEbit * (1 + $g)
    [decimal]$terminalNopat = $terminalEbit * (1 - $taxRate)
    [decimal]$terminalInterest = $debt * (Get-InterestRate 11 $Id $Settings)
    [decimal]$terminalNI = $terminalNopat - $terminalInterest * (1 - $taxRate)
    [decimal]$reinvestShare = $g / $newCapitalReturn
    [decimal]$terminalNetInvest = $terminalNopat * $reinvestShare
    [decimal]$terminalBorrow = 0
    if (-not $NoBorrow) { $terminalBorrow = $L * $terminalNetInvest }
    [decimal]$terminalCF = $terminalNI - $terminalNetInvest + $terminalBorrow
    [decimal]$terminalValue = $terminalCF / ($DiscountRate - $g)
    [decimal]$terminalPV = $terminalValue * $discountFactor
    [decimal]$raw = ($pv + $terminalPV + $excessAssets) / $sharesBillions
    return [pscustomobject][ordered]@{
        ID=$Id; Name=$profile.Name; Probability=$probabilities[$Id]; Raw=$raw; Value=(Max-Decimal 0 $raw)
        ExplicitPV=$pv; TerminalPV=$terminalPV; TerminalValue=$terminalValue; Revenue11=$terminalRevenue; Ebit11=$terminalEbit
        Nopat11=$terminalNopat; Interest11=$terminalInterest; NI11=$terminalNI; R=$newCapitalReturn; ReinvestShare=$reinvestShare
        TerminalInvestment=$terminalNetInvest; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF
        P5Real=$rows[4].RealRevenue; P5Gap=$rows[4].RealRevenue/[decimal]$profile.P5-1
        P10Real=$last.RealRevenue; P10Gap=$last.RealRevenue/[decimal]$profile.P10-1
        P10Growth=$last.Growth; P10Margin=$last.Margin; Rows=$rows
    }
}

function Get-Restructuring($Settings,[decimal]$DiscountRate) {
    # At P3. Parent gross recoverable property proceeds and ring-fenced JV waterfall.
    [decimal]$jvGross = 1.51
    [decimal]$jvDebt = 1.692
    [decimal]$jvPriorityCosts = 0.075
    [decimal]$jvResidual = Max-Decimal ($jvGross-$jvDebt-$jvPriorityCosts) 0
    [decimal]$parentCashAndOther = 0.07
    [decimal]$parentDebt = 4.48
    [decimal]$priorityCosts = 0.27
    [decimal]$netProceeds = $Settings.DistressParentGross + $parentCashAndOther +
        $shareOfJV * $jvResidual - $parentDebt - $priorityCosts
    [decimal]$raw = $netProceeds / (Get-Power (1+$DiscountRate) 3) / $sharesBillions
    return [pscustomobject]@{
        ID='F'; Name='Creditor Restructuring'; Probability=$probabilities.F
        Raw=$raw; Value=(Max-Decimal 0 $raw); NetProceeds=$netProceeds; Gross=$Settings.DistressParentGross
        JVGross=$jvGross; JVDebt=$jvDebt; JVResidual=$jvResidual; ParentDebt=$parentDebt
        ParentCash=$parentCashAndOther; Costs=$priorityCosts
    }
}

function Get-Valuation($Settings, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$Freeze) {
    $valuations = foreach ($id in $profiles.Keys) { Get-Path $id $Settings $DiscountRate $NoBorrow $Freeze }
    $valuations = @($valuations) + @(Get-Restructuring $Settings $DiscountRate)
    [decimal]$weighted = 0
    foreach ($value in $valuations) { $weighted += $value.Value * $value.Probability }
    return [pscustomobject]@{ Cases=$valuations; Weighted=$weighted }
}
function Copy-Settings($Settings) {
    $copy = [ordered]@{}
    foreach ($key in $Settings.Keys) { $copy[$key] = $Settings[$key] }
    return $copy
}
function Export-Rounded($Records, [string]$Path) {
    $Records | ForEach-Object {
        $data = [ordered]@{}
        foreach ($property in $_.PSObject.Properties) {
            if ($property.Value -is [decimal]) { $data[$property.Name] = [decimal]::Round($property.Value,$Digits) }
            else { $data[$property.Name] = $property.Value }
        }
        [pscustomobject]$data
    } | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath $Path
}

if ((Get-Power ([decimal]1.10) 2) -ne [decimal]1.21 -or
    (Get-Collar 80 55 76 3.65) -ne [decimal]-0.0146 -or
    (Max-Decimal -3 0) -ne 0) { throw 'Known-value verification failed.' }
[decimal]$probabilityTotal = 0
foreach ($p in $probabilities.Values) { $probabilityTotal += $p }
if ($probabilityTotal -ne 1) { throw 'Probabilities do not sum to 1.' }
if ($Mode -eq 'One') {
    if (-not $inputs.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $inputs[$Assumption] = $InputValue
}
$result = Get-Valuation $inputs $baseRate $false $false
'Valuation {0:yyyy-MM-dd} r={1:P2} L={2:P6} Opening debt={3:F6} Opening equity={4:F3} Shares bn={5:F9} Excess bn={6:F3} Weighted/share={7:F6}' -f $valuationDate,$baseRate,$L,$openingDebt,$openingEquity,$sharesBillions,$excessAssets,$result.Weighted

if ($Mode -eq 'One') {
    $result.Cases | Select-Object ID,Value,Raw | Format-Table -AutoSize
    return
}
$caseRows = foreach ($v in $result.Cases) {
    if ($v.ID -eq 'F') { continue }
    $v.Rows
}
Export-Rounded $caseRows (Join-Path $PSScriptRoot '02-model-schedules.csv')
$summaryColumns = @('ID','Name','Probability','Value','Raw','ExplicitPV','TerminalPV','TerminalValue','Revenue11','Ebit11','Nopat11','Interest11','NI11','R','ReinvestShare','TerminalInvestment','TerminalBorrow','TerminalCF','P5Real','P5Gap','P10Real','P10Gap','P10Growth','P10Margin')
Export-Rounded ($result.Cases | Select-Object $summaryColumns) (Join-Path $PSScriptRoot '02-model-values.csv')
$result.Cases | Select-Object $summaryColumns | Format-Table ID,Probability,Value,Raw,ExplicitPV,TerminalPV,P5Real,P10Real,P10Growth,P10Margin -AutoSize
$result.Cases[-1] | Format-List ID,NetProceeds,Gross,JVGross,JVDebt,JVResidual,ParentDebt,ParentCash,Costs
if ($Mode -eq 'Base') { return }

$down = Get-Valuation $inputs ($baseRate - [decimal]0.01) $false $false
$up = Get-Valuation $inputs ($baseRate + [decimal]0.01) $false $false
$unleveredInvestment = Get-Valuation $inputs $baseRate $true $false
$frozen = Get-Valuation $inputs $baseRate $false $true
$sensitivities = for ($i=0; $i -lt $result.Cases.Count; $i++) {
    [pscustomobject]@{
        ID=$result.Cases[$i].ID; Minus100bp=$down.Cases[$i].Value; Plus100bp=$up.Cases[$i].Value
        NoNewBorrowing=$unleveredInvestment.Cases[$i].Value; PreFadeRatios=$frozen.Cases[$i].Value
    }
}
$sensitivities = @($sensitivities) + @([pscustomobject]@{
    ID='Weighted'; Minus100bp=$down.Weighted; Plus100bp=$up.Weighted
    NoNewBorrowing=$unleveredInvestment.Weighted; PreFadeRatios=$frozen.Weighted
})
Export-Rounded $sensitivities (Join-Path $PSScriptRoot '02-model-sensitivities.csv')

$evidence = foreach ($key in $ranges.Keys) {
    $test = Copy-Settings $inputs
    $test[$key] = [decimal]$ranges[$key][0]
    $low = Get-Valuation $test $baseRate $false $false
    $test[$key] = [decimal]$ranges[$key][1]
    $high = Get-Valuation $test $baseRate $false $false
    [pscustomobject]@{
        Assumption=$key; Base=$inputs[$key]; Low=$ranges[$key][0]; High=$ranges[$key][1]
        LowValue=$low.Weighted; HighValue=$high.Weighted
        Swing=[Math]::Abs($high.Weighted-$low.Weighted)
    }
}
$ranked = $evidence | Sort-Object Swing -Descending
Export-Rounded $ranked (Join-Path $PSScriptRoot '02-model-assumptions.csv')
$ranked | Select-Object -First 8 | Format-Table -AutoSize
