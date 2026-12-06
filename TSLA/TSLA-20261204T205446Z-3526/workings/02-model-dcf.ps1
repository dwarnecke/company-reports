param([switch]$WriteFiles, [switch]$Initial, [string]$Assumption, [decimal]$Value)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
$IDs = @('A','B','C','D','E','F','G')
$knotPeriods = @(1,2,3,4,5,10,15,20)
$finalOverrides = [ordered]@{
    AutoCostAdjustment = [decimal]0.45
    TaxiRoadCost = [decimal]0.38
    TaxiMiles = [decimal]75
}

function Get-Point {
    param([object[]]$Points, [int]$Period)
    for ($k = 0; $k -lt $Points.Count; $k++) {
        if ($Period -eq $knotPeriods[$k]) { return [decimal]$Points[$k] }
        if ($Period -lt $knotPeriods[$k]) {
            $elapsed = [decimal]($Period - $knotPeriods[$k - 1])
            $interval = [decimal]($knotPeriods[$k] - $knotPeriods[$k - 1])
            return [decimal]$Points[$k - 1] + ([decimal]$Points[$k] - [decimal]$Points[$k - 1]) * $elapsed / $interval
        }
    }
    throw "Missing assumptions for period $Period."
}

function Get-Positive {
    param([decimal]$Number)
    return [decimal][math]::Max([decimal]0, $Number)
}

function Get-WorkingCapital {
    param([decimal[]]$Parts)
    return $Parts[0] + $Parts[1] + $Parts[2] - $Parts[3] - $Parts[4] - $Parts[5]
}

[decimal]$BaseOpeningWC = Get-WorkingCapital $OpeningQuarterWC
[decimal]$BaseInvestedCapital = $MinCash + $OpeningQuarterPPE + $OpeningQuarterOther + $BaseOpeningWC
[decimal]$BaseDebtShare = $OpeningDebt / $BaseInvestedCapital
[decimal]$CloseStub = [decimal]65 / [decimal]92
[decimal]$CashMovement = ($Q4.CFO - $Q4.Capex) * $CloseStub
[decimal]$ValueDatePPE = $OpeningQuarterPPE + ($Q4.Capex - $Q4.Dep) * $CloseStub
[decimal]$ValueDateOther = $OpeningQuarterOther + $Q4.OtherDelta * $CloseStub
[decimal]$ValueDateWC = $BaseOpeningWC + $Q4.WCDelta * $CloseStub
[decimal]$Q4Auto = $Q4.Units * $Q4.VehiclePrice
[decimal]$Q4Energy = $Q4.Storage * $Q4.StoragePrice
[decimal]$Q4EBIT = $Q4Auto + $Q4Energy + $Q4.Other - $Q4.Units * $Q4.VehicleCost -
    $Q4.Storage * $Q4.StorageCost - $Q4.OtherCosts - $Q4.RD - $Q4.SGA
[decimal]$StubQ4 = [decimal]27 / [decimal]92
[decimal]$Stub2027 = [decimal]338 / [decimal]365

