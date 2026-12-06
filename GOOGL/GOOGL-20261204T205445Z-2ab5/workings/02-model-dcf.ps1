param(
    [string] $Override = '',
    [decimal] $Value = 0,
    [switch] $ExportSchedules,
    [switch] $SkipRanges
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Sum-Decimal($Values) {
    [decimal] $total = 0
    foreach ($item in $Values) { $total += $item }
    $total
}

function Mix([decimal] $Start, [decimal] $End, [decimal] $Weight) {
    $Start + ($End - $Start) * $Weight
}

function Get-Factor([decimal] $Rate, [int] $Periods) {
    [decimal] $factor = 1
    for ($j = 0; $j -lt $Periods; $j++) { $factor *= 1 + $Rate }
    $factor
}

if ((Get-Factor 0.10 2) -ne [decimal] 1.21) { throw 'Discount-factor check failed.' }
if ((Sum-Decimal @($paths.Values | ForEach-Object { $_.P })) -ne 1) { throw 'Probabilities must sum to one.' }
if ($Override) {
    if (-not $drivers.Contains($Override)) { throw "Unknown assumption $Override" }
    $drivers[$Override] = $Value
}

function Get-CapitalState($Driver, [decimal] $Rate) {
    $q4CashCapex = $capexFY26 - $ytdCapexFY26
    # Finance lease additions are in the PP&E roll and the related lease funding is in debt.
    $bridgeLiquid = ($q4CashFromOps - $q4CashCapex - [decimal]5.5 - [decimal]0.75) * $preValStub
    $bridgeLiquid += $bridgeDebtCash - $bridgePreferredDividend + $bridgeOtherCash - $bridgeTaxesAndBrokerSettlements
    $bridgeReserve = ($legacyTaxAndFines + $brokerPayable) - $bridgeTaxesAndBrokerSettlements
    $convertibleCashReserve = [decimal] 0
    $excess = $publishedCashAndDebtSecurities + $bridgeLiquid - $cashFloor
    $excess += $publishedEquities - $restrictedPublic
    $excess += ($restrictedPublic * [decimal]0.85 + $publishedPrivate - $investmentDeferredTax) * $Driver.PortfolioRecovery
    $excess += $gfiberNetRecovery - $bridgeReserve - $capitalPayable - $minorityClaim - [decimal]8 - $convertibleCashReserve

    $initialReceivables = [decimal]72.784
    $initialInventory = [decimal]13.308
    $initialPrepaids = [decimal]23.475 - $gfiberAssets
    $initialPayables = [decimal]21.975
    $initialAccruals = [decimal]17.729 + [decimal]11.051 + [decimal]27.761
    $initialDeferred = [decimal]12.6
    $opLeaseAssets = [decimal]20.273
    $opLeaseLiabilities = [decimal]20.508
    $otherOperatingNet = [decimal]31.925 + [decimal]1.458 - ([decimal]9.293 - [decimal]2.652 - [decimal]3.171)
    $goodwill = [decimal]58.117
    $intangibles = [decimal]8.817
    $cip = [decimal]145.270
    $inService = [decimal]372.827 - $cip
    $equipment = $inService * [decimal]0.60
    $properties = $inService - $equipment
    $opWC = $initialReceivables + $initialInventory + $initialPrepaids - $initialPayables - $initialAccruals - $initialDeferred
    $capital = $cashFloor + $opWC + $cip + $equipment + $properties + $intangibles + $goodwill + $otherOperatingNet + $opLeaseAssets - $opLeaseLiabilities
    $leverage = ($fundedDebt + $financeLeaseDebt) / $capital
    $debt = $fundedDebt + $novNotePrincipal + $waymoNewDebt + $financeLeaseDebt + $openingFinanceBuy - $openingFinanceRepay

    $openingAdditions = $q4CapexAdditions * $preValStub
    $equipStarts = [decimal]42 * $preValStub
    $propertyStarts = [decimal]18 * $preValStub
    $amort = [decimal]0.37 * $preValStub
    $equipment += $equipStarts - ([decimal]0.84 * $q4DA * $preValStub)
    $properties += $propertyStarts - ([decimal]0.16 * $q4DA * $preValStub)
    $cip += $openingAdditions - $equipStarts - $propertyStarts
    $intangibles -= $amort
    $initialInventory += $q4WCChange * $preValStub
    $opWC += $q4WCChange * $preValStub
    $baseSales = Sum-Decimal ($q4SourcedRevenueYtd + $q4Revenue)
    $openingCapital = $cashFloor + $opWC + $cip + $equipment + $properties + $intangibles + $goodwill + $otherOperatingNet + $opLeaseAssets - $opLeaseLiabilities
    [pscustomobject]@{
        Excess=$excess; L=$leverage; SeptemberCapital=$capital; SeptemberWC=($opWC-$q4WCChange*$preValStub)
        BridgeLiquid=$bridgeLiquid; Debt=$debt; Equity=$openingCapital-$debt; BaseSales=$baseSales
        Receivables=$initialReceivables; Inventory=$initialInventory; Prepaids=$initialPrepaids
        Payables=$initialPayables; Accruals=$initialAccruals; Deferred=$initialDeferred; WC=$opWC
        CIP=$cip; Equipment=$equipment; Properties=$properties; Intangibles=$intangibles; Goodwill=$goodwill
        OtherNet=$otherOperatingNet; LeaseAssets=$opLeaseAssets; LeaseLiabilities=$opLeaseLiabilities; OpCash=$cashFloor
    }
}

function Get-Components($Path, [int] $Period, $Driver, $Previous) {
    $raw = @{}
    if ($Period -le 5) {
        $start = $p1Drivers
        $end = $p5Drivers
        $customStart = $Path.Y1
        $customEnd = $Path.Y5
        $progress = $earlyProgress[$Period-1]
    } else {
        $start = $p5Drivers
        $end = $p10Drivers
        $customStart = $Path.Y5
        $customEnd = $Path.Y10
        $progress = $laterProgress[[Math]::Min(5,$Period-5)]
    }

    foreach ($key in $keys) {
        $a = $start[$key]
        $b = $end[$key]
        if ($customStart -and $customStart.ContainsKey($key)) { $a = $customStart[$key] }
        if ($customEnd -and $customEnd.ContainsKey($key)) { $b = $customEnd[$key] }
        $values = [decimal[]]::new($a.Count)
        for ($j=0; $j -lt $a.Count; $j++) { $values[$j] = Mix $a[$j] $b[$j] $progress }
        $raw[$key] = $values
    }

    [decimal] $adVolumeFactor = 1
    [decimal] $adYieldFactor = 1
    if ($Period -eq 3) { $adVolumeFactor = [decimal]0.99; $adYieldFactor = [decimal]0.9848484848484848484848484848 }
    if ($Period -eq 4) { $adYieldFactor = [decimal]0.995 }
    $judgmentWeight = [decimal] [Math]::Min(1, $Period / [decimal]10)
    $session = $raw.Search[0] * $adVolumeFactor * (Mix 1 $Driver.SearchSessions $judgmentWeight)
    $search = $session * $raw.Search[1] * $raw.Search[2] * 1000 * $adYieldFactor * (Mix 1 $Driver.SearchYield $judgmentWeight)
    $yt = $raw.YouTube[0] * $raw.YouTube[1] * $raw.YouTube[2] * $adYieldFactor * $adVolumeFactor
    $network = $raw.Network[0] * $raw.Network[1] * $adYieldFactor * $adVolumeFactor
    $plans = $raw.Plans[0] * $raw.Plans[1] * 12 / 1000
    $play = $raw.Plans[2] * $raw.Plans[3]
    $devices = $raw.Plans[4] * $raw.Plans[5]
    $capacity = $raw.Cloud[0]
    $utilization = $raw.Cloud[1] * (Mix 1 $Driver.CloudUtilization $judgmentWeight)
    $hosted = $capacity * $utilization * $raw.Cloud[2] * [decimal]8.76 * (Mix 1 $Driver.CloudYield $judgmentWeight)
    $seats = $raw.Cloud[3] * $raw.Cloud[4] * 12 / 1000
    $hardware = $raw.Cloud[5] * $raw.Cloud[6]
    $trips = $raw.Other[0]
    $other = $trips * $raw.Other[1] / 1000 + $raw.Other[2]
    $impliedFY27 = [decimal[]] @($search,$yt,$network,($plans+$play+$devices),($hosted+$seats+$hardware),$other)
    $fy27Q4Share = [decimal[]] @(0.276,0.281,0.265,0.287,0.29,0.25)

    if ($Period -eq 1) {
        $quarterWeight = 1 - $preValStub
        $search = $search * (1 - $quarterWeight*$fy27Q4Share[0]) + $q4Revenue[0]*$quarterWeight
        $yt = $yt * (1 - $quarterWeight*$fy27Q4Share[1]) + $q4Revenue[1]*$quarterWeight
        $network = $network * (1 - $quarterWeight*$fy27Q4Share[2]) + $q4Revenue[2]*$quarterWeight
        $plansGroup = $plans + $play + $devices
        $plansFactor = 1 - $quarterWeight*$fy27Q4Share[3] + $q4Revenue[3]*$quarterWeight/$plansGroup
        $plans *= $plansFactor
        $play *= $plansFactor
        $devices *= $plansFactor
        $cloudGroup = $hosted + $seats + $hardware
        $cloudFactor = 1 - $quarterWeight*$fy27Q4Share[4] + $q4Revenue[4]*$quarterWeight/$cloudGroup
        $hosted *= $cloudFactor
        $seats *= $cloudFactor
        $hardware *= $cloudFactor
        $other = $other * (1 - $quarterWeight*$fy27Q4Share[5]) + $q4Revenue[5]*$quarterWeight
    }
    if ($Period -gt 10) {
        $cloudFactor = 1+$cloudBeyond10[$Period-11]
        $adsFactor = 1+$adBeyond10[$Period-11]
        $search = $Previous.Search * $adsFactor
        $session = $Previous.Sessions * (Mix $adsFactor ([decimal]1.025) ([decimal]0.5))
        $yt = $Previous.YouTube * $adsFactor
        $network = $Previous.Network * [decimal]1.02
        $plans = $Previous.Plans * $adsFactor
        $play = $Previous.Play * $adsFactor
        $devices = $Previous.Devices * $adsFactor
        $hosted = $Previous.Hosted * $cloudFactor
        $seats = $Previous.Seats * (Mix $cloudFactor $adsFactor ([decimal]0.65))
        $hardware = $Previous.Hardware * (Mix $cloudFactor $adsFactor ([decimal]0.35))
        $capacity = $Previous.Capacity * (Mix $cloudFactor 1 ([decimal]0.12))
        $trips = $Previous.Trips * $adsFactor
        $other = $Previous.Other * $adsFactor
    }
    [pscustomobject]@{
        Search=$search; YouTube=$yt; Network=$network; Plans=$plans; Play=$play; Devices=$devices
        Hosted=$hosted; Seats=$seats; Hardware=$hardware; Other=$other; Trips=$trips
        Sessions=$session; Capacity=$capacity; FY27Revenue=(Sum-Decimal $impliedFY27)
        FY27Segments=($impliedFY27 -join '/')
    }
}

function Get-AssetRoll($State, [decimal] $Capex, [decimal] $Decay, [decimal] $LicenseSpend, [decimal] $Writeoff) {
    $newEquipment = $State.CIP * [decimal]0.46 + $Capex * [decimal]0.53
    $newProperties = $State.CIP * [decimal]0.22 + $Capex * [decimal]0.13
    $equipmentD = ($State.Equipment + [decimal]0.36*$newEquipment) * $Decay
    $propertyD = ($State.Properties + [decimal]0.36*$newProperties) * [decimal]0.058
    $amort = $State.Intangibles * [decimal]0.135 + $LicenseSpend * [decimal]0.075
    [pscustomobject]@{
        Equipment = $State.Equipment + $newEquipment - $equipmentD - $Writeoff
        Properties = $State.Properties + $newProperties - $propertyD
        CIP = $State.CIP + $Capex - $newEquipment - $newProperties
        Intangibles = $State.Intangibles + $LicenseSpend - $amort
        DA = $equipmentD + $propertyD + $amort
    }
}

function Invoke-Case($Id, $Driver, [decimal] $Rate, [string] $Mode = 'Base') {
    $path = $paths[$Id]
    if ($Id -eq 'F') {
        $assets = Sum-Decimal $recoveryAssets
        $claims = Sum-Decimal $recoverySeniorClaims
        if ($recoveryPeriod -le 2) { $claims += $prefFace }
        $rawValue = ($assets - $claims) / (Get-Factor $Rate $recoveryPeriod) / $shares
        return [pscustomobject]@{Id=$Id;Name=$path.Name;P=$path.P;Value=[Math]::Max([decimal]0,$rawValue);Raw=$rawValue;Assets=$assets;Claims=$claims;Rows=@()}
    }
    $capital = Get-CapitalState $Driver $Rate
    $state = $capital
    $lastRevenue = $capital.BaseSales
    $previous = $null
    $constantRatios = $null
    $leverage = $capital.L
    if ($Mode -eq 'NoBorrow') { $leverage = 0 }
    $incrementalReturn = $treasuryYield + $equityPremium + $Driver.ReturnSpread * $path.RMult
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal] $pv = 0
    [decimal] $df = 1
    for ($period = 1; $period -le $path.N; $period++) {
        $comp = Get-Components $path $period $Driver $previous
        $services = $comp.Search + $comp.YouTube + $comp.Network + $comp.Plans + $comp.Play + $comp.Devices
        $cloud = $comp.Hosted + $comp.Seats + $comp.Hardware
        $rev = $services + $cloud + $comp.Other
        $mature = [decimal] [Math]::Min(1, ($period-1) / [decimal]9)
        $adTAC = $comp.Search * ($Driver.SearchTAC + $path.TACAdj*$mature) + $comp.Network*[decimal]0.68
        $searchDefense = $path.SearchSupport*$mature*$comp.Search
        $searchServing = $comp.Sessions * (Mix 3.4 3.9 $mature)
        $serviceCash = $adTAC + $searchDefense + $searchServing
        $serviceCash += $comp.Search*(Mix 0.235 0.219 $mature) + $comp.YouTube*[decimal]0.67 + $comp.Network*[decimal]0.12
        $serviceCash += $comp.Plans*[decimal]0.54 + $comp.Play*[decimal]0.25 + $comp.Devices*[decimal]0.84
        $cloudCapacityCost = $comp.Capacity * ($Driver.CloudCost + $path.CloudAdj*$mature)
        $cloudCash = $cloudCapacityCost + $comp.Hosted*(Mix 0.410 0.380 $mature) + $comp.Seats*[decimal]0.46 + $comp.Hardware*[decimal]0.79
        $otherCash = $comp.Trips * (Mix 22 12.5 $mature) / 1000 + (Mix 8.3 7.2 $mature)
        $centralCash = 9 + $rev * (Mix $Driver.SharedAI ($Driver.SharedAI*[decimal]0.85) $mature)
        $gaapCashCosts = $serviceCash + $cloudCash + $otherCash + $centralCash
        $rateTax = Mix ([decimal]0.155 + ($Driver.Tax-[decimal]0.19)) $Driver.Tax ([decimal] [Math]::Min(1, ($period-1)/[decimal]4))
        $opCash = [Math]::Max($cashFloor, $rev*$operatingCashShare)
        $arDays = Mix 55 $Driver.ARDays $mature
        $ar = $rev * $arDays / 365
        $inventory = $comp.Devices*[decimal]0.16 + $comp.Hardware*[decimal]0.29 + $cloud*[decimal]0.04
        if ($period -le 3) { $inventory += (4-$period)*[decimal]2 }
        $prepaids = $rev*[decimal]0.034
        $payables = $rev*[decimal]0.048
        $accruals = $rev*[decimal]0.116
        $deferredRevenue = $comp.Hosted*(Mix 0.079 0.064 $mature) + ($comp.Seats+$comp.Plans)*[decimal]0.075
        $wc = $ar+$inventory+$prepaids-$payables-$accruals-$deferredRevenue
        $wcCash = $wc-$state.WC+$opCash-$state.OpCash
        $licenseSpend = $rev*[decimal]0.0025
        if ($period -eq 1) {
            $licenseSpend = $period1FY27IntangibleSpend + ([decimal]0.45-$period1FY27IntangibleSpend/[decimal]4)*(1-$preValStub)
        }
        $writeoff = [decimal]0
        if (($Id -eq 'E') -and ($period -eq 4)) { $writeoff = [decimal]15 }

        $ratioWeight = [decimal]0
        if ($period -le $path.Fade) {
            $capex = $path.Early[$period-1]
            $capex += ($Driver.EarlyCapex-[decimal]246) * (1 - [decimal] [Math]::Min(1,($period-1)/[decimal]5))
            if ($period -eq 1) {
                $annualCashCapex = $capex
                $capex += $period1FY27FinanceAdditions + ($q4CapexAdditions-$annualCashCapex*[decimal]0.26-$period1FY27FinanceAdditions/[decimal]4)*(1-$preValStub)
            }
        } else {
            $ratioWeight = ($period-$path.Fade) / [decimal]($path.N-$path.Fade)
            $capex = $constantRatios.Capex*$rev
        }

        $useFrozen = ($Mode -eq 'PreFade') -and ($period -gt $path.Fade)
        if ($useFrozen) {
            $capex = $constantRatios.Capex*$rev
            $targetWC = $constantRatios.WCRatio*$rev
            $inventory += $targetWC - $wc
            $wc = $targetWC
            $wcCash = $wc-$state.WC+$opCash-$state.OpCash
        } elseif ($ratioWeight -gt 0) {
            # Make the last explicit year use the same depreciation and reinvestment economics as the perpetuity.
            for ($iteration=0; $iteration -lt 12; $iteration++) {
                $trial = Get-AssetRoll $state $capex $Driver.ServerDecay $licenseSpend $writeoff
                $targetTaxEBIT = ($rev-$gaapCashCosts-$trial.DA) * (1-$rateTax)
                $targetWCChange = ($wc+$opCash) * $Driver.G / (1+$Driver.G)
                $target = $trial.DA-$targetWCChange-$licenseSpend+$Driver.G/$incrementalReturn*$targetTaxEBIT
                $capex = Mix ($constantRatios.Capex*$rev) ([Math]::Max([decimal]0,$target)) $ratioWeight
            }
        }

        $roll = Get-AssetRoll $state $capex $Driver.ServerDecay $licenseSpend $writeoff
        $da = $roll.DA
        $coreEBIT = $rev - $gaapCashCosts - $da
        if ($useFrozen) {
            $da = $constantRatios.DA*$rev
            # Allocate the D&A difference to equipment, keeping total capex fixed.
            $roll.Equipment += $roll.DA - $da
            $coreEBIT = $constantRatios.Margin*$rev
        }
        $cloudDAWeight = Mix 0.53 0.59 ([decimal] [Math]::Min(1,$cloud/$rev/[decimal]0.55))
        # In E, a larger portion of reusable equipment migrates to first-party inference.
        if ($Id -eq 'E') { $cloudDAWeight -= [decimal]0.13*$mature }
        $otherDAWeight = [decimal]0.02
        $centralDAWeight = [decimal]0.075
        $servicesEBIT = $services-$serviceCash-$da*(1-$cloudDAWeight-$otherDAWeight-$centralDAWeight)
        $cloudEBIT = $cloud-$cloudCash-$da*$cloudDAWeight
        $otherEBIT = $comp.Other-$otherCash-$da*$otherDAWeight
        $unallocated = $coreEBIT-$servicesEBIT-$cloudEBIT-$otherEBIT
        $premium = $path.Premium * $mature
        $interest = $state.Debt * ($Driver.DebtRate+$premium)
        $pretax = $coreEBIT-$interest
        $incomeTax = $pretax*$rateTax
        $preferred = [decimal]0
        if ($period -le 2) { $preferred = $prefFace*$preferredCoupon }
        if ($period -eq 3) { $preferred = $prefFace*$preferredCoupon*$prefPeriod3Fraction }
        $netIncome = $pretax-$incomeTax-$preferred
        $reinvestment = $capex-$da+$wcCash+$licenseSpend
        $newDebt = $leverage*$reinvestment
        $ownerCF = $netIncome-$reinvestment+$newDebt
        $closingDebt = $state.Debt+$newDebt
        $closingEquity = $state.Equity+$netIncome-$ownerCF-$writeoff

        $leaseAssets = $state.LeaseAssets*(Mix 1 ($rev/$lastRevenue) ([decimal]0.5))
        $leaseLiabilities = $leaseAssets + [decimal]0.235
        $assets = $opCash+$ar+$inventory+$prepaids+$leaseAssets+$roll.Equipment+$roll.Properties+$roll.CIP+$roll.Intangibles+$state.Goodwill+$state.OtherNet
        $opLiabilities = $payables+$accruals+$deferredRevenue+$leaseLiabilities
        $imbalance = $assets-$opLiabilities-$closingDebt-$closingEquity
        if ([Math]::Abs($imbalance) -gt [decimal]0.000001) { throw "Balance sheet out of balance for $Id period $period by $imbalance" }
        $df *= 1+$Rate
        $pv += $ownerCF/$df
        $row = [pscustomobject]@{
            Id=$Id; Period=$period; Date=($valuationDate.AddYears($period).ToString('yyyy-MM-dd'))
            Search=$comp.Search; YouTube=$comp.YouTube; Network=$comp.Network; PlansDevices=($comp.Plans+$comp.Play+$comp.Devices)
            Services=$services; Hosted=$comp.Hosted; Seats=$comp.Seats; TPU=$comp.Hardware; Cloud=$cloud; Other=$comp.Other
            Revenue=$rev; Growth=($rev/$lastRevenue-1); ServicesEBIT=$servicesEBIT;CloudEBIT=$cloudEBIT;OtherEBIT=$otherEBIT
            CentralEBIT=$unallocated; EBIT=$coreEBIT; Margin=$coreEBIT/$rev; NOPAT=$coreEBIT*(1-$rateTax)
            TAC=$adTAC; SearchServing=$searchServing; CloudCapacityCost=$cloudCapacityCost
            ServicesCashCost=$serviceCash; CloudCashCost=$cloudCash; OtherCashCost=$otherCash; CentralCashCost=$centralCash
            SBCIncluded=$rev*(Mix 0.064 0.046 $mature); OpeningDebt=$state.Debt; Interest=$interest; Taxes=$incomeTax; Preferred=$preferred
            NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$wcCash; OtherInvestment=$licenseSpend
            NetInvestment=$reinvestment; NetBorrowing=$newDebt; OwnerCF=$ownerCF; PV=$ownerCF/$df
            OperatingCash=$opCash; AR=$ar; Inventory=$inventory; Prepaids=$prepaids; TradePayables=$payables; OperatingAccruals=$accruals
            DeferredRevenue=$deferredRevenue; WorkingCapital=$wc; Equipment=$roll.Equipment; Sites=$roll.Properties; CIP=$roll.CIP
            Intangibles=$roll.Intangibles; Goodwill=$state.Goodwill; OtherOperatingAssetsNet=$state.OtherNet
            LeaseAssets=$leaseAssets; LeaseOpLiability=$leaseLiabilities; Assets=$assets; OperatingLiabilities=$opLiabilities
            Debt=$closingDebt; Equity=$closingEquity; BalanceCheck=$imbalance; Writeoff=$writeoff; FY27Revenue=$comp.FY27Revenue
            FY27Segments=$comp.FY27Segments
        }
        $rows.Add($row)
        if ($period -eq $path.Fade) {
            $constantRatios = @{Capex=$capex/$rev;DA=$da/$rev;Margin=$coreEBIT/$rev;WCRatio=$wc/$rev;OperatingCash=$opCash/$rev}
        }
        $state = [pscustomobject]@{
            Equipment=$roll.Equipment;Properties=$roll.Properties;CIP=$roll.CIP;Intangibles=$roll.Intangibles
            Goodwill=$state.Goodwill;OtherNet=$state.OtherNet;WC=$wc;OpCash=$opCash;Debt=$closingDebt;Equity=$closingEquity
            LeaseAssets=$leaseAssets;LeaseLiabilities=$leaseLiabilities
        }
        $lastRevenue = $rev
        $previous = $comp
    }
    $end = $rows[$rows.Count-1]
    $termRevenue = $end.Revenue*(1+$Driver.G)
    $termEBIT = $termRevenue*$end.Margin
    $termNOPAT = $termEBIT*(1-$Driver.Tax)
    $termInterest = $end.Debt*($Driver.DebtRate+$path.Premium)
    $termIncome = ($termEBIT-$termInterest)*(1-$Driver.Tax)
    $termInvestment = $Driver.G/$incrementalReturn*$termNOPAT
    if ($Mode -eq 'PreFade') {
        $termWorkingCapital = ($constantRatios.WCRatio + $constantRatios.OperatingCash)*($termRevenue-$end.Revenue)
        $termInvestment = ($constantRatios.Capex-$constantRatios.DA+$end.OtherInvestment/$end.Revenue)*$termRevenue+$termWorkingCapital
    }
    $termBorrowing = $leverage*$termInvestment
    $termCF = $termIncome-$termInvestment+$termBorrowing
    $tv = $termCF/($Rate-$Driver.G)
    $rawValue = ($pv+$tv/$df+$capital.Excess)/$shares
    [pscustomobject]@{
        Id=$Id; Name=$path.Name; P=$path.P; Value=[Math]::Max([decimal]0,$rawValue); Raw=$rawValue; Rows=$rows
        PVYears=$pv; PVTV=$tv/$df; TV=$tv; Excess=$capital.Excess; TermRevenue=$termRevenue; TermEBIT=$termEBIT
        TermNOPAT=$termNOPAT; TermInterest=$termInterest; TermIncome=$termIncome; TermInvestment=$termInvestment
        TermBorrowing=$termBorrowing; TermCF=$termCF; R=$incrementalReturn; ReinvestShare=$Driver.G/$incrementalReturn
        PreFade=$path.Fade; Tax=$Driver.Tax; EndMargin=$end.Margin; EndGrowth=$end.Growth; EndCapexRatio=$end.Capex/$end.Revenue
    }
}

