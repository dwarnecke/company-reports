param([switch]$Initial, [switch]$Schedules, [switch]$Ranges)
$ErrorActionPreference = 'Stop'

# Inputs. Dollar amounts are USD billions and shares are billions.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]10.945138306
$septCash = [decimal]114.226
$restrictedCashOutsideReportedLiquidity = [decimal]2.931
$minimumCash = [decimal]20.0
$trappedCashReserve = [decimal]3.0
$convertiblePrincipal = [decimal]13.0
$convertibleNetAfterCall = [decimal]11.575
$oldDebt = [decimal]179.952 + [decimal]0.380 + [decimal]14.495 + [decimal]9.726
$septPpe = [decimal]508.862
$septAwsPpe = [decimal]313.009
$septInventory = [decimal]42.632
$septReceivable = [decimal]98.242 - [decimal]0.363
$septSuppliers = [decimal]158.715
$septOtherCurrentOperatingLiabilities = [decimal]77.559 - [decimal]6.827 - [decimal]0.380 - [decimal]14.093 - [decimal]1.866 - [decimal]0.426
$septReceiptsInAdvance = [decimal]21.708 + [decimal]6.5
$septGoodwill = [decimal]23.743
$septContent = [decimal]22.5
$septInitialOtherNetAssets = [decimal]0
$postIpoAnthropicShares = [decimal]1.936452353
$anthropicClassAPrice = [decimal]120.42
$anthropicExistingNotePayoff = [decimal]6.2
$anthropicTaxBasisEquity = [decimal]12.0
$openAiPreferredCost = [decimal]50.0
$stakeTaxRate = [decimal]0.24
$q4 = [ordered]@{ Goods=91.5d; Seller=61.5d; Ads=25.0d; Members=15.0d; Other=2.0d; Core=33.5d; AI=15.0d }
$nineMonths = [ordered]@{ Goods=220.445d; Seller=134.850d; Ads=56.689d; Members=41.163d; Other=5.119d; Core=100.803d; AI=25.0d }
$intlFY26 = [decimal]174.594
$q4Ebit = [decimal]31
$q4PpeAdd = [decimal]52
$q4PpeDa = [decimal]16
$q4AwsPpeAdd = [decimal]39
$q4AwsPpeDa = [decimal]10.5
$q4ContentSpend = [decimal]6.5
$q4ContentDa = [decimal]6.0
$q4WorkingCapitalUse = [decimal]-17.5
$q4AccrualTaxes = [decimal]6.5
$q4CashTaxes = [decimal]2.5
$q4Interest = [decimal]2.2
$stubDays = [decimal]65
$quarterDays = [decimal]92

# Calendar 2027 onward. Retail units, core workload volume and AI standardized usable capacity.
# AI utilization is an annual cohort loading factor. It is not a company disclosure.
$retailBase = [decimal[]]@(.067,.065,.060,.057,.055,.053,.049,.045,.041,.035)
$retailPrice = [decimal[]]@(.021,.020,.020,.020,.019,.018,.017,.016,.015,.014)
$aiPrice = [decimal[]]@(-.13,-.12,-.11,-.10,-.085,-.07,-.06,-.05,-.04,-.035)
$corePrice = [decimal[]]@(-.035,-.035,-.03,-.03,-.025,-.02,-.018,-.015,-.013,-.012)
$utilBase = [decimal[]]@(.77,.80,.79,.82,.83,.83,.83,.83,.83,.83)
$initialUtilization = [decimal]0.74
$cycleInventoryUses = [decimal[]]@(0,0,8,1,0,0,0,0,0,0)
$frontInfrastructure = [decimal[]]@(99,79,38,26,12,6,0,0,0,0)
$futurePartnerGross = [decimal[]]@(3,4,4,4)
$storeRemedyCash = [decimal[]]@(0,5,8,3)
$taxDeferral = [decimal[]]@(15,15,10,7,4,0,-2,-4,-4,-4)
$taxCredits = [decimal[]]@(.50,.30,0,0,0,0,0,0,0,0)
$cashTaxTransition = [decimal]0.22
$terminalReentryYear = 5
$calibration = [ordered]@{
    g=.0375d; storeUnit=0d; storeProductCost=.77d; storeFulfillment=.965d; marketplaceYield=1d; adYield=1d;
    coreVolume=1d; aiCapacity=1d; aiPriceShift=0d; aiCostShift=0d; awsBuild=1d; awsDep=.153d;
    wcFunding=1d; otherCapital=1d; tax=.22d; bondShift=0d; returnPremium=1d;
    anthMultiple=.86d; openAiMultiple=1d; netStubCash=0d; cloudLoading=0d; cycleDepth=1d;
    remedyDepth=1d; agentDepth=1d; noteUnlock=.30d
}
$initialOverrides = @{}
$finalOverrides = @{ storeFulfillment=.980d }

