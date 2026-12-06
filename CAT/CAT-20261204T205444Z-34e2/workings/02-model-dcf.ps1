param(
    [hashtable]$Override = @{},
    [decimal]$RateChange = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldPreFade,
    [switch]$AsObject
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions, shares in billions. Physical volume calculations use thousands of units or GW.
$inputs = @{
    Treasury = [decimal]0.0508; ERP = [decimal]0.0462
    Growth = [decimal]0.030; DurableReturn = [decimal]0.125
    Shares = [decimal]0.458994174
    SeptemberEquity = [decimal]21.482; IndustrialDebt = [decimal]10.650; CaptiveDebt = [decimal]34.551
    IndustrialCash = [decimal]7.102; CaptiveCash = [decimal]0.827; LiquidSecurities = [decimal]1.572
    CashMinimum = [decimal]3.25; TrappedCash = [decimal]1.30
    StubAcquisition = [decimal]1.240; FabickHoldback = [decimal]0.165; StubRepurchases = [decimal]0.50
    StubCfo = [decimal]3.80; StubQ4PlantCapex = [decimal]1.29; StubDividendPerShare = [decimal]1.63
    StubQ4Profit = [decimal]3.00; StubQ4NetPpe = [decimal]0.86; StubQ4Nwc = [decimal](-0.42)
    LatestGrossFinanceReceivables = [decimal]36.017
    LatestPpe = [decimal]16.011; LatestGoodwillAndIntangibles = [decimal]6.314
    SeptemberIndustrialAR = [decimal]6.224; SeptemberInventory = [decimal]22.214
    SeptemberIndustrialAccruals = [decimal]19.274; SeptemberAdvances = [decimal]5.329
    Fiscal26NineMonths = [decimal[]]@(23.275,12.807,9.336,10.460,2.932,-0.170)
    Fiscal26Q4 = [decimal[]]@(6.850,5.100,4.180,4.180,1.020,0.040)
    Fiscal27Q4Mix = [decimal[]]@(0.235,0.285,0.310,0.270,0.255,0.250)
    CiNewRevenueFraction = [decimal]0.64; RiNewRevenueFraction = [decimal]0.45; RiRailFraction = [decimal]0.23
    OtherPeHardwareFraction = [decimal]0.68; CiOpeningPrice = [decimal]0.190; RiOpeningPrice = [decimal]1.17
    Fiscal26OilGas = [decimal]8.17; PowerPrice = [decimal]0.80; UnitPriceGrowth = [decimal]0.021; PowerEarlyPriceGrowth = [decimal]0.026
    PowerPriceScale = [decimal]1; ConstructionVolumeScale = [decimal]1; ResourceVolumeScale = [decimal]1
    PowerVolumeScale = [decimal]1; DedicatedVolumeScale = [decimal]1
    PowerOpeningFleet = [decimal]47; PowerServiceYield = [decimal]0.105
    PowerRetire = [decimal]0.055; ServiceCaptureScale = [decimal]1
    PriceCostRetained = [decimal]0.000; ServiceGrossPremium = [decimal]0.130
    CorporateVariable = [decimal]0.018; BaseSbc = [decimal]0.00365
    GrowthCapexScale = [decimal]1; StableCapex = [decimal]0.0375; IndustrialDaRate = [decimal]0.022
    InventoryToCogs = [decimal]0.375; AdvanceToPg = [decimal]0.115; OtherReinvestment = [decimal]0.0015
    FinanceInterest = [decimal]0.043; FinanceFundingShare = [decimal]0.85; FinanceCreditCost = [decimal]0.0055
    FinanceYield = [decimal]0.083; DebtInterest = [decimal]0.0525; Tax = [decimal]0.231
    CycleDecline = [decimal]0.24; FabickIncrementalSales = [decimal]0.25
}
foreach ($key in $Override.Keys) {
    if (-not $inputs.ContainsKey($key)) { throw "Unknown assumption $key." }
    $inputs[$key] = [decimal]$Override[$key]
}

# Path inputs describing unit, fleet, attachment and margin dynamics, before the common cycle.
$paths = @(
    @{
        ID='A'; Name='Grid Bridge'; P=[decimal]0.40; Research5=101; Research10=119
        CiUnits=@(0.060,0.021,0.028,0.024,0.021,0.022,0.023,0.020,0.017,0.016)
        CiService=@(0.050,0.033,0.032,0.029,0.028,0.027,0.025,0.024,0.022,0.020)
        RiUnits=@(0.049,0.022,0.015,0.012,0.010,0.014,0.018,0.014,0.014,0.012)
        RiService=@(0.038,0.027,0.021,0.019,0.018,0.018,0.018,0.017,0.016,0.015)
        PowerGW=@(11.7,14.2,16.0,17.4,17.6,17.8,18.0,18.3,18.5,18.8)
        PowerDuty=0.44; PowerCapture=@(1,1.02,1.04,1.05,1.05,1.02,1,0.98,0.97,0.96)
        OtherPe=@(0.047,0.040,0.037,0.038,0.035,0.030,0.026,0.023,0.021,0.018)
        Rail=@(0.038,0.027,0.022,0.018,0.014,0.013,0.012,0.013,0.013,0.013)
        PriceDrift=0; Erosion=0; FactoryCost=@(0,-0.001,-0.001,0,0.004,0.007,0.009,0.011,0.012,0.012)
        ExtraPlant=@(1.18,1.55,1.49,1.26,0.88,0.60,0.38,0.24,0.12,0.05)
    },
    @{
        ID='B'; Name='Dedicated Power'; P=[decimal]0.25; Research5=113; Research10=145
        CiUnits=@(0.065,0.030,0.033,0.028,0.024,0.025,0.024,0.022,0.019,0.016)
        CiService=@(0.052,0.035,0.034,0.031,0.028,0.027,0.026,0.024,0.022,0.020)
        RiUnits=@(0.052,0.024,0.019,0.016,0.016,0.017,0.018,0.018,0.015,0.012)
        RiService=@(0.040,0.030,0.024,0.021,0.020,0.019,0.018,0.018,0.017,0.015)
        PowerGW=@(12.5,16.5,21.0,25.0,28.1,30.5,32.5,33.5,34.3,35.0)
        PowerDuty=0.67; PowerCapture=@(1,1.03,1.05,1.07,1.09,1.09,1.09,1.08,1.06,1.04)
        OtherPe=@(0.052,0.048,0.044,0.041,0.036,0.031,0.027,0.024,0.021,0.018)
        Rail=@(0.040,0.030,0.026,0.020,0.016,0.015,0.015,0.014,0.013,0.013)
        PriceDrift=0.001; Erosion=0; FactoryCost=@(0,-0.002,-0.003,-0.003,-0.001,0.002,0.004,0.006,0.006,0.006)
        ExtraPlant=@(1.45,1.96,2.21,2.13,1.67,1.25,0.85,0.61,0.32,0.13)
    },
    @{
        ID='C'; Name='Utility Substitution'; P=[decimal]0.15; Research5=88; Research10=101
        CiUnits=@(0.055,0.013,0.008,0.008,0.013,0.016,0.018,0.018,0.016,0.015)
        CiService=@(0.048,0.027,0.025,0.023,0.022,0.021,0.020,0.019,0.018,0.017)
        RiUnits=@(0.041,0.014,0.006,0.006,0.006,0.010,0.013,0.013,0.012,0.011)
        RiService=@(0.034,0.023,0.016,0.013,0.012,0.013,0.014,0.014,0.014,0.014)
        PowerGW=@(11.3,12.0,12.5,11.1,10.3,10.2,10.4,10.6,10.8,11.0)
        PowerDuty=0.22; PowerCapture=@(1,1,0.98,0.95,0.92,0.90,0.90,0.91,0.92,0.93)
        OtherPe=@(0.042,0.030,0.027,0.024,0.023,0.023,0.022,0.022,0.020,0.018)
        Rail=@(0.037,0.024,0.019,0.015,0.012,0.012,0.012,0.012,0.012,0.012)
        PriceDrift=-0.002; Erosion=0; FactoryCost=@(0.001,0.002,0.004,0.017,0.029,0.033,0.029,0.025,0.023,0.022)
        ExtraPlant=@(1.12,1.32,1.06,0.71,0.35,0.20,0.14,0.10,0.05,0.03)
    },
    @{
        ID='E'; Name='Compute Retrenchment'; P=[decimal]0.10; Research5=85; Research10=98
        CiUnits=@(0.048,0.005,-0.012,0.003,0.010,0.014,0.018,0.018,0.017,0.015)
        CiService=@(0.045,0.021,0.018,0.020,0.020,0.020,0.020,0.019,0.018,0.017)
        RiUnits=@(0.044,0.016,0.005,0.005,0.010,0.012,0.015,0.015,0.014,0.012)
        RiService=@(0.035,0.023,0.017,0.015,0.015,0.016,0.017,0.016,0.015,0.015)
        PowerGW=@(11.1,11.5,10.4,8.9,8.3,8.4,8.5,8.6,8.7,8.8)
        PowerDuty=0.17; PowerCapture=@(1,0.98,0.95,0.91,0.89,0.87,0.87,0.88,0.89,0.90)
        OtherPe=@(0.041,0.025,0.017,0.022,0.024,0.025,0.025,0.023,0.020,0.018)
        Rail=@(0.036,0.024,0.019,0.015,0.012,0.012,0.012,0.012,0.012,0.012)
        PriceDrift=-0.003; Erosion=0; FactoryCost=@(0.001,0.004,0.014,0.033,0.043,0.038,0.035,0.030,0.026,0.024)
        ExtraPlant=@(1.10,1.15,0.83,0.48,0.24,0.14,0.10,0.08,0.05,0.02)
    },
    @{
        ID='D'; Name='Dealer Erosion'; P=[decimal]0.09; Research5=84; Research10=81
        CiUnits=@(0.042,-0.015,-0.039,-0.052,-0.051,-0.053,-0.054,-0.033,-0.020,0.001)
        CiService=@(0.024,-0.025,-0.051,-0.064,-0.071,-0.080,-0.086,-0.064,-0.038,-0.004)
        RiUnits=@(0.029,-0.012,-0.030,-0.044,-0.046,-0.046,-0.043,-0.029,-0.014,0)
        RiService=@(0.020,-0.025,-0.043,-0.057,-0.066,-0.075,-0.079,-0.058,-0.030,-0.003)
        PowerGW=@(11.5,12.8,14.0,14.0,13.9,13.7,13.5,13.4,13.5,13.6)
        PowerDuty=0.32; PowerCapture=@(0.98,0.955,0.93,0.89,0.85,0.80,0.76,0.74,0.73,0.73)
        OtherPe=@(0.046,0.034,0.030,0.028,0.026,0.024,0.023,0.023,0.020,0.018)
        Rail=@(0.034,0.023,0.016,0.011,0.006,0.004,0.004,0.006,0.010,0.012)
        PriceDrift=-0.010; Erosion=0.047; FactoryCost=@(0.001,0.003,0.006,0.012,0.018,0.022,0.024,0.026,0.025,0.023)
        ExtraPlant=@(1.13,1.22,0.95,0.59,0.36,0.22,0.16,0.12,0.09,0.03)
    }
)
[decimal]$restructuringProbability = 0.01

# Five principal operating claims and the pre-valuation financing and cash bridge are constructed once.
[decimal]$rate = $inputs.Treasury + $inputs.ERP + $RateChange
[decimal]$growth = $inputs.Growth
if ($growth -ge $rate) { throw 'Terminal growth must be below the discount rate.' }
[decimal]$elapsedQ4 = [decimal]65 / [decimal]92
[decimal]$remainingQ4 = 1 - $elapsedQ4
[decimal]$septemberExcess = $inputs.IndustrialCash + $inputs.LiquidSecurities - $inputs.CashMinimum - $inputs.TrappedCash
[decimal]$latestCapital = $inputs.SeptemberEquity + $inputs.IndustrialDebt - $septemberExcess
[decimal]$debtShare = $inputs.IndustrialDebt / $latestCapital
[decimal]$dividendCash = $inputs.StubDividendPerShare * ($inputs.Shares - [decimal]0.0018)
[decimal]$stubFreeCash = $elapsedQ4 * ($inputs.StubCfo - $inputs.StubQ4PlantCapex) - $dividendCash - $inputs.StubRepurchases - $inputs.StubAcquisition
[decimal]$excess = $septemberExcess + $stubFreeCash
[decimal]$openingEquity = $inputs.SeptemberEquity + $elapsedQ4 * $inputs.StubQ4Profit - $dividendCash - $inputs.StubRepurchases - $excess
[decimal]$openingPpe = $inputs.LatestPpe + $elapsedQ4 * $inputs.StubQ4NetPpe
[decimal]$openingAcquired = $inputs.LatestGoodwillAndIntangibles + $inputs.StubAcquisition
[decimal]$openingCash = $inputs.CashMinimum + $inputs.TrappedCash + $inputs.CaptiveCash
[decimal]$openingNwc = $inputs.SeptemberIndustrialAR + $inputs.SeptemberInventory - $inputs.SeptemberIndustrialAccruals - $inputs.SeptemberAdvances + $elapsedQ4 * $inputs.StubQ4Nwc
[decimal]$openingLoanNet = $inputs.LatestGrossFinanceReceivables - $inputs.CaptiveDebt
[decimal]$openingOther = $openingEquity + $inputs.IndustrialDebt - $openingCash - $openingPpe - $openingAcquired - $openingNwc - $openingLoanNet
if ([decimal]121 / ([decimal]11 * [decimal]11) -ne [decimal]1) { throw 'Decimal smoke test failed.' }
$fiscal26 = @(for ($k = 0; $k -lt 6; $k++) { $inputs.Fiscal26NineMonths[$k] + $inputs.Fiscal26Q4[$k] })
[decimal]$fiscal26Industrial = $fiscal26[0] + $fiscal26[1] + $fiscal26[2] + $fiscal26[3] + $fiscal26[5]

function Get-Operation([decimal]$hardware, [decimal]$service, [decimal]$hardwareGross, [decimal]$premium, [decimal]$overheadRate, [decimal]$fixedCosts) {
    [decimal]$sales = $hardware + $service
    [decimal]$gross = $hardware * $hardwareGross + $service * ($hardwareGross + $premium)
    [pscustomobject]@{
        Revenue = $sales; Hardware = $hardware; Service = $service
        GoodsCost = $sales - $gross; Overhead = $sales * $overheadRate + $fixedCosts
        Profit = $gross - $sales * $overheadRate - $fixedCosts
    }
}

function Invoke-Path($path) {
    [decimal]$ciPrice = $inputs.CiOpeningPrice
    [decimal]$riPrice = $inputs.RiOpeningPrice
    [decimal]$ciUnits = $fiscal26[0] * $inputs.CiNewRevenueFraction / $ciPrice
    [decimal]$riUnits = $fiscal26[1] * $inputs.RiNewRevenueFraction / $riPrice
    [decimal]$ciFleet = 1
    [decimal]$riFleet = 1
    [decimal]$rail = $fiscal26[1] * $inputs.RiRailFraction
    [decimal]$oilGas = $inputs.Fiscal26OilGas
    [decimal]$industrialApplications = $fiscal26[3]-$oilGas
    [decimal]$powerPrice = $inputs.PowerPrice
    [decimal]$powerFleet = $inputs.PowerOpeningFleet
    [decimal]$maintenancePrice = 1
    [decimal]$costBaseInflation = 1
    [decimal]$pgShippedPrevious = $fiscal26[2] * [decimal]0.66 / $powerPrice
    [decimal]$bookDebt = $inputs.IndustrialDebt
    [decimal]$equity = $openingEquity
    [decimal]$ppe = $openingPpe
    [decimal]$acquired = $openingAcquired
    [decimal]$otherAssets = $openingOther
    [decimal]$cash = $openingCash
    [decimal]$nwc = $openingNwc
    [decimal]$loan = $inputs.LatestGrossFinanceReceivables
    [decimal]$financeFunding = $inputs.CaptiveDebt
    [decimal]$loanNet = $openingLoanNet
    [decimal]$discount = 1
    [decimal]$pvExplicit = 0
    [decimal]$prevRevenue = $fiscal26Industrial + $fiscal26[4]
    [decimal]$priorIndustrial = $fiscal26Industrial
    [decimal]$taxCreditRemaining = 0.10
    $rows = [System.Collections.Generic.List[object]]::new()
    $preFadeYear = @{ A=4; B=4; C=3; E=2; D=2 }[$path.ID]

    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        [decimal]$maturity = $year / [decimal]10
        [decimal]$erosion = [decimal]$path.Erosion * $maturity
        [decimal]$unitInflation = $inputs.UnitPriceGrowth + [decimal]$path.PriceDrift
        [decimal]$priceTargetGrowth = $inputs.UnitPriceGrowth
        if ($i -lt 3) { $priceTargetGrowth = $inputs.PowerEarlyPriceGrowth }
        if ($path.ID -in @('C','E') -and $i -in 3..5) { $priceTargetGrowth -= [decimal]0.013 }
        $ciUnits *= 1 + [decimal]$path.CiUnits[$i]
        $riUnits *= 1 + [decimal]$path.RiUnits[$i]
        $ciPrice *= 1 + $unitInflation
        $riPrice *= 1 + $unitInflation
        $ciFleet *= 1 + [decimal]$path.CiService[$i]
        $riFleet *= 1 + [decimal]$path.RiService[$i]
        $rail *= 1 + [decimal]$path.Rail[$i] + $unitInflation
        $oilGas *= 1 + [decimal]$path.OtherPe[$i] - [decimal]0.003
        $industrialApplications *= 1 + [decimal]$path.OtherPe[$i] + [decimal]0.004
        [decimal]$otherPe = $oilGas+$industrialApplications
        $powerPrice *= 1 + $priceTargetGrowth
        $maintenancePrice *= 1 + $inputs.UnitPriceGrowth
        $costBaseInflation *= [decimal]1.021
        [decimal]$demandPhase = ($year - 1) / [decimal]9
        [decimal]$ciVolumeFactor = 1 + ($inputs.ConstructionVolumeScale - 1) * $demandPhase
        [decimal]$riVolumeFactor = 1 + ($inputs.ResourceVolumeScale - 1) * $demandPhase
        [decimal]$powerVolumeFactor = 1 + ($inputs.PowerVolumeScale - 1) * $demandPhase
        if ($path.ID -eq 'B') { $powerVolumeFactor *= 1 + ($inputs.DedicatedVolumeScale - 1) * $demandPhase }
        [decimal]$powerPriceFactor = 1 + ($inputs.PowerPriceScale - 1) * $demandPhase
        [decimal]$serviceFactor = 1 + ($inputs.ServiceCaptureScale - 1) * $demandPhase
        [decimal]$ciHw = $ciUnits * $ciPrice * $ciVolumeFactor
        [decimal]$ciSv = $fiscal26[0] * (1 - $inputs.CiNewRevenueFraction) * $ciFleet * (1 + ($unitInflation * $year)) * $serviceFactor
        [decimal]$riHw = $riUnits * $riPrice * $riVolumeFactor + $rail * [decimal]0.61
        [decimal]$riSv = $fiscal26[1] * (1 - $inputs.RiNewRevenueFraction - $inputs.RiRailFraction) * $riFleet * (1 + ($unitInflation * $year)) * $serviceFactor + $rail * [decimal]0.39
        [decimal]$pgShipped = [decimal]$path.PowerGW[$i] * $powerVolumeFactor
        [decimal]$pgHw = $pgShipped * $powerPrice * $powerPriceFactor
        [decimal]$pgSv = $powerFleet * $inputs.PowerServiceYield * $maintenancePrice * [decimal]$path.PowerCapture[$i] * $serviceFactor
        [decimal]$otherHw = $otherPe * $inputs.OtherPeHardwareFraction
        [decimal]$otherSv = $otherPe * (1 - $inputs.OtherPeHardwareFraction) * $serviceFactor
        [decimal]$other = [decimal]0.04 * $costBaseInflation
        $ciSv += $inputs.FabickIncrementalSales * $costBaseInflation * (1 - $erosion * 5)

        if ($year -eq 1) {
            # Approximate FY26 Q4 hardware/service splits using FY26 mix. Period 1 substitutes its final 27 days.
            $ciHw += $remainingQ4 * ($inputs.Fiscal26Q4[0] * $inputs.CiNewRevenueFraction - $ciHw * $inputs.Fiscal27Q4Mix[0])
            $ciSv += $remainingQ4 * ($inputs.Fiscal26Q4[0] * (1-$inputs.CiNewRevenueFraction) - $ciSv * $inputs.Fiscal27Q4Mix[0])
            $riHw += $remainingQ4 * ($inputs.Fiscal26Q4[1] * [decimal]0.59 - $riHw * $inputs.Fiscal27Q4Mix[1])
            $riSv += $remainingQ4 * ($inputs.Fiscal26Q4[1] * [decimal]0.41 - $riSv * $inputs.Fiscal27Q4Mix[1])
            $pgHw += $remainingQ4 * ($inputs.Fiscal26Q4[2] * [decimal]0.66 - $pgHw * $inputs.Fiscal27Q4Mix[2])
            $pgSv += $remainingQ4 * ($inputs.Fiscal26Q4[2] * [decimal]0.34 - $pgSv * $inputs.Fiscal27Q4Mix[2])
            $otherHw += $remainingQ4 * ($inputs.Fiscal26Q4[3] * $inputs.OtherPeHardwareFraction - $otherHw * $inputs.Fiscal27Q4Mix[3])
            $otherSv += $remainingQ4 * ($inputs.Fiscal26Q4[3] * (1-$inputs.OtherPeHardwareFraction) - $otherSv * $inputs.Fiscal27Q4Mix[3])
        }

        [decimal]$industrialUnshocked = $ciHw+$ciSv+$riHw+$riSv+$pgHw+$pgSv+$otherHw+$otherSv+$other
        [decimal]$shock = 0
        if ($year -in 7..8) {
            [decimal]$weightedBase = $ciHw * [decimal]0.40 + $ciSv * [decimal]0.17 + $riHw * [decimal]0.42 + $riSv * [decimal]0.15 + $pgHw * [decimal]0.25 + $pgSv * [decimal]0.10 + $otherHw * [decimal]0.33 + $otherSv * [decimal]0.13
            [decimal]$shockToUse = $inputs.CycleDecline
            if ($year -eq 8) { $shockToUse *= [decimal]0.46 }
            [decimal]$shockReference = $industrialUnshocked
            if ($year -eq 7) { $shockReference = $priorIndustrial }
            $shock = ($industrialUnshocked - $shockReference * (1-$shockToUse)) / $weightedBase
            if ($year -ge 8) { $shock = $industrialUnshocked * $shockToUse / $weightedBase }
        }
        $ciHw *= 1 - [decimal]0.40 * $shock
        $ciSv *= 1 - [decimal]0.17 * $shock
        $riHw *= 1 - [decimal]0.42 * $shock
        $riSv *= 1 - [decimal]0.15 * $shock
        $pgHw *= 1 - [decimal]0.25 * $shock
        $pgSv *= 1 - [decimal]0.10 * $shock
        $otherHw *= 1 - [decimal]0.33 * $shock
        $otherSv *= 1 - [decimal]0.13 * $shock
        $pgShippedPrevious = $pgShipped * (1-[decimal]0.25*$shock)
        $powerFleet = $powerFleet * (1-$inputs.PowerRetire) + $pgShippedPrevious * [decimal]$path.PowerDuty

        [decimal]$priceCost = $inputs.PriceCostRetained * $maturity
        [decimal]$absorption = $shock * [decimal]0.039
        [decimal]$factoryCost = [decimal]$path.FactoryCost[$i]
        [decimal]$earlyCost = [decimal]0.017 * (1-$maturity)
        $ci = Get-Operation $ciHw $ciSv ([decimal]0.220+$earlyCost+$priceCost-$erosion-$absorption) $inputs.ServiceGrossPremium 0.046 ([decimal]0.90*$costBaseInflation)
        $ri = Get-Operation $riHw $riSv ([decimal]0.200+$earlyCost+$priceCost-$erosion-$absorption) ($inputs.ServiceGrossPremium+[decimal]0.008) 0.058 ([decimal]0.67*$costBaseInflation)
        $pg = Get-Operation $pgHw $pgSv ([decimal]0.274+$earlyCost+$priceCost-$factoryCost-$absorption*$([decimal]0.60)-$erosion*[decimal]0.22) ($inputs.ServiceGrossPremium+[decimal]0.025) 0.058 ([decimal]0.56*$costBaseInflation)
        $op = Get-Operation $otherHw $otherSv ([decimal]0.228+$earlyCost+$priceCost-$factoryCost*[decimal]0.26-$absorption*[decimal]0.78-$erosion*[decimal]0.28) $inputs.ServiceGrossPremium 0.052 ([decimal]0.65*$costBaseInflation)
        [decimal]$industrialRevenue = $ci.Revenue + $ri.Revenue + $pg.Revenue + $op.Revenue + $other
        [decimal]$industrialCogs = $ci.GoodsCost + $ri.GoodsCost + $pg.GoodsCost + $op.GoodsCost + $other
        [decimal]$industrialOperatingCosts = $ci.Overhead + $ri.Overhead + $pg.Overhead + $op.Overhead
        [decimal]$corporate = $industrialRevenue * $inputs.CorporateVariable + [decimal]0.49 * $costBaseInflation
        [decimal]$sbc = $industrialRevenue*$inputs.BaseSbc
        [decimal]$normalRestructuring = [decimal]0.255*$costBaseInflation + $shock*[decimal]0.24 + $erosion*[decimal]3
        [decimal]$industrialProfit = $industrialRevenue - $industrialCogs - $industrialOperatingCosts - $corporate - $sbc - $normalRestructuring

        # Captive contract balances are sized by financed equipment throughput. Finance revenue is external.
        [decimal]$assetGrowth = [decimal]0.62 * ($industrialRevenue / $priorIndustrial - 1) + [decimal]0.013
        [decimal]$closingLoan = $loan * (1 + $assetGrowth)
        [decimal]$newOperatingFunding = $financeFunding + ($closingLoan - $loan) * $inputs.FinanceFundingShare
        [decimal]$financeRevenue = ($loan+$closingLoan)/2*$inputs.FinanceYield + [decimal]0.92*$costBaseInflation * (1-$erosion*2)
        if ($year -eq 1) {
            $financeRevenue += $remainingQ4 * ($inputs.Fiscal26Q4[4] - $financeRevenue * $inputs.Fiscal27Q4Mix[4])
        }
        [decimal]$financeRate = $inputs.FinanceInterest + [decimal]0.004 * (1-$maturity) + [decimal]0.003*$shock + $erosion*[decimal]0.10
        [decimal]$fundingCost = $financeFunding*$financeRate
        [decimal]$creditLoss = $loan*($inputs.FinanceCreditCost + $shock*[decimal]0.011 + $erosion*[decimal]0.058)
        [decimal]$leaseDa = ($loan+$closingLoan)/2*[decimal]0.021
        [decimal]$financeCost = $fundingCost + $creditLoss + $leaseDa + $financeRevenue*[decimal]0.205
        [decimal]$financeProfit = $financeRevenue - $financeCost
        [decimal]$revenue = $industrialRevenue + $financeRevenue
        [decimal]$ebit = $industrialProfit + $financeProfit
        [decimal]$margin = $ebit/$revenue
        [decimal]$interest = $bookDebt*$inputs.DebtInterest
        [decimal]$creditUse = 0
        if ($taxCreditRemaining -gt 0) { $creditUse = [decimal]0.025 }
        $taxCreditRemaining -= $creditUse

        # Net investment and a condensed operating balance sheet. Captive leased PP&E is in PP&E.
        [decimal]$desiredCash = $openingCash + ($industrialRevenue-$fiscal26Industrial)*[decimal]0.043
        [decimal]$ar = [decimal]0.085*$industrialRevenue
        [decimal]$inventory = $industrialCogs*($inputs.InventoryToCogs + [decimal]0.020*(1-$maturity) + [decimal]0.022*$shock)
        [decimal]$accruals = $industrialRevenue*[decimal]0.246
        [decimal]$advances = $industrialRevenue*[decimal]0.041+$pg.Revenue*$inputs.AdvanceToPg
        [decimal]$closingNwc = $ar + $inventory - $accruals - $advances
        [decimal]$closingLoanNet = $closingLoan - $newOperatingFunding
        [decimal]$leaseCapex = ($loan+$closingLoan)/2*[decimal]0.035
        [decimal]$industrialDa = $industrialRevenue*$inputs.IndustrialDaRate + ($ppe-$openingPpe)*[decimal]0.040
        [decimal]$da = $industrialDa + $leaseDa
        [decimal]$capex = $industrialRevenue*$inputs.StableCapex + $leaseCapex + [decimal]$path.ExtraPlant[$i]*$inputs.GrowthCapexScale
        [decimal]$disposal = $leaseCapex*[decimal]0.57 + $industrialRevenue*[decimal]0.0011
        [decimal]$investmentOther = $industrialRevenue*$inputs.OtherReinvestment
        if ($year -eq 1) { $investmentOther += $inputs.FabickHoldback }
        [decimal]$nwcInvestment = $closingNwc-$nwc + $desiredCash-$cash
        if ($HoldPreFade -and $year -gt $preFadeYear) {
            $anchor = $rows[$preFadeYear-1]
            $margin = $anchor.Margin
            $ebit = $margin*$revenue
            $capex = $anchor.Capex/$anchor.Revenue*$revenue
            $da = $anchor.DA/$anchor.Revenue*$revenue
            $closingNwc = $anchor.WorkingCapital/$anchor.Revenue*$revenue
            $nwcInvestment = $closingNwc-$nwc + $desiredCash-$cash
        }
        [decimal]$otherReinvestment = $closingLoanNet-$loanNet + $investmentOther - $disposal
        [decimal]$netInv = $capex-$da+$nwcInvestment+$otherReinvestment
        [decimal]$borrowed = $debtShare*$netInv
        if ($NoNewBorrowing -and $borrowed -gt 0) { $borrowed = 0 }
        if (($bookDebt+$borrowed) -lt 0) { $borrowed = -$bookDebt }
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = $pretax*$inputs.Tax-$creditUse
        [decimal]$ni = $pretax-$tax
        [decimal]$owner = $ni-$netInv+$borrowed
        $bookDebt += $borrowed
        $equity += $ni-$owner
        $ppe += $capex-$da-$disposal
        $acquired += $investmentOther
        $cash = $desiredCash
        $nwc = $closingNwc
        $loan = $closingLoan
        $financeFunding = $newOperatingFunding
        $loanNet = $closingLoanNet
        [decimal]$netAssets = $cash+$nwc+$ppe+$acquired+$otherAssets+$loanNet
        [decimal]$balanceCheck = $netAssets-$bookDebt-$equity
        if ($balanceCheck -gt [decimal]0.000000001 -or $balanceCheck -lt [decimal](-0.000000001)) {
            throw "$($path.ID) period $year operating balance sheet failed with $balanceCheck."
        }
        $discount /= 1+$rate
        [decimal]$pv = $owner*$discount
        $pvExplicit += $pv
        $rows.Add([pscustomobject][ordered]@{
            ID=$path.ID; Period=$year; EndDate=('{0}-12-04' -f (2026+$year)); Growth=$revenue/$prevRevenue-1
            Construction=$ci.Revenue; Resource=$ri.Revenue; PowerGen=$pg.Revenue; OtherPE=$op.Revenue
            Finance=$financeRevenue; OtherRevenue=$other; Revenue=$revenue
            OilGas=$op.Revenue*$oilGas/$otherPe; IndustrialApplications=$op.Revenue*$industrialApplications/$otherPe
            ConstructionUnits=$ciHw/$ciPrice; ResourceMachines=$riUnits*$riVolumeFactor*(1-[decimal]0.42*$shock); ShippedPowerGW=$pgShippedPrevious
            EquivalentPowerFleet=$powerFleet; ConstructionService=$ci.Service; ResourceService=$ri.Service; PowerService=$pg.Service
            ConstructionGrossMargin=1-$ci.GoodsCost/$ci.Revenue; ResourceGrossMargin=1-$ri.GoodsCost/$ri.Revenue; PowerGrossMargin=1-$pg.GoodsCost/$pg.Revenue
            ConstructionCOGS=$ci.GoodsCost; ResourceCOGS=$ri.GoodsCost; GenerationCOGS=$pg.GoodsCost; OtherPECOGS=$op.GoodsCost
            IndustrialCOGS=$industrialCogs; SegmentOverhead=$industrialOperatingCosts; Corporate=$corporate; SBC=$sbc; Restructuring=$normalRestructuring
            CaptiveProfit=$financeProfit; CaptiveFundingCost=$fundingCost; CreditLoss=$creditLoss; CaptiveCost=$financeCost
            EBIT=$ebit; Margin=$margin; Interest=$interest; Taxes=$tax; NetIncome=$ni
            DA=$da; Capex=$capex; NwcInvestment=$nwcInvestment; OtherReinvestment=$otherReinvestment
            Disposals=$disposal; AcquisitionAndOther=$investmentOther; NetInvestment=$netInv; Borrowing=$borrowed; OwnerCash=$owner; PV=$pv
            OperatingCash=$cash; Receivables=$ar; Inventory=$inventory; Accruals=$accruals; Advances=$advances
            WorkingCapital=$nwc; NetPpe=$ppe; GoodwillAndOtherInvestments=$acquired
            OtherOperatingNetAssets=$otherAssets; FinanceReceivables=$loan; AssetFunding=$financeFunding
            CaptiveReceivablesNetOfFunding=$loanNet; OperatingCapital=$netAssets; Debt=$bookDebt; OperatingEquity=$equity; Check=$balanceCheck
        })
        $prevRevenue=$revenue
        $priorIndustrial=$industrialRevenue
    }

    $last = $rows[9]
    [decimal]$returnOnCapital = $inputs.DurableReturn
    if ($path.ID -eq 'D') { $returnOnCapital = $rate }
    [decimal]$reinvestmentRate = $growth/$returnOnCapital
    [decimal]$terminalEbit = $last.EBIT*(1+$growth)
    [decimal]$terminalNopat = $terminalEbit*(1-$inputs.Tax)
    [decimal]$terminalNi = ($terminalEbit-$bookDebt*$inputs.DebtInterest)*(1-$inputs.Tax)
    [decimal]$terminalInv = $terminalNopat*$reinvestmentRate
    [decimal]$terminalDebtRaised = $terminalInv*$debtShare
    if ($NoNewBorrowing) { $terminalDebtRaised = 0 }
    [decimal]$terminalOwnerCash = $terminalNi-$terminalInv+$terminalDebtRaised
    [decimal]$pvTerminal = $terminalOwnerCash/($rate-$growth)*$discount
    [decimal]$unfloored = ($pvExplicit+$pvTerminal+$excess)/$inputs.Shares
    [decimal]$floored = $unfloored
    if ($floored -lt 0) { $floored = 0 }
    [pscustomobject]@{
        ID=$path.ID; Name=$path.Name; Probability=$path.P; Rows=$rows
        Research5=$path.Research5; Research10=$path.Research10; P5=$rows[4].Revenue; P10=$last.Revenue
        LastMargin=$last.Margin; LastGrowth=$last.Growth; R=$returnOnCapital; ReinvestmentRate=$reinvestmentRate; PreFadeYear=$preFadeYear
        TR=$last.Revenue*(1+$growth); TNOPAT=$terminalNopat; TNI=$terminalNi; TInvestment=$terminalInv; TDebt=$terminalDebtRaised; TOwner=$terminalOwnerCash
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Excess=$excess; Value=$floored; Unfloored=$unfloored
    }
}

