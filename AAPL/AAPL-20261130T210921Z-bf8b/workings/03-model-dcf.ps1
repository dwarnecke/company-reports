param(
    [ValidateSet('All', 'Inputs', 'Schedules', 'Values')]
    [string]$Output = 'All'
)

$ErrorActionPreference = 'Stop'

# All operating amounts are USD millions. Diluted shares are in millions.
# Treasury 2026-11-30, Damodaran 2026-11-01 adjusted payout, and research denominator.
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[datetime]$valuationDate = '2026-11-30'
[decimal]$shares = 14592.305
[decimal[]]$probabilities = 0.50, 0.15, 0.15, 0.10, 0.09, 0.01

# Apple FY2026 10-K balance sheet, Notes 6, 8 and 9. FY2025 values for historical ROIC.
[decimal]$bookEquity = 112093
[decimal]$bookEquityPrior = 73733
[decimal]$liquidAssets = 136935
[decimal]$liquidAssetsPrior = 132420
[decimal]$minimumCash = 30000
[decimal]$restrictedLiquidAssets = 0
[decimal]$termDebt = 78114
[decimal]$commercialPaper = 1997
[decimal]$financeLeases = 1456
[decimal]$bookDebtPrior = 99887
[decimal]$ar = 43817
[decimal]$vendorAr = 39896
[decimal]$inventory = 14541
[decimal]$intangible = 25700
[decimal]$currentIntangible = 5422
[decimal]$otherCurrentAssets = 18881 - $currentIntangible
[decimal]$ap = 82252
[decimal]$otherCurrentLiabilities = 66124 - 700
[decimal]$deferredSales = 9636
[decimal]$ppe = 52084
[decimal]$longOperatingAssets = 78116
[decimal]$longOperatingLiabilities = 54332 - 756
[decimal]$referenceSales = 478834
[decimal]$historicalEbit = 158063
[decimal]$historicalRefundEstimate = 3333.11
[decimal]$historicalTax = 27062
[decimal]$historicalPretax = 159237
[decimal]$newNoteProceeds = 7470 # Apple November 9 8-K and pricing term sheet
[decimal]$openingNewNoteCarrying = 7470
[decimal]$dividendPerShare = 0.27
[decimal]$basicSharesForDividend = 14532.182
[decimal]$unreportedNetCashMovement = 0

# Microsoft FY2026 10-K, balance sheets and lease note. Apply an all-liquid-assets exclusion.
[decimal]$msftOperatingIncome = 155237
[decimal]$msftTaxRate = 0.19
[decimal[]]$msftEquity = 442387, 343479
[decimal[]]$msftTermDebt = 40294, 43151
[decimal[]]$msftFinanceLeases = 66594, 46172
[decimal[]]$msftLiquidAssets = 76843, 94565

# Apple FY2026 Q1 to Q4 net sales. Products: iPhone, Mac, iPad, Wearables, Services.
# Geographic order: Americas, Europe, Greater China, Japan, Rest of Asia Pacific.
$historicalProducts = @(
    ,([decimal[]](85269, 8386, 8595, 11493, 30013))
    ,([decimal[]](56994, 8399, 6914, 7901, 30976))
    ,([decimal[]](54252, 10352, 6191, 7883, 30739))
    ,([decimal[]](57583, 10792, 6229, 8300, 31573))
)
$historicalRegions = @(
    ,([decimal[]](58529, 38146, 25526, 9413, 12142))
    ,([decimal[]](45093, 28055, 20497, 8401, 9138))
    ,([decimal[]](45781, 29395, 18816, 6554, 8871))
    ,([decimal[]](48680, 32008, 17539, 6540, 9710))
)
[datetime]$lastFiscalClose = '2026-09-26'
[datetime]$december2026FiscalClose = '2026-12-26'
[datetime]$september2027FiscalClose = '2027-09-25'
[datetime]$december2027FiscalClose = '2027-12-25'
[decimal]$guidedSalesGrowth = 0.085
[decimal]$guidedServicesGrowth = 0.085
[decimal]$guidedGrossMargin = 0.455
[decimal]$q1Rd = 12550
[decimal]$q1Sga = 8050
[decimal]$q1ServicesGrossMargin = 0.742
# Other quarterly rates are estimates independent of market/analyst estimates.
$quarterProductGrowth = @(
    ,([decimal[]](0, 0.020, 0.020, 0.020, 0.085))
    ,([decimal[]](0.040, 0.020, 0.010, 0.020, 0.080))
    ,([decimal[]](0.040, 0.030, 0.010, 0.020, 0.080))
    ,([decimal[]](0.035, 0.030, 0.020, 0.020, 0.080))
    ,([decimal[]](0.045, 0.038, 0.020, 0.025, 0.080))
)
[decimal[]]$quarterProductMargin = 0, 0.349, 0.359, 0.363, 0.366
[decimal[]]$quarterServiceMargin = 0.742, 0.744, 0.744, 0.745, 0.745
[decimal[]]$quarterRdRatio = 0, 0.109, 0.112, 0.106, 0.086
[decimal[]]$quarterSgaRatio = 0, 0.067, 0.068, 0.066, 0.053
 
