param(
    [ValidateSet('Report','Screen','Initial','All')][string] $Mode = 'Report'
)
$ErrorActionPreference = 'Stop'

# USD millions, except the unit prices, percentages, Bcf, million barrels and TWh.
$treasury = 0.0484d
$premium = 0.0462d
$discount = $treasury + $premium
$shares = 106.011321d + 0.274d
$federal = 0.21d
$state = 0.02d
$rates = @(0.054d,0.058d,0.062d,0.064d,0.070d,0.074d,0.075d,0.075d,0.075d,0.075d)
$powerRates = @(0.083d,0.085d,0.087d,0.083d,0.080d,0.079d,0.079d,0.079d,0.079d,0.079d)
$settings = @{
    Gas=3.55d; Basis=0.72d; Oil=74d; Ngl=0.31d; NglEaglePremium=0d; EagleBasis=0.32d; EagleOilDiscount=3d; Gathering=0.77d; UpCap=1d
    Merchant=39d; Ppa=115d; PwrCap=1d; PwrUtil=0.80d; Hedge=92d; DealDebt=1700d
    DealRate=0.088d; Refi=0d; Credit=1d; Carbon=1d; Tax=0.23d; Nol=170d
    Growth=0.02d; Escrow=150d; DealPrice=2000d; CarbonFade=$false; PowerAdmin=0d; RefiFee=0d
}
$initialSettings = $settings.Clone()
$settings.Gas = 3.85d
$settings.Merchant = 38d
$settings.Ngl = 0.29d
$settings.NglEaglePremium = 0.03d
$settings.EagleBasis = 0.76d
$settings.EagleOilDiscount = 1d
$settings.DealPrice = 1835d
$settings.DealDebt = 1625d
$settings.Escrow = 200d
$settings.CarbonFade = $true
$settings.PowerAdmin = 14d
$settings.RefiFee = 20d
$cases = [ordered]@{
    A=@{Name='Eagle Ford Merchant'; P=0.40d; Deal=$true; Project='None'; PowerLegacy=@(8.4d,8.6d,7.6d,8.2d,8.45d,8.5d,8.55d,8.6d,8.65d,8.7d)}
    B=@{Name='Contracted Expansion'; P=0.30d; Deal=$true; Project='Full'; PowerLegacy=@(8.4d,8.6d,7.6d,8.2d,8.45d,8.5d,8.55d,8.6d,8.65d,8.7d)}
    C=@{Name='Barnett Merchant'; P=0.20d; Deal=$false; Project='None'; PowerLegacy=@(8.4d,8.5d,7.5d,8.05d,8.15d,8.2d,8.25d,8.3d,8.35d,8.4d)}
    D=@{Name='Temple First'; P=0.05d; Deal=$false; Project='Small'; PowerLegacy=@(8.4d,8.5d,7.5d,8.05d,8.15d,8.2d,8.25d,8.3d,8.35d,8.4d)}
    E=@{Name='Financial Restructuring'; P=0.05d}
}

# December 15 opening from the September filing and the Q4 stub.
$sepCash = 619.558d
$sepJvCash = 152.388d + 7.874d + 1.768d
$restrictedCash = 16.254d
$minimumCash = 100d
$escrowPaid = 200d
$sepDebt = 2037.751d
$sepEquity = 2395.644d + 25.488d
$sepNetHedgeMark = 115.920d + 25.486d - 13.249d - 4.428d
$settledReceivable = 46.713d
$preCollection = 35d
$preCorporateCfo = 70d
$preJvCfo = 25d
$preCorporateCapex = 75d
$preJvCapex = 210d
$q4CashCapexEnvelope = 350d
$remainingQ4Capex = $q4CashCapexEnvelope - $preCorporateCapex - $preJvCapex
$q4DaysInP1 = 16d
$fy27DaysInP1 = 349d
$acquiredDaysInP1 = 320d
$prePartnerCash = 72d
$preParentToJv = 50d
$novBorrow = 40d
$quarterlyTempleRepayment = 2.5d
$openingJvCash = $sepJvCash + $preJvCfo + 8d + $prePartnerCash + $preParentToJv - $preJvCapex - $quarterlyTempleRepayment
$openingCorporateCash = $sepCash - $sepJvCash + $preCorporateCfo + ($preCollection - 8d) + $novBorrow - $preCorporateCapex - $preParentToJv - $escrowPaid
$excess = $openingCorporateCash - $minimumCash
$sepExcess = $sepCash - $sepJvCash - $minimumCash
$latestIC = $sepDebt + $sepEquity - $sepExcess - $sepNetHedgeMark - $settledReceivable
$leverage = $sepDebt / $latestIC
$openingOperatingCash = $minimumCash + $openingJvCash + $restrictedCash
$openingDebt = $sepDebt + $novBorrow - $quarterlyTempleRepayment
$openingPowerDebt = 162d + 370.327d + 60d - $quarterlyTempleRepayment
$openingFixed = 2647.462d + 1148.247d + 281.267d + 18.417d + 14.235d + $preCorporateCapex + $preJvCapex - 45d
$openingAro = 219.952d
$otherOperatingLiabs = 149.482d + 7.611d - 6.597d
$preOperatingNwc = -105d
$openingNci = 149.770d + 25.488d + $prePartnerCash

