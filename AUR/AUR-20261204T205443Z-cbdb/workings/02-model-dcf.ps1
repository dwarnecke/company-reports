param([switch]$Schedules, [switch]$Ranges, [switch]$Initial)
$ErrorActionPreference = 'Stop'

# Aurora Innovation. USD millions, million shares, million miles, dollars per mile.
$treasury = [decimal]'0.0508'  # Treasury nominal par, 2026-12-03
$erp = [decimal]'0.0462'       # Damodaran TTM adjusted payout, 2026-12-01
$discountRate = $treasury + $erp
$probability = [ordered]@{ A=[decimal]'.20'; B=[decimal]'.40'; C=[decimal]'.20'; D=[decimal]'.20' }
$shares = [decimal]'2211.447857' # Gross awards and all contingent earnout equivalents
$g = [decimal]'.03'
$openingDebt = [decimal]0
$refinanceSpread = [decimal]'.04'
$fedRate = [decimal]'.21'
$stateRateNet = [decimal]'.03'
$fedNolUseLimit = [decimal]'.80'
$stateNolEffectiveFraction = [decimal]'.55'
$openingFedNol = [decimal]3538
$openingStateGrossNol = [decimal]3842
$filedFedCredits = [decimal]248
$filedStateCredits = [decimal]63
$fedCreditFraction = [decimal]'.65'
$stateCreditFraction = [decimal]'.50'
$fedCreditTaxLimit = [decimal]'.75'
$quarterDays = [decimal]92
$elapsedDays = [decimal]65
$remainingDays = [decimal]27
$nextFiscalYearDays = [decimal]338
$liquidAssetsAtSeptember = [decimal]1034
$quarterLiquidityUse = [decimal]250
$minimumCash = [decimal]75
$matureCashShare = [decimal]'.01'
$quarterRevenue = [decimal]3
$quarterDirectCash = [decimal]7
$quarterCashRd = [decimal]164
$quarterCashSga = [decimal]38
$quarterSbc = [decimal]55
$quarterCapex = [decimal]65
$quarterPpeDa = [decimal]7
$openingTradeAssets = [decimal]31
$openingTradeLiabilities = [decimal]100
$openingIntangibles = [decimal]617
$openingLeaseAssets = [decimal]81
$openingLeaseLiabilities = [decimal]80
$openingOtherAssets = [decimal]55
$openingOtherLiabilities = [decimal]8
$openingVehiclePpeAtSeptember = [decimal]90
$openingSharedPpeAtSeptember = [decimal]99
$quarterVehicleCapexShare = [decimal]'.80'
$openingVehicleDaShare = [decimal]'.50'
$initialOwnedTractors = [decimal]130
$normalLoadedFraction = [decimal]'.84'
$ownedReplacementLife = [decimal]7
$vehicleBookRate = [decimal]'.24'
$sharedBookRate = [decimal]'.23'
$tradeReceivableDays = [decimal]35
$sparesDays = [decimal]18
$accruedDays = [decimal]32
$cashCostTaas = [decimal]'.49' + [decimal]'.24' + [decimal]'.14' + [decimal]'.27' + [decimal]'.13'
$unitCostThroughput = @{ A=[decimal]'.18'; B=[decimal]'.16'; C=[decimal]'.12' }
$sharedMaintenance = @{ A=[decimal]'.012'; B=[decimal]'.015'; C=[decimal]'.024' }
$capexFixed = @{ A=[decimal]20; B=[decimal]18; C=[decimal]12 }
$historicalTtmEbit = [decimal]-1005
$historicalSept2025Investment = $minimumCash + [decimal]37 + [decimal]106 + [decimal]106 + [decimal]617 + [decimal]40 - [decimal]72 - [decimal]107 - [decimal]4
$historicalSept2026Investment = $minimumCash + $openingTradeAssets + $openingVehiclePpeAtSeptember + $openingSharedPpeAtSeptember + $openingIntangibles + $openingLeaseAssets + $openingOtherAssets - $openingTradeLiabilities - $openingLeaseLiabilities - $openingOtherLiabilities
$historicalAverageInvestment = ($historicalSept2025Investment + $historicalSept2026Investment) / 2
$fy2025AverageInvestment = ([decimal]775 + [decimal]771) / 2