# Relative regional weights on incremental dollars, normalized within each category.
[decimal[]]$phoneRegionFactors = 1.00, 0.97, 1.18, 0.98, 0.96
[decimal[]]$servicesRegionFactors = 1.10, 1.02, 0.68, 1.00, 0.92
[decimal[]]$siriRegionFactors = 1.30, 1.05, 0.25, 0.95, 0.90
[decimal[]]$appFeeRegionFactors = 1.20, 1.35, 0.42, 1.12, 0.80
[decimal[]]$searchRegionFactors = 1.45, 1.15, 0.23, 0.80, 0.80
[decimal[]]$switchingRegionFactors = 0.80, 0.90, 1.65, 1.05, 1.16
[decimal[]]$balancedRegionFactors = 1, 1, 1, 1, 1

# Periods 2–10. iPhone changes are the product of unit and realized-price/mix changes.
[decimal[]]$corePhoneUnits = .020,.020,.020,.017,.016,.015,.014,.0135,.0135
[decimal[]]$corePhoneMix = .028,.026,.023,.021,.018,.016,.014,.0135,.013
[decimal[]]$siriPhoneUnits = .028,.035,.036,.030,.027,.024,.020,.017,.0155
[decimal[]]$siriPhoneMix = .031,.033,.032,.028,.023,.020,.017,.015,.014
[decimal[]]$switchPhoneUnits = -.025,-.050,-.055,-.045,-.026,-.010,0,.004,.006
[decimal[]]$switchPhoneMix = -.005,-.012,-.013,-.008,.0025,.008,.010,.011,.012
[decimal[]]$macGrowth = .042,.040,.037,.035,.032,.030,.028,.027,.026
[decimal[]]$ipadGrowth = .025,.028,.027,.026,.025,.025,.025,.025,.025
[decimal[]]$wearableGrowth = .041,.040,.037,.034,.031,.029,.028,.027,.026
[decimal[]]$serviceUserGrowth = .032,.032,.030,.027,.025,.023,.021,.019,.017
[decimal[]]$serviceYieldGrowth = .044,.041,.037,.033,.031,.028,.026,.024,.022
[decimal[]]$siriOtherHardwareUplift = .0065,.0065,.0065,.0065,.0065,.005,.004,.003,.0015
[decimal[]]$switchMacGrowth = -.012,-.035,-.045,-.035,-.020,-.004,.008,.013,.018
[decimal[]]$switchIpadGrowth = -.015,-.035,-.041,-.032,-.018,-.003,.007,.012,.017
[decimal[]]$switchWearableGrowth = -.020,-.050,-.060,-.048,-.025,-.007,.007,.013,.018
[decimal[]]$switchServiceGrowth = .040,.010,-.015,-.025,-.010,.003,.012,.016,.018
[decimal[]]$siriUsersMillions = 0,12,35,65,100,140,165,185,200,210
[decimal[]]$siriNetFee = 0,60,75,90,105,112,119,125,129,132
[decimal]$addressableAppPurchases = 110000
[decimal]$appCommission = .205
[decimal]$appTransactionGrowth = .04
[decimal[]]$appLeakage = .04,.14,.26,.36,.44,.50,.54,.56,.57,.58
[decimal]$searchBaseline = 23000
[decimal]$searchPoolGrowth = .03
[decimal[]]$searchLoss = .06,.22,.40,.51,.58,.61,.63,.64,.64,.64
[decimal[]]$firstSwitchHardwareChange = -2400,-250,-150,-350
[decimal]$firstSwitchServicesChange = -500

# Periods 2–10 operating cost drivers, as percentages of the specified sales basis.
[decimal[]]$productGm = .360,.370,.376,.380,.380,.378,.377,.375,.373
[decimal[]]$servicesGm = .740,.740,.745,.750,.750,.748,.745,.744,.742
[decimal[]]$rdRatio = .105,.106,.106,.106,.106,.1055,.1045,.1035,.1025
[decimal[]]$sgaRatio = .061,.060,.0595,.059,.0585,.0585,.0585,.0585,.0585
[decimal[]]$siriProductGmUplift = 0,.0025,.0035,.0045,.005,.005,.005,.005,.005
[decimal[]]$siriRdUplift = .004,.0045,.0055,.006,.006,.0058,.0055,.0052,.005
[decimal[]]$siriGm = 0,.26,.38,.45,.52,.56,.59,.61,.63,.64
[decimal]$appLostContribution = .85
[decimal]$searchLostContribution = .95
[decimal]$appSgaUplift = .0022
[decimal]$searchRdUplift = .0020
[decimal[]]$switchProductGm = .349,.334,.320,.311,.306,.304,.305,.306,.307
[decimal[]]$switchServicesGm = .731,.710,.686,.657,.635,.625,.620,.620,.620
[decimal[]]$switchRdRatio = .113,.120,.126,.127,.121,.116,.110,.107,.105
[decimal[]]$switchSgaRatio = .067,.072,.077,.080,.078,.075,.0715,.070,.068