# Annual basin production contains both producing reserves and successive development cohorts.
$stubBarnett = 0.718d * $q4DaysInP1 + 0.72065d * $fy27DaysInP1
$stubPenn = 0.102d * $q4DaysInP1 + 0.10134d * $fy27DaysInP1
$barnett = @($stubBarnett,269d,262d,265d,269d,271d,272d,274d,276d,280d)
$penn = @($stubPenn,36d,35d,34d,34d,34d,34d,34d,34d,34d)
$barnettNgl = @(11.6d,11.65d,11.1d,11.3d,11.4d,11.5d,11.55d,11.6d,11.7d,11.75d)
$barnettOil = @(0.35d,0.36d,0.35d,0.35d,0.36d,0.37d,0.37d,0.38d,0.38d,0.38d)
$eagleGas = @((0.090625d * $acquiredDaysInP1),35d,34d,35d,37d,39d,40d,42d,43d,44d)
$eagleNgl = @((0.0153125d * $acquiredDaysInP1),5.25d,4.7d,4.8d,4.9d,5d,5.05d,5.10d,5.15d,5.2d)
$eagleOil = @((0.01796875d * $acquiredDaysInP1),5.9d,4.8d,4.7d,4.65d,4.60d,4.55d,4.50d,4.45d,4.4d)
$legacyCapital = @(243d,259d,179d,218d,241d,247d,241d,247d,250d,254d)
$eagleCapital = @(244d,235d,143d,177d,188d,197d,189d,190d,194d,197d)
$henryShape = @(2.93d,4.20d,1.428d,2.70d,3.40d,3.77d,3.55d,3.41d,3.53d,3.60d)
$wtiShape = @(79d,75d,60d,67d,71d,75d,73d,73d,74d,75d)
$merchantShape = @(33d,47d,20.0d,30d,37d,42d,40d,37d,39d,39.8d)
$fullMW = @(0d,120d,360d,1050d,1500d,1600d,1600d,1600d,1600d,1600d)
$smallMW = @(0d,90d,320d,450d,560d,650d,650d,650d,650d,650d)
$fullBuild = @(390d,825d,900d,565d,145d,24d,18d,22d,24d,25d)
$smallBuild = @(295d,410d,270d,135d,105d,40d,10d,12d,14d,15d)
$merchantBuild = @(107d,49d,10d,4d,0d,0d,0d,0d,0d,0d)
$disposalProceeds = @(15d,60d,40d,0d,0d,0d,0d,0d,0d,0d)
$wholeTonnes = @(0.40d,0.51d,0.59d,0.65d,0.72d,0.77d,0.80d,0.83d,0.85d,0.86d)
$carbonCapital = @(33d,36d,32d,27d,26d,24d,23d,23d,24d,24d)
$powerCapex = @(15d,18d,22d,19d,18d,21d,18d,21d,22d,22d)
$carbonNetback = @(78d,78d,78d,78d,78d,78d,78d,68d,54d,40d)
$narrowBounds = [ordered]@{Gas=@(2.85d,4.85d); Oil=@(61d,90d); Basis=@(0.49d,1.02d); Ngl=@(0.23d,0.37d); Merchant=@(32d,53d)}
$testBounds = [ordered]@{
    Gas=@(2.85d,4.30d); Basis=@(0.49d,1.02d); Oil=@(61d,90d); Ngl=@(0.23d,0.37d)
    Gathering=@(0.68d,0.91d); UpCap=@(0.83d,1.20d); Merchant=@(32d,53d); Ppa=@(80d,174d)
    PwrCap=@(0.84d,1.30d); PwrUtil=@(0.66d,0.88d); Hedge=@(46d,153d)
    DealDebt=@(1350d,1800d); DealRate=@(0.077d,0.115d); Refi=@(-0.012d,0.022d)
    Credit=@(0.65d,1.12d); Carbon=@(0.62d,1.47d); Tax=@(0.21d,0.26d); Nol=@(55d,275d)
    Growth=@(0.01d,0.0275d); Escrow=@(0d,200d)
}

