param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Money in USD millions unless a driver is specified per unit. Rates stored as decimal text.
$treasury = [decimal]'0.0484'
$erp = [decimal]'0.0462'
$r = $treasury + $erp
$shares = [decimal]'176.273893'
$g = [decimal]'0.0275'
$valuationDate = [datetime]'2026-12-16'
$million = [decimal]1000000
$quarterDays = [decimal]92
$preDate = [decimal]77 / $quarterDays
$postDate = [decimal]15 / $quarterDays
$nextYear = [decimal]350 / [decimal]365
$fy26CapexMidpoint = [decimal]'337.5'
$ytdCapex = [decimal]'208.7'
$ytdAdjustedNet = [decimal]'123.5'
$fy26QuarterAdjust = [decimal]'1.35'
$septCash = [decimal]'326.2'
$marketables = [decimal]'33.8'
$minCash = [decimal]'75'
$octPaid = [decimal]'18.5'
$janExDividend = [decimal]'17.5373893'
$septGrossDebt = [decimal]'393.6'
$bookFinancingDebt = [decimal]'393.2'
$bookEquity = [decimal]'3097.4'
$debtRate = [decimal]'0.054'
$taxRate = [decimal]'0.25'
$federalTax = [decimal]'0.21'
$federalNolLimit = [decimal]'.80'
$leaseReceivable = [decimal]'246.6'
$productiveAssets = [decimal]'2791.3'
$tradeAR = [decimal]'733.7'
$otherCA = [decimal]'247.6'
$tradeAP = [decimal]'268'
$otherCL = [decimal]'395.8'
# Strategic stakes stay with operations. Separately collectible notes are financial assets.
$financialNotes = [decimal]'15.8'
$notesBridge = [decimal]'15.8'
$septNW = $minCash + $tradeAR + $otherCA - $tradeAP - $otherCL
$septIC = $bookEquity + $bookFinancingDebt + $octPaid - ($septCash - $minCash + $marketables + $financialNotes)
$financedShare = $septGrossDebt / $septIC
$fixedOther = $septIC - $septNW - $productiveAssets - $leaseReceivable
$stateTaxBenefit = [decimal[]]@('2.5','2.5','2.5','2.5','2','1','0','0','0','0')
$adjustedTaxDeferred = [decimal[]]@('25','22','6','-6','10','6','3','0','0','0')
$beginningQ4Deferred = [decimal]'9'
$beginningQ4NW = [decimal]'-34'
$beginningQ4Lease = [decimal]'6'
$paidBeforeDate = [decimal]0
$preFade = 7