$scenarios = [ordered]@{
    A=@{ Name='Mixed Cloud Expansion'; P=.50d; RetailAdjust=0d; Core=[decimal[]]@(.22,.20,.18,.16,.145,.13,.115,.10,.083,.068); AI=[decimal[]]@(.91,.70,.49,.40,.34,.29,.24,.19,.13,.10); Util=0d; Merit=.00d; ExtraBuild=1d; Credit=.047d; RPremium=.020d; Web=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Size5=1390d; Size10=2000d }
    B=@{ Name='Integrated AI Platform'; P=.20d; RetailAdjust=.008d; Core=[decimal[]]@(.24,.24,.22,.20,.19,.17,.16,.135,.10,.071); AI=[decimal[]]@(1.10,.94,.76,.64,.54,.44,.36,.27,.17,.086); Util=.035d; Merit=-.045d; ExtraBuild=1.15d; Credit=.045d; RPremium=.040d; Web=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Size5=1690d; Size10=2970d }
    C=@{ Name='Portable Cloud Workloads'; P=.15d; RetailAdjust=-.002d; Core=[decimal[]]@(.19,.16,.14,.13,.11,.095,.082,.07,.06,.057); AI=[decimal[]]@(.75,.48,.35,.29,.24,.22,.19,.15,.12,.10); Util=-.08d; Merit=.080d; ExtraBuild=.65d; Credit=.057d; RPremium=.013d; Web=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Size5=1230d; Size10=1680d }
    D=@{ Name='Mandated Store Unbundling'; P=.09d; RetailAdjust=-.007d; Core=[decimal[]]@(.215,.20,.18,.16,.145,.13,.115,.10,.083,.068); AI=[decimal[]]@(.90,.69,.48,.39,.33,.28,.23,.18,.13,.10); Util=0d; Merit=.01d; ExtraBuild=.94d; Credit=.053d; RPremium=.008d; Web=[decimal[]]@(0,.07,.13,.19,.24,.26,.27,.28,.28,.28); Size5=1200d; Size10=1610d }
    E=@{ Name='Agent Routed Commerce'; P=.05d; RetailAdjust=-.005d; Core=[decimal[]]@(.21,.195,.175,.155,.14,.125,.11,.095,.08,.065); AI=[decimal[]]@(.89,.68,.47,.38,.32,.275,.23,.18,.13,.10); Util=0d; Merit=.01d; ExtraBuild=.95d; Credit=.050d; RPremium=.009d; Web=[decimal[]]@(0,.02,.06,.10,.15,.185,.21,.22,.23,.23); Size5=1290d; Size10=1730d }
}

# Evidence ranges in the same units as the underlying driver. Each is rerun independently.
$bounds = [ordered]@{
    g=@(.028d,.045d); storeUnit=@(-.018d,.017d); storeProductCost=@(.735d,.815d); storeFulfillment=@(.91d,1.04d);
    marketplaceYield=@(.88d,1.08d); adYield=@(.84d,1.12d); coreVolume=@(.80d,1.16d); aiCapacity=@(.72d,1.23d);
    aiPriceShift=@(-.040d,.030d); aiCostShift=@(-.050d,.075d); awsBuild=@(.70d,1.34d); awsDep=@(.125d,.184d);
    wcFunding=@(.77d,1.15d); otherCapital=@(.75d,1.23d); tax=@(.195d,.265d); bondShift=@(-.004d,.014d);
    returnPremium=@(.35d,1.50d); anthMultiple=@(.65d,1.00d); openAiMultiple=@(.65d,1.42d); netStubCash=@(-18d,16d);
    cloudLoading=@(-.09d,.07d); cycleDepth=@(.60d,1.75d); remedyDepth=@(.55d,1.35d); agentDepth=@(.50d,1.40d); noteUnlock=@(.05d,.55d)
}

$septWc = $septInventory + $septReceivable - $septSuppliers - $septOtherCurrentOperatingLiabilities - $septReceiptsInAdvance
$latestCapital = $septPpe + $minimumCash + $septWc + $septGoodwill + $septContent + $septInitialOtherNetAssets
$debtShare = $oldDebt / $latestCapital
$stub = $stubDays / $quarterDays
$q4NI = $q4Ebit - $q4Interest - $q4AccrualTaxes
$stubCashMove = $stub * ($q4NI + $q4PpeDa + $q4ContentDa - $q4PpeAdd - $q4WorkingCapitalUse - $q4ContentSpend + $q4AccrualTaxes - $q4CashTaxes)
$openDebt = $oldDebt + $convertiblePrincipal
$openAwsPpe = $septAwsPpe + $stub * ($q4AwsPpeAdd - $q4AwsPpeDa)
$openStorePpe = $septPpe - $septAwsPpe + $stub * ($q4PpeAdd - $q4PpeDa - $q4AwsPpeAdd + $q4AwsPpeDa)
$openContent = $septContent + $stub * ($q4ContentSpend - $q4ContentDa)
$openIncomeTaxFunding = $stub * ($q4AccrualTaxes - $q4CashTaxes)
$openWc = $septWc + $stub * $q4WorkingCapitalUse
$baseFY = @{}
foreach ($line in $q4.Keys) { $baseFY[$line] = $q4[$line] + $nineMonths[$line] }
$baseStores = $baseFY.Goods + $baseFY.Seller + $baseFY.Ads + $baseFY.Members + $baseFY.Other
$baseAws = $baseFY.Core + $baseFY.AI
$r = $treasury + $erp