function Get-ProductionCohorts([decimal[]] $Volume, [decimal] $ExistingP1, [decimal] $LegacyRetention, [decimal] $NewRetention) {
    $existing = $ExistingP1
    $postValuation = 0d
    foreach ($annualPlan in $Volume) {
        $new = $annualPlan - $existing - $postValuation
        if ($new -lt 0d) { throw 'Development adds cannot be negative.' }
        $postValuation += $new
        [pscustomobject]@{Volume=$existing+$postValuation; Existing=$existing; New=$new}
        $existing *= $LegacyRetention
        $postValuation *= $NewRetention
    }
}

$barnettCohorts = @(Get-ProductionCohorts $barnett 235d 0.88d 0.80d)
$pennCohorts = @(Get-ProductionCohorts $penn 31d 0.85d 0.78d)
$eagleCohorts = @(Get-ProductionCohorts $eagleGas 25d 0.80d 0.70d)

function Get-Limited([decimal] $Value, [decimal] $Low, [decimal] $High) {
    if ($Value -lt $Low) { return $Low }
    if ($Value -gt $High) { return $High }
    return $Value
}

function Get-Discounted([decimal] $Cash, [decimal] $Rate, [int] $Period) {
    $denominator = 1d
    for ($y = 1; $y -le $Period; $y++) { $denominator *= (1d + $Rate) }
    return $Cash / $denominator
}

function Get-GasSettlement([int] $Period, [decimal] $Spot, [decimal] $PreviousSpot) {
    if ($Period -eq 0) {
        $fixed = 98.959d * (3.99d - $Spot) + 37.662d * ((Get-Limited $Spot 3.57d 4d) - $Spot)
        $options = 36.5d * (Get-Limited (3d - $Spot) 0d 3d) - 36.5d * (Get-Limited ($Spot - 5d) 0d 20d)
        return ($fixed + $options) * 0.9589041095890410958904109589d + 5d - 10d
    }
    if ($Period -eq 1) { return 104.095d * (3.78d - $Spot) * 0.959d + 98.959d * (3.99d - 2.93d) * 0.041d }
    if ($Period -eq 2) { return 35.588d * (3.60d - $Spot) * 0.959d + 104.095d * (3.78d - $PreviousSpot) * 0.041d }
    if ($Period -eq 3) { return 35.588d * (3.60d - $PreviousSpot) * 0.041d }
    return 0d
}