# Indices 1-10 correspond to annual cash flow endpoints in December.
$drivers = @{
    DedicatedTrucks = [decimal[]]@('8050','8150','8400','8180','7850','8350','8610','8800','9010','9175','9330')
    DedicatedWeek = [decimal[]]@('4210','4280','4475','4210','4050','4510','4630','4760','4880','5010','5140')
    DedicatedMiles = [decimal[]]@('1740','1750','1780','1710','1680','1770','1780','1790','1795','1800','1800')
    NetworkTrucks = [decimal[]]@('3500','3500','3730','3460','3190','3580','3700','3800','3870','3920','3970')
    NetworkMiles = [decimal[]]@('1930','1950','1970','1820','1750','1950','1975','1990','1995','2000','2000')
    Loaded = [decimal[]]@('.85','.855','.860','.83','.81','.855','.86','.862','.865','.865','.865')
    NetworkRate = [decimal[]]@('2.53','2.65','2.78','2.56','2.42','2.81','2.90','2.99','3.06','3.13','3.20')
    NetworkPower = [decimal[]]@('47','49','53','45','40','52','55','58','60','62','64')
    PowerPrice = [decimal[]]@('1140','1170','1220','1110','1060','1240','1270','1300','1330','1360','1390')
    RailOrders = [decimal[]]@('450','454','485','465','439','492','510','524','538','550','562')
    RailPrice = [decimal[]]@('2500','2530','2640','2415','2320','2590','2690','2765','2825','2890','2960')
    BrokerOrders = [decimal[]]@('980','1015','1085','1020','987','1130','1190','1250','1295','1340','1380')
    BrokerPrice = [decimal[]]@('1330','1390','1460','1300','1260','1480','1540','1590','1640','1690','1740')
    Managed = [decimal[]]@('148','153','161','154','149','166','176','186','195','204','213')
    LeaseUnits = [decimal[]]@('2240','2240','2300','2185','2090','2290','2380','2450','2500','2550','2600')
    Fuel = [decimal[]]@('.234','.175','.148','.145','.138','.139','.137','.135','.133','.131','.130')
    BrokerFuel = [decimal[]]@('.007','.007','.006','.006','.005','.006','.005','.005','.005','.005','.005')
    CycleCost = [decimal[]]@('0','0','-.005','.005','.01','0','0','0','0','0','0')
    CycleAmplitude = [decimal[]]@('0','0','0','.48','1','.25','0','0','0','0','0')
    Inflation = [decimal[]]@('0','.020','.045','.065','.086','.108','.132','.157','.182','.208','.235')
    Phase = [decimal[]]@('0','0','.15','.38','.56','.72','.83','.90','.95','.98','1')
    Tech = [decimal[]]@('0','0','0','.05','.12','.30','.53','.76','.90','.97','1')
    Fade = [decimal[]]@('0','0','0','0','0','0','0','0','.42','.72','1')
}
# Params correspond to observed units/cost histories, with cited judgment bands in final.
$settings = @{
    Growth=$g; DedicatedRate=[decimal]0; NetworkRate=[decimal]0; RailYield=[decimal]0
    RailCharge=[decimal]1000; BrokerShare=[decimal]'.867'; Payroll=[decimal]1
    Insurance=[decimal]1; Equip=[decimal]1; ARDays=[decimal]41; Cycle=[decimal]1
    RailB=[decimal]'.68'; LossC=[decimal]'.30'; RailLoss=[decimal]'.30'
    TechLoss=[decimal]'.24'; Tax=$taxRate; NoteValue=$notesBridge; CashMin=$minCash
}
$bands = [ordered]@{
    DedicatedRate=@('-.045','.045')
    NetworkRate=@('-.065','.055')
    RailYield=@('-.050','.050')
    RailCharge=@('935','1065')
    BrokerShare=@('.844','.900')
    Payroll=@('.962','1.045')
    Insurance=@('.82','1.23')
    Equip=@('.82','1.20')
    ARDays=@('37','47')
    Cycle=@('.85','1.12')
    RailB=@('.43','.86')
    LossC=@('.20','.39')
    RailLoss=@('.21','.43')
    TechLoss=@('.16','.34')
    Growth=@('.020','.035')
    Tax=@('.232','.265')
    NoteValue=@('8','15.8')
    CashMin=@('50','110')
}
$cases = [ordered]@{
    A=@{Name='Fleet Continuity';         Probability=[decimal]'.55'; P5=[decimal]7; P10=[decimal]'8.5'}
    B=@{Name='Rail Conversion';          Probability=[decimal]'.20'; P5=[decimal]'7.8'; P10=[decimal]'10.5'}
    C=@{Name='Fleet Insourcing';         Probability=[decimal]'.15'; P5=[decimal]'6.5'; P10=[decimal]'7.1'}
    D=@{Name='Rail Squeeze';             Probability=[decimal]'.06'; P5=[decimal]'6.6'; P10=[decimal]'7.5'}
    E=@{Name='Autonomous Commoditization'; Probability=[decimal]'.03'; P5=[decimal]'6.5'; P10=[decimal]'6.4'}
    F=@{Name='Financial Restructuring';  Probability=[decimal]'.01'}
}
$recoveryYear = 4
$distressedAssets = [ordered]@{ Cash='35'; Receivables='580'; FleetPlant='1000'; LeaseReceivables='160'; Other='60' }
$distressedClaims = [ordered]@{ ExistingFunded='393.6'; AdditionalLiquidityDraw='450'; UninsuredTort='650'; OrdinaryPayablesAndClaims='470'; WindDownAndPriority='160' }

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $denominator = [decimal]1
    for ($i = 0; $i -lt $Years; $i++) { $denominator *= [decimal]1 + $Rate }
    [decimal]1 / $denominator
}
if ([decimal]::Round((Get-DiscountFactor ([decimal]'.1') 2) * [decimal]121, 14) -ne [decimal]100) {
    throw 'Known discount-factor check failed.'
}
function Get-Operations([string]$Id, [int]$i, [hashtable]$s) {
    $phase = $drivers.Phase[$i]
    $tech = $drivers.Tech[$i]
    $infl = [decimal]1 + $drivers.Inflation[$i]
    $cycle = $drivers.CycleAmplitude[$i] * ([decimal]1 - $s.Cycle)
    $yieldMature = $phase
    $ded = $drivers.DedicatedTrucks[$i] * (1 + $cycle * [decimal]'.35')
    $dedYield = $drivers.DedicatedWeek[$i] * (1 + $cycle * [decimal]'.40' + $s.DedicatedRate * $yieldMature)
    $net = $drivers.NetworkTrucks[$i] * (1 + $cycle)
    $netRate = $drivers.NetworkRate[$i] * (1 + $cycle + $s.NetworkRate * $yieldMature)
    $rail = $drivers.RailOrders[$i] * (1 + $cycle)
    $railPrice = $drivers.RailPrice[$i] * (1 + $cycle * [decimal]'.80' + $s.RailYield * $yieldMature)
    $broker = $drivers.BrokerOrders[$i] * (1 + $cycle)
    $brokerPrice = $drivers.BrokerPrice[$i] * (1 + $cycle)
    $power = $drivers.NetworkPower[$i] * (1 + $cycle)
    $railAdjustment = -$phase * [decimal]73
    $dedAdjustment = [decimal]0
    $netAdjustment = [decimal]0
    $railFixedAdjustment = [decimal]0
    $railDrayEfficiency = [decimal]0
    $networkPurchasedEfficiency = [decimal]0
    $dedLaborEfficiency = [decimal]0
    $netLaborEfficiency = [decimal]0
    $techFee = [decimal]0
    $brokerMixAdjustment = [decimal]0
    switch ($Id) {
        B {
            $conversion = $phase
            if ($i -in 3,4) { $conversion *= [decimal]'.55' }
            $rail *= 1 + $conversion * $s.RailB
            $railPrice *= 1 + $phase * [decimal]'.022'
            $ded *= 1 + $phase * [decimal]'.065'
            $broker *= 1 + $phase * [decimal]'.045'
            $railAdjustment -= $phase * [decimal]63
        }
        C {
            $ded *= 1 - $phase * $s.LossC
            $dedYield *= 1 - $phase * [decimal]'.044'
            $net *= 1 - $phase * [decimal]'.065'
            $broker *= 1 - $phase * [decimal]'.04'
            $dedAdjustment = $phase * ([decimal]15 - $phase * [decimal]61)
        }
        D {
            $rail *= 1 - $phase * $s.RailLoss
            $railPrice *= 1 - $phase * [decimal]'.055'
            $net *= 1 + $phase * [decimal]'.035'
            $railAdjustment += $phase * ([decimal]140 - [decimal]60 * $phase)
            $railFixedAdjustment = -$phase * [decimal]16
            $broker *= 1 - $phase * [decimal]'.04'
        }
        E {
            $net *= 1 - $tech * $s.TechLoss * [decimal]'.95'
            $netRate *= 1 - $tech * $s.TechLoss
            $ded *= 1 - $tech * [decimal]'.12'
            $dedYield *= 1 - $tech * [decimal]'.095'
            $rail *= 1 - $tech * [decimal]'.16'
            $railPrice *= 1 - $tech * [decimal]'.13'
            $broker *= 1 - $tech * [decimal]'.10'
            $brokerPrice *= 1 - $tech * [decimal]'.20'
            $power *= 1 - $tech * [decimal]'.16'
            $dedLaborEfficiency = $tech * [decimal]'.23'
            $netLaborEfficiency = $tech * [decimal]'.54'
            $techFee = $tech * [decimal]'.100'
            $brokerMixAdjustment = -$tech * [decimal]'.017'
            $railAdjustment -= $tech * [decimal]128
            $railDrayEfficiency = $tech * [decimal]52
            $networkPurchasedEfficiency = $tech * [decimal]'.040'
            $netAdjustment = -$tech * [decimal]16
            $dedAdjustment = -$tech * [decimal]20
            $railFixedAdjustment = -$tech * [decimal]9
        }
    }
    $dedMiles = $ded * $drivers.DedicatedMiles[$i] * 52 / $million
    $networkMiles = $net * $drivers.NetworkMiles[$i] * 52 / $million
    $railOrdersMillions = $rail / 1000
    $brokerOrdersMillions = $broker / 1000
    $dedRevenue = $ded * $dedYield * 52 / $million
    $powerRevenue = $power * $drivers.PowerPrice[$i] / 1000
    $netRevenue = $networkMiles * $drivers.Loaded[$i] * $netRate + $powerRevenue
    $railRevenue = $railOrdersMillions * $railPrice
    $brokerRevenue = $brokerOrdersMillions * $brokerPrice
    $logRevenue = $brokerRevenue + $drivers.Managed[$i] * (1 - $tech * [decimal]'.1' * [int]($Id -eq 'E'))
    $leaseSales = $drivers.LeaseUnits[$i] * [decimal]'.095' * $infl
    $leaseYield = [decimal]33 * ($drivers.LeaseUnits[$i] / [decimal]2240) * $infl
    $otherRevenue = $leaseSales + $leaseYield - [decimal]25 * $infl
    $fuel = ($dedRevenue + $netRevenue + $railRevenue) * $drivers.Fuel[$i] + $logRevenue * $drivers.BrokerFuel[$i]
    $revenue = $dedRevenue + $netRevenue + $railRevenue + $logRevenue + $otherRevenue + $fuel
    $owned = $ded * [decimal]'.95' + $net * [decimal]'.77'
    $turns = [decimal]'16.7' + [decimal]'1.1' * $phase
    if ($Id -eq 'B') { $turns += [decimal]'1.2' * $phase }
    if ($Id -eq 'D') { $turns -= [decimal]'.8' * $phase }
    $boxes = $rail * 1000 / $turns
    $trailers = $owned * [decimal]'3.45'
    $dedDA = $ded * [decimal]'.95' * [decimal]'.0320' * $infl
    $networkDA = $net * [decimal]'.77' * [decimal]'.0320' * $infl
    $railDA = $boxes * [decimal]'.00196' * $infl
    $otherDA = [decimal]'46' * $infl
    $logDA = [decimal]1 * $infl
    $da = $dedDA + $networkDA + $railDA + $logDA + $otherDA

    $crewCycle = [decimal]1 + $drivers.CycleCost[$i]
    $laborFactor = $s.Payroll * $infl
    $laborD = $dedMiles * [decimal]'1.005' * $laborFactor * $crewCycle * (1 - $dedLaborEfficiency)
    $laborN = $networkMiles * [decimal]'1.055' * $laborFactor * $crewCycle * (1 - $netLaborEfficiency)
    $railLabor = $railOrdersMillions * [decimal]415 * $laborFactor
    $brokerLabor = $brokerOrdersMillions * [decimal]108 * $laborFactor
    $buyD = $dedMiles * [decimal]'.118' * $infl
    $buyN = $networkMiles * ([decimal]'.210' - $networkPurchasedEfficiency) * $infl + $powerRevenue * [decimal]'.86'
    $railCosts = $railOrdersMillions * ($s.RailCharge + [decimal]465 + $railAdjustment - $railDrayEfficiency) * $infl
    $brokerCosts = $brokerRevenue * ($s.BrokerShare + $brokerMixAdjustment + $drivers.CycleCost[$i])
    $fuelNetD = $dedMiles * [decimal]'.032' * $infl
    $fuelNetN = $networkMiles * [decimal]'.040' * $infl
    $supD = $dedMiles * [decimal]'.302' * $infl
    $supN = $networkMiles * [decimal]'.320' * $infl
    $supR = $railOrdersMillions * [decimal]176 * $infl
    $claimsD = $dedMiles * [decimal]'.134' * $infl * $s.Insurance
    $claimsN = $networkMiles * [decimal]'.153' * $infl * $s.Insurance
    $claimsR = $railOrdersMillions * [decimal]78 * $infl * $s.Insurance
    $claimsB = $brokerOrdersMillions * [decimal]24 * $infl * $s.Insurance

    $dedOH = ([decimal]126 + [decimal]'.024' * $dedRevenue + $dedAdjustment) * $infl
    $netOH = ([decimal]68 - [decimal]15 * $phase + [decimal]'.027' * $netRevenue + $netAdjustment) * $infl
    $railOH = ([decimal]47 + [decimal]'.008' * $railRevenue + $railFixedAdjustment) * $infl
    $brokerOH = [decimal]23 * $infl + [decimal]'.78' * ($logRevenue - $brokerRevenue)
    $otherCosts = $leaseSales * [decimal]'.89' + [decimal]16 * $infl + $otherDA
    $sbc = [decimal]'17.5' * $infl
    $dedEbit = $dedRevenue - $laborD - $buyD - $fuelNetD - $supD - $claimsD - $dedOH - $dedDA - $dedMiles * $techFee
    $netEbit = $netRevenue - $laborN - $buyN - $fuelNetN - $supN - $claimsN - $netOH - $networkDA - $networkMiles * $techFee
    $railEbit = $railRevenue - $railCosts - $railLabor - $supR - $claimsR - $railOH - $railDA
    $logEbit = $logRevenue - $brokerCosts - $brokerLabor - $claimsB - $brokerOH - $logDA
    $otherEbit = $otherRevenue - $otherCosts - $sbc
    $ebit = $dedEbit + $netEbit + $railEbit + $logEbit + $otherEbit
    $purchased = $buyD + $buyN + $railCosts + $brokerCosts
    $claims = $claimsD + $claimsN + $claimsR + $claimsB
    $cashOpCost = $revenue - $ebit - $da
    $ar = $revenue * $s.ARDays / 365
    $ap = $purchased * 31 / 365
    $operatingCash = $s.CashMin * $revenue / [decimal]6200
    $otherWorkingAssets = $revenue * [decimal]'.037'
    $otherWorkingLiabilities = $claims * [decimal]'.78' + $revenue * [decimal]'.047'
    $wc = $ar + $otherWorkingAssets + $operatingCash - $ap - $otherWorkingLiabilities
    $lease = $leaseSales * [decimal]'1.16'
    $replacement = ($owned * [decimal]'.091' / [decimal]'5.6' + $trailers * [decimal]'.027' / 10 + $boxes * [decimal]'.026' / 15 + [decimal]37) * $infl
    if ($Id -eq 'E') { $replacement += [decimal]22 * $tech }
    [pscustomobject]@{
        Revenue=$revenue; Dedicated=$dedRevenue; Network=$netRevenue; Rail=$railRevenue; Log=$logRevenue
        Other=$otherRevenue; Fuel=$fuel; Ebit=$ebit; DA=$da; SBC=$sbc; CashOpCost=$cashOpCost
        DedicatedEbit=$dedEbit; NetworkEbit=$netEbit; RailEbit=$railEbit; LogEbit=$logEbit; OtherEbit=$otherEbit
        DedicatedTrucks=$ded; DedicatedWeek=$dedYield; NetworkTrucks=$net; NetworkMiles=$networkMiles; NetworkRate=$netRate; Loaded=$drivers.Loaded[$i]
        PowerOrders=$power; RailOrders=$rail; RailPrice=$railPrice; BrokerOrders=$broker; BrokerPrice=$brokerPrice
        Owned=$owned; Trailers=$trailers; Boxes=$boxes; Replacement=$replacement
        Payroll=$laborD+$laborN+$railLabor+$brokerLabor; Purchased=$purchased; Claims=$claims
        Supplies=$supD+$supN+$supR; AR=$ar; AP=$ap; MinimumCash=$operatingCash; OtherWCAssets=$otherWorkingAssets
        OtherWCLiabilities=$otherWorkingLiabilities; WC=$wc; Lease=$lease; Inflation=$infl
    }
}