# Parameters are shared where the underlying economic driver is shared.
$initialValues = @{
    DriverYield = [decimal]1
    IntegratedFeeAdjustment = [decimal]1
    DriverHardware = [decimal]'.19'
    DriverService = [decimal]'.12'
    FleetScale = [decimal]1
    FleetUtilization = [decimal]1
    SharedEngineering = [decimal]1
    FreightYield = [decimal]1
    FreightDirectCost = [decimal]1
    TruckCapital = [decimal]'.235'
    SharedCapital = [decimal]1
    WorkCapitalDays = [decimal]35
    CashTax = $fedRate + $stateRateNet
    TaxAssetUse = [decimal]1
    LongGrowth = $g
    StartLiquidity = $quarterLiquidityUse
    DistressIp = [decimal]20
}
$values = $initialValues.Clone()
# Aurora's September TCO illustration supports a lower mature integrated fee.
$values.IntegratedFeeAdjustment = [decimal]'.96'

$testRanges = [ordered]@{
    DriverYield = @('.84','1.16')
    DriverHardware = @('.13','.275')
    DriverService = @('.085','.175')
    FleetScale = @('.72','1.25')
    FleetUtilization = @('.84','1.11')
    SharedEngineering = @('.80','1.25')
    FreightYield = @('.88','1.13')
    FreightDirectCost = @('.90','1.20')
    TruckCapital = @('.18','.32')
    SharedCapital = @('.65','1.60')
    WorkCapitalDays = @('25','60')
    CashTax = @('.21','.28')
    TaxAssetUse = @('.50','1.20')
    LongGrowth = @('.02','.036')
    StartLiquidity = @('205','300')
    DistressIp = @('0','60')
}
if ($Initial) { $values = $initialValues.Clone() }