function Get-Case {
    param([string]$ID, [System.Collections.IDictionary]$K, [decimal]$Rate,
          [switch]$NoBorrow, [int]$FreezePeriod = 0)
    $profile = $CaseData[$ID]
    [decimal]$valueDateExcess = $CashInvestments + $CashMovement - $K.EndCashFloor - $TrappedCash + $Digital
    if ($ID -ne 'F') { $valueDateExcess += $SpaceXBookedStake }
    if ($ID -eq 'G') {
        [decimal]$raw = $GrossRecovery - $PriorClaims
        [decimal]$factor = 1
        for ($n = 1; $n -le $RecoveryYear; $n++) { $factor *= 1 + $Rate }
        return [pscustomobject]@{ID=$ID; Name=$profile.Name; Probability=[decimal]$profile.P
            Value=(Get-Positive $raw) / $factor / $SharesBillions; Unfloored=$raw / $factor / $SharesBillions
            Explicit=0; TerminalPV=0; Excess=0; Rows=@(); Rate=$Rate; Last=0 }
    }

    [decimal]$debtShare = $BaseDebtShare
    if ($NoBorrow) { $debtShare = 0 }
    [decimal]$debt = $OpeningDebt
    [decimal]$ppe = $ValueDatePPE
    [decimal]$otherAssets = $ValueDateOther
    [decimal]$wc = $ValueDateWC
    [decimal]$cash = $K.EndCashFloor
    [decimal]$equity = $cash + $ppe + $otherAssets + $wc - $debt
    [decimal]$discount = 1
    [decimal]$vehicleFleet = $AtDateAnnualFleet
    [decimal]$previousVolume = $FY26Volume
    [decimal]$previousEnergy = $FY26Storage
    [decimal]$previousRevenue = 0
    [decimal]$previousPaidMiles = 0
    [decimal]$previousBots = 0
    [decimal]$taxPool = $TaxAttributePool
    [decimal]$coreCapexRatioAtFreeze = 0
    [decimal]$depRatioAtFreeze = 0
    [decimal]$marginAtFreeze = 0
    [decimal]$wcRatioAtFreeze = 0
    [decimal]$pv = 0
    $rideDepSchedule = [System.Collections.Generic.List[decimal]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($p = 1; $p -le $profile.Horizon; $p++) {
        [decimal]$contributedEquity = 0
        [decimal]$dealDistribution = 0
        if ($ID -eq 'F' -and $p -eq 2) {
            $ppe += $SpaceClosePPE
            $otherAssets += $SpaceCloseOther
            $wc += $SpaceCloseWC
            $debt += $SpaceCloseDebt
            $cash += $SpaceOpCash
            $contributedEquity = $SpaceClosePPE + $SpaceCloseOther + $SpaceCloseWC + $SpaceOpCash - $SpaceCloseDebt
            $dealDistribution = $SpaceCloseExcess * $K.MergerTeslaClaim
        }
        [decimal]$transition = [math]::Min([decimal]1, [decimal]($p - 1) / [decimal]9)
        [decimal]$normalVolume = Get-Point $profile.Units $p
        if ($ID -eq 'B' -and $p -eq 8) { $normalVolume -= [decimal]0.030 }
        if ($ID -eq 'B' -and $p -eq 9) { $normalVolume -= [decimal]0.055 }
        [decimal]$volume = $normalVolume
        [decimal]$volumeShock = 1
        [decimal]$priceShock = 1
        [decimal]$factoryCostPerVehicle = 0
        [decimal]$investmentShock = 1
        if ($p -eq 3) {
            # Different regional shocks blend to the observed global annual decline.
            $regionalAnnual = $USShockRate * $RegionalShockMonthFraction
            $restShock = ($NormalDeployLoss - $USShockShare * $regionalAnnual) / (1 - $USShockShare)
            $volumeShock = 1 - ($USShockShare * $regionalAnnual + (1 - $USShockShare) * $restShock)
            $priceShock = 0.974
            $factoryCostPerVehicle = 0.85
            $investmentShock = 0.78
        }
        if ($p -eq 4) {
            $volumeShock = 0.949
            $priceShock = 0.987
            $factoryCostPerVehicle = 0.35
            $investmentShock = 0.91
        }
        $volume *= $volumeShock
        [decimal]$price = Get-Point $profile.Price $p
        [decimal]$cost = (Get-Point $profile.Cost $p) + $K.AutoCostAdjustment * $transition
        [decimal]$blendUS = [decimal]0.45 - [decimal]0.05 * $transition
        [decimal]$blendChina = [decimal]0.25 + [decimal]0.01 * $transition
        [decimal]$blendInternational = 1 - $blendUS - $blendChina
        [decimal]$priceMix = ($blendUS * [decimal]1.10 + $blendChina * [decimal]0.82 +
            $blendInternational * [decimal]1.00)
        [decimal]$costMix = ($blendUS * [decimal]1.07 + $blendChina * [decimal]0.87 +
            $blendInternational * [decimal]1.0033333333333333333333333333)
        [decimal]$massMarketMix = [decimal]0.965 + [decimal]0.012 * $transition
        [decimal]$modelMix = $massMarketMix * [decimal]0.967 + (1 - $massMarketMix) * [decimal]1.91
        [decimal]$vehicleRevenue = $volume * $price * $priceMix * $priceShock * $modelMix
        # Percent shares of the fully loaded cost per delivery are separately
        # exposed for material/cells, labor, freight/warranty and plant costs.
        [decimal]$vehicleMaterial = $volume * $cost * $costMix * [decimal]0.63
        [decimal]$vehicleLabor = $volume * $cost * $costMix * [decimal]0.15
        [decimal]$vehicleFreightWarranty = $volume * $cost * $costMix * [decimal]0.10
        [decimal]$vehiclePlant = $volume * ($cost * $costMix * [decimal]0.12 + $factoryCostPerVehicle)
        [decimal]$vehicleCosts = $vehicleMaterial + $vehicleLabor + $vehicleFreightWarranty + $vehiclePlant
        [decimal]$normalStorage = Get-Point $profile.Energy $p
        [decimal]$storage = $normalStorage
        if ($p -eq 3) { $storage *= [decimal]0.97 }
        [decimal]$energyPrice = Get-Point $profile.EnergyPrice $p
        [decimal]$energyCost = Get-Point $profile.EnergyCost $p
        [decimal]$energyExposure = 0.45
        if ($ID -eq 'D') { $energyExposure = 1 }
        $energyCost += $energyPrice * ($K.EnergyUnitCostRatio - [decimal]0.74) * $transition * $energyExposure
        [decimal]$energyRevenue = $storage * $energyPrice
        [decimal]$energyCells = $storage * $energyCost * [decimal]0.66
        [decimal]$energyInstallWarranty = $storage * $energyCost * [decimal]0.34
        [decimal]$energyCosts = $energyCells + $energyInstallWarranty
        [decimal]$fleetEnd = $vehicleFleet * (1 - $ServiceRetirement) + $volume
        [decimal]$fleet = ($vehicleFleet + $fleetEnd) / 2
        [decimal]$serviceEnvelope = $fleet * (Get-Point $profile.ServicePerFleet $p)
        [decimal]$usedPrices = 22
        [decimal]$repairPrices = 0.42
        [decimal]$chargePrices = 0.33
        [decimal]$insurancePrices = 1.65
        [decimal]$usedVolume = $serviceEnvelope * [decimal]0.55 / $usedPrices
        [decimal]$repairVisits = $serviceEnvelope * [decimal]0.24 / $repairPrices
        [decimal]$chargeKWh = $serviceEnvelope * [decimal]0.13 / $chargePrices
        [decimal]$insuredFleet = $serviceEnvelope * [decimal]0.08 / $insurancePrices
        [decimal]$service = $usedVolume * $usedPrices + $repairVisits * $repairPrices +
            $chargeKWh * $chargePrices + $insuredFleet * $insurancePrices
        [decimal]$lease = $fleet * $ServiceCoreLeaseYield * [decimal]12
        [decimal]$software = $fleet * (Get-Point $profile.Attach $p) * $SoftwareARR * 1000
        [decimal]$credits = [math]::Max([decimal]0.10, [decimal]0.83 - [decimal]0.16 * [decimal]$p)
        [decimal]$serviceCostRate = [decimal]0.895 - [decimal]0.052 * $transition
        if ($ID -eq 'B') { $serviceCostRate += [decimal]0.022 * $transition }
        [decimal]$otherSales = $service + $lease + $software + $credits
        [decimal]$otherCosts = $service * $serviceCostRate + $lease * $LeaseFleetCashCost + $software * [decimal]0.29
        [decimal]$teslaSales = $vehicleRevenue + $energyRevenue + $otherSales
        [decimal]$rd = (Get-Point $profile.RD $p) + $teslaSales * [decimal]0.018
        [decimal]$sga = $teslaSales * ([decimal]0.058 - [decimal]0.014 * $transition)
        [decimal]$ceo = 1.10
        if ($ID -eq 'B') { $ceo = 0.95 }
        if ($ID -in @('C','E','F')) { $ceo += [decimal]0.7 * $transition }
        if ($p -gt 10) { $ceo = [decimal]0.40 * (1 + [decimal]0.10 * ($p - 10)) }
        $sga += $ceo
        [decimal]$coreCapex = ($vehicleRevenue * [decimal]0.038 + $energyRevenue * [decimal]0.047 +
            $otherSales * [decimal]0.037) +
            ((Get-Positive ($normalVolume - $previousVolume)) * $K.AutoCapacityCost +
             (Get-Positive ($normalStorage - $previousEnergy)) * $CapexPerEnergyGWh +
             (Get-Point $profile.Compute $p) * $K.CoreComputeCapex) * $investmentShock
        if ($p -eq 1) {
            $volume = $Q4.Units * $StubQ4 + $volume * $Stub2027
            $storage = $Q4.Storage * $StubQ4 + $storage * $Stub2027
            $vehicleRevenue = $Q4Auto * $StubQ4 + $vehicleRevenue * $Stub2027
            $vehicleCosts = ($Q4.Units * $Q4.VehicleCost) * $StubQ4 + $vehicleCosts * $Stub2027
            $energyRevenue = $Q4Energy * $StubQ4 + $energyRevenue * $Stub2027
            $energyCosts = ($Q4.Storage * $Q4.StorageCost) * $StubQ4 + $energyCosts * $Stub2027
            $otherSales = $Q4.Other * $StubQ4 + $otherSales * $Stub2027
            $otherCosts = $Q4.OtherCosts * $StubQ4 + $otherCosts * $Stub2027
            $rd = $Q4.RD * $StubQ4 + $rd * $Stub2027
            $sga = $Q4.SGA * $StubQ4 + $sga * $Stub2027
            $coreCapex = $Q4.Capex * $StubQ4 + $coreCapex * $Stub2027
            $teslaSales = $vehicleRevenue + $energyRevenue + $otherSales
        }
        [decimal]$rideRevenue = 0
        [decimal]$rideCost = 0
        [decimal]$rideCapex = 0
        [decimal]$rideDep = 0
        [decimal]$ridePaid = 0
        if ($ID -eq 'C') {
            $ridePaid = (Get-Point $profile.PaidMiles $p) *
                (1 + ($K.TaxiMiles / [decimal]90 - 1) * $transition)
            if ($p -eq 3) { $ridePaid *= [decimal]0.9 }
            [decimal]$rideFare = (Get-Point $profile.Fare $p) + ($K.TaxiFare - [decimal]1.10) * $transition
            [decimal]$roadCost = (Get-Point $profile.RoadCost $p) + ($K.TaxiRoadCost - [decimal]0.36) * $transition
            $rideRevenue = $ridePaid * $rideFare
            [decimal]$roadMiles = $ridePaid / (Get-Point $profile.Occupancy $p)
            [decimal]$fleetCapRate = $RideFleetVehiclePrice * 1000 / $RideAnnualPaidMiles * (1 + $RideDepotFactor)
            $rideCapex = ((Get-Positive ($ridePaid - $previousPaidMiles)) + $previousPaidMiles / $FleetReplacementAge) * $fleetCapRate
            if ($p -le 5) { $rideCapex += [decimal]0.22 }
            $rideDepSchedule.Add($rideCapex)
            for ($i = 0; $i -lt $rideDepSchedule.Count; $i++) {
                $age = $rideDepSchedule.Count - 1 - $i
                if ($age -lt $FleetReplacementAge) {
                    [decimal]$ageWeight = 1
                    if ($age -eq 0) { $ageWeight = 0.5 }
                    $rideDep += $rideDepSchedule[$i] * $ageWeight / $FleetReplacementAge
                } elseif ($age -eq $FleetReplacementAge) {
                    $rideDep += $rideDepSchedule[$i] / ($FleetReplacementAge * 2)
                }
            }
            $rideCost = $roadMiles * $roadCost + $ridePaid * (Get-Point $profile.PaidMileSupport $p) + $rideDep
        }
        [decimal]$botRevenue = 0
        [decimal]$botCosts = 0
        [decimal]$botCapex = 0
        [decimal]$newBots = 0
        if ($ID -eq 'E') {
            $newBots = Get-Point $profile.Bots $p
            [decimal]$paidInstalled = (Get-Point $profile.BotInstalled $p) * $K.BotServiceRetention / [decimal]0.85
            $botRevenue = $newBots * (Get-Point $profile.BotPrice $p) +
                $paidInstalled * (Get-Point $profile.BotSupport $p)
            $botCosts = $newBots * (Get-Point $profile.BotHardwareCost $p) +
                $paidInstalled * (Get-Point $profile.BotSupportCost $p)
            $botCapex = [decimal]5.5 * (Get-Positive ($newBots - $previousBots)) + $botRevenue * [decimal]0.04
        }
        [decimal]$spaceSales = 0
        [decimal]$spaceEBIT = 0
        [decimal]$spaceCapex = 0
        [decimal]$spaceConnectivity = 0
        [decimal]$spaceLaunch = 0
        [decimal]$spaceSI = 0
        [decimal]$eliminate = 0
        if ($ID -eq 'F' -and $p -ge 2) {
            $spaceConnectivity = (Get-Point $profile.StarlinkLines $p) * (Get-Point $profile.StarlinkARPU $p) *
                [decimal]12 / [decimal]1000 + (Get-Point $profile.StarlinkOther $p)
            $spaceLaunch = Get-Point $profile.LaunchSales $p
            $spaceSI = Get-Point $profile.SpaceComputeSales $p
            if ($p -eq 3) { $spaceSI *= [decimal]0.94 }
            $eliminate = Get-Point $profile.Intercompany $p
            $spaceSales = $spaceConnectivity + $spaceLaunch + $spaceSI - $eliminate
            [decimal]$techFade = [math]::Max([decimal]0, [decimal]($p - 5) / [decimal]15)
            [decimal]$siMargin = (Get-Point $profile.SpaceSIMargin $p) + ($K.SpaceComputeMargin - [decimal]0.205) * $techFade
            $spaceEBIT = $spaceConnectivity * (Get-Point $profile.SpaceConnectivityMargin $p) +
                $spaceLaunch * (Get-Point $profile.SpaceLaunchMargin $p) + $spaceSI * $siMargin
            # Affiliate purchases remove revenue and matching expense, with
            # deferral of the seller's gross profit when assets are retained.
            $spaceEBIT -= $eliminate * [decimal]0.23
            [decimal]$spaceCapexRate = (Get-Point $profile.SpaceCapitalRate $p) +
                ($K.SpaceCapexMature - [decimal]0.135) * $techFade
            $spaceCapex = $spaceSales * $spaceCapexRate
        }
        [decimal]$revenue = $teslaSales + $rideRevenue + $botRevenue + $spaceSales
        [decimal]$ebit = $teslaSales - $vehicleCosts - $energyCosts - $otherCosts - $rd - $sga +
            $rideRevenue - $rideCost + $botRevenue - $botCosts + $spaceEBIT
        [decimal]$capex = $coreCapex + $rideCapex + $botCapex + $spaceCapex
        [decimal]$ppAndEMinusRides = $ppe
        if ($ID -eq 'C') {
            [decimal]$workingRideAssetAllowance = [math]::Min($ppe, $previousPaidMiles * [decimal]0.39)
            $ppAndEMinusRides -= $workingRideAssetAllowance
        }
        [decimal]$nonRideDepRate = 0.108
        if ($ID -eq 'F' -and $p -ge 2) { $nonRideDepRate = 0.117 }
        [decimal]$da = $nonRideDepRate * ($ppAndEMinusRides + ($capex - $rideCapex) / 2) + $rideDep
        [decimal[]]$balances = @(
            ($vehicleRevenue * 0.032d + $energyRevenue * 0.141d + $otherSales * 0.030d + $rideRevenue * 0.012d + $botRevenue * 0.105d + $spaceSales * 0.081d),
            ($vehicleRevenue * 0.130d + $energyRevenue * 0.210d + $otherSales * 0.052d + $rideRevenue * 0.012d + $botRevenue * 0.16d + $spaceSales * 0.053d),
            ($teslaSales * 0.037d + $rideRevenue * 0.021d + $botRevenue * 0.037d + $spaceSales * 0.041d),
            ($vehicleRevenue * 0.158d + $energyRevenue * 0.220d + $otherSales * 0.110d + $rideRevenue * 0.045d + $botRevenue * 0.16d + $spaceSales * 0.071d),
            ($vehicleRevenue * 0.098d + $energyRevenue * 0.115d + $otherSales * 0.115d + $rideRevenue * 0.098d + $botRevenue * 0.087d + $spaceSales * 0.083d),
            ($vehicleRevenue * 0.044d + $energyRevenue * 0.320d + $otherSales * 0.055d + $rideRevenue * 0.021d + $botRevenue * 0.040d + $spaceSales * 0.078d)
        )
        [decimal]$wctarget = Get-WorkingCapital $balances
        if ($wctarget -lt 0) {
            $balances[5] += $wctarget * (1 - $K.WCReleaseScale) * $transition
            $wctarget = Get-WorkingCapital $balances
        }
        # Working-capital milestones drift from the latest balance sheet.
        if ($p -le 3) {
            [decimal]$carry = [decimal](4 - $p) / [decimal]4
            [decimal]$originalTarget = $wctarget
            $wctarget = $wctarget * (1 - $carry) + $wc * $carry
            $balances[5] += $originalTarget - $wctarget
        }
        [decimal]$otherTarget = $teslaSales * 0.037d + $rideRevenue * 0.020d +
            $botRevenue * 0.025d + $spaceSales * 0.044d
        [decimal]$cashMinimum = $K.EndCashFloor
        if ($ID -eq 'F' -and $p -ge 2) { $cashMinimum += $SpaceOpCash }
        [decimal]$cashTarget = [math]::Max($cashMinimum, $teslaSales * 0.047d +
            $spaceSales * 0.050d + $rideRevenue * 0.020d + $botRevenue * 0.020d)
        # Mature fleets and compute assets need replacements and incremental
        # capacity. As growth fades, phase in the steady-growth capital
        # requirement if the bottom-up asset build is lower. D&A follows PP&E.
        [decimal]$fadeStart = $profile.Horizon - 3
        if ($profile.Horizon -eq 20) { $fadeStart = 15 }
        if ($p -gt $fadeStart) {
            [decimal]$fadeR = $BaseRate
            if ($ID -eq 'F') { $fadeR = $K.SpaceTerminalReturn }
            [decimal]$fadeWeight = [decimal]($p - $fadeStart) / [decimal]($profile.Horizon - $fadeStart)
            [decimal]$matureCapital = (Get-Positive $ebit) * (1 - $K.LongTax) * $K.TerminalGrowth / $fadeR
            [decimal]$driverCapital = $capex - $da + $wctarget - $wc + $otherTarget - $otherAssets + $cashTarget - $cash
            [decimal]$makeUpCapex = (Get-Positive ($matureCapital - $driverCapital)) * $fadeWeight /
                (1 - $nonRideDepRate / 2)
            $capex += $makeUpCapex
            $da += $nonRideDepRate * $makeUpCapex / 2
        }
        if ($p -eq $FreezePeriod) {
            $coreCapexRatioAtFreeze = $capex / $revenue
            $depRatioAtFreeze = $da / $revenue
            $marginAtFreeze = $ebit / $revenue
            $wcRatioAtFreeze = $wctarget / $revenue
        }
        if ($FreezePeriod -gt 0 -and $p -gt $FreezePeriod) {
            $capex = $coreCapexRatioAtFreeze * $revenue
            $da = $depRatioAtFreeze * $revenue
            $ebit = $marginAtFreeze * $revenue
            $balances[5] += $wctarget - $wcRatioAtFreeze * $revenue
            $wctarget = $wcRatioAtFreeze * $revenue
        }
        [decimal]$normalPretaxTaxRate = $K.LongTax
        $debtRate = $FinanceCostStart + ($FinanceCostMature - $FinanceCostStart) * $transition
        if ($ID -eq 'B') { $debtRate += ($FinanceCostB - $FinanceCostMature) * $transition }
        if ($ID -eq 'F' -and $p -ge 2) { $debtRate = $SMatureFinanceCost }
        [decimal]$interest = $debt * $debtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$bookTax = (Get-Positive $pretax) * $normalPretaxTaxRate
        [decimal]$usedAttributes = [math]::Min($taxPool, [math]::Min($bookTax, $TaxAttributeAnnualLimit))
        $taxPool -= $usedAttributes
        [decimal]$cashTax = $bookTax - $usedAttributes
        [decimal]$nci = $teslaSales * $TeslaNCI + $spaceSales * $SpaceNCI
        [decimal]$netBook = $pretax - $bookTax - $nci
        [decimal]$netCash = $pretax - $cashTax - $nci
        [decimal]$wcInvestment = $wctarget - $wc
        [decimal]$otherInvestment = $otherTarget - $otherAssets + $cashTarget - $cash
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = [math]::Max(-$debt, $debtShare * $netInvestment)
        [decimal]$owner = $netCash - $netInvestment + $borrowing
        [decimal]$claim = 1
        if ($ID -eq 'F' -and $p -ge 2) { $claim = $K.MergerTeslaClaim }
        $equity += $contributedEquity + $netCash - $owner
        [decimal]$yearOpeningDebt = $debt
        $debt += $borrowing
        $ppe += $capex - $da
        $wc = $wctarget
        $otherAssets = $otherTarget
        $cash = $cashTarget
        [decimal]$operatingAssets = $cash + $ppe + $otherAssets + $balances[0] + $balances[1] + $balances[2]
        [decimal]$operatingLiabilities = $balances[3] + $balances[4] + $balances[5]
        [decimal]$capital = $operatingAssets - $operatingLiabilities
        if ([math]::Abs($capital - $debt - $equity) -gt [decimal]0.000000001) {
            throw "Operating balance sheet does not balance for $ID period $p."
        }
        if ($ppe -lt 0 -or $debt -lt 0) { throw "Invalid asset or debt in $ID period $p." }
        $discount *= 1 + $Rate
        [decimal]$ownerCurrent = $claim * $owner
        [decimal]$ownerPV = $ownerCurrent / $discount
        $pv += $ownerPV
        $valueDateExcess += $dealDistribution / ($discount / (1 + $Rate))
        [decimal]$growthRate = 0
        if ($previousRevenue -gt 0) { $growthRate = $revenue / $previousRevenue - 1 }
        $rows.Add([pscustomobject][ordered]@{
            ID=$ID; Period=$p; Ending=$ValuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Units=$volume; GWh=$storage; PaidMiles=$ridePaid; Bots=$newBots
            Vehicle=$vehicleRevenue; Energy=$energyRevenue; ExistingOther=$otherSales; Ride=$rideRevenue; BotsRevenue=$botRevenue
            Space=$spaceSales; SpaceConnectivity=$spaceConnectivity; SpaceLaunch=$spaceLaunch; SpaceSI=$spaceSI; Eliminations=$eliminate
            Revenue=$revenue; Growth=$growthRate; VehicleCOGS=$vehicleCosts; EnergyCOGS=$energyCosts; ExistingOtherCOGS=$otherCosts
            RideCOGS=$rideCost; BotCOGS=$botCosts; SpaceEBIT=$spaceEBIT; RD=$rd; SGA=$sga; CEOInSGA=$ceo
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; BookTax=$bookTax; CashTax=$cashTax; NCI=$nci
            NetBook=$netBook; NetCash=$netCash; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrow=$borrowing
            Owner=$owner; Claim=$claim; CurrentOwner=$ownerCurrent; PV=$ownerPV; DiscountFactor=1/$discount
            Cash=$cash; PPE=$ppe; OtherAssets=$otherAssets; AR=$balances[0]; Inventory=$balances[1]
            OtherCurrent=$balances[2]; Payables=$balances[3]; Accrued=$balances[4]; Deferred=$balances[5]
            WorkingCapital=$wc; OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
            InvestedCapital=$capital; OpeningDebt=$yearOpeningDebt; Debt=$debt; BookOperatingEquity=$equity
            DealContributedEquity=$contributedEquity; DealExcessDistributed=$dealDistribution
        })
        $vehicleFleet = $fleetEnd
        $previousVolume = $normalVolume
        $previousEnergy = $normalStorage
        $previousPaidMiles = $ridePaid
        $previousBots = $newBots
        $previousRevenue = $revenue
    }

    $last = $rows[$rows.Count - 1]
    [decimal]$g = $K.TerminalGrowth
    [decimal]$R = $Rate
    if ($ID -eq 'F') { $R = $K.SpaceTerminalReturn }
    if ($Rate -le $g) { throw 'Terminal growth must be below the discount rate.' }
    [decimal]$terminalEBIT = $last.EBIT * (1 + $g)
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $K.LongTax)
    [decimal]$terminalInterest = $debt * $debtRate
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalNet = $terminalPretax - (Get-Positive $terminalPretax) * $K.LongTax - $last.NCI * (1 + $g)
    [decimal]$terminalNI = ($g / $R) * $terminalNOPAT
    [decimal]$terminalBorrow = [math]::Max(-$debt, $debtShare * $terminalNI)
    [decimal]$terminalOwner = $terminalNet - $terminalNI + $terminalBorrow
    [decimal]$terminalPV = $terminalOwner * $last.Claim / ($Rate - $g) / $discount
    [decimal]$unfloored = ($pv + $terminalPV + $valueDateExcess) / $SharesBillions
    return [pscustomobject]@{
        ID=$ID; Name=$profile.Name; Probability=[decimal]$profile.P; Value=(Get-Positive $unfloored)
        Unfloored=$unfloored; Explicit=$pv; TerminalPV=$terminalPV; Excess=$valueDateExcess; Rate=$Rate
        R=$R; TerminalReinvestmentRate=$g/$R; TerminalSales=$terminalRevenue; TerminalNOPAT=$terminalNOPAT
        TerminalNet=$terminalNet; TerminalInvestment=$terminalNI; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
        Last=$profile.Horizon; Rows=$rows.ToArray()
    }
}