if ([decimal]100 * [decimal]1.10 * [decimal]1.10 -ne [decimal]121 -or [decimal]110 / [decimal]1.10 -ne [decimal]100) {
    throw 'Known multiplication and present value check failed.'
}

function Get-Settings {
    param([hashtable]$Overrides)
    $settings = @{}
    foreach ($key in $calibration.Keys) { $settings[$key] = $calibration[$key] }
    foreach ($key in $Overrides.Keys) { $settings[$key] = $Overrides[$key] }
    return $settings
}

function Get-ExcessAssets {
    param($Settings)
    $cash = $septCash + $convertibleNetAfterCall + $stubCashMove + $Settings.netStubCash - $minimumCash - $trappedCashReserve
    $stock = $postIpoAnthropicShares * $anthropicClassAPrice * $Settings.anthMultiple
    $netStock = $stock - [math]::Max([decimal]0, $stock - $anthropicTaxBasisEquity) * $stakeTaxRate
    # Existing rollover rights are modeled as a partial discounted conversion payoff plus a cash fallback.
    $incrementalAnthShares = [decimal]1.547676309
    $conversionFraction = $Settings.noteUnlock
    $fiveYearFactor = [decimal]1
    for ($i = 1; $i -le 5; $i++) { $fiveYearFactor *= (1 + $r) }
    $conversionGross = $incrementalAnthShares * $anthropicClassAPrice * $Settings.anthMultiple
    $notes = ($conversionGross * $conversionFraction * (1 - $stakeTaxRate) + $anthropicExistingNotePayoff * (1 - $conversionFraction) / $fiveYearFactor) / $fiveYearFactor
    $openAi = $openAiPreferredCost * $Settings.openAiMultiple
    $openAi -= [math]::Max([decimal]0, $openAi - $openAiPreferredCost) * $stakeTaxRate
    return [pscustomobject]@{ Cash=$cash; Stock=$netStock; Notes=$notes; OpenAI=$openAi; Total=$cash+$netStock+$notes+$openAi }
}

function Get-RetailCosts {
    param($Revenue, [decimal]$RelativeOrders, [decimal]$Pressure, [int]$Period, $Settings, [decimal]$ContentDa, [decimal]$StoreDa)
    $revenueTotal = $Revenue.Goods + $Revenue.Seller + $Revenue.Ads + $Revenue.Members + $Revenue.Other
    $costOfGoods = $Revenue.Goods * $Settings.storeProductCost
    $costTrend = [decimal]1 + [decimal]0.017 * $Period
    $picksAndDelivery = ([decimal]151.5 * $RelativeOrders + [decimal]45 * $revenueTotal / $baseStores) * $costTrend
    $picksAndDelivery *= $Settings.storeFulfillment
    $picksAndDelivery += $revenueTotal * $Pressure + $StoreDa
    $paymentAndSellerSupport = $Revenue.Seller * [decimal]0.225
    $adDelivery = $Revenue.Ads * [decimal]0.21
    $membershipOperations = $Revenue.Members * [decimal]0.08 + $ContentDa
    $otherCost = $Revenue.Other * [decimal]0.61
    $overhead = $revenueTotal * ([decimal]0.065 - [decimal]0.0012 * $Period)
    $sbc = $revenueTotal * [decimal]0.0185
    return $costOfGoods + $picksAndDelivery + $paymentAndSellerSupport + $adDelivery + $membershipOperations + $otherCost + $overhead + $sbc
}