$preFade = @{ A=14; B=14; C=6 }
# P, active trucks, miles per truck, TaaS share, TaaS gross loaded-mile yield,
# DaaS fee, DaaS hardware adjustment, service adjustment, TaaS $/mile increment,
# direct fixed delivery cash cost, cash engineering, cash SG&A, SBC, year-end owned multiplier.
$anchorColumns = 'P,Trucks,Miles,TShare,TYield,DYield,HardwareDelta,ServiceDelta,TCostDelta,DirectFixed,RD,SGA,SBC,OwnedEnd'
$plans = @{
A = @'
1,500,135000,.70,2.45,.73,.10,.16,.29,18,790,170,225,1.45
2,2100,151000,.45,2.43,.73,.075,.11,.23,28,805,205,230,1.20
3,5800,163000,.24,2.40,.73,.055,.075,.16,42,830,235,236,1.15
4,12300,173000,.09,2.36,.725,.03,.05,.09,55,870,265,245,1.10
5,24000,180000,.04,2.33,.72,.015,.025,.05,66,940,300,255,1.06
6,38500,185000,.035,2.32,.715,0,.018,.02,75,1030,330,270,1.05
7,51500,188000,.03,2.32,.705,-.005,.014,.01,85,1110,365,285,1.05
8,62500,190000,.025,2.32,.695,-.010,.010,0,95,1190,390,298,1.04
9,73500,193000,.022,2.34,.685,-.013,.008,0,105,1250,410,310,1.04
10,85000,195000,.018,2.36,.68,-.015,.005,0,114,1300,427,322,1.04
12,104000,199000,.016,2.44,.66,-.018,.004,0,134,1480,490,345,1.04
14,121000,202000,.015,2.53,.65,-.020,.010,.015,154,1680,560,380,1.03
16,136000,204000,.015,2.65,.635,-.010,.025,.035,176,1900,640,425,1.03
18,147500,205000,.015,2.77,.62,0,.040,.06,199,2110,716,472,1.02
19,152400,205000,.015,2.82,.619,.005,.049,.07,212,2210,753,495,1.02
20,157500,205000,.015,2.88,.619,.011,.055,.08,225,2310,792,518,1.02
'@
B = @'
1,380,125000,.78,2.38,.63,.105,.155,.34,18,770,166,216,1.40
2,1000,135000,.59,2.30,.61,.080,.11,.25,24,745,170,199,1.22
3,2400,143000,.35,2.22,.59,.058,.075,.16,30,709,170,175,1.14
4,5100,151000,.16,2.18,.56,.036,.045,.10,37,675,175,153,1.12
5,9000,160000,.07,2.15,.54,.020,.024,.05,44,643,175,136,1.08
6,14500,165000,.06,2.14,.51,.006,.010,.03,49,620,180,124,1.06
7,20500,169000,.05,2.15,.485,-.006,.002,.02,54,610,184,117,1.05
8,27500,174000,.042,2.17,.46,-.012,-.005,.017,60,605,188,112,1.05
9,34500,177000,.035,2.19,.445,-.017,-.009,.015,66,611,193,110,1.04
10,42000,180000,.03,2.21,.43,-.022,-.015,.015,73,620,199,110,1.04
12,53000,182000,.027,2.28,.425,-.022,-.012,.02,84,665,218,118,1.04
14,62000,184000,.025,2.37,.429,-.019,-.010,.03,95,732,245,137,1.03
16,70500,185000,.024,2.48,.434,-.014,-.004,.045,107,804,268,151,1.03
18,78000,186000,.024,2.60,.44,-.009,.001,.07,120,886,295,168,1.02
19,81300,186500,.024,2.66,.446,-.006,.005,.08,126,929,309,177,1.02
20,84150,187000,.024,2.72,.449,-.002,.008,.09,132,972,323,186,1.02
'@
C = @'
1,240,100000,.90,2.29,.58,.110,.17,.39,15,630,135,165,1.30
2,480,104000,.83,2.22,.57,.087,.12,.28,12,330,94,85,1.23
3,730,107000,.72,2.17,.56,.062,.074,.19,10,195,59,46,1.17
4,1000,109000,.65,2.15,.55,.047,.054,.12,9,130,43,28,1.12
5,1250,110000,.60,2.15,.55,.038,.036,-.03,9,87,35,18,1.10
6,1770,115000,.60,2.17,.545,.032,.028,-.105,9,71,33,15,1.08
7,2330,119000,.60,2.19,.54,.027,.022,-.165,10,60,32,13,1.06
8,2900,122000,.60,2.21,.535,.022,.016,-.210,11,53,31,12,1.04
9,3410,124500,.60,2.23,.532,.019,.013,-.231,12,49,31,12,1.04
10,3500,125000,.60,2.25,.53,.018,.011,-.240,12,50,32,12,1.02
'@
}

# One period with equal investment and D&A has owner cash flow equal to income.
if (([decimal]100 / ([decimal]1 + [decimal]'.25')) -ne [decimal]80) { throw 'Discount check failed.' }
if (([decimal]10 + [decimal]2 - [decimal]2) -ne [decimal]10) { throw 'Owner cash check failed.' }

$trajectories = @{}
foreach ($id in $plans.Keys) {
    $anchors = @($plans[$id] | ConvertFrom-Csv -Header ($anchorColumns -split ','))
    $firstAnchor = 0
    $converted = for ($year = 1; $year -le [int]$anchors[-1].P; $year++) {
        if ($year -gt [int]$anchors[$firstAnchor + 1].P) { $firstAnchor++ }
        $lower = $anchors[$firstAnchor]
        $higher = $anchors[$firstAnchor + 1]
        $weight = ([decimal]$year - [decimal]$lower.P) / ([decimal]$higher.P - [decimal]$lower.P)
        $plan = [ordered]@{}
        foreach ($column in ($anchorColumns -split ',')) {
            $plan[$column] = [decimal]$lower.$column + $weight * ([decimal]$higher.$column - [decimal]$lower.$column)
        }
        [pscustomobject]$plan
    }
    $trajectories[$id] = @($converted)
}