function Get-Opening([hashtable]$s) {
    $stub = Get-Operations A 0 $s
    # Q4 EBIT comes from booked YTD net and FY guidance, checked against Q3 and Q4 operating drivers.
    $fullQ4OperatingNet = [decimal]'1.05' * $shares - $ytdAdjustedNet - $fy26QuarterAdjust
    $q4Interest = $septGrossDebt * $debtRate / 4
    $q4Ebit = $fullQ4OperatingNet / (1 - $s.Tax) + $q4Interest
    $q4DA = $stub.DA / 4
    $q4Capex = $fy26CapexMidpoint - $ytdCapex
    $q4Net = $q4Ebit - $q4Interest - (($q4Ebit - $q4Interest) * $s.Tax - $beginningQ4Deferred)
    $q4Investment = $q4Capex - $q4DA + $beginningQ4NW + $beginningQ4Lease
    $walkCash = ($q4Net - $q4Investment) * $preDate
    $valuationCash = $septCash + $walkCash - $octPaid - $paidBeforeDate
    $openingDTLChange = $beginningQ4Deferred * $preDate
    $valuationIC = $septIC + ($s.CashMin - $minCash) + $q4Investment * $preDate - $openingDTLChange
    $valuationLease = $leaseReceivable + $beginningQ4Lease * $preDate
    $valuationWC = $septNW + ($s.CashMin - $minCash) + $beginningQ4NW * $preDate
    $valuationPPE = $productiveAssets + ($q4Capex - $q4DA) * $preDate
    [pscustomobject]@{
        Q4Operations=$stub; Q4Revenue=$stub.Revenue/4; Q4EBIT=$q4Ebit; UnbridgedQ4EBIT=$stub.Ebit/4
        Q4Net=$q4Net; Q4DA=$q4DA; Q4Capex=$q4Capex; Q4Investment=$q4Investment
        CashGeneratedBeforeValuation=$walkCash; Cash=$valuationCash
        Excess=$valuationCash + $marketables + $s.NoteValue - $s.CashMin - $janExDividend
        IC=$valuationIC; Debt=$septGrossDebt-$paidBeforeDate; Lease=$valuationLease; WC=$valuationWC; PPE=$valuationPPE
        OtherOperating=$fixedOther-$openingDTLChange
        Q4Bridge=$q4Ebit-$stub.Ebit/4
    }
}