function Get-Forecast {
    param([string]$Id, $Settings, [decimal]$Discount, [switch]$NoBorrow, [switch]$Hold)
    $scenario = $scenarios[$Id]
    $fundingShare = $debtShare
    if ($NoBorrow) { $fundingShare = [decimal]0 }
    $openingCap = $minimumCash + $openAwsPpe + $openStorePpe + $openWc + $openContent + $septGoodwill - $openIncomeTaxFunding
    $openEquity = $openingCap - $openDebt
    $debt = $openDebt
    $awsPpe = $openAwsPpe
    $storePpe = $openStorePpe
    $contentAssets = $openContent
    $acquisitionAssets = [decimal]0
    $incomeTaxFunding = $openIncomeTaxFunding
    $nw = $openWc
    $operatingEquity = $openEquity
    $retailOrderIndex = [decimal]1
    $normalizedOrders = [decimal]1
    $storePriceIndex = [decimal]1
    $activeAiUnits = [decimal]1
    $aiUnitPriceIndex = [decimal]1
    $aiCapacityCostIndex = [decimal]1
    $priorAiCapitalDriver = [decimal]$baseFY.AI
    $coreRevenue = [decimal]$baseFY.Core
    $priorCore = $coreRevenue
    $priorStoreSales = $baseStores
    $priorRevenue = $baseStores + $baseAws
    $intlShare = $intlFY26 / $baseStores
    $priorFiscal = $baseFY
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $disintermediation = $scenario.Web[$i]
        if ($Id -eq 'D') { $disintermediation *= $Settings.remedyDepth }
        if ($Id -eq 'E') { $disintermediation *= $Settings.agentDepth }
        $cycleDemand = [decimal]1
        $cycleStoreCost = [decimal]0
        $cycleCore = [decimal]0
        $cycleAiLoading = [decimal]0
        switch ($year) {
            3 { $cycleDemand=.942d; $cycleStoreCost=.034d; $cycleCore=-.105d; $cycleAiLoading=-.055d }
            4 { $cycleDemand=.973d; $cycleStoreCost=.014d; $cycleCore=-.030d; $cycleAiLoading=-.015d }
            5 { $cycleDemand=.991d; $cycleStoreCost=.004d }
        }
        $cycleDemand = 1 - (1-$cycleDemand)*$Settings.cycleDepth
        $cycleStoreCost *= $Settings.cycleDepth
        $cycleCore *= $Settings.cycleDepth
        $cycleAiLoading *= $Settings.cycleDepth
        $step = [decimal]1 + $retailBase[$i] + $scenario.RetailAdjust + $Settings.storeUnit
        if ($year -ge 9) { $step -= $scenario.RetailAdjust * [decimal]0.55 }
        $normalizedOrders *= $step
        $retailOrderIndex = $normalizedOrders * $cycleDemand * (1 - [decimal]0.65 * $disintermediation)
        $storePriceIndex *= (1 + $retailPrice[$i])
        $bundledSpend = $normalizedOrders * $cycleDemand * $storePriceIndex
        $intlShare += [decimal]0.0025 * (1 - $disintermediation)
        $commerceMix = [decimal]1 + [decimal]0.014 * [math]::Min($year, 6)
        $adMix = [decimal]1 + [decimal]0.061 * [math]::Min($year, 7) + [decimal]0.018 * [math]::Max(0, $year-7)
        $memberMix = [decimal]1 + [decimal]0.013 * [math]::Min($year, 5)
        $coreRevenue *= (1 + ($scenario.Core[$i] + $cycleCore) * $Settings.coreVolume) * (1 + $corePrice[$i])
        $activeAiUnits *= (1 + $scenario.AI[$i] * $Settings.aiCapacity)
        $competitivePrice = 0d
        if ($Id -eq 'C') { $competitivePrice = -.025d }
        $aiUnitPriceIndex *= (1 + $aiPrice[$i] + $Settings.aiPriceShift + $competitivePrice)
        $aiCapacityCostIndex *= (1 + $aiPrice[$i])
        $loading = $utilBase[$i] + $scenario.Util + $cycleAiLoading + $Settings.cloudLoading
        $aiRevenue = $baseFY.AI * $activeAiUnits * $aiUnitPriceIndex * $loading / $initialUtilization
        $aiCapitalDriver = $baseFY.AI * $activeAiUnits * $aiCapacityCostIndex
        $aiRateRatio = $aiUnitPriceIndex / $aiCapacityCostIndex

        $fiscal = [ordered]@{
            Goods=$baseFY.Goods * $bundledSpend * (1 - .52d * $disintermediation)
            Seller=$baseFY.Seller * $bundledSpend * $commerceMix * (1 + ($Settings.marketplaceYield-1) * [math]::Min(1, $year / 5d)) * (1 - 1.28d * $disintermediation)
            Ads=$baseFY.Ads * $bundledSpend * $adMix * (1 + ($Settings.adYield-1) * [math]::Min(1, $year / 5d)) * (1 - 1.44d * $disintermediation)
            Members=$baseFY.Members * $normalizedOrders * $storePriceIndex * $memberMix * (1 - .60d * $disintermediation)
            Other=$baseFY.Other * $bundledSpend * (1 - .30d * $disintermediation)
            Core=$coreRevenue
            AI=$aiRevenue
        }
        $sales = @{}
        foreach ($line in $fiscal.Keys) {
            $holidayWeight = $q4[$line] / $baseFY[$line]
            $sales[$line] = $fiscal[$line] + (1 - $stub)*$holidayWeight*($priorFiscal[$line]-$fiscal[$line])
        }
        $stores = $sales.Goods + $sales.Seller + $sales.Ads + $sales.Members + $sales.Other
        $aws = $sales.Core + $sales.AI
        $revenue = $stores + $aws
        $intl = $stores * $intlShare
        $na = $stores - $intl
        $contentDa = $sales.Members * [decimal]0.395
        $contentSpend = $contentDa + $sales.Members * [decimal]0.025

        # Booking capacity is a larger capital event than recurring consumption. Early build layers
        # represent land, powered shells and equipment in transit ahead of paying demand.
        $frontBuild = $frontInfrastructure[$i] * $scenario.ExtraBuild
        $awsRefresh = $awsPpe * $Settings.awsDep
        $awsGrowthAssets = [math]::Max([decimal]0, $coreRevenue-$priorCore) * [decimal]0.90 + [math]::Max([decimal]0, $aiCapitalDriver-$priorAiCapitalDriver) * [decimal]1.58
        $awsPpeAdd = $awsRefresh + ($awsGrowthAssets + $frontBuild) * $Settings.awsBuild
        $awsDa = $awsRefresh + $awsPpeAdd * [decimal]0.037
        $storesPpeDa = $storePpe * [decimal]0.073
        $storeGrowthAssets = [math]::Max([decimal]0, $stores-$priorStoreSales) * ([decimal]0.25 - [decimal]0.12*$disintermediation)
        $storePpeAdd = $storesPpeDa + $storeGrowthAssets + $stores * [decimal]0.009 + [math]::Max(0, 16 - 3*$year)
        $storesPpeDa += $storePpeAdd * [decimal]0.025
        if ($year -eq 1) {
            $awsPpeAdd += (1 - $stub) * ($q4AwsPpeAdd - $awsPpeAdd / 4)
            $storePpeAdd += (1 - $stub) * (($q4PpeAdd-$q4AwsPpeAdd) - $storePpeAdd / 4)
        }

        $aiUnitOperatingCost = [decimal]0.46 + $scenario.Merit + $Settings.aiCostShift + [decimal]0.012 * $cycleStoreCost / .034d
        $aiUnitOperatingCost += ([decimal]0.80-$loading) * [decimal]0.15
        $awsCashCosts = $sales.Core * ([decimal]0.377 - [decimal]0.0022*$year)
        $awsCashCosts += $sales.AI * ([decimal]0.15 + ($aiUnitOperatingCost-[decimal]0.15)/$aiRateRatio)
        $awsCashCosts += $aws * (-$cycleAiLoading) * [decimal]0.25
        $awsSbc = $aws * [decimal]0.029
        $awsEbit = $aws - $awsCashCosts - $awsSbc - $awsDa
        $storeCost = Get-RetailCosts $sales $retailOrderIndex $cycleStoreCost $year $Settings $contentDa $storesPpeDa
        $storesEbit = $stores - $storeCost - $disintermediation*$stores*[decimal]0.013
        $intlCostGap = [decimal]0.040 - [decimal]0.002*$year
        $intlEbit = $intl * ($storesEbit/$stores - $intlCostGap)
        $naEbit = $storesEbit - $intlEbit
        $ebit = $storesEbit + $awsEbit
        if ($year -eq 1) {
            $netHolidayEbit = (1-$stub)*($q4Ebit - $ebit*$q4Sales/($baseStores+$baseAws))
            $naEbit += $netHolidayEbit*[decimal]0.38
            $intlEbit += $netHolidayEbit*[decimal]0.12
            $awsEbit += $netHolidayEbit*[decimal]0.50
            $ebit += $netHolidayEbit
        }

        # Payables include normal trade and accrued fixed-asset purchases, so PP&E is on an
        # additions basis. Their timing appears once, in the change in net working capital.
        $retailFundingRatio = -[decimal]0.159 + [decimal]0.125*$disintermediation
        $awsFundingRatio = [decimal]0.022 - [decimal]0.005*$scenario.Util/[decimal]0.035
        $targetWc = ($retailFundingRatio*$stores + $awsFundingRatio*$aws) * $Settings.wcFunding
        $targetWc += $cycleInventoryUses[$i]*$Settings.cycleDepth + [math]::Max(0, 10-$year*2)
        $taxRate = $Settings.tax
        $interest = $debt * ($scenario.Credit + $Settings.bondShift)
        $pretax = $ebit - $interest
        $accrualTax = [math]::Max([decimal]0, $pretax * $taxRate - $taxCredits[$i])
        $cashTax = [math]::Max([decimal]0, $accrualTax - $taxDeferral[$i])
        $cashTaxTiming = $accrualTax - $cashTax
        $netIncome = $pretax - $accrualTax

        $acquisitions = [decimal]0
        $partnerSupport = [decimal]0
        if ($year -eq 1) { $acquisitions = 10.9d }
        if ($year -le 4) {
            $partnerGross = $futurePartnerGross[$i]
            $partnerLossFraction = [decimal]0.35
            if ($Id -eq 'B') { $partnerLossFraction = [decimal]0.20 }
            if ($Id -eq 'C') { $partnerLossFraction = [decimal]0.65 }
            $partnerSupport = $partnerGross * $partnerLossFraction
        }
        $remedyCash = [decimal]0
        if ($Id -eq 'D' -and $year -ge 2 -and $year -le 4) { $remedyCash = $storeRemedyCash[$i]*$Settings.remedyDepth }
        $other = ($contentSpend + $acquisitions) * $Settings.otherCapital + $partnerSupport + $remedyCash - $cashTaxTiming
        $capex = $awsPpeAdd + $storePpeAdd
        $da = $awsDa + $storesPpeDa + $contentDa

        if ($Hold -and $year -gt $terminalReentryYear) {
            $holdYear = $rows[$terminalReentryYear-1]
            $newEbit = $holdYear.Margin * $revenue
            $naEbit *= $newEbit / $ebit
            $intlEbit *= $newEbit / $ebit
            $awsEbit *= $newEbit / $ebit
            $ebit = $newEbit
            $pretax = $ebit - $interest
            $accrualTax = [math]::Max([decimal]0, $pretax*$taxRate - $taxCredits[$i])
            $cashTax = [math]::Max([decimal]0, $accrualTax - $taxDeferral[$i])
            $other += $cashTaxTiming - ($accrualTax - $cashTax)
            $cashTaxTiming = $accrualTax - $cashTax
            $netIncome = $pretax - $accrualTax
            $newCapex = $holdYear.Capex/$holdYear.Revenue*$revenue
            $awsPpeAdd *= $newCapex/$capex
            $storePpeAdd *= $newCapex/$capex
            $capex = $newCapex
            $newDa = $holdYear.Da/$holdYear.Revenue*$revenue
            $awsDa *= $newDa/$da
            $storesPpeDa *= $newDa/$da
            $contentDa *= $newDa/$da
            $da = $newDa
            $targetWc = $holdYear.Wc/$holdYear.Revenue*$revenue
        }

        $wcInvestment = $targetWc - $nw
        $netInvestment = $capex - $da + $wcInvestment + $other
        $borrowing = $fundingShare * $netInvestment
        $ownerCash = $netIncome - $netInvestment + $borrowing
        $awsPpe += $awsPpeAdd - $awsDa
        $storePpe += $storePpeAdd - $storesPpeDa
        $contentAssets += $contentSpend*$Settings.otherCapital - $contentDa
        $acquisitionAssets += $acquisitions*$Settings.otherCapital
        $incomeTaxFunding += $cashTaxTiming
        $debt += $borrowing
        $nw = $targetWc
        # Support and legal cash uses are expensed in the funding-equity roll, not held as assets.
        $operatingEquity += $netIncome - $ownerCash - $partnerSupport - $remedyCash
        $capital = $minimumCash + $awsPpe + $storePpe + $nw + $contentAssets + $septGoodwill + $acquisitionAssets - $incomeTaxFunding
        if ([math]::Abs($capital - $operatingEquity - $debt) -gt [decimal]0.000001) { throw "Capital does not balance in $Id period $year." }
        $discountFactor *= (1 + $Discount)
        $ownerPv = $ownerCash / $discountFactor
        $pv += $ownerPv
        $rows.Add([pscustomobject]@{
            Year=$year; Na=$na; Intl=$intl; Aws=$aws; Core=$sales.Core; AI=$sales.AI; Revenue=$revenue; Growth=$revenue/$priorRevenue-1;
            NaEBIT=$naEbit; IntlEBIT=$intlEbit; AwsEBIT=$awsEbit; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest;
            Tax=$accrualTax; CashTax=$cashTax; Net=$netIncome; Da=$da; Capex=$capex; WCUse=$wcInvestment; Other=$other;
            Borrow=$borrowing; Owner=$ownerCash; PV=$ownerPv; Factor=$discountFactor; Debt=$debt; Wc=$nw;
            AwsPpe=$awsPpe; StorePpe=$storePpe; Content=$contentAssets; Acquisitions=$acquisitionAssets; TaxFunding=$incomeTaxFunding;
            Equity=$operatingEquity; Capital=$capital; NIInvestment=$netInvestment; Goods=$sales.Goods; Seller=$sales.Seller; Ads=$sales.Ads;
            Subscription=$sales.Members; OtherSales=$sales.Other; Loading=$loading; RetailCosts=$storeCost; AwsCashCosts=$awsCashCosts
        })
        $priorCore = $coreRevenue
        $priorAiCapitalDriver = $aiCapitalDriver
        $priorFiscal = $fiscal
        $priorRevenue = $revenue
        $priorStoreSales = $stores
    }

    $last = $rows[$rows.Count-1]
    $terminalReturn = $Discount + $scenario.RPremium * $Settings.returnPremium
    $terminalRevenue = $last.Revenue * (1 + $Settings.g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1 - $Settings.tax)
    $terminalInterest = $last.Debt * ($scenario.Credit + $Settings.bondShift)
    $terminalNet = ($terminalEbit - $terminalInterest) * (1 - $Settings.tax)
    $terminalInvestment = $Settings.g/$terminalReturn*$terminalNopat
    $terminalBorrowing = $fundingShare*$terminalInvestment
    $terminalCash = $terminalNet - $terminalInvestment + $terminalBorrowing
    $tv = $terminalCash / ($Discount - $Settings.g)
    $pvTv = $tv / $discountFactor
    $excessAssets = (Get-ExcessAssets $Settings).Total
    $unfloored = ($pv + $pvTv + $excessAssets) / $shares
    return [pscustomobject]@{
        Id=$Id; Rows=$rows; PV=$pv; TerminalPV=$pvTv; Terminal=$tv; R=$terminalReturn; TerminalRevenue=$terminalRevenue; TerminalNet=$terminalNet;
        TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash;
        Reinvest=$Settings.g/$terminalReturn; Excess=$excessAssets; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)
    }
}