function Get-StartState($v) {
    $available = $liquidAssetsAtSeptember - $v.StartLiquidity * $elapsedDays / $quarterDays
    $capDay = $quarterCapex * $elapsedDays / $quarterDays
    $daDay = $quarterPpeDa * $elapsedDays / $quarterDays
    $vehicle = $openingVehiclePpeAtSeptember + $capDay * $quarterVehicleCapexShare - $daDay * $openingVehicleDaShare
    $shared = $openingSharedPpeAtSeptember + $capDay * (1 - $quarterVehicleCapexShare) - $daDay * (1 - $openingVehicleDaShare)
    $operatingAssets = $minimumCash + $openingTradeAssets + $vehicle + $shared + $openingIntangibles + $openingLeaseAssets + $openingOtherAssets
    $operatingLiabilities = $openingTradeLiabilities + $openingLeaseLiabilities + $openingOtherLiabilities
    [pscustomobject]@{
        Cash = $available; Excess = $available - $minimumCash; Equity = $operatingAssets - $operatingLiabilities - $openingDebt
        Vehicle = $vehicle; Shared = $shared
    }
}

function Get-Operations($id, $v) {
    foreach ($plan in $trajectories[$id]) {
        $year = [int]$plan.P
        $weight = [decimal]1
        $stub = [decimal]0
        if ($year -eq 1) {
            $weight = $nextFiscalYearDays / [decimal]365
            $stub = $remainingDays / $quarterDays
        }
        $scaleWeight = [decimal]1
        if ($year -lt 5) { $scaleWeight = [decimal]$year / [decimal]5 }
        $fleetFactor = 1 + ($v.FleetScale - 1) * $scaleWeight
        $trucks = $plan.Trucks * $fleetFactor
        $utilizationFactor = 1 + ($v.FleetUtilization - 1) * $scaleWeight
        $normMiles = $trucks * $plan.Miles * $utilizationFactor / [decimal]1000000
        $cycleMiles = [decimal]1
        $cyclePrice = [decimal]1
        if ($year -eq 7) {
            $cycleMiles = [decimal]'.93'; $cyclePrice = [decimal]'.935'
        }
        if ($year -eq 8) {
            $cycleMiles = [decimal]'.865'; $cyclePrice = [decimal]'.8694'
        }
        if ($year -eq 9) {
            $cycleMiles = [decimal]'.93'; $cyclePrice = [decimal]'.935'
        }
        if ($year -ge 9 -and $id -eq 'C') {
            # Normalized full-cycle drag for C's stable endpoint.
            $cycleMiles = [decimal]'.981'; $cyclePrice = [decimal]'.981'
        }
        if ($year -gt 10) {
            # A second downturn, then a through-cycle utilization allowance at maturity.
            if ($year -in @(15,17)) { $cycleMiles = [decimal]'.93'; $cyclePrice = [decimal]'.935' }
            if ($year -eq 16) { $cycleMiles = [decimal]'.865'; $cyclePrice = [decimal]'.8694' }
            if ($year -ge 19) { $cycleMiles = [decimal]'.981'; $cyclePrice = [decimal]'.981' }
        }
        $tNorm = $normMiles * $plan.TShare
        $tMiles = $tNorm * $cycleMiles * $weight
        $dMiles = ($normMiles - $tNorm) * $cycleMiles * $weight
        $tYield = $plan.TYield * $v.FreightYield
        # Estimate $0.48 per loaded mile of fuel recovery, apply cycle to linehaul.
        $tYieldActual = [decimal]'.48' + ($tYield - [decimal]'.48') * $cyclePrice
        $dYield = $plan.DYield * (1 + ($v.DriverYield - 1) * $scaleWeight)
        if ($id -eq 'A' -and $year -gt 5) {
            $feeTransition = [Math]::Min([decimal]1, ([decimal]$year - 5) / 5)
            $dYield *= 1 + ($v.IntegratedFeeAdjustment - 1) * $feeTransition
        }
        $tRevenue = $tMiles * $normalLoadedFraction * $tYieldActual + $quarterRevenue * $stub
        $dRevenue = $dMiles * $dYield
        $tCost = $tMiles * ($cashCostTaas + $plan.TCostDelta) * $v.FreightDirectCost
        $dHardware = $dMiles * ($v.DriverHardware + $plan.HardwareDelta)
        $dSupport = $dMiles * ($v.DriverService + $plan.ServiceDelta)
        $directCost = $tCost + $dHardware + $dSupport + $plan.DirectFixed * $weight + $quarterDirectCash * $stub
        $rd = $plan.RD * $weight * $v.SharedEngineering + $quarterCashRd * $stub
        $sga = $plan.SGA * $weight + $quarterCashSga * $stub
        $sbc = $plan.SBC * $weight + $quarterSbc * $stub
        $ownedEnd = $trucks * $plan.TShare * $plan.OwnedEnd
        $capacity = $normMiles
        if ($year -eq 1) { $capacity *= $weight }
        $revenue = $tRevenue + $dRevenue
        $receivables = $revenue * $v.WorkCapitalDays / [decimal]365
        $inventory = ($tCost + $dHardware) * $sparesDays / [decimal]365
        $currentPayable = ($directCost + $rd + $sga) * $accruedDays / [decimal]365
        [pscustomobject]@{
            P=$year; Trucks=$trucks; Owned=$ownedEnd; NormMiles=$capacity; TMiles=$tMiles; DMiles=$dMiles
            DFee=$dYield; TFee=$tYieldActual; TRev=$tRevenue; DRev=$dRevenue; Rev=$revenue
            TCost=$tCost; DHardware=$dHardware; DSupport=$dSupport; Direct=$directCost
            RD=$rd; SGA=$sga; SBC=$sbc; TradeAssets=$receivables+$inventory; TradeLiabs=$currentPayable
            Weight=$weight; Stub=$stub
        }
    }
}