function Get-Weighted($Driver, [decimal] $Rate) {
    $total = [decimal]0
    foreach ($id in $paths.Keys) {
        $item = Invoke-Case $id $Driver $Rate
        $total += $item.Value*$item.P
    }
    $total
}

$rate = $treasuryYield + $equityPremium
if ($rate - [decimal]0.01 -le $drivers.G) { throw 'Discount rate must exceed growth under all discount sensitivities.' }
$opening = Get-CapitalState $drivers $rate
"r=$rate treasury=$treasuryYield ERP=$equityPremium g=$($drivers.G) shares=$shares excess=$($opening.Excess) L=$($opening.L) SeptemberIC=$($opening.SeptemberCapital)"
"Opening debt=$($opening.Debt) opening equity=$($opening.Equity) opening WC=$($opening.WC) liquid bridge=$($opening.BridgeLiquid) FY26E sales=$($opening.BaseSales)"
$results = @(
    foreach ($id in $paths.Keys) { Invoke-Case $id $drivers $rate }
)
$results | Select-Object Id,P,@{N='Value';E={'{0:F2}' -f $_.Value}},@{N='Unfloored';E={'{0:F2}' -f $_.Raw}},PVYears,PVTV,TermCF,R,EndMargin,EndGrowth | Format-Table -AutoSize
"Weighted equity value = {0:F4}" -f (Sum-Decimal @($results | ForEach-Object { $_.P*$_.Value }))
$sensitivities = @(
    foreach ($item in $results) {
        $id = $item.Id
        [pscustomobject]@{
            Id=$id
            Minus100=(Invoke-Case $id $drivers ($rate-[decimal]0.01)).Value
            Plus100=(Invoke-Case $id $drivers ($rate+[decimal]0.01)).Value
            NoBorrow=(Invoke-Case $id $drivers $rate 'NoBorrow').Value
            PreFade=(Invoke-Case $id $drivers $rate 'PreFade').Value
        }
    }
)
$sensitivities | Format-Table -AutoSize

if (-not $SkipRanges) {
    $rangeResults = @(
        foreach ($name in $ranges.Keys) {
            $low = $ranges[$name][0]
            $high = $ranges[$name][1]
            $original = $drivers[$name]
            $drivers[$name] = $low
            $lowValue = Get-Weighted $drivers $rate
            $drivers[$name] = $high
            $highValue = Get-Weighted $drivers $rate
            $drivers[$name] = $original
            [pscustomobject]@{Assumption=$name;Base=$original;Low=$low;High=$high;LowValue=$lowValue;HighValue=$highValue;Span=[Math]::Abs($highValue-$lowValue)}
        }
    ) | Sort-Object Span -Descending
    $rangeResults | Format-Table -AutoSize
}
if ($ExportSchedules) {
    foreach ($item in $results) {
        if ($item.Rows.Count) {
            $item.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($item.Id).csv") -NoTypeInformation
        }
    }
    $results | Select-Object * -ExcludeProperty Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    if (-not $SkipRanges) { $rangeResults | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation }
}