# Periods 1–10 cash capex and PP&E depreciation, as percentages of sales.
[decimal[]]$capexCore = .0245,.0275,.0295,.031,.0315,.032,.0325,.033,.033,.033
[decimal[]]$depreciationCore = .018,.0185,.019,.020,.021,.022,.023,.024,.0245,.025
[decimal[]]$siriCapexUplift = 0,.004,.006,.009,.011,.012,.012,.011,.010,.009
[decimal[]]$siriDepreciationUplift = 0,.0005,.0018,.003,.0045,.006,.007,.0078,.008,.008
[decimal[]]$switchCapex = .0245,.025,.026,.027,.028,.028,.027,.027,.027,.027
[decimal[]]$switchDepreciation = .018,.0185,.019,.0195,.020,.021,.0215,.022,.022,.022
# Cash rights and other intangible investment, by Services revenue.
[decimal[]]$rightsCore = .0475,.049,.051,.053,.055,.055,.055,.055,.055,.055
[decimal[]]$rightsSiriUplift = 0,.005,.007,.009,.010,.011,.011,.010,.010,.009
[decimal[]]$rightsSwitch = .0475,.051,.053,.053,.052,.050,.048,.047,.046,.046
[decimal]$intangibleLife = 5
[decimal[]]$existingAmortization = 6617,6044,5517,3815,756,700,500,212,0,0
[decimal[]]$inventoryRatio = .0295,.0285,.0265,.025,.024,.0235,.023,.023,.023,.023
[decimal[]]$switchInventoryRatio = .0315,.034,.036,.036,.034,.032,.030,.028,.027,.026
[decimal[]]$switchApRatio = .169,.166,.164,.161,.158,.156,.154,.153,.152,.152
[decimal[]]$taxRate = .184,.188,.190,.192,.193,.194,.195,.195,.195,.195
[decimal[]]$interestRate = .0335,.0365,.0395,.0415,.0438,.0455,.047,.048,.049,.050
[decimal[]]$switchSpread = 0,.0025,.005,.008,.011,.0135,.0135,.0135,.0135,.0135
[int]$preFadePeriod = 5
[decimal[]]$terminalGrowth = .0275,.030,.0275,.0275,.015
[decimal[]]$terminalRoc = .22,.25,.20,.20,0 # 0 instructs the code to use the discount rate.

# F distress waterfall. Net realizations and creditor assumptions, not a going concern.
[decimal]$distressLiquidCash = 15000
[decimal]$receivablesRecovery = .70
[decimal]$inventoryRecovery = .35
[decimal]$otherCurrentRecovery = .25
[decimal]$ppeRecovery = .35
[decimal]$licenseRecovery = .10
[decimal]$otherLongRecovery = .20
[decimal]$unbookedFranchiseSale = 55000
[decimal]$operatingLeases = 12912
[decimal]$residualOperatingClaimsPaid = .45
[decimal]$administrationCosts = 8000
[int]$distressRecoveryPeriod = 3