# Hypothetical restructuring close in P3. Distributable proceeds and claims omit double counting
# the same operating lease obligation in both in-place asset value and contractual rent.
$stressProceeds = [decimal[]]@(45,260,70,45,15)
$stressClaims = [decimal[]]@(315,143,54,26,12)
$stressYear = 3

function Get-Restructuring {
    param([decimal]$Discount)
    $proceeds = [decimal]0
    foreach ($amount in $stressProceeds) { $proceeds += $amount }
    $claims = [decimal]0
    foreach ($amount in $stressClaims) { $claims += $amount }
    $factor = [decimal]1
    for ($year=1; $year -le $stressYear; $year++) { $factor *= (1+$Discount) }
    $unfloored = ($proceeds-$claims)/$factor/$shares
    return [pscustomobject]@{ Proceeds=$proceeds; Claims=$claims; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored) }
}

function Get-WeightedValue {
    param($Settings, [decimal]$Discount=$r)
    $sum = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $sum += $scenarios[$id].P * (Get-Forecast $id $Settings $Discount).Value
    }
    return $sum + [decimal]0.01 * (Get-Restructuring $Discount).Value
}

$selectedOverrides = $finalOverrides
if ($Initial) { $selectedOverrides = $initialOverrides }
$parameters = Get-Settings $selectedOverrides
$excess = Get-ExcessAssets $parameters
$probability = [decimal]0.01
foreach ($scenario in $scenarios.Values) { $probability += $scenario.P }
if ($probability -ne 1) { throw 'Probabilities must sum to exactly one.' }