function Get-Scenario([string]$Id, [hashtable]$s, [decimal]$discount, [switch]$NoBorrow, [switch]$Freeze) {
    if ($Id -eq 'F') {
        $assetSum = [decimal]0; $claimSum = [decimal]0
        foreach ($amount in $distressedAssets.Values) { $assetSum += [decimal]$amount }
        foreach ($amount in $distressedClaims.Values) { $claimSum += [decimal]$amount }
        $raw = ($assetSum - $claimSum) * (Get-DiscountFactor $discount $recoveryYear) / $shares
        return [pscustomobject]@{Id=$Id; Raw=$raw; Value=[decimal]0; RecoveryAssets=$assetSum; Claims=$claimSum}
    }

    $open = Get-Opening $s
    $target = @($open.Q4Operations)
    for ($year=1; $year -le 10; $year++) { $target += Get-Operations $Id $year $s }
    $previousOperational = $target[0]
    $prevPPE = $open.PPE
    $prevWC = $open.WC
    $prevLease = $open.Lease
    $otherOperating = $open.OtherOperating
    $debt = $open.Debt
    $equity = $open.IC - $debt
    $l = $financedShare
    if ($NoBorrow) { $l = [decimal]0 }
    $rows = @()
    $pv = [decimal]0
    $last = $null
    $pre = $null
    $federalLossCarry = [decimal]0

    for ($year=1; $year -le 10; $year++) {
        $op = $target[$year]
        # Calendar-year driver values represent the December-to-December rates and fleet after the first stub.
        $revenue = $op.Revenue; $ebit = $op.Ebit; $da = $op.DA
        $ownedDelta = $op.Owned - $previousOperational.Owned
        $boxDelta = $op.Boxes - $previousOperational.Boxes
        $truckGrowth = [decimal]'.130'; $boxGrowth = [decimal]'.028'
        if ($ownedDelta -lt 0) { $truckGrowth = [decimal]'.044' }
        if ($boxDelta -lt 0) { $boxGrowth = [decimal]'.007' }
        $capex = ($op.Replacement + $ownedDelta * $truckGrowth * $op.Inflation + $boxDelta * $boxGrowth * $op.Inflation) * $s.Equip
        $wc = $op.WC; $lease = $op.Lease
        $working = $wc - $prevWC
        $leaseInvestment = $lease - $prevLease
        $growth = $s.Growth + ($op.Revenue / $previousOperational.Revenue - 1 - $s.Growth) * (1 - $drivers.Fade[$year])
        if ($year -ge 8) {
            $revenue = $last.Revenue * (1 + $growth)
            $scale = $revenue / $op.Revenue
            $ebit *= $scale; $da *= $scale; $capex *= $scale
            $wc *= $scale; $lease *= $scale
            $working = $wc - $prevWC; $leaseInvestment = $lease - $prevLease
        }
        $interest = $debt * $debtRate
        if ($year -eq 1) {
            $revenue = $revenue * $nextYear + $open.Q4Revenue * $postDate
            $ebit = $ebit * $nextYear + $open.Q4EBIT * $postDate
            $da = $da * $nextYear + $open.Q4DA * $postDate
            $capex = $capex * $nextYear + $open.Q4Capex * $postDate
        }
        $fade = $drivers.Fade[$year]
        if ($year -eq 7) {
            $pre = @{Margin=$ebit/$revenue; DA=$da/$revenue; Capex=$capex/$revenue; WC=$wc/$revenue}
        }
        if ($year -gt 7) {
            if ($Freeze) {
                $ebit = $pre.Margin * $revenue
                $da = $pre.DA * $revenue
                $capex = $pre.Capex * $revenue
                $wc = $pre.WC * $revenue
                $working = $wc - $prevWC
            } else {
                $cashReinvestment = ($s.Growth / $r) * $ebit * (1 - $s.Tax)
                $economicCapex = $da + $cashReinvestment - $working - $leaseInvestment
                $capex = $capex * (1 - $fade) + $economicCapex * $fade
            }
        }
        $pretax = $ebit - $interest
        $lossBenefitLimit = [decimal]0
        if ($pretax -gt 0) { $lossBenefitLimit = $pretax * [decimal]'.019' }
        $credit = $stateTaxBenefit[$year-1]
        if ($credit -gt $lossBenefitLimit) { $credit = $lossBenefitLimit }
        $regularTax = $pretax * $federalTax
        if ($pretax -gt 0) { $regularTax = $pretax * $s.Tax - $credit }
        $deferred = $adjustedTaxDeferred[$year-1]
        if ($year -eq 1) { $deferred = $deferred * $nextYear + $beginningQ4Deferred * $postDate }
        $taxableFederalIncome = $pretax - $deferred / $federalTax
        $deduction = [decimal]0
        if ($taxableFederalIncome -lt 0) {
            $federalLossCarry -= $taxableFederalIncome
        } else {
            $deduction = [math]::Min($federalLossCarry, $taxableFederalIncome * $federalNolLimit)
            $federalLossCarry -= $deduction
        }
        $cashTax = $regularTax - $deferred - $deduction * $federalTax
        if ($cashTax -lt 0) { $cashTax = [decimal]0 }
        $taxTiming = $regularTax - $cashTax
        $netIncome = $pretax - $regularTax
        $other = $leaseInvestment - $taxTiming
        $otherOperating -= $taxTiming
        $netInvestment = $capex - $da + $working + $other
        $borrow = $l * $netInvestment
        $owner = $netIncome + $da - $capex - $working - $other + $borrow
        $debt += $borrow
        $equity += $netIncome - $owner
        $ppe = $prevPPE + $capex - $da
        $ic = $ppe + $wc + $lease + $otherOperating
        $balance = $ic - $debt - $equity
        if ([math]::Abs($balance) -gt [decimal]'.000001') { throw "$Id year $year operating balance sheet does not balance: $balance" }
        $discountFactor = Get-DiscountFactor $discount $year
        $flowPV = $owner * $discountFactor
        $pv += $flowPV
        $stubPart = [decimal]0
        $cyPart = [decimal]1
        $stubEbitBridge = [decimal]0
        $quantityScale = [decimal]1
        if ($year -eq 1) { $stubPart = $postDate / 4; $cyPart = $nextYear; $stubEbitBridge = $open.Q4Bridge * $postDate }
        elseif ($year -ge 8) { $cyPart = $revenue / $op.Revenue }
        if ($year -ge 8) { $quantityScale = $cyPart }
        $h = $open.Q4Operations
        $last = [pscustomobject]@{
            ID=$Id; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$revenue; Dedicated=$op.Dedicated*$cyPart+$h.Dedicated*$stubPart; Network=$op.Network*$cyPart+$h.Network*$stubPart
            Rail=$op.Rail*$cyPart+$h.Rail*$stubPart; Logistics=$op.Log*$cyPart+$h.Log*$stubPart; OtherRevenue=$op.Other*$cyPart+$h.Other*$stubPart
            Fuel=$op.Fuel*$cyPart+$h.Fuel*$stubPart
            Ebit=$ebit; Margin=$ebit/$revenue; Costs=$revenue-$ebit; DA=$da
            DedicatedEbit=$op.DedicatedEbit*$cyPart+$h.DedicatedEbit*$stubPart+$stubEbitBridge*[decimal]'.15'
            NetworkEbit=$op.NetworkEbit*$cyPart+$h.NetworkEbit*$stubPart+$stubEbitBridge*[decimal]'.55'
            RailEbit=$op.RailEbit*$cyPart+$h.RailEbit*$stubPart+$stubEbitBridge*[decimal]'.20'
            LogisticsEbit=$op.LogEbit*$cyPart+$h.LogEbit*$stubPart+$stubEbitBridge*[decimal]'.10'
            OtherEbit=$op.OtherEbit*$cyPart+$h.OtherEbit*$stubPart
            SBC=$op.SBC*$cyPart+$h.SBC*$stubPart; Payroll=$op.Payroll*$cyPart+$h.Payroll*$stubPart
            Purchased=$op.Purchased*$cyPart+$h.Purchased*$stubPart; ClaimsCost=$op.Claims*$cyPart+$h.Claims*$stubPart
            Supplies=$op.Supplies*$cyPart+$h.Supplies*$stubPart
            Interest=$interest; Pretax=$pretax; RegularTax=$regularTax; CashTax=$cashTax; DeferredTaxChange=$taxTiming
            FederalLossCarry=$federalLossCarry; StateCredit=$credit
            NetIncome=$netIncome; CashBasisNI=$pretax-$cashTax
            Capex=$capex; WCInvest=$working; OtherInvestment=$other; NetInvestment=$netInvestment; NetBorrowing=$borrow; OwnerCF=$owner
            PPESoftware=$ppe; OperatingWC=$wc; LeaseReceivables=$lease; OtherNetOperating=$otherOperating
            InvestedCapital=$ic; EndingDebt=$debt; OperatingEquity=$equity; BalanceCheck=$balance
            DiscountFactor=$discountFactor; PV=$flowPV
            DedicatedTrucks=$op.DedicatedTrucks*$quantityScale; DedicatedWeekly=$op.DedicatedWeek; NetworkTrucks=$op.NetworkTrucks*$quantityScale
            NetworkTotalMiles=$op.NetworkMiles*$quantityScale; NetworkPrice=$op.NetworkRate; NetworkLoadedShare=$op.Loaded; NetworkPowerOrders=$op.PowerOrders*$quantityScale
            RailOrders=$op.RailOrders*$quantityScale; RailYield=$op.RailPrice; Containers=$op.Boxes*$quantityScale; BrokerOrders=$op.BrokerOrders*$quantityScale; BrokerYield=$op.BrokerPrice
            AR=$op.AR*$quantityScale; AP=$op.AP*$quantityScale; OperatingCash=$op.MinimumCash*$quantityScale
            OtherWCAssets=$op.OtherWCAssets*$quantityScale; OtherWCLiabilities=$op.OtherWCLiabilities*$quantityScale
        }
        # Reconcile special sensitivity margin adjustments to total operating income.
        $last.OtherEbit += $last.Ebit - $last.DedicatedEbit - $last.NetworkEbit - $last.RailEbit - $last.LogisticsEbit - $last.OtherEbit
        $segmentDifference = $last.Revenue - $last.Dedicated - $last.Network - $last.Rail - $last.Logistics - $last.OtherRevenue - $last.Fuel
        if ([math]::Abs($segmentDifference) -gt [decimal]'.000001') {
            throw "$Id year $year segment revenue does not reconcile: $segmentDifference"
        }
        $rows += $last
        $previousOperational = $op
        $prevPPE = $ppe; $prevWC = $wc; $prevLease = $lease
    }
    $terminalRevenue = $last.Revenue * (1 + $s.Growth)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalNOPAT = $terminalEbit * (1 - $s.Tax)
    $returnOnCapital = $discount
    $reinv = $s.Growth / $returnOnCapital * $terminalNOPAT
    $terminalNI = ($terminalEbit - $last.EndingDebt * $debtRate) * (1 - $s.Tax)
    $terminalCF = $terminalNI - $reinv + $l * $reinv
    $terminalValue = $terminalCF / ($discount - $s.Growth)
    $terminalPV = $terminalValue * (Get-DiscountFactor $discount 10)
    $raw = ($pv + $terminalPV + $open.Excess) / $shares
    $value = $raw
    if ($value -lt 0) { $value = [decimal]0 }
    [pscustomobject]@{
        Id=$Id; Raw=$raw; Value=$value; Rows=$rows; ExplicitPV=$pv; TVPV=$terminalPV; TerminalValue=$terminalValue
        TermRev=$terminalRevenue; TermEbit=$terminalEbit; TermNOPAT=$terminalNOPAT; TermNI=$terminalNI
        R=$returnOnCapital; InvestRate=$s.Growth/$returnOnCapital; TermInvestment=$reinv; TermBorrow=$l*$reinv; TermCF=$terminalCF
        Growth10=$last.Revenue/$rows[8].Revenue-1; PeakToTrough=$rows[3].Revenue/$rows[1].Revenue-1
        P5diff=$rows[4].Revenue/$cases[$Id].P5/1000-1; P10diff=$last.Revenue/$cases[$Id].P10/1000-1
    }
}
function Get-Weighted([hashtable]$s) {
    $v = [decimal]0
    foreach ($id in $cases.Keys) { $v += (Get-Scenario $id $s $r).Value * $cases[$id].Probability }
    $v
}
$base = @{}
$probability = [decimal]0
$weighted = [decimal]0
$open = Get-Opening $settings
"Constants r=$r g=$g L=$financedShare shares=$shares excess=$($open.Excess)"
"Opening Q4R=$($open.Q4Revenue) Q4Ebit=$($open.Q4EBIT) RawQ4Ebit=$($open.UnbridgedQ4EBIT) Q4CashNI=$($open.Q4Net) Q4DA=$($open.Q4DA) Q4Capex=$($open.Q4Capex) AdjYTD=$ytdAdjustedNet Q4PreCashFlow=$($open.CashGeneratedBeforeValuation) IC=$($open.IC) Q4IC=$($open.Q4Investment)"
"Open cash=$($open.Cash) debt=$($open.Debt) wc=$($open.WC) ppe=$($open.PPE) lease=$($open.Lease) other=$($open.OtherOperating) SeptIC=$septIC terminal reinvestment rate=$($g/$r)"
foreach ($id in $cases.Keys) {
    $base[$id] = Get-Scenario $id $settings $r
    $probability += $cases[$id].Probability
    $weighted += $base[$id].Value * $cases[$id].Probability
    $low = (Get-Scenario $id $settings ($r - [decimal]'.01')).Value
    $high = (Get-Scenario $id $settings ($r + [decimal]'.01')).Value
    $unfunded = (Get-Scenario $id $settings $r -NoBorrow).Value
    $frozen = (Get-Scenario $id $settings $r -Freeze).Value
    "{0} | {1:F2} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4} | {7:F4}" -f $id,$cases[$id].Probability,$base[$id].Value,$base[$id].Raw,$low,$high,$unfunded,$frozen
    if ($id -ne 'F') {
        $v=$base[$id]
        "  P5 {0:F1}, P10 {1:F1}, P5 & P10 gap {2:P1} / {3:P1}; P10 growth {4:P2}, drawdown {5:P1}" -f $v.Rows[4].Revenue,$v.Rows[9].Revenue,$v.P5diff,$v.P10diff,$v.Growth10,$v.PeakToTrough
        "  EBIT10 {0:P2}, explicit PV {1:F2}, TVPV {2:F2}, Term NOPAT/NI/inv/bor/CF {3:F2}/{4:F2}/{5:F2}/{6:F2}/{7:F2}" -f $v.Rows[9].Margin,$v.ExplicitPV,$v.TVPV,$v.TermNOPAT,$v.TermNI,$v.TermInvestment,$v.TermBorrow,$v.TermCF
    }
}
if ($probability -ne 1) { throw 'Probabilities do not total one.' }
"Weighted value {0:F6}" -f $weighted
$beforeEvidence = $settings.Clone()
$beforeEvidence.BrokerShare = [decimal]'.872'
$beforeValues = foreach ($id in $cases.Keys) {
    $prior = Get-Scenario $id $beforeEvidence $r
    "{0}={1:F4}" -f $id,$prior.Value
}
"Before N4 revision, weighted {0:F6}, {1}" -f (Get-Weighted $beforeEvidence),($beforeValues -join ', ')
$tested = foreach ($name in $bands.Keys) {
    $range = $bands[$name]
    $s = $settings.Clone()
    $s[$name] = [decimal]$range[0]
    $lo = Get-Weighted $s
    $s[$name] = [decimal]$range[1]
    $hi = Get-Weighted $s
    $move = [math]::Abs($hi - $lo)
    [pscustomobject]@{Name=$name; Base=$settings[$name]; Low=$range[0]; High=$range[1]; LowWeighted=$lo; HighWeighted=$hi; Swing=$move}
}
$tested | Sort-Object Swing -Descending | Format-Table -AutoSize
if ($Export) {
    $schedule = foreach ($id in $cases.Keys) { if ($id -ne 'F') { $base[$id].Rows } }
    $schedule | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-periods.csv')
    $tested | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    $columns = @('Id','Raw','Value','ExplicitPV','TVPV','TerminalValue','TermRev','TermEbit','TermNOPAT','TermNI',
        'R','InvestRate','TermInvestment','TermBorrow','TermCF','Growth10','PeakToTrough','P5diff','P10diff','RecoveryAssets','Claims')
    $caseSummaries = foreach ($id in $cases.Keys) { $base[$id] | Select-Object -Property $columns }
    $caseSummaries | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
}