function Get-Portfolio {
    param([System.Collections.IDictionary]$K)
    [decimal]$total = 0
    foreach ($id in $IDs) {
        $case = Get-Case $id $K $BaseRate
        $total += $case.Value * $case.Probability
    }
    return $total
}

$active = [ordered]@{}
foreach ($key in $Knobs.Keys) { $active[$key] = $Knobs[$key] }
if (-not $Initial) {
    foreach ($key in $finalOverrides.Keys) { $active[$key] = $finalOverrides[$key] }
}
if ($Assumption) {
    if (-not $active.Contains($Assumption)) { throw "Unrecognized assumption $Assumption." }
    $active[$Assumption] = $Value
    Write-Output ([pscustomobject]@{Assumption=$Assumption; Input=$Value; Weighted=(Get-Portfolio $active)})
    return
}

$outcomes = @(foreach ($id in $IDs) { Get-Case $id $active $BaseRate })
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($c in $outcomes) {
    $weighted += $c.Probability * $c.Value
    $probability += $c.Probability
}
if ($probability -ne 1) { throw "Probabilities sum to $probability." }

$sensitivities = foreach ($c in $outcomes) {
    $freeze = 0
    if ($c.Last -eq 10) { $freeze = 5 }
    if ($c.Last -eq 20) { $freeze = 10 }
    [pscustomobject]@{
        ID=$c.ID
        Minus100=(Get-Case $c.ID $active ($BaseRate - [decimal]0.01)).Value
        Plus100=(Get-Case $c.ID $active ($BaseRate + [decimal]0.01)).Value
        NoNewDebt=(Get-Case $c.ID $active $BaseRate -NoBorrow).Value
        NoFade=(Get-Case $c.ID $active $BaseRate -FreezePeriod $freeze).Value
        FreezeYear=$freeze
    }
}
$evidence = foreach ($entry in $Tests.GetEnumerator()) {
    $candidate = $entry.Key
    $bounds = $entry.Value
    $old = $active[$candidate]
    $active[$candidate] = [decimal]$bounds[0]
    $low = Get-Portfolio $active
    $active[$candidate] = [decimal]$bounds[1]
    $high = Get-Portfolio $active
    $active[$candidate] = $old
    [pscustomobject]@{
        Assumption=$candidate; Base=$old; Low=[decimal]$bounds[0]; High=[decimal]$bounds[1]
        WeightedAtLow=$low; WeightedAtHigh=$high; Span=[math]::Abs($high - $low); Test=$bounds[2]
    }
}
$evidence = @($evidence | Sort-Object Span -Descending)
[pscustomobject]@{
    Rate=$BaseRate; Yield=$TreasuryYield; Premium=$AdjustedPremium; ValuationDate=$ValuationDate.ToString('yyyy-MM-dd')
    Shares=$SharesBillions; LatestFinancingDebt=$OpeningDebt; LatestOperatingCapital=$BaseInvestedCapital
    DebtShare=$BaseDebtShare; ValueDateCashMovement=$CashMovement; ValueDatePPETesla=$ValueDatePPE
    ValueDateWCTesla=$ValueDateWC; ValueDateOtherTesla=$ValueDateOther
    ExcessStandalone=$outcomes[0].Excess; ExcessBeforeDeal=$outcomes[0].Excess - $SpaceXBookedStake
    Q4Revenue=$Q4Auto+$Q4Energy+$Q4.Other; Q4EBIT=$Q4EBIT; WeightedValue=$weighted
} | Format-List
$outcomes | Format-Table ID,Probability,Value,Unfloored,Explicit,TerminalPV,Excess,R,TerminalReinvestmentRate,Last
$sensitivities | Format-Table -AutoSize
$evidence | Format-Table Assumption,Base,Low,High,WeightedAtLow,WeightedAtHigh,Span -AutoSize
if ($WriteFiles) {
    $outcomes | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation -Encoding UTF8
    $outcomes | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation -Encoding UTF8
    $sensitivities | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    $evidence | Export-Csv (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation -Encoding UTF8
}