'r={0:P2}; Treasury={1:P2}; ERP={2:P2}; g={3:P2}; shares={4:F9}; L={5:P5}; Sep capital={6:F3}; Sep debt={7:F3}; open debt={8:F3}' -f $r,$treasury,$erp,$parameters.g,$shares,$debtShare,$latestCapital,$oldDebt,$openDebt
'Excess {0:F3}: cash {1:F3}; Anthropic stock {2:F3}; Anthropic notes {3:F3}; OpenAI {4:F3}; stub cash change {5:F3}; opening working capital {6:F3}' -f $excess.Total,$excess.Cash,$excess.Stock,$excess.Notes,$excess.OpenAI,$stubCashMove,$openWc
$normalizedTax = [decimal]0.22
$capitalFY24 = [decimal]252.665+20+34.8+55.451-.3-94.363-(66.965-8.620-13.456)-18.103-6.5+23.074+19.6
$capitalFY25 = [decimal]357.025+20+38.325+67.729-.300-121.909-(75.520-2.748-12.655-1.544-.455-.358)-20.576-4.4+23.273+21.3
$historicalReturnFY25 = [decimal]79.975 * (1-$normalizedTax)/(($capitalFY24+$capitalFY25)/2)
$historicalReturnTtmProxy = [decimal]104.366 * (1-$normalizedTax)/(($capitalFY25+$latestCapital)/2)
'ROIC on operating proxy, FY25 {0:P2}, TTM (Dec25/Sep26 denominator proxy) {1:P2}. FY24/FY25 operating capital {2:F3}/{3:F3}' -f $historicalReturnFY25,$historicalReturnTtmProxy,$capitalFY24,$capitalFY25
$q4Sales = [decimal]0
foreach ($amount in $q4.Values) { $q4Sales += $amount }
'Q4 revenue {0:F3}; Q4 EBIT {1:F3}; 2026 calendar revenue estimate {2:F3}' -f $q4Sales,$q4Ebit,($baseStores+$baseAws)