# Z uses stressed net orderly/piecemeal liquidation proceeds with accrued claims and wind-down expenses.
$liquidation = [ordered]@{
    CashAndLiquidSecurities=[decimal]8.674; TradeReceivables=[decimal]16.788*[decimal]0.70
    FinanceReceivables=[decimal]25.453*[decimal]0.78; Inventory=[decimal]22.214*[decimal]0.47
    PPandE=[decimal]16.011*[decimal]0.53; OtherAssets=[decimal]8.934*[decimal]0.23
    GoodwillAndIP=[decimal]0.20; Debt=[decimal]45.201; OperatingAndOtherClaims=[decimal]34.0; WindDown=[decimal]2.25
}
[decimal]$zAssets=0
foreach ($label in @('CashAndLiquidSecurities','TradeReceivables','FinanceReceivables','Inventory','PPandE','OtherAssets','GoodwillAndIP')) { $zAssets += $liquidation[$label] }
[decimal]$zUnfloored=($zAssets-$liquidation.Debt-$liquidation.OperatingAndOtherClaims-$liquidation.WindDown)/$inputs.Shares
$results = @(foreach ($path in $paths) { Invoke-Path $path })
$results += [pscustomobject]@{
    ID='Z'; Name='Credit Restructuring'; Probability=$restructuringProbability; Value=[decimal]0; Unfloored=$zUnfloored
    LiquidationAssets=$zAssets; LiquidationLiabilities=$liquidation.Debt+$liquidation.OperatingAndOtherClaims+$liquidation.WindDown
}
[decimal]$weighted = 0
[decimal]$totalProbability = 0
foreach ($result in $results) { $weighted += $result.Probability*$result.Value; $totalProbability += $result.Probability }
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
$model = [pscustomobject]@{
    Inputs=$inputs; Rate=$rate; Growth=$growth; L=$debtShare; Excess=$excess; SeptemberExcess=$septemberExcess
    LatestCapital=$latestCapital; StubFreeCash=$stubFreeCash; OpeningEquity=$openingEquity; OpeningPPE=$openingPpe
    OpeningOtherOperatingNetAssets=$openingOther; OpeningNwc=$openingNwc; OpeningOperatingCash=$openingCash
    Fiscal26=$fiscal26; Dividend=$dividendCash; Outcomes=$results; Weighted=$weighted; Liquidation=$liquidation
}
if ($AsObject) { $model; return }
$model | Select-Object Rate,Growth,L,Excess,SeptemberExcess,LatestCapital,StubFreeCash,OpeningEquity,OpeningPPE,OpeningNwc,Weighted | Format-List
foreach ($result in $results) {
    $result | Select-Object ID,Name,Probability,P5,P10,LastMargin,LastGrowth,R,ReinvestmentRate,TR,TNOPAT,TNI,TInvestment,TDebt,TOwner,PVExplicit,PVTerminal,Value,Unfloored | Format-List
    if ($result.ID -ne 'Z') {
        $result.Rows | Select-Object Period,Revenue,EBIT,Margin,NetIncome,DA,Capex,NwcInvestment,OtherReinvestment,Borrowing,OwnerCash,OperatingCapital,Debt,OperatingEquity,Check | Format-Table -AutoSize
    }
}