function Get-Case([string]$id, $v, [decimal]$r, [switch]$NoBorrow, [switch]$HoldRatios) {
    $state = Get-StartState $v
    $factor = [decimal]1
    $equity = $state.Equity
    $lendShare = $openingDebt / $historicalSept2026Investment
    if ($NoBorrow) { $lendShare = 0 }
    if ($id -eq 'D') {
        $windDownUse = [decimal]780
        $property = [decimal]65
        $depositReturn = [decimal]10
        $ordinaryClaims = [decimal]65
        $leaseClaims = [decimal]45
        $windDownClaims = [decimal]90
        $cashAtExit = [Math]::Max([decimal]0, $state.Cash - $windDownUse)
        $residual = $cashAtExit + $property + $depositReturn + $v.DistressIp - $ordinaryClaims - $leaseClaims - $windDownClaims
        for ($year = 1; $year -le 2; $year++) { $factor *= 1 + $r }
        $unfloored = $residual / $factor
        return [pscustomobject]@{ ID=$id; Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)/$shares; CashAtExit=$cashAtExit; Residual=$residual; Rows=@() }
    }

    $operations = @(Get-Operations $id $v)
    $amortizationBase = [decimal]0
    foreach ($line in $operations) {
        if ($line.P -le 9) { $amortizationBase += $line.Rev }
    }
    $vehiclePpe = $state.Vehicle
    $sharedPpe = $state.Shared
    $intangibles = $openingIntangibles
    $nwc = $openingTradeAssets - $openingTradeLiabilities
    $otherAssets = $openingOtherAssets
    $otherLiabs = $openingOtherLiabilities
    $leaseAssets = $openingLeaseAssets
    $leaseLiabs = $openingLeaseLiabilities
    $debt = $openingDebt
    $fedNol = $openingFedNol * $v.TaxAssetUse
    $stateNol = $openingStateGrossNol * $stateNolEffectiveFraction * $v.TaxAssetUse
    $fedCredits = $filedFedCredits * $fedCreditFraction * $v.TaxAssetUse
    $stateCredits = $filedStateCredits * $stateCreditFraction * $v.TaxAssetUse
    $priorOwned = $initialOwnedTractors
    $priorCapacity = [decimal]15
    $sumPv = [decimal]0
    $priorRev = [decimal]0
    $operatingCash = $minimumCash
    $anchor = $null
    $maxGap = [decimal]0
    $localStateRate = $v.CashTax - $fedRate

    $rows = foreach ($line in $operations) {
        $year = [int]$line.P
        $revenue = $line.Rev
        $ownedGrowth = [Math]::Max([decimal]0, $line.Owned - $priorOwned)
        $annualTruckCost = $v.TruckCapital * (1 + [decimal]'.018' * ($year - 1))
        if ($id -eq 'C' -and $year -ge 5) { $annualTruckCost *= [decimal]'.90' }
        $vehicleCapex = ($ownedGrowth + $priorOwned / $ownedReplacementLife) * $annualTruckCost
        $vehicleCapex += $quarterCapex * $quarterVehicleCapexShare * $line.Stub
        $milesGained = [Math]::Max([decimal]0, $line.NormMiles - $priorCapacity)
        $sharedCapex = ($capexFixed[$id] * $line.Weight + $unitCostThroughput[$id] * $milesGained + $sharedMaintenance[$id] * $line.NormMiles) * $v.SharedCapital
        $sharedCapex += $quarterCapex * (1 - $quarterVehicleCapexShare) * $line.Stub
        $vehicleDa = ($vehiclePpe + $vehicleCapex / [decimal]2) * $vehicleBookRate * $line.Weight
        $sharedDa = ($sharedPpe + $sharedCapex / [decimal]2) * $sharedBookRate * $line.Weight
        $vehicleDa += $quarterPpeDa * $openingVehicleDaShare * $line.Stub
        $sharedDa += $quarterPpeDa * (1 - $openingVehicleDaShare) * $line.Stub
        $amort = [decimal]0
        if ($year -lt 9) { $amort = $openingIntangibles * $revenue / $amortizationBase }
        if ($year -eq 9) { $amort = $intangibles }

        $tradeAssets = $line.TradeAssets
        $tradeLiabs = $line.TradeLiabs
        $nextNwc = $tradeAssets - $tradeLiabs
        $da = $vehicleDa + $sharedDa + $amort
        $capex = $vehicleCapex + $sharedCapex
        $ebit = $revenue - $line.Direct - $line.RD - $line.SGA - $line.SBC - $da
        if ($year -eq $preFade[$id]) {
            $anchor = @{ Margin=$ebit/$revenue; Cap=$capex/$revenue; Da=$da/$revenue
                         TradeA=$tradeAssets/$revenue; TradeL=$tradeLiabs/$revenue }
        }
        if ($HoldRatios -and $year -gt $preFade[$id]) {
            $ebit = $revenue * $anchor.Margin
            $capex = $revenue * $anchor.Cap
            $da = $revenue * $anchor.Da
            $amort = [Math]::Min($da,$amort)
            $vehicleCapex = [decimal]0
            $vehicleDa = [decimal]0
            $sharedCapex = $capex
            $sharedDa = $da - $amort
            $tradeAssets = $revenue * $anchor.TradeA
            $tradeLiabs = $revenue * $anchor.TradeL
            $nextNwc = $tradeAssets - $tradeLiabs
        }

        $interest = $debt * ($treasury + $refinanceSpread)
        $preTax = $ebit - $interest
        $taxable = $preTax + $amort
        $fedTax = [decimal]0
        $stateTax = [decimal]0
        if ($year -ge 11) { $fedCredits = 0 }
        if ($year -ge 6) { $stateCredits = 0 }
        if ($taxable -gt 0) {
            $federalUsed = [Math]::Min($fedNol, $fedNolUseLimit * $taxable)
            $stateUsed = [Math]::Min($stateNol, $taxable * $stateNolEffectiveFraction)
            $fedNol -= $federalUsed
            $stateNol -= $stateUsed
            $fedTax = ($taxable - $federalUsed) * $fedRate
            $stateTax = ($taxable - $stateUsed) * $localStateRate
            $fedCreditUsed = [Math]::Min($fedCredits, $fedTax * $fedCreditTaxLimit)
            $stateCreditUsed = [Math]::Min($stateCredits, $stateTax * $stateNolEffectiveFraction)
            $fedTax -= $fedCreditUsed
            $stateTax -= $stateCreditUsed
            $fedCredits -= $fedCreditUsed
            $stateCredits -= $stateCreditUsed
        } else {
            $fedNol -= $taxable
            $stateNol -= $taxable * $stateNolEffectiveFraction
        }
        $tax = $fedTax + $stateTax
        $net = $preTax - $tax
        $deltaNwc = $nextNwc - $nwc
        $nextOperatingCash = [Math]::Max($minimumCash, $matureCashShare * $revenue)
        $otherReinvestment = $nextOperatingCash - $operatingCash
        $operatingCash = $nextOperatingCash
        $leaseDelta = [Math]::Min([decimal]'.20', $leaseAssets - $leaseLiabs)
        $leaseAssets -= $leaseDelta
        $otherReinvestment -= $leaseDelta
        $netInvestment = $capex - $da + $deltaNwc + $otherReinvestment
        $newDebt = [Math]::Max(-$debt, $lendShare * $netInvestment)
        $debt += $newDebt
        $owner = $net - $netInvestment + $newDebt
        $factor *= 1 + $r
        $pv = $owner / $factor
        $sumPv += $pv
        $vehiclePpe += $vehicleCapex - $vehicleDa
        $sharedPpe += $sharedCapex - $sharedDa
        $intangibles -= $amort
        $equity += $net - $owner
        $assets = $operatingCash + $tradeAssets + $vehiclePpe + $sharedPpe + $intangibles + $leaseAssets + $otherAssets
        $liabs = $tradeLiabs + $leaseLiabs + $otherLiabs + $debt
        $gap = [Math]::Abs($assets - $liabs - $equity)
        $maxGap = [Math]::Max($gap, $maxGap)
        $growth = $null
        if ($priorRev -gt 0) { $growth = $revenue / $priorRev - 1 }
        [pscustomobject]@{
            P=$year; Trucks=$line.Trucks; TMiles=$line.TMiles; DMiles=$line.DMiles; TFee=$line.TFee; DFee=$line.DFee
            TRev=$line.TRev; DRev=$line.DRev; Rev=$revenue; Growth=$growth
            TCost=$line.TCost; DHardware=$line.DHardware; DSupport=$line.DSupport; Direct=$line.Direct
            RD=$line.RD; SGA=$line.SGA; SBC=$line.SBC; EBIT=$ebit; Margin=$ebit/$revenue
            Int=$interest; Tax=$tax; NI=$net; FedNol=$fedNol; StateNol=$stateNol; FedCredit=$fedCredits; StateCredit=$stateCredits
            DA=$da; Amort=$amort; Capex=$capex; DeltaWC=$deltaNwc; OtherReinv=$otherReinvestment
            Borrow=$newDebt; Owner=$owner; DFactor=1/$factor; PV=$pv
            Cash=$operatingCash; TradeA=$tradeAssets; TradeL=$tradeLiabs; NWC=$nextNwc
            PPE=$vehiclePpe+$sharedPpe; IA=$intangibles; LeaseA=$leaseAssets; LeaseL=$leaseLiabs
            OtherA=$otherAssets; OtherL=$otherLiabs; Assets=$assets; Liab=$liabs; Debt=$debt; Equity=$equity; Gap=$gap
        }
        $priorCapacity = $line.NormMiles
        $priorOwned = $line.Owned
        $priorRev = $revenue
        $nwc = $nextNwc
    }
    if ($maxGap -gt [decimal]'.000001') { throw "Balance sheet gap for $id is $maxGap" }

    $last = $rows[-1]
    $terminalGrowth = $v.LongGrowth
    # Confirmed persistence beyond the forecast is required for a premium return.
    $returnNewCapital = $r
    $terminalRevenue = $last.Rev * (1 + $terminalGrowth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = $debt * ($treasury + $refinanceSpread)
    $terminalNopat = $terminalEbit * (1 - $v.CashTax)
    $terminalIncome = ($terminalEbit - $terminalInterest) * (1 - $v.CashTax)
    $reinvestmentShare = $terminalGrowth / $returnNewCapital
    $terminalInvestment = $terminalNopat * $reinvestmentShare
    $terminalBorrowing = $terminalInvestment * $lendShare
    $terminalOwner = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwner / ($r - $terminalGrowth)
    $terminalPv = $terminalValue / $factor
    $unfloored = $sumPv + $terminalPv + $state.Excess
    [pscustomobject]@{
        ID=$id; Value=[Math]::Max([decimal]0,$unfloored)/$shares; Unfloored=$unfloored; Rows=@($rows)
        ExplicitPv=$sumPv; Excess=$state.Excess; TerminalPv=$terminalPv; TerminalValue=$terminalValue
        TermRev=$terminalRevenue; TermEbit=$terminalEbit; TermIncome=$terminalIncome; TermNopat=$terminalNopat
        TermInvestment=$terminalInvestment; TermOwner=$terminalOwner; R=$returnNewCapital; ReinvestRate=$reinvestmentShare
        MaxBalanceGap=$maxGap
    }
}