$resultTable = [System.Collections.Generic.List[string]]::new()
$capTable = [System.Collections.Generic.List[string]]::new()
$sensitive = [System.Collections.Generic.List[string]]::new()
foreach ($id in $scenarios.Keys) {
    $forecast = Get-Forecast $id $parameters $r
    $p5 = $forecast.Rows[4]
    $p10 = $forecast.Rows[9]
    $scenario = $scenarios[$id]
    '{0} P5 {1:F1} ({2:P1} vs research), P10 {3:F1} ({4:P1}), P10 growth {5:P2}; terminal R {6:P2}; reinvest {7:P1}; PV periods {8:F2}; PV terminal {9:F2}; unfloored {10:F2}; value {11:F2}' -f $id,$p5.Revenue,($p5.Revenue/$scenario.Size5-1),$p10.Revenue,($p10.Revenue/$scenario.Size10-1),$p10.Growth,$forecast.R,$forecast.Reinvest,$forecast.PV,$forecast.TerminalPV,$forecast.Unfloored,$forecast.Value
    '  Terminal revenue {0:F1}, NOPAT {1:F1}, net income {2:F1}, investment {3:F1}, net borrowing {4:F1}, owner {5:F1}; P10 D&A/capex/NI investment {6:F1}/{7:F1}/{8:F1}.' -f $forecast.TerminalRevenue,$forecast.TerminalNopat,$forecast.TerminalNet,$forecast.TerminalInvestment,$forecast.TerminalBorrowing,$forecast.TerminalCash,$p10.Da,$p10.Capex,$p10.NIInvestment
    $less = (Get-Forecast $id $parameters ($r-.01d)).Value
    $more = (Get-Forecast $id $parameters ($r+.01d)).Value
    $noDebt = (Get-Forecast $id $parameters $r -NoBorrow).Value
    $hold = (Get-Forecast $id $parameters $r -Hold).Value
    $sensitive.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $id,$less,$more,$noDebt,$hold))

    if ($Schedules) {
        '### ' + $id + ' ' + $scenario.Name
        '| P | NA | Intâ€™l | AWS | Revenue | Growth | EBIT and margin | Interest | Taxes book/cash | Net income | D&A | Capex | WC use | Other | Borrow | Owner CF | PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $forecast.Rows) {
            '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:P1} | {6:F1} / {7:P1} | {8:F1} | {9:F1}/{10:F1} | {11:F1} | {12:F1} | {13:F1} | {14:F1} | {15:F1} | {16:F1} | {17:F1} | {18:F1} |' -f $row.Year,$row.Na,$row.Intl,$row.Aws,$row.Revenue,$row.Growth,$row.EBIT,$row.Margin,$row.Interest,$row.Tax,$row.CashTax,$row.Net,$row.Da,$row.Capex,$row.WCUse,$row.Other,$row.Borrow,$row.Owner,$row.PV
            $capTable.Add(('| {0}{1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} |' -f $id,$row.Year,$row.StorePpe,$row.AwsPpe,$row.Content,$row.Acquisitions,$row.Wc,$row.TaxFunding,$row.Capital,$row.Debt,$row.Equity))
            $resultTable.Add(('| {0}{1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} |' -f $id,$row.Year,$row.Goods,$row.Seller,$row.Ads,$row.Subscription,$row.OtherSales,$row.Core,$row.AI,$row.NaEBIT,$row.IntlEBIT,$row.AwsEBIT))
        }
    }
}
$stress = Get-Restructuring $r
'F proceeds {0:F1}, claims {1:F1}, unfloored {2:F2}, value {3:F2}' -f $stress.Proceeds,$stress.Claims,$stress.Unfloored,$stress.Value
'Weighted value {0:F4}' -f (Get-WeightedValue $parameters)
'| ID | -100bp | +100bp | No new debt | Hold pre-fade ratios |'
'|---|---:|---:|---:|---:|'
$sensitive
'| F | 0.00 | 0.00 | 0.00 | 0.00 |'