function Get-Case([string] $Id, [hashtable] $InputSet, [decimal] $Rate, [bool] $FreezeBorrow = $false, [bool] $HoldRatios = $false) {
    if ($Id -eq 'E') {
        # Distressed value at resolution. Legacy assets at stressed value; guarantor claims and other costs are senior.
        $waterfall = (725d + 930d + 105d + 75d + 180d) - ($openingDebt + 115d + 150d + 65d)
        return [pscustomobject]@{ID=$Id; Rows=@(); Value=0d; Raw=(Get-Discounted $waterfall $Rate 3) / $shares; DistressedResidual=$waterfall}
    }
    $case = $cases[$Id]
    $deal = [int] $case.Deal
    $hasProject = $case.Project -ne 'None'
    $newCompanyDebt = $openingDebt - $openingPowerDebt
    $powerDebt = $openingPowerDebt
    $dealDebt = 0d
    $fixed = $openingFixed
    $wc = $preOperatingNwc
    $aro = $openingAro
    $remainingEscrow = $escrowPaid
    $hedgeAR = $settledReceivable - $preCollection
    $nol = $InputSet.Nol
    $credits = 20d
    $interestCarry = 80d
    $nciCapital = $openingNci
    $commonEquity = $openingOperatingCash + $fixed + $wc + $remainingEscrow + $hedgeAR - $aro - $otherOperatingLiabs - $newCompanyDebt - $powerDebt - $nciCapital
    $pv = 0d
    $priorHenry = 0d
    $rows = [Collections.Generic.List[object]]::new()
    for ($p = 0; $p -lt 10; $p++) {
        $priceShift = $InputSet.Gas - 3.55d
        $henry = $henryShape[$p] + $priceShift
        if ($p -eq 0) { $henry = $henryShape[$p] }
        if ($p -eq 2) { $henry = ($henryShape[1] + $priceShift) * (2.19d / 6.45d) }
        $basis = $InputSet.Basis
        if ($p -eq 2) { $basis *= 0.72d }
        $wti = $wtiShape[$p] + ($InputSet.Oil - 74d)
        if ($p -eq 0) { $wti = $wtiShape[0] }
        $oilRealized = $wti - 3d
        $nglRealized = $wti * $InputSet.Ngl
        $gasBarnett = $barnettCohorts[$p].Volume
        $gasPenn = $pennCohorts[$p].Volume
        $gasEagle = $eagleCohorts[$p].Volume * $deal
        $ngl = $barnettNgl[$p] + $eagleNgl[$p] * $deal
        $oil = $barnettOil[$p] + $eagleOil[$p] * $deal
        $legacyVolume = $gasBarnett + $gasPenn + 6d * ($barnettNgl[$p] + $barnettOil[$p])
        $eagleVolume = $gasEagle + 6d * ($eagleNgl[$p] + $eagleOil[$p]) * $deal
        $gasSales = $gasBarnett * (Get-Limited ($henry - $basis) 0d 30d) + $gasPenn * (Get-Limited ($henry - $basis - 0.65d) 0d 30d) + $gasEagle * (Get-Limited ($henry - $InputSet.EagleBasis) 0d 30d)
        $liquidSales = $barnettOil[$p] * $oilRealized + $barnettNgl[$p] * $nglRealized + $deal * ($eagleOil[$p] * ($wti - $InputSet.EagleOilDiscount) + $eagleNgl[$p] * $wti * ($InputSet.Ngl + $InputSet.NglEaglePremium))
        $inflation = (Get-Discounted 1d 0.018d $p)
        $costFactor = 1d / $inflation
        $mid = (23d + 0.06d * ($legacyVolume - 370d) + 3d * $deal) * $costFactor
        $gasHedge = Get-GasSettlement $p $henry $priorHenry
        $priorHenry = $henry
        $upRevenue = $gasSales + $liquidSales + $mid + $gasHedge
        $upCost = $legacyVolume * (0.54d + $InputSet.Gathering) * $costFactor + $eagleVolume * (0.46d + 0.43d) * $costFactor + 0.057d * ($gasSales + $liquidSales) + (81d + 13d * $deal) * $costFactor
        $upDda = ($legacyVolume * (0.50d + 0.011d * $p) + $eagleVolume * (0.90d + 0.012d * $p))
        $upCap = ($legacyCapital[$p] + $eagleCapital[$p] * $deal) * $InputSet.UpCap
        if ($p -eq 0) { $upCap = ($remainingQ4Capex - 53d + 231d + $eagleCapital[$p] * $deal) * $InputSet.UpCap }

        $builtMW = 0d
        $projectSpend = $merchantBuild[$p]
        $salvage = $disposalProceeds[$p]
        if ($hasProject) {
            $salvage = 0d
            if ($case.Project -eq 'Full') { $builtMW = $fullMW[$p]; $projectSpend = $fullBuild[$p] }
            else { $builtMW = $smallMW[$p]; $projectSpend = $smallBuild[$p] }
            if ($p -lt 6) { $projectSpend *= $InputSet.PwrCap }
        }
        $newTWh = $builtMW * 0.008760d * $InputSet.PwrUtil
        $legacyTWh = $case.PowerLegacy[$p]
        $pwrPrice = $merchantShape[$p] + ($InputSet.Merchant - 39d)
        if ($p -eq 0) { $pwrPrice = $merchantShape[0] }
        if ($p -eq 2) { $pwrPrice = (47d + $InputSet.Merchant - 39d) * 31.91d / 74.92d }
        $fuelPrice = Get-Limited ($henry + 0.03d) 0.40d 20d
        $retailTWh = 2.19d + 0.06d * $p
        $internalSupply = (54d + 1.6d * $p) * $costFactor
        $retailNetBill = $retailTWh * 57.25d * $costFactor - $internalSupply
        $retailCost = $retailTWh * 52d * $costFactor - $internalSupply
        $powerHedge = 0d
        if ($p -eq 0) { $powerHedge = $InputSet.Hedge }
        if ($p -eq 1) { $powerHedge = 35d }
        if ($p -eq 2) { $powerHedge = 40d }
        if ($p -eq 3) { $powerHedge = 10d }
        $powerCore = $legacyTWh * $pwrPrice + $retailNetBill + $newTWh * (6.8d * $fuelPrice + 5d * $costFactor) + $builtMW / 1000d * $InputSet.Ppa * $costFactor
        $powerRevenue = $powerCore + $powerHedge
        $powerCost = $legacyTWh * (7.15d * $fuelPrice + 2.7d * $costFactor) + (79d + $InputSet.PowerAdmin) * $costFactor + $retailCost + $newTWh * (6.8d * $fuelPrice + 3.5d * $costFactor) + $builtMW / 1000d * 31d * $costFactor
        $powerDda = 38d + 0.047d * $builtMW
        $powerCap = $powerCapex[$p] + $projectSpend
        $captured = $wholeTonnes[$p] * $InputSet.Carbon
        if ($hasProject -and $p -gt 2) { $captured += 0.12d * $InputSet.Carbon }
        $cashPerTonne = 78d
        if ($InputSet.CarbonFade) { $cashPerTonne = $carbonNetback[$p] }
        $carbonRevenue = $captured * $cashPerTonne * $costFactor
        $carbonCost = ($captured * 31d + 9d) * $costFactor
        $ccDda = 9d + 12d * $captured
        $ccCap = $carbonCapital[$p] * $InputSet.Carbon
        if ($p -eq 0) { $ccCap = (6d + 27d) * $InputSet.Carbon }
        $taxFreeCarbon = $captured * (Get-Limited ($cashPerTonne - 40d) 0d 78d) * $costFactor
        if (!$InputSet.CarbonFade) { $taxFreeCarbon = $carbonRevenue }
        $sbc = 20d * $costFactor + 4d * $deal
        $corp = 42d * $costFactor + $sbc
        $core = $gasSales + $liquidSales + $powerCore
        $revenue = $upRevenue + $powerRevenue + $carbonRevenue
        $ebit = $upRevenue - $upCost - $upDda + $powerRevenue - $powerCost - $powerDda + $carbonRevenue - $carbonCost - $ccDda - $corp
        $dda = $upDda + $powerDda + $ccDda
        $capex = $upCap + $powerCap + $ccCap

        # Ring-fenced cash is kept as operating liquidity. Receivables and payables scale independently.
        $operatingReceivables = 0.083d * $revenue + 18d * $costFactor
        $operatingPayables = 0.135d * ($upCost + $powerCost + $carbonCost + $corp) + 86d * $costFactor
        $newWc = $operatingReceivables - $operatingPayables
        if ($HoldRatios -and $p -ge 6) {
            $reference = $rows[5]
            $ebit = $revenue * $reference.Ebit / $reference.Revenue
            $capex = $revenue * $reference.Capex / $reference.Revenue
            $dda = $revenue * $reference.DDA / $reference.Revenue
            $newWc = $revenue * $reference.WC / $reference.Revenue
            $operatingPayables = $operatingReceivables - $newWc
        }
        $wcInvest = $newWc - $wc
        $plugging = (8d + 3d * $deal + 0.3d * $p) * $costFactor
        $purchase = 0d
        $dealFee = 0d
        $escrowUse = 0d
        $settledCollection = 0d
        $dealDraw = 0d
        if ($p -eq 0) {
            $escrowUse = $remainingEscrow
            $settledCollection = $hedgeAR
            if ($case.Deal) {
                $purchase = $InputSet.DealPrice
                $dealFee = 35d
                if (!$FreezeBorrow) { $dealDraw = $InputSet.DealDebt }
            } else { $dealFee = 12d }
        }
        if ($p -eq 2) { $dealFee = $InputSet.RefiFee }
        $closingCash = $purchase - $escrowUse * $deal
        $escrowRefund = 0d
        if (!$case.Deal -and $p -eq 0) { $escrowRefund = $InputSet.Escrow }
        $escrowLoss = $escrowUse * (1 - $deal) - $escrowRefund
        $other = $plugging + $closingCash + $dealFee - $escrowRefund - $salvage - $settledCollection

        # Opening principal bears annual interest. The closing tranche bears interest for the fraction outstanding.
        $companyInterest = $newCompanyDebt * ($rates[$p] + $InputSet.Refi) + $dealDebt * $InputSet.DealRate + 0.8767123287671232876712328767d * $dealDraw * $InputSet.DealRate
        $powerInterest = $powerDebt * ($powerRates[$p] + $InputSet.Refi)
        $interest = $companyInterest + $powerInterest
        $pretax = $ebit - $interest
        $taxable = Get-Limited ($pretax - $taxFreeCarbon) 0d 10000d
        $taxProvision = $taxable * $InputSet.Tax
        $temporaryDeduction = 0d
        if ($p -lt 5) { $temporaryDeduction = @(52d,38d,12d,22d,12d)[$p] + $deal * @(50d,45d,15d,20d,12d)[$p] }
        $interestLimit = 0.30d * (Get-Limited ($ebit + $dda - $taxFreeCarbon) 0d 10000d)
        $disallowed = Get-Limited ($interest - $interestLimit) 0d $interest
        $deductCarry = Get-Limited ($interestLimit - $interest) 0d $interestCarry
        $interestCarry += $disallowed - $deductCarry
        $federalBeforeNol = $pretax - $taxFreeCarbon - $temporaryDeduction + $disallowed - $deductCarry
        $taxBase = Get-Limited $federalBeforeNol 0d 10000d
        $nolUse = Get-Limited ($taxBase * 0.8d) 0d $nol
        $nol = $nol - $nolUse
        if ($federalBeforeNol -lt 0d) { $nol += -$federalBeforeNol }
        $creditUse = Get-Limited (($taxBase - $nolUse) * $federal) 0d (Get-Limited $credits 0d 4d)
        $credits -= $creditUse
        $cashTax = (Get-Limited ($taxBase - $nolUse) 0d 10000d) * ($InputSet.Tax - $state) - $creditUse + (Get-Limited ($pretax - $taxFreeCarbon - $temporaryDeduction) 0d 10000d) * $state
        $partnerEarnings = 0.25d * ($powerRevenue - $powerCost - $powerDda - $powerInterest) * (1d - $InputSet.Tax) + 0.20d * ($carbonRevenue - $carbonCost - $ccDda)
        $normalizedNet = $pretax - $taxProvision - $partnerEarnings
        $ownerNet = $normalizedNet + $taxProvision - $cashTax

        $ongoingInvestment = $capex - $dda + $wcInvest + $plugging
        $powerInvestment = $powerCap - $powerDda + $wcInvest * 0.22d
        $carbonInvestment = $ccCap - $ccDda + $wcInvest * 0.04d
        $effectiveL = $leverage * $InputSet.Credit
        $powerBorrow = $effectiveL * $powerInvestment
        if (!$hasProject -and $p -lt 3) { $powerBorrow = $effectiveL * ($powerInvestment - $projectSpend) }
        $companyBorrow = $effectiveL * ($ongoingInvestment - $powerInvestment)
        if ($case.Deal -and $p -lt 4) { $companyBorrow = Get-Limited $companyBorrow (-150d) 80d }
        if ($FreezeBorrow) { $powerBorrow = 0d; $companyBorrow = 0d; $effectiveL = 0d }
        $powerBorrow = Get-Limited $powerBorrow (-$powerDebt) 2000d
        $companyBorrow = Get-Limited $companyBorrow (-$newCompanyDebt) 2000d
        $allBorrow = $companyBorrow + $powerBorrow + $dealDraw
        $nciFunding = 0.25d * ($powerInvestment - $powerBorrow - $salvage) + 0.20d * $carbonInvestment
        $ownerCash = $ownerNet + $dda - $capex - $wcInvest - $other + $allBorrow + $nciFunding
        $pvCash = Get-Discounted $ownerCash $Rate ($p + 1)
        $pv += $pvCash

        # Consolidated analytical balance sheet. Economic cash tax and SBC-as-cash treatment are consistent with FCFE.
        $acquiredAro = 0d
        if ($p -eq 0 -and $case.Deal) { $acquiredAro = 22.228d }
        $aroAdd = 9d * $costFactor + $acquiredAro
        $aro += $aroAdd - $plugging
        $fixed += $capex - $dda + $purchase - $salvage + $aroAdd
        $wc = $newWc
        $hedgeAR -= $settledCollection
        $remainingEscrow -= $escrowUse
        $dealDebt += $dealDraw
        $newCompanyDebt += $companyBorrow
        $powerDebt += $powerBorrow
        # The partner receives its allocated earnings and funds its share of net investment.
        $nciCapital += $nciFunding
        $commonEquity += $ownerNet - $dealFee - $escrowLoss - $ownerCash
        $assets = $openingOperatingCash + $operatingReceivables + $fixed + $remainingEscrow + $hedgeAR
        $liabs = $operatingPayables + $aro + $otherOperatingLiabs + $newCompanyDebt + $powerDebt + $dealDebt
        $gap = $assets - ($liabs + $commonEquity + $nciCapital)
        if ($gap -lt -0.00001d -or $gap -gt 0.00001d) { throw "Balance check failed, $Id period $($p+1) gap $gap" }
        $rows.Add([pscustomobject] @{
            ID=$Id; P=($p+1); Henry=$henry; WTI=$wti; GasBcfe=($legacyVolume+$eagleVolume); Gas=($gasBarnett+$gasPenn+$gasEagle)
            PDPGas=$barnettCohorts[$p].Existing+$pennCohorts[$p].Existing+$eagleCohorts[$p].Existing*$deal
            NewCohortGas=$barnettCohorts[$p].New+$pennCohorts[$p].New+$eagleCohorts[$p].New*$deal
            NGL=$ngl; Oil=$oil; GasSales=$gasSales; Liquids=$liquidSales; Phys=$core; Up=$upRevenue; UpCost=$upCost; Mid=$mid; GasHedge=$gasHedge
            Power=$powerRevenue; PowerCore=$powerCore; PowerCost=$powerCost; PowerHedge=$powerHedge; LegacyTWh=$legacyTWh; NewMW=$builtMW; NewTWh=$newTWh
            CC=$carbonRevenue; TaxFreeCarbon=$taxFreeCarbon; CCcost=$carbonCost; Tonnes=$captured; Corp=$corp; SBC=$sbc; Revenue=$revenue; Ebit=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Provision=$taxProvision; CashTax=$cashTax; NCI=$partnerEarnings; NI=$normalizedNet; OwnerNI=$ownerNet
            DDA=$dda; UpCap=$upCap; PwrCap=$powerCap; CarbonCap=$ccCap; Capex=$capex; WCInv=$wcInvest; Other=$other; Borrow=$allBorrow
            PartnerFunding=$nciFunding; OwnerCF=$ownerCash; PV=$pvCash; ClosingDebt=($newCompanyDebt+$powerDebt+$dealDebt)
            WC=$newWc; AR=$operatingReceivables; AP=$operatingPayables; Fixed=$fixed; Cash=$openingOperatingCash; ARO=$aro
            Assets=$assets; Liabilities=$liabs; NciCapital=$nciCapital; CommonBook=$commonEquity; Gap=$gap; NOL=$nol
        })
    }
    $last = $rows[9]
    $growth = $InputSet.Growth
    $terminalRevenue = $last.Revenue * (1d + $growth)
    $terminalEbit = $last.Ebit * (1d + $growth)
    $terminalInterest = $newCompanyDebt * ($rates[9] + $InputSet.Refi) + $dealDebt * $InputSet.DealRate + $powerDebt * ($powerRates[9] + $InputSet.Refi)
    $terminalNci = $last.NCI * (1d + $growth)
    $terminalAti = $terminalEbit + ($last.DDA - $last.TaxFreeCarbon) * (1d + $growth)
    $terminalDisallowed = Get-Limited ($terminalInterest - 0.30d * $terminalAti) 0d $terminalInterest
    $terminalTaxBase = $terminalEbit - $terminalInterest - $last.TaxFreeCarbon * (1d + $growth)
    $terminalTax = (Get-Limited ($terminalTaxBase + $terminalDisallowed) 0d 10000d) * ($InputSet.Tax - $state) + (Get-Limited $terminalTaxBase 0d 10000d) * $state
    $terminalNI = $terminalEbit - $terminalInterest - $terminalTax - $terminalNci
    $partnerOperatingProfit = ($last.NCI + $powerDebt * ($powerRates[9] + $InputSet.Refi) * 0.25d * (1d - $InputSet.Tax)) * (1d + $growth)
    $terminalNopat = $terminalEbit * (1d - $InputSet.Tax) + $last.TaxFreeCarbon * (1d + $growth) * $InputSet.Tax - $partnerOperatingProfit
    $rNew = $Rate
    $terminalInvestment = $growth / $rNew * $terminalNopat
    $terminalL = $leverage
    if ($FreezeBorrow) { $terminalL = 0d }
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalL * $terminalInvestment
    $terminalValue = $terminalOwner / ($Rate - $growth)
    $pvTerminal = Get-Discounted $terminalValue $Rate 10
    $raw = ($pv + $pvTerminal + $excess) / $shares
    return [pscustomobject]@{ID=$Id; Rows=$rows; Value=[math]::Max($raw,0d); Raw=$raw; Explicit=$pv; TermPV=$pvTerminal; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; NOPAT=$terminalNopat; TerminalNet=$terminalNI; TerminalInv=$terminalInvestment; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; R=$rNew; Reinvest=$growth/$rNew}
}