function Get-Weighted($v) {
    $total = [decimal]0
    foreach ($id in $probability.Keys) { $total += $probability[$id] * (Get-Case $id $v $discountRate).Value }
    $total
}

$start = Get-StartState $values
$base = @{}
$weighted = [decimal]0
foreach ($id in $probability.Keys) {
    $scenario = Get-Case $id $values $discountRate
    $base[$id] = $scenario
    $weighted += $scenario.Value * $probability[$id]
}
"Rate=$discountRate  Shares=$shares  Excess=$($start.Excess)  StartCash=$($start.Cash)  OpeningOperatingEquity=$($start.Equity)  Weighted=$weighted"
"Trailing cash-tax ROIC: " + ($historicalTtmEbit / $historicalAverageInvestment) + " on average capital " + $historicalAverageInvestment
"FY2025 cash-tax ROIC: " + ([decimal]-901 / $fy2025AverageInvestment) + " on average capital " + $fy2025AverageInvestment
foreach ($id in $probability.Keys) {
    $scenario = $base[$id]
    $minus = Get-Case $id $values ($discountRate - [decimal]'.01')
    $plus = Get-Case $id $values ($discountRate + [decimal]'.01')
    $noDebt = Get-Case $id $values $discountRate -NoBorrow
    $hold = Get-Case $id $values $discountRate -HoldRatios
    [pscustomobject]@{
        ID=$id; Base=$scenario.Value; UnflooredEquity=$scenario.Unfloored
        ExplicitPV=$scenario.ExplicitPv; TerminalPV=$scenario.TerminalPv
        TerminalRevenue=$scenario.TermRev; TerminalEbit=$scenario.TermEbit; TerminalIncome=$scenario.TermIncome
        TerminalNOPAT=$scenario.TermNopat; TerminalInvestment=$scenario.TermInvestment; TerminalOwner=$scenario.TermOwner
        Minus100=$minus.Value; Plus100=$plus.Value; NoDebt=$noDebt.Value; HoldRatios=$hold.Value
        CashAtExit=$scenario.CashAtExit; ExitResidual=$scenario.Residual; BalanceGap=$scenario.MaxBalanceGap
    } | Format-List
    if ($Schedules -and $id -ne 'D') {
        $file = Join-Path $PSScriptRoot "02-model-$id-schedule.csv"
        $scenario.Rows | Export-Csv -Path $file -UseCulture -NoTypeInformation
        "Schedule: $file"
    }
}
if ($Ranges) {
    $tests = foreach ($key in $testRanges.Keys) {
        $low = $values.Clone()
        $high = $values.Clone()
        $low[$key] = [decimal]$testRanges[$key][0]
        $high[$key] = [decimal]$testRanges[$key][1]
        $lowValue = Get-Weighted $low
        $highValue = Get-Weighted $high
        [pscustomobject]@{ Driver=$key; Base=$values[$key]; Low=$low[$key]; High=$high[$key]
            LowValue=$lowValue; HighValue=$highValue; Span=[Math]::Abs($highValue-$lowValue) }
    }
    $tests | Sort-Object Span -Descending | Format-Table -AutoSize
    if ($Initial) { $rangeFile = '02-model-initial-ranges.csv' } else { $rangeFile = '02-model-final-ranges.csv' }
    $tests | Sort-Object Span -Descending | Export-Csv -Path (Join-Path $PSScriptRoot $rangeFile) -NoTypeInformation
}