if ($Schedules) {
    '### Operating balance sheets'
    '| ID/P | Stores PP&E | AWS PP&E | Content | Acquired | NWC | Tax funding | Net capital | Debt | Operating equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $capTable
    '### Revenue drivers and segment EBIT'
    '| ID/P | Goods | Seller | Ads | Subscriptions | Other | AWS core | AWS AI | NA EBIT | Intâ€™l EBIT | AWS EBIT |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $resultTable
}

if ($Ranges) {
    $tests = foreach ($key in $bounds.Keys) {
        $low = $parameters.Clone()
        $high = $parameters.Clone()
        $low[$key], $high[$key] = $bounds[$key]
        $lowValue = Get-WeightedValue $low
        $highValue = Get-WeightedValue $high
        [pscustomobject]@{ Driver=$key; Base=$parameters[$key]; Low=$low[$key]; High=$high[$key]; LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($lowValue-$highValue) }
    }
    '| Driver | Base | Low | High | Weighted value at low | Weighted value at high | Span |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($test in ($tests | Sort-Object Span -Descending)) {
        '| {0} | {1:F4} | {2:F4} | {3:F4} | {4:F2} | {5:F2} | {6:F2} |' -f $test.Driver,$test.Base,$test.Low,$test.High,$test.LowValue,$test.HighValue,$test.Span
    }
}