function Get-Weighted([hashtable] $Set) {
    $weighted = 0d
    foreach ($key in $cases.Keys) { $weighted += (Get-Case $key $Set $discount).Value * $cases[$key].P }
    return $weighted
}

if ((Get-Discounted 121d 0.10d 2) -ne 100d -or (Get-Discounted 100d 0d 2) -ne 100d) { throw 'Known DCF calculation failed.' }
if (($cases.A.P + $cases.B.P + $cases.C.P + $cases.D.P + $cases.E.P) -ne 1d) { throw 'Probabilities must sum to one.' }

if ($Mode -in @('Screen','Initial','All')) {
    $rangeResults = foreach ($key in $testBounds.Keys) {
        $low = $initialSettings.Clone()
        $high = $initialSettings.Clone()
        $low[$key],$high[$key] = $testBounds[$key]
        $lowPrice = Get-Weighted $low
        $highPrice = Get-Weighted $high
        [pscustomobject]@{Key=$key; Low=$low[$key]; High=$high[$key]; LowValue=$lowPrice; HighValue=$highPrice; Move=[math]::Abs([decimal]($highPrice-$lowPrice))}
    }
    $rangeResults | Sort-Object Move -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation
    $rangeResults | Sort-Object Move -Descending | Format-Table -AutoSize
    'Pre-research weighted: {0:F4}' -f (Get-Weighted $initialSettings)
}