function Get-Total([decimal[]]$Values) {
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $Period; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

function Format-Amount([decimal]$Value) { return ('{0:F2}' -f ($Value / 1000)) }
function Format-Percent([decimal]$Value) { return ('{0:F2}' -f ($Value * 100)) }

if (([decimal]121 / (Get-DiscountFactor 0.10 2)) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
if ((Get-Total $probabilities) -ne 1) { throw 'Probability total is not 1.' }
for ($i = 0; $i -lt 4; $i++) {
    if ($historicalProducts[$i].Count -ne 5 -or $historicalRegions[$i].Count -ne 5 -or
        (Get-Total $historicalProducts[$i]) -ne (Get-Total $historicalRegions[$i])) {
        throw "Reported product and geographic sales do not reconcile in quarter $($i + 1)."
    }
}

[decimal]$r = $treasury + $erp
[decimal]$bookDebt = $termDebt + $commercialPaper + $financeLeases
[decimal]$openingDebt = $bookDebt + $openingNewNoteCarrying
[decimal]$openingWorkingCapital = $minimumCash + $ar + $vendorAr + $inventory + $otherCurrentAssets - $ap - $otherCurrentLiabilities - $deferredSales
[decimal]$otherNetLongOperating = $longOperatingAssets - $longOperatingLiabilities
[decimal]$openingCapital = $openingWorkingCapital + $ppe + $intangible + $otherNetLongOperating
[decimal]$balanceSheetExcess = $liquidAssets - $minimumCash - $restrictedLiquidAssets
[decimal]$dividend = $dividendPerShare * $basicSharesForDividend
[decimal]$excessAssets = $balanceSheetExcess + $newNoteProceeds - $dividend + $unreportedNetCashMovement
[decimal]$leverage = $bookDebt / $openingCapital
[decimal]$pastCapital = $bookEquityPrior + $bookDebtPrior - ($liquidAssetsPrior - $minimumCash)
[decimal]$pastRoc = ($historicalEbit - $historicalRefundEstimate) * (1 - $historicalTax / $historicalPretax) / (($pastCapital + $openingCapital) / 2)
[decimal]$msftCapital = ($msftEquity[0] + $msftEquity[1] + $msftTermDebt[0] + $msftTermDebt[1] + $msftFinanceLeases[0] + $msftFinanceLeases[1] - $msftLiquidAssets[0] - $msftLiquidAssets[1]) / 2
[decimal]$msftRoc = $msftOperatingIncome * (1 - $msftTaxRate) / $msftCapital
if ($openingCapital -ne $bookEquity + $bookDebt - $balanceSheetExcess) {
    throw 'Latest reported operating and financing capital do not reconcile.'
}

function Add-RegionalChange([decimal[]]$Regions, [decimal[]]$Reference, [decimal]$Change, [decimal[]]$Factors) {
    [decimal[]]$weights = for ($i = 0; $i -lt $Reference.Count; $i++) {
        $Reference[$i] * $Factors[$i]
    }
    [decimal]$totalWeight = Get-Total $weights
    for ($i = 0; $i -lt $Regions.Count; $i++) {
        $Regions[$i] += $Change * $weights[$i] / $totalWeight
    }
}

function Get-Quarter([decimal[]]$SourceProducts, [decimal[]]$SourceRegions, [int]$Index) {
    [decimal[]]$categories = for ($i = 0; $i -lt 5; $i++) {
        $SourceProducts[$i] * (1 + $quarterProductGrowth[$Index][$i])
    }
    if ($Index -eq 0) {
        $categories[4] = $SourceProducts[4] * (1 + $guidedServicesGrowth)
        $categories[0] += (Get-Total $SourceProducts) * (1 + $guidedSalesGrowth) - (Get-Total $categories)
    }
    [decimal[]]$regions = $SourceRegions.Clone()
    Add-RegionalChange $regions $SourceRegions ($categories[0] - $SourceProducts[0]) $phoneRegionFactors
    for ($i = 1; $i -lt 4; $i++) {
        Add-RegionalChange $regions $SourceRegions ($categories[$i] - $SourceProducts[$i]) $balancedRegionFactors
    }
    Add-RegionalChange $regions $SourceRegions ($categories[4] - $SourceProducts[4]) $servicesRegionFactors
    [decimal]$sales = Get-Total $categories
    [decimal]$serviceGross = $categories[4] * $quarterServiceMargin[$Index]
    [decimal]$productGross = ($sales - $categories[4]) * $quarterProductMargin[$Index]
    [decimal]$rd = $sales * $quarterRdRatio[$Index]
    [decimal]$sga = $sales * $quarterSgaRatio[$Index]
    if ($Index -eq 0) {
        $productGross = $sales * $guidedGrossMargin - $serviceGross
        $rd = $q1Rd
        $sga = $q1Sga
    }
    return [pscustomobject]@{
        Products = $categories; Regions = $regions; Sales = $sales; ProductGross = $productGross
        ServiceGross = $serviceGross; Research = $rd; Sga = $sga
        Ebit = $productGross + $serviceGross - $rd - $sga
    }
}

[decimal]$decemberRemainingDays = ($december2026FiscalClose - $valuationDate).Days
[decimal]$novemberNextYearDays = ($valuationDate.AddYears(1) - $september2027FiscalClose).Days
[decimal[]]$quarterWeights = ($decemberRemainingDays / ($december2026FiscalClose - $lastFiscalClose).Days),
    1, 1, 1, ($novemberNextYearDays / ($december2027FiscalClose - $september2027FiscalClose).Days)
$quarters = @(
    for ($i = 0; $i -lt 4; $i++) {
        Get-Quarter $historicalProducts[$i] $historicalRegions[$i] $i
    }
)
$quarters += Get-Quarter $quarters[0].Products $quarters[0].Regions 4
[decimal[]]$p1BaseProducts = 0,0,0,0,0
[decimal[]]$p1BaseRegions = 0,0,0,0,0
[decimal]$p1ProductGross = 0
[decimal]$p1ServicesGross = 0
[decimal]$p1Research = 0
[decimal]$p1Sga = 0
for ($i = 0; $i -lt 5; $i++) {
    for ($j = 0; $j -lt 5; $j++) {
        $p1BaseProducts[$j] += $quarters[$i].Products[$j] * $quarterWeights[$i]
        $p1BaseRegions[$j] += $quarters[$i].Regions[$j] * $quarterWeights[$i]
    }
    $p1ProductGross += $quarters[$i].ProductGross * $quarterWeights[$i]
    $p1ServicesGross += $quarters[$i].ServiceGross * $quarterWeights[$i]
    $p1Research += $quarters[$i].Research * $quarterWeights[$i]
    $p1Sga += $quarters[$i].Sga * $quarterWeights[$i]
}

function Get-Forecast([string]$Id, [decimal]$Rate, [bool]$NoNewBorrowing, [bool]$HoldRatios) {
    $outcomeIndex = 'ABCDE'.IndexOf($Id)
    $rows = [Collections.Generic.List[object]]::new()
    $additions = [Collections.Generic.List[decimal]]::new()
    [decimal]$debt = $openingDebt
    [decimal]$working = $openingWorkingCapital
    [decimal]$property = $ppe
    [decimal]$rights = $intangible
    [decimal]$capital = $openingCapital
    [decimal]$equity = $openingCapital - $openingDebt
    [decimal]$pvOperating = 0
    [decimal]$appPool = $addressableAppPurchases * $appCommission
    [decimal]$searchPool = $searchBaseline
    [decimal]$priorSeparateServices = 0
    [decimal]$prevSales = $referenceSales
    [decimal[]]$priorCore = $p1BaseProducts
    [decimal[]]$priorRegions = $p1BaseRegions
    [decimal]$apBaseRatio = $ap / $referenceSales
    [decimal[]]$adjustmentFactors = $servicesRegionFactors

    for ($period = 1; $period -le 10; $period++) {
        $k = $period - 1
        $j = $period - 2
        $appPool *= (1 + $appTransactionGrowth)
        $searchPool *= (1 + $searchPoolGrowth)
        [decimal]$separateServices = 0
        [decimal]$separateGross = 0
        if ($Id -eq 'B') {
            $separateServices = $siriUsersMillions[$k] * $siriNetFee[$k]
            $separateGross = $separateServices * $siriGm[$k]
            $adjustmentFactors = $siriRegionFactors
        }
        if ($Id -eq 'C') {
            $separateServices = -$appPool * $appLeakage[$k]
            $separateGross = $separateServices * $appLostContribution
            $adjustmentFactors = $appFeeRegionFactors
        }
        if ($Id -eq 'D') {
            $separateServices = -$searchPool * $searchLoss[$k]
            $separateGross = $separateServices * $searchLostContribution
            $adjustmentFactors = $searchRegionFactors
        }

        [decimal[]]$coreProducts = $priorCore.Clone()
        [decimal[]]$regions = $priorRegions.Clone()
        [decimal]$productGross = 0
        [decimal]$coreServiceGross = 0
        [decimal]$research = 0
        [decimal]$sga = 0
        if ($period -eq 1) {
            $productGross = $p1ProductGross
            $coreServiceGross = $p1ServicesGross
            $research = $p1Research
            $sga = $p1Sga
            if ($Id -eq 'E') {
                for ($i = 0; $i -lt 4; $i++) {
                    $coreProducts[$i] += $firstSwitchHardwareChange[$i]
                }
                $coreProducts[4] += $firstSwitchServicesChange
                $productGross += (Get-Total $firstSwitchHardwareChange) * .366
                $coreServiceGross += $firstSwitchServicesChange * .745
            }
        }
        else {
            [decimal]$phoneUnits = $corePhoneUnits[$j]
            [decimal]$phoneMix = $corePhoneMix[$j]
            [decimal]$mac = $macGrowth[$j]
            [decimal]$ipad = $ipadGrowth[$j]
            [decimal]$wearables = $wearableGrowth[$j]
            [decimal]$coreServicesGrowth = (1 + $serviceUserGrowth[$j]) * (1 + $serviceYieldGrowth[$j]) - 1
            [decimal]$pm = $productGm[$j]
            [decimal]$sm = $servicesGm[$j]
            [decimal]$rd = $rdRatio[$j]
            [decimal]$sg = $sgaRatio[$j]
            if ($Id -eq 'B') {
                $phoneUnits = $siriPhoneUnits[$j]
                $phoneMix = $siriPhoneMix[$j]
                $mac += $siriOtherHardwareUplift[$j]
                $ipad += $siriOtherHardwareUplift[$j]
                $wearables += $siriOtherHardwareUplift[$j]
                $pm += $siriProductGmUplift[$j]
                $rd += $siriRdUplift[$j]
            }
            if ($Id -eq 'C') { $sg += $appSgaUplift }
            if ($Id -eq 'D') { $rd += $searchRdUplift }
            if ($Id -eq 'E') {
                $phoneUnits = $switchPhoneUnits[$j]
                $phoneMix = $switchPhoneMix[$j]
                $mac = $switchMacGrowth[$j]
                $ipad = $switchIpadGrowth[$j]
                $wearables = $switchWearableGrowth[$j]
                $coreServicesGrowth = $switchServiceGrowth[$j]
                $pm = $switchProductGm[$j]
                $sm = $switchServicesGm[$j]
                $rd = $switchRdRatio[$j]
                $sg = $switchSgaRatio[$j]
            }
            $coreProducts[0] *= (1 + $phoneUnits) * (1 + $phoneMix)
            $coreProducts[1] *= 1 + $mac
            $coreProducts[2] *= 1 + $ipad
            $coreProducts[3] *= 1 + $wearables
            $coreProducts[4] *= 1 + $coreServicesGrowth
            [decimal]$coreSales = Get-Total $coreProducts
            $productGross = ($coreSales - $coreProducts[4]) * $pm
            $coreServiceGross = $coreProducts[4] * $sm
            $research = $coreSales * $rd
            $sga = $coreSales * $sg
        }

        [decimal[]]$phoneFactors = $phoneRegionFactors
        [decimal[]]$hardwareFactors = $balancedRegionFactors
        [decimal[]]$coreServiceFactors = $servicesRegionFactors
        if ($Id -eq 'E') {
            $phoneFactors = $switchingRegionFactors
            $hardwareFactors = $switchingRegionFactors
            $coreServiceFactors = $switchingRegionFactors
        }
        Add-RegionalChange $regions $priorRegions ($coreProducts[0] - $priorCore[0]) $phoneFactors
        for ($i = 1; $i -lt 4; $i++) {
            Add-RegionalChange $regions $priorRegions ($coreProducts[$i] - $priorCore[$i]) $hardwareFactors
        }
        Add-RegionalChange $regions $priorRegions ($coreProducts[4] - $priorCore[4]) $coreServiceFactors
        Add-RegionalChange $regions $priorRegions ($separateServices - $priorSeparateServices) $adjustmentFactors
        [decimal]$servicesSales = $coreProducts[4] + $separateServices
        [decimal]$sales = (Get-Total $coreProducts) + $separateServices
        [decimal]$productsSales = $sales - $servicesSales
        [decimal]$serviceGross = $coreServiceGross + $separateGross

        [decimal]$capexRatio = $capexCore[$k]
        [decimal]$propertyDepreciationRatio = $depreciationCore[$k]
        [decimal]$rightsRatio = $rightsCore[$k]
        [decimal]$invRatio = $inventoryRatio[$k]
        [decimal]$payableRatio = $apBaseRatio
        [decimal]$interest = $interestRate[$k]
        if ($Id -eq 'B') {
            $capexRatio += $siriCapexUplift[$k]
            $propertyDepreciationRatio += $siriDepreciationUplift[$k]
            $rightsRatio += $rightsSiriUplift[$k]
        }
        if ($Id -eq 'E') {
            $capexRatio = $switchCapex[$k]
            $propertyDepreciationRatio = $switchDepreciation[$k]
            $rightsRatio = $rightsSwitch[$k]
            $invRatio = $switchInventoryRatio[$k]
            $payableRatio = $switchApRatio[$k]
            $interest += $switchSpread[$k]
        }
        [decimal]$propertyDepreciation = $sales * $propertyDepreciationRatio
        [decimal]$amortization = $existingAmortization[$k]
        for ($i = [Math]::Max(0, $additions.Count - [int]$intangibleLife); $i -lt $additions.Count; $i++) {
            $amortization += $additions[$i] / $intangibleLife
        }
        [decimal]$requiredCash = $sales * $minimumCash / $referenceSales
        [decimal]$operatingCurrentAssets = $requiredCash + $sales * (($ar + $vendorAr + $otherCurrentAssets) / $referenceSales + $invRatio)
        [decimal]$operatingCurrentLiabilities = $sales * ($payableRatio + $otherCurrentLiabilities / $referenceSales) +
            $servicesSales * $deferredSales / 123301

        if ($HoldRatios -and $period -gt $preFadePeriod) {
            $anchor = $rows[$preFadePeriod - 1]
            $capexRatio = $anchor.Capex / $anchor.Sales
            $propertyDepreciation = $sales * $anchor.PropertyDepreciation / $anchor.Sales
            $amortization = $sales * $anchor.Amortization / $anchor.Sales
            $operatingCurrentAssets = $sales * $anchor.CurrentOperatingAssets / $anchor.Sales
            $operatingCurrentLiabilities = $sales * $anchor.CurrentOperatingLiabilities / $anchor.Sales
            $productGross = $productsSales * $anchor.ProductGross / $anchor.ProductsSales
            $serviceGross = $servicesSales * $anchor.ServiceGross / $anchor.Services
            $research = $sales * $anchor.Research / $anchor.Sales
            $sga = $sales * $anchor.Sga / $anchor.Sales
        }
        [decimal]$ebit = $productGross + $serviceGross - $research - $sga
        if ($HoldRatios -and $period -gt $preFadePeriod) {
            # Hold the consolidated operating margin too, stripping out the residual mix effect.
            $sga += $ebit - $sales * $anchor.Ebit / $anchor.Sales
            $ebit = $productGross + $serviceGross - $research - $sga
        }
        [decimal]$workingEnd = $operatingCurrentAssets - $operatingCurrentLiabilities
        [decimal]$workingInvestment = $workingEnd - $working
        [decimal]$capex = $sales * $capexRatio
        [decimal]$other = $servicesSales * $rightsRatio
        [decimal]$da = $propertyDepreciation + $amortization
        [decimal]$netInvestment = $capex + $workingInvestment + $other - $da
        [decimal]$borrowing = $netInvestment * $leverage
        if ($NoNewBorrowing -and $borrowing -gt 0) { $borrowing = 0 }
        if ($borrowing -lt -$debt) { $borrowing = -$debt }
        [decimal]$interestExpense = $debt * $interest
        [decimal]$incomeTax = ($ebit - $interestExpense) * $taxRate[$k]
        [decimal]$netIncome = $ebit - $interestExpense - $incomeTax
        [decimal]$cashFlow = $netIncome - $netInvestment + $borrowing
        [decimal]$discount = Get-DiscountFactor $Rate $period
        $pvOperating += $cashFlow / $discount
        $property += $capex - $propertyDepreciation
        $rights += $other - $amortization
        $capital += $netInvestment
        $debt += $borrowing
        $equity += $netIncome - $cashFlow
        [decimal]$capitalByAssets = $workingEnd + $property + $rights + $otherNetLongOperating
        if ([Math]::Abs([decimal]($capitalByAssets - $debt - $equity)) -gt .000001 -or
            [Math]::Abs([decimal]($capitalByAssets - $capital)) -gt .000001 -or
            [Math]::Abs([decimal]((Get-Total $regions) - $sales)) -gt .000001 -or
            $property -lt 0 -or $rights -lt 0) {
            throw "Operating accounts did not reconcile for $Id period $period."
        }
        $rows.Add([pscustomobject]@{
            Period = $period; Date = $valuationDate.AddYears($period); Sales = $sales; ProductsSales = $productsSales
            Phone = $coreProducts[0]; Mac = $coreProducts[1]; Ipad = $coreProducts[2]; Wearables = $coreProducts[3]
            Services = $servicesSales; ScenarioServices = $separateServices; Regions = $regions
            Growth = $sales / $prevSales - 1; ProductGross = $productGross; ServiceGross = $serviceGross
            Research = $research; Sga = $sga; Ebit = $ebit
            InterestRate = $interest; Interest = $interestExpense; Tax = $incomeTax; NetIncome = $netIncome
            PropertyDepreciation = $propertyDepreciation; Amortization = $amortization; Da = $da
            Capex = $capex; WorkingInvestment = $workingInvestment; Other = $other; NetInvestment = $netInvestment
            Borrowing = $borrowing; OwnerCash = $cashFlow; PvCash = $cashFlow / $discount
            CurrentOperatingAssets = $operatingCurrentAssets; CurrentOperatingLiabilities = $operatingCurrentLiabilities
            WorkingCapital = $workingEnd; Ppe = $property; Rights = $rights; Capital = $capitalByAssets
            Debt = $debt; Equity = $equity
        })
        $additions.Add($other)
        $working = $workingEnd
        $priorCore = $coreProducts
        $priorRegions = $regions
        $priorSeparateServices = $separateServices
        $prevSales = $sales
    }

    $last = $rows[9]
    [decimal]$g = $terminalGrowth[$outcomeIndex]
    [decimal]$roc = $terminalRoc[$outcomeIndex]
    if ($roc -eq 0) { $roc = $Rate }
    if ($Rate -le $g -or [Math]::Abs([decimal]($last.Growth - $g)) -gt .02) {
        throw "Terminal growth condition failed for $Id."
    }
    [decimal]$nopat11 = $last.Ebit * (1 + $g) * (1 - $taxRate[9])
    [decimal]$netIncome11 = ($last.Ebit * (1 + $g) - $last.Debt * $last.InterestRate) * (1 - $taxRate[9])
    [decimal]$investment11 = $g / $roc * $nopat11
    [decimal]$borrowing11 = $investment11 * $leverage
    if ($NoNewBorrowing) { $borrowing11 = 0 }
    [decimal]$cash11 = $netIncome11 - $investment11 + $borrowing11
    [decimal]$terminal = $cash11 / ($Rate - $g)
    [decimal]$pvTerminal = $terminal / (Get-DiscountFactor $Rate 10)
    [decimal]$unfloored = ($pvOperating + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        Id = $Id; Rows = $rows; R = $roc; G = $g; ReinvestmentRate = $g / $roc
        Nopat11 = $nopat11; NetIncome11 = $netIncome11; Investment11 = $investment11; Borrowing11 = $borrowing11
        Cash11 = $cash11; Terminal = $terminal; PvTerminal = $pvTerminal; PvOperating = $pvOperating
        Unfloored = $unfloored; Value = [Math]::Max([decimal]0, $unfloored)
    }
}

[decimal]$distressAssets = $distressLiquidCash + ($ar + $vendorAr) * $receivablesRecovery +
    $inventory * $inventoryRecovery + $otherCurrentAssets * $otherCurrentRecovery + $ppe * $ppeRecovery +
    $intangible * $licenseRecovery + $longOperatingAssets * $otherLongRecovery + $unbookedFranchiseSale
[decimal]$remainingOperatingClaims = $otherCurrentLiabilities + $deferredSales + $longOperatingLiabilities - $operatingLeases
[decimal]$distressClaims = $openingDebt + $ap + $operatingLeases +
    $remainingOperatingClaims * $residualOperatingClaimsPaid + $administrationCosts
[decimal]$distressShortfall = $distressAssets - $distressClaims
[decimal]$weighted = 0
[decimal]$weightedSteadyDebt = 0

if ($Output -in 'Inputs', 'All') {
    'r={0} L={1} shares={2} excess={3} latestIC={4} debtLatest={5} debt0={6} OWC0={7} (book) FY25IC={8} FY26ROIC={9} MSFT26ROIC={10} dividend={11}' -f
        $r, $leverage, $shares, $excessAssets, $openingCapital, $bookDebt, $openingDebt, $openingWorkingCapital, $pastCapital, $pastRoc, $msftRoc, $dividend
    'Bridge USD billions (full fiscal quarter then included weight, sales, EBIT, product GM, service GM, R&D, SG&A)'
    for ($i = 0; $i -lt 5; $i++) {
        $q = $quarters[$i]
        '{0} | {1:F6} | {2} | {3} | {4} | {5} | {6} | {7}' -f ($i+1),$quarterWeights[$i],(Format-Amount $q.Sales),(Format-Amount $q.Ebit),
            (Format-Percent ($q.ProductGross / ($q.Sales - $q.Products[4]))),(Format-Percent ($q.ServiceGross / $q.Products[4])),
            (Format-Amount $q.Research),(Format-Amount $q.Sga)
    }
}

foreach ($id in 'A','B','C','D','E') {
    $base = Get-Forecast $id $r $false $false
    $i = 'ABCDE'.IndexOf($id)
    $weighted += $base.Value * $probabilities[$i]
    if ($Output -in 'Values', 'All') {
        $low = Get-Forecast $id ($r - .01) $false $false
        $high = Get-Forecast $id ($r + .01) $false $false
        $unleveredGrowth = Get-Forecast $id $r $true $false
        $heldRatios = Get-Forecast $id $r $false $true
        '{0} value={1:F4} unfloored={2:F4} low={3:F4} high={4:F4} noBorrow={5:F4} held={6:F4}' -f
            $id,$base.Value,$base.Unfloored,$low.Value,$high.Value,$unleveredGrowth.Value,$heldRatios.Value
        '{0} terminal (USD bn): NOPAT NI Invest Borrow OwnerCash TV PVTV PV10; g R g/R' -f $id
        (@($base.Nopat11,$base.NetIncome11,$base.Investment11,$base.Borrowing11,$base.Cash11,$base.Terminal,$base.PvTerminal,$base.PvOperating) |
            ForEach-Object { Format-Amount $_ }) -join ' | '
        (@($base.G,$base.R,$base.ReinvestmentRate) | ForEach-Object { Format-Percent $_ }) -join ' | '
        # Isolate the terminal borrowing effect with flat debt-to-sales after period 10.
        [decimal]$steadyDebtBorrowing = $base.Rows[9].Debt * $base.G
        [decimal]$steadyDebtValue = $base.Unfloored + ($steadyDebtBorrowing - $base.Borrowing11) /
            (($r - $base.G) * (Get-DiscountFactor $r 10) * $shares)
        $weightedSteadyDebt += [Math]::Max([decimal]0, $steadyDebtValue) * $probabilities[$i]
        '{0} steady debt/sales diagnostic: P11 net borrowing={1} billion, value={2:F4}' -f
            $id,(Format-Amount $steadyDebtBorrowing),$steadyDebtValue
    }
    if ($Output -in 'Schedules', 'All') {
        "$id operations: period, regions, total, growth, iPhone Mac iPad Wearables Services, product GM service GM, R&D SG&A, EBIT margin, interest tax NI, scenario services"
        foreach ($row in $base.Rows) {
            $geo = ($row.Regions | ForEach-Object { Format-Amount $_ }) -join '/'
            $products = (@($row.Phone,$row.Mac,$row.Ipad,$row.Wearables,$row.Services) | ForEach-Object { Format-Amount $_ }) -join '/'
            $margins = (@(($row.ProductGross / $row.ProductsSales),($row.ServiceGross / $row.Services)) | ForEach-Object { Format-Percent $_ }) -join '/'
            $expenses = (@($row.Research,$row.Sga) | ForEach-Object { Format-Amount $_ }) -join '/'
            $netIncomeBridge = (@($row.Interest,$row.Tax,$row.NetIncome) | ForEach-Object { Format-Amount $_ }) -join '/'
            '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} |' -f
                $row.Period,$geo,(Format-Amount $row.Sales),(Format-Percent $row.Growth),$products,$margins,$expenses,
                (Format-Amount $row.Ebit),(Format-Percent ($row.Ebit / $row.Sales)),$netIncomeBridge,(Format-Amount $row.ScenarioServices)
        }
        "$id cash and balance: period, DA capex WC investment other net-investment borrow owner-PV, current op assets/liabs, WC PPE and intangibles, invested capital debt equity"
        foreach ($row in $base.Rows) {
            $cash = (@($row.Da,$row.Capex,$row.WorkingInvestment,$row.Other,$row.NetInvestment,$row.Borrowing,$row.OwnerCash,$row.PvCash) |
                ForEach-Object { Format-Amount $_ }) -join ' | '
            $current = (@($row.CurrentOperatingAssets,$row.CurrentOperatingLiabilities) | ForEach-Object { Format-Amount $_ }) -join '/'
            $balance = (@($row.WorkingCapital,$row.Ppe,$row.Rights,$row.Capital,$row.Debt,$row.Equity) |
                ForEach-Object { Format-Amount $_ }) -join ' | '
            '| {0} | {1} | {2} | {3} |' -f $row.Period,$cash,$current,$balance
        }
    }
}

if ($Output -in 'Values', 'All') {
    [decimal]$fUnfloored = $distressShortfall / (Get-DiscountFactor $r $distressRecoveryPeriod) / $shares
    [decimal]$fValue = [Math]::Max([decimal]0, $fUnfloored)
    $weighted += $fValue * $probabilities[5]
    'F assets={0} claims={1} shortfall={2} unfloored={3:F4} floor={4:F4}' -f
        (Format-Amount $distressAssets),(Format-Amount $distressClaims),(Format-Amount $distressShortfall),$fUnfloored,$fValue
    'Probability-weighted per share {0:F4}' -f $weighted
    'Probability-weighted with steady terminal debt/sales {0:F4}' -f ($weightedSteadyDebt + $fValue * $probabilities[5])
}