if ($Mode -in @('Report','All')) {
    $base = foreach ($key in $cases.Keys) { Get-Case $key $settings $discount }
    $printable = foreach ($result in $base) {
        $key = $result.ID
        if ($result.Rows.Count -gt 0) { $result.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$key.csv") -NoTypeInformation }
        [pscustomobject]@{
            ID=$key; Probability=$cases[$key].P; Value=$result.Value; Raw=$result.Raw; Explicit=$result.Explicit; TermPV=$result.TermPV
            TermRevenue=$result.TerminalRevenue; TermEBIT=$result.TerminalEBIT; TermInterest=$result.TerminalInterest; NOPAT=$result.NOPAT; TermNI=$result.TerminalNet; TermInv=$result.TerminalInv; TermOwner=$result.TerminalOwner; TV=$result.TerminalValue; R=$result.R; Reinvest=$result.Reinvest
            Minus=(Get-Case $key $settings ($discount-0.01d)).Value; Plus=(Get-Case $key $settings ($discount+0.01d)).Value
            NoBorrow=(Get-Case $key $settings $discount $true).Value; PreFade=(Get-Case $key $settings $discount $false $true).Value
        }
    }
    $printable | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $checkedRanges = foreach ($key in $narrowBounds.Keys) {
        $low = $settings.Clone()
        $high = $settings.Clone()
        $low[$key],$high[$key] = $narrowBounds[$key]
        [pscustomobject]@{Key=$key; Base=$settings[$key]; Low=$low[$key]; High=$high[$key]; LowValue=(Get-Weighted $low); HighValue=(Get-Weighted $high)}
    }
    $checkedRanges | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-values.csv') -NoTypeInformation
    'r {0}, opening debt {1:F3}, latest invested capital {2:F3}, L {3:P4}, excess {4:F3}, opening JV cash {5:F3}' -f $discount,$openingDebt,$latestIC,$leverage,$excess,$openingJvCash
    $printable | Select-Object ID,Probability,Value,Raw,Explicit,TermPV,Minus,Plus,NoBorrow,PreFade | Format-Table -AutoSize
    'Final probability-weighted price {0:F5}' -f (Get-Weighted $settings)
}
