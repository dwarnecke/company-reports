param(
    [ValidateSet('Initial','Final')][string]$Version = 'Final',
    [switch]$Details,
    [switch]$SkipScreen
)
$ErrorActionPreference = 'Stop'

# USD millions except per share and explicitly unit-scaled inputs. Decimal rates are used throughout.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$shares = [decimal]176.273893
$basicShares = [decimal]175.373893
$recordDividend = [decimal]0.10
$septCash = [decimal]326.2
$marketable = [decimal]33.8
$privateEquityBook = [decimal]137.3 + [decimal]3.4
$privateNotesBook = [decimal]12.9 + [decimal]3.0
$companyBookEquity = [decimal]3097.4
$septDebt = [decimal]393.6
$septNwc = [decimal]299.0
$septLease = [decimal]246.6
$septFixed = [decimal]2653.5 + [decimal]71.5 + [decimal]67.8
$septDeferred = [decimal]592.1
$staticOperatingLiabilities = [decimal]233.1
$septAverageTrucks = [decimal]11742
$septContainers = [decimal]26331
$pastQ4Weight = [decimal]77 / [decimal]92
$stubQ4 = 1 - $pastQ4Weight
$stub27 = [decimal]350 / [decimal]365
$openingQuarter = @{
    Dedicated=[decimal]445; Network=[decimal]203; Intermodal=[decimal]291
    Logistics=[decimal]355; Other=[decimal]56; Fuel=[decimal]214
    TruckEbit=[decimal]49; RailEbit=[decimal]20; BrokerEbit=[decimal]7; OtherEbit=[decimal]-4
    DA=[decimal]107; NetCapex=[decimal]128.8; Wc=[decimal]-30; Lease=[decimal]8
    BookTax=[decimal]11.1; CashTax=[decimal]6; Interest=[decimal]5.3
    ExcessInterest=[decimal]1.5; SBC=[decimal]4.5; DebtPay=[decimal]2.5
}
$taxDeferral = [decimal[]](0,12,8,4,2,0,0,0,0,0,0)
$stateCredit = [decimal[]](0,1.5,1.5,1.5,1.5,1.5,1.5,0.5,0.5,0.5,0)
$maximumNolOffset = [decimal]0.80
$initial = @{
    Growth=[decimal]0.025; MoatR=[decimal]0.105; TruckCost=[decimal]0
    Maintenance=[decimal]1; RailBought=[decimal]0; BrokerBought=[decimal]0
    ARDays=[decimal]43; RailBOrders=[decimal]0.920; Tax=[decimal]0.25
    InterestSpread=[decimal]0; MinCash=[decimal]105; VentureRecovery=[decimal]0.50
    NoteRecovery=[decimal]0.85; Drawdown=[decimal]0.20; Resale=[decimal]1
    FuelYield=[decimal]1; Year1Volume=[decimal]1
    ResizeC=[decimal]0; ResizeD=[decimal]0
}
$after = @{
    Maintenance=[decimal]1.10
    TruckCost=[decimal]0.004
    BrokerBought=[decimal]0.006
    ResizeC=[decimal]1; ResizeD=[decimal]1
}
$bounds = [ordered]@{
    TruckCost=[decimal[]](-0.018,0.018); Maintenance=[decimal[]](0.88,1.18)
    RailBought=[decimal[]](-0.035,0.035); BrokerBought=[decimal[]](-0.020,0.020)
    Growth=[decimal[]](0.018,0.032); MoatR=[decimal[]](0.0946,0.120)
    ARDays=[decimal[]](38,49); RailBOrders=[decimal[]](0.75,1.04); Tax=[decimal[]](0.23,0.27)
    InterestSpread=[decimal[]](-0.0125,0.0125); MinCash=[decimal[]](70,150)
    VentureRecovery=[decimal[]](0.25,0.85); NoteRecovery=[decimal[]](0.6,1)
    Drawdown=[decimal[]](0.16,0.24); Resale=[decimal[]](0.75,1.15)
    FuelYield=[decimal[]](0.8,1.2); Year1Volume=[decimal[]](0.97,1.035)
}
if($Version -eq 'Final') {
    $bounds.ResizeC=[decimal[]](0.70,1.18)
    $bounds.ResizeD=[decimal[]](0.55,1.30)
}

# Anchors for volume and pricing. The timing is P1, P5, P7 trough and P10.
# d: dedicated tractors; dy: USD thousands per truck-week; n: network tractors;
# nm: thousand loaded miles per network tractor; ny: USD per loaded mile;
# io: million rail orders; iy: USD/rail order; box: containers;
# bo: million logistics orders (modeled proxy); by: USD/logistics order;
# lo: thousand sales-type lease originations; ly: USD thousand sales value per unit.
$commonAnchor = [decimal[]](8360,4.25,3350,86,2.82,0.449,2500,26600,0.970,1490,1.81,104)
$anchors = @{
    A=@{
        5=[decimal[]](9090,4.55,3500,85,2.80,0.484,2583,28200,1.000,1480,1.93,112)
        7=[decimal[]](8070,4.36,2720,78,2.43,0.443,2410,26900,0.879,1370,1.65,102)
        10=[decimal[]](10200,5.09,3700,86,3.14,0.520,2980,30000,1.1,1618,2.01,119)
    }
    B=@{
        5=[decimal[]](9090,4.55,3350,85,2.77,0.660,2650,33000,1.100,1500,1.93,112)
        7=[decimal[]](8070,4.36,2610,78,2.40,0.625,2450,32500,0.957,1390,1.65,102)
        10=[decimal[]](10200,5.09,3330,86,3.14,0.920,2990,41500,1.240,1694,2.06,119)
    }
    C=@{
        5=[decimal[]](5580,4.31,3260,83,2.80,0.464,2586,27600,0.946,1427,1.7,110)
        7=[decimal[]](4780,4.17,2540,77,2.40,0.422,2370,26600,0.810,1280,1.38,102)
        10=[decimal[]](5600,4.46,3380,84,2.99,0.494,2935,28400,0.960,1510,1.68,117)
    }
    D=@{
        5=[decimal[]](8850,4.46,2800,84,2.76,0.477,2474,27600,0.999,1482,1.84,112)
        7=[decimal[]](7720,4.28,2170,75,2.37,0.421,2310,26300,0.866,1360,1.58,104)
        10=[decimal[]](9600,5.01,1900,83,2.85,0.461,2646,27000,1.04,1538,1.86,117)
    }
}
$cases = [ordered]@{
    A=@{Name='Dedicated Retention'; P=[decimal]0.60; Moat=$true; TlBias=[decimal]-0.006; RailBias=[decimal]0.000; BrokerBias=[decimal]-0.003; P10growth=[decimal]0.033}
    B=@{Name='Rail Conversion'; P=[decimal]0.20; Moat=$true; TlBias=[decimal]-0.006; RailBias=[decimal]-0.005; BrokerBias=[decimal]-0.004; P10growth=[decimal]0.041}
    C=@{Name='Fleet Displacement'; P=[decimal]0.15; Moat=$false; TlBias=[decimal]0.014; RailBias=[decimal]0.000; BrokerBias=[decimal]0.000; P10growth=[decimal]0.021}
    D=@{Name='Autonomous Disintermediation'; P=[decimal]0.04; Moat=$true; TlBias=[decimal]0.008; RailBias=[decimal]0.012; BrokerBias=[decimal]0.005; P10growth=[decimal]0.022}
    E=@{Name='Credit Restructuring'; P=[decimal]0.01}
}
$stress = @{
    Year=3; OwnedPpeNetExit=[decimal]0.28; OpeningLiquidityLeft=[decimal]50
    TradeReceivables=[decimal]610; ReceivableRealization=[decimal]0.60
    LeaseRealization=[decimal]0.50; InventoryAndOther=[decimal]40; InvestmentRealization=[decimal]30
    DebtIncludingRescue=[decimal]800; SuperpriorityAndWindDown=[decimal]180
    TradeEmployeeAndLeaseClaims=[decimal]395; NetCasualty=[decimal]570; OtherAllowedClaims=[decimal]130
}

function Max0([decimal]$x) { if ($x -gt 0) { return $x }; return [decimal]0 }

function Get-Opening($s) {
    $physicalNet = $openingQuarter.TruckEbit+$openingQuarter.RailEbit+$openingQuarter.BrokerEbit+$openingQuarter.OtherEbit
    $cashDelta = $physicalNet - $openingQuarter.Interest + $openingQuarter.ExcessInterest - $openingQuarter.CashTax +
        $openingQuarter.DA - $openingQuarter.NetCapex - $openingQuarter.Wc - $openingQuarter.Lease +
        $openingQuarter.SBC - $openingQuarter.DebtPay
    $quarterDebt = $septDebt - $pastQ4Weight*$openingQuarter.DebtPay
    $octDistribution = $basicShares*$recordDividend
    $janDistribution = $basicShares*$recordDividend
    $available = $septCash+$pastQ4Weight*$cashDelta-$octDistribution-$janDistribution-$s.MinCash
    $bookInvest = $companyBookEquity+$septDebt-($septCash+$marketable-$s.MinCash)-$privateEquityBook-$privateNotesBook
    $other = $bookInvest-$s.MinCash-$septNwc-$septLease-$septFixed+$septDeferred+$staticOperatingLiabilities
    return @{
        Excess=$available+$marketable+$s.VentureRecovery*$privateEquityBook+$s.NoteRecovery*$privateNotesBook
        CashExcess=$available; BridgeDelta=$cashDelta*$pastQ4Weight; DeclaredDividend=$janDistribution
        L=$septDebt/$bookInvest; BookInvest=$bookInvest; Debt=$quarterDebt; Cash=$s.MinCash
        Nwc=$septNwc+$openingQuarter.Wc*$pastQ4Weight; Lease=$septLease+$openingQuarter.Lease*$pastQ4Weight
        Fixed=$septFixed+($openingQuarter.NetCapex-$openingQuarter.DA)*$pastQ4Weight
        Deferred=$septDeferred+($openingQuarter.BookTax-$openingQuarter.CashTax)*$pastQ4Weight
        Other=$other
    }
}

function Interpolate([decimal[]]$a,[decimal[]]$b,[decimal]$t) {
    $list = [decimal[]]::new($a.Count)
    for($i=0;$i -lt $list.Count;$i++) { $list[$i]=$a[$i]+($b[$i]-$a[$i])*$t }
    return ,$list
}

function Get-Units($id,[int]$y,$s) {
    $a=$anchors[$id]
    $end=[decimal[]]$a[10].Clone()
    if ($id -eq 'B') { $end[5]=$s.RailBOrders }
    if ($y -le 5) {
        $unit=Interpolate $commonAnchor $a[5] ([decimal]($y-1)/4)
    } elseif ($y -le 7) {
        $unit=Interpolate $a[5] $a[7] ([decimal]($y-5)/2)
    } else {
        $recovery = @{8=[decimal]0.40;9=[decimal]0.86;10=[decimal]1}
        $unit=Interpolate $a[7] $end $recovery[$y]
    }
    $salePriceSchedule=[decimal[]](0,0.53,0.505,0.48,0.47,0.47,0.455,0.44,0.465,0.485,0.50)
    $barrelProxy = $salePriceSchedule[$y] * $s.FuelYield
    return @{
        DT=$unit[0]; YieldD=$unit[1]; NT=$unit[2]; MilesN=$unit[3]; YieldN=$unit[4]
        RailOrders=$unit[5]; RailYield=$unit[6]; Box=$unit[7]; BrokerOrders=$unit[8]; BrokerYield=$unit[9]
        LeaseUnits=$unit[10]; LeaseYield=$unit[11]; FuelFactor=$barrelProxy
    }
}

function Get-Operating($u,[int]$y,$id,$s,[decimal]$lease,[decimal]$volumeMultiplier) {
    $fit=$cases[$id]
    $m=$volumeMultiplier
    $dt=$u.DT*$m
    $nt=$u.NT*$m
    $orders=$u.RailOrders*$m
    $broker=$u.BrokerOrders*$m
    $box=$u.Box*((1+$m)/2)
    $leaseSales=$u.LeaseUnits*$u.LeaseYield*$m
    $leaseInterest=$lease*[decimal]0.13
    $ded=$dt*$u.YieldD*52/1000
    $loaded=$nt*$u.MilesN/1000
    $net=$loaded*$u.YieldN
    $rail=$orders*$u.RailYield
    $log=$broker*$u.BrokerYield
    $other=$leaseSales+$leaseInterest+12
    $truckFuel=($loaded+$dt*[decimal]0.075)*$u.FuelFactor
    $railFuel=$orders*$u.FuelFactor*790
    $fuel=$truckFuel+$railFuel+$broker*8
    $step=[decimal]($y-1)/9
    $tightness=[decimal[]](0,0.000,0.001,0.001,0.000,0.000,0.006,0.013,0.005,0.002,0.000)
    $cycle=$tightness[$y]
    $resize=[decimal]0
    $overheadCut=[decimal]0; $wageCut=[decimal]0; $repairCut=[decimal]0
    $brokerSavings=[decimal]0; $otherSavings=[decimal]0; $exitCost=[decimal]0
    if($id -eq 'C' -or $id -eq 'D') {
        $resize=$s["Resize$id"]
        $phase=[decimal[]](0,0,0.10,0.30,0.50,0.68,0.78,0.87,0.93,0.97,1)
        if($id -eq 'C') {
            $overheadCut=[decimal]0.33; $wageCut=[decimal]0.061; $repairCut=[decimal]0.065
            $brokerSavings=[decimal]15; $otherSavings=[decimal]15
            $transition=[decimal[]](0,0,3,12,24,22,12,8,0,0,0)
        } else {
            $overheadCut=[decimal]0.20; $wageCut=[decimal]0.035; $repairCut=[decimal]0.030
            $brokerSavings=[decimal]10; $otherSavings=[decimal]8
            $transition=[decimal[]](0,0,0,0,9,12,15,12,0,0,0)
        }
        $exitCost=$transition[$y]*$resize
        $resize*=$phase[$y]
    }
    # Wage per tractor-year, productivity and mix, bought transport, repairs and overhead.
    $wage=($dt*[decimal]0.093+$nt*[decimal]0.105)*(1+[decimal]0.212*$step)*(1-$wageCut*$resize)
    $truckPurchased=($ded+$net)*([decimal]0.092+[decimal]0.004*$step-$cycle/3)
    $truckRepair=($dt+$nt)*([decimal]0.028+[decimal]0.007*$step)*(1-$repairCut*$resize)
    $truckClaims=($ded+$net)*([decimal]0.040+[decimal]0.003*$step)
    $truckOther=(275*(1+[decimal]0.18*$step))*( [decimal]0.63+[decimal]0.37*($dt+$nt)/11710 )*(1-$overheadCut*$resize)
    $truckAdjustment=($ded+$net)*(($fit.TlBias+$s.TruckCost)*$step+$cycle)+$exitCost
    $truckDa=($dt+$nt)*([decimal]0.028+[decimal]0.004*$step)
    $truckEbit=$ded+$net-$wage-$truckPurchased-$truckRepair-$truckClaims-$truckOther-$truckAdjustment-$truckDa-$truckFuel*[decimal]0.018
    # Per-load rail and dray earn and cost, with real density improving in B.
    $railBought=$rail*([decimal]0.575 + ($fit.RailBias+$s.RailBought)*$step + $cycle/2)
    $railWage=$orders*(395+75*$step)
    $railSupplies=$orders*(150+36*$step)
    $railOther=52*(1+[decimal]0.18*$step)+$orders*(78+25*$step)
    $railDa=$box*([decimal]0.00195+[decimal]0.00025*$step)
    $railEbit=$rail-$railBought-$railWage-$railSupplies-$railOther-$railDa-$railFuel*[decimal]0.008
    $brokerPaid=$log*([decimal]0.800+($fit.BrokerBias+$s.BrokerBought)*$step+$cycle/3)
    $brokerWages=$broker*(104+24*$step)
    $brokerOther=$broker*(144+37*$step-$brokerSavings*$resize)+11*(1+[decimal]0.15*$step)
    $brokerDa=[decimal]1.5*(1+$step/4)
    $brokerEbit=$log-$brokerPaid-$brokerWages-$brokerOther-$brokerDa
    $otherDa=58*(1+[decimal]0.17*$step)
    $otherEbit=$leaseSales*[decimal]0.095+$leaseInterest+12-(21.4*(1+[decimal]0.18*$step))-$otherDa+$otherSavings*$resize
    $da=$truckDa+$railDa+$brokerDa+$otherDa
    return @{
        Dedicated=$ded; Network=$net; Intermodal=$rail; Logistics=$log; Other=$other; Fuel=$fuel
        Revenue=$ded+$net+$rail+$log+$other+$fuel
        TLEbit=$truckEbit; RailEbit=$railEbit; BrokerEbit=$brokerEbit; OtherEbit=$otherEbit
        EBIT=$truckEbit+$railEbit+$brokerEbit+$otherEbit; DA=$da; DT=$dt; NT=$nt
        DYield=$u.YieldD; NLoaded=$loaded; NYield=$u.YieldN; RailOrders=$orders; RailYield=$u.RailYield
        Box=$box; BrokerOrders=$broker; BrokerYield=$u.BrokerYield; LeaseSales=$leaseSales
        Wages=$wage+$railWage+$brokerWages; TLPurchased=$truckPurchased; TLRepair=$truckRepair
        TLClaims=$truckClaims; RailPurchased=$railBought; BrokerPurchased=$brokerPaid
    }
}

function Model($id,$s,[decimal]$rate,[bool]$noNew,[bool]$fixedRatios) {
    $capital=Get-Opening $s
    if ($id -eq 'E') {
        $assets=$stress.OwnedPpeNetExit*[decimal]2653.5+$stress.OpeningLiquidityLeft+
            $stress.TradeReceivables*$stress.ReceivableRealization+$septLease*$stress.LeaseRealization+
            $stress.InventoryAndOther+$stress.InvestmentRealization
        $claims=$stress.DebtIncludingRescue+$stress.SuperpriorityAndWindDown+
            $stress.TradeEmployeeAndLeaseClaims+$stress.NetCasualty+$stress.OtherAllowedClaims
        $factor=[decimal]1
        for($t=0;$t -lt $stress.Year;$t++) { $factor/=(1+$rate) }
        $unfloored=($assets-$claims)*$factor/$shares
        return @{Value=(Max0 $unfloored); Raw=$unfloored; StressAssets=$assets; StressClaims=$claims; PV=(Max0 ($assets-$claims))*$factor; TVPV=[decimal]0}
    }
    $rows=[System.Collections.Generic.List[object]]::new()
    $debt=$capital.Debt; $nwc=$capital.Nwc; $lease=$capital.Lease; $fixed=$capital.Fixed
    $deferred=$capital.Deferred; $opCash=$capital.Cash
    $priorTrucks=$septAverageTrucks; $priorBox=$septContainers
    $openingEquity=$opCash+$nwc+$lease+$fixed+$capital.Other-$staticOperatingLiabilities-$deferred-$debt
    $equity=$openingEquity; $lastRevenue=[decimal]6116.5; $priorIncomeTaxLoss=[decimal]0
    $pv=[decimal]0; $df=[decimal]1
    for($y=1;$y -le 10;$y++) {
        $unit=Get-Units $id $y $s
        $mult=[decimal]1
        if($y -eq 1) { $mult=$s.Year1Volume }
        $o=Get-Operating $unit $y $id $s $lease $mult
        if($y -eq 7 -or $y -eq 9) {
            if($y -eq 7) { $target=$rows[4].Revenue*(1-$s.Drawdown) }
            else {
                $finalUnit=Get-Units $id 10 $s
                $future=Get-Operating $finalUnit 10 $id $s $lease 1
                $target=$future.Revenue/(1+$cases[$id].P10growth)
            }
            # Recompute with physical volumes so GDP-type shocks do not silently reprice contracts.
            for($k=0;$k -lt 5;$k++) {
                $mult=$mult*$target/$o.Revenue
                $o=Get-Operating $unit $y $id $s $lease $mult
            }
        }
        $trucks=$o.DT+$o.NT
        $costInflation=1+[decimal]0.19*[decimal]($y-1)/9
        $disposals=($trucks*[decimal]0.0070+$o.Box*[decimal]0.00032+11)*$costInflation*$s.Resale
        if($y -ge 2 -and ($id -eq 'C' -or $id -eq 'D')) {
            $disposals+=(Max0 ($priorTrucks-$trucks))*[decimal]0.035*$s["Resize$id"]*$s.Resale
        }
        $grossMaint=($trucks*[decimal]0.0298+$o.Box*[decimal]0.00217+61)*$costInflation*$s.Maintenance
        $growthCapex=(Max0 ($trucks-$priorTrucks))*[decimal]0.074 + (Max0 ($o.Box-$priorBox))*[decimal]0.015
        $capex=$grossMaint-$disposals+$growthCapex
        $sb=[decimal]17.2*(1+[decimal]0.026*($y-1))
        if($y -eq 1) {
            $o.Dedicated=$o.Dedicated*$stub27+$openingQuarter.Dedicated*$stubQ4
            $o.Network=$o.Network*$stub27+$openingQuarter.Network*$stubQ4
            $o.Intermodal=$o.Intermodal*$stub27+$openingQuarter.Intermodal*$stubQ4
            $o.Logistics=$o.Logistics*$stub27+$openingQuarter.Logistics*$stubQ4
            $o.Other=$o.Other*$stub27+$openingQuarter.Other*$stubQ4
            $o.Fuel=$o.Fuel*$stub27+$openingQuarter.Fuel*$stubQ4
            $o.Revenue=$o.Dedicated+$o.Network+$o.Intermodal+$o.Logistics+$o.Other+$o.Fuel
            $o.TLEbit=$o.TLEbit*$stub27+$openingQuarter.TruckEbit*$stubQ4
            $o.RailEbit=$o.RailEbit*$stub27+$openingQuarter.RailEbit*$stubQ4
            $o.BrokerEbit=$o.BrokerEbit*$stub27+$openingQuarter.BrokerEbit*$stubQ4
            $o.OtherEbit=$o.OtherEbit*$stub27+$openingQuarter.OtherEbit*$stubQ4
            $o.EBIT=$o.TLEbit+$o.RailEbit+$o.BrokerEbit+$o.OtherEbit
            $o.DA=$o.DA*$stub27+$openingQuarter.DA*$stubQ4
            $capex=$capex*$stub27+$openingQuarter.NetCapex*$stubQ4
            $sb=$sb*$stub27+$openingQuarter.SBC*$stubQ4
        }
        # SBC is inside driver, staff and corporate operating costs. No cash-flow addback.
        $arDays=$s.ARDays + ([decimal]1*[decimal](10-$y)/9)
        $ar=$o.Revenue*$arDays/365
        $otherWcAssets=$o.Revenue*[decimal]0.0416
        $tradePay=($o.Revenue-$o.EBIT)*[decimal]17/365
        $otherWcLiab=$o.Revenue*[decimal]0.0696
        $targetWc=$ar+$otherWcAssets-$tradePay-$otherWcLiab
        if($fixedRatios -and $y -gt 5) {
            $ref=$rows[4]
            $o.EBIT=$o.Revenue*$ref.EBIT/$ref.Revenue
            $capex=$o.Revenue*$ref.Capex/$ref.Revenue
            $o.DA=$o.Revenue*$ref.DA/$ref.Revenue
            $targetWc=$o.Revenue*$ref.Nwc/$ref.Revenue
            $ar=$targetWc-$otherWcAssets+$tradePay+$otherWcLiab
        }
        $targetCash=$s.MinCash*$o.Revenue/[decimal]6250
        $wc=$targetWc-$nwc+$targetCash-$opCash
        # Net lease funding is new bookings minus lease principal, residual proceeds and credit attrition.
        $origLease=$o.LeaseSales*[decimal]0.345
        $leasePrincipal=$lease*[decimal]0.255
        $leaseResidual=$lease*[decimal]0.078
        $newLease=$lease+$origLease-$leasePrincipal-$leaseResidual
        $costDebt=([decimal]0.056+[decimal]0.005*[decimal]($y-1)/9)+$s.InterestSpread
        $interest=$debt*$costDebt
        $preTax=$o.EBIT-$interest
        $taxable=Max0 $preTax
        $lossUsed=$priorIncomeTaxLoss
        if($lossUsed -gt $taxable*$maximumNolOffset) { $lossUsed=$taxable*$maximumNolOffset }
        $priorIncomeTaxLoss=$priorIncomeTaxLoss-$lossUsed+(Max0 (-$preTax))
        $bookTax=$taxable*$s.Tax
        $q4TaxDifference=[decimal]0
        if($y -eq 1) { $q4TaxDifference=($openingQuarter.BookTax-$openingQuarter.CashTax)*$stubQ4 }
        $cashTax=Max0 ($bookTax-$lossUsed*$s.Tax-$stateCredit[$y]-$taxDeferral[$y]-$q4TaxDifference)
        $taxTiming=$bookTax-$cashTax
        $otherInvestment=$newLease-$lease-$taxTiming
        $ni=$preTax-$bookTax
        $invest=$capex-$o.DA+$wc+$otherInvestment
        $borrow=$invest*$capital.L
        if($noNew) { $borrow=[decimal]0 }
        if($borrow -lt -$debt) { $borrow=-$debt }
        $fcfe=$ni-$invest+$borrow
        $df/=(1+$rate)
        $pv+=$fcfe*$df
        $fixed+=$capex-$o.DA; $nwc=$targetWc; $lease=$newLease
        $opCash=$targetCash; $deferred+=$taxTiming; $debt+=$borrow
        $equity+=$ni-$fcfe
        $assets=$opCash+$ar+$otherWcAssets+$fixed+$lease+$capital.Other
        $opLiab=$tradePay+$otherWcLiab+$staticOperatingLiabilities+$deferred
        if ([math]::Abs([decimal]($assets-$opLiab-$debt-$equity)) -gt [decimal]0.000001) { throw "Balance failure ($id, $y)." }
        $rows.Add([pscustomobject]@{
            Y=$y; Dedicated=$o.Dedicated; Network=$o.Network; I=$o.Intermodal; Logistics=$o.Logistics
            OtherFuel=$o.Other+$o.Fuel; Rev=$o.Revenue; Revenue=$o.Revenue; Growth=$o.Revenue/$lastRevenue-1
            TL=$o.TLEbit; Rail=$o.RailEbit; Broker=$o.BrokerEbit; Other=$o.OtherEbit; EBIT=$o.EBIT
            Interest=$interest; BookTax=$bookTax; CashTax=$cashTax; NI=$ni; SBC=$sb; DA=$o.DA
            Capex=$capex; WC=$wc; OtherInv=$otherInvestment; Borrow=$borrow; FCFE=$fcfe; PV=$fcfe*$df; RemainingLoss=$priorIncomeTaxLoss
            Cash=$opCash; AR=$ar; OtherWA=$otherWcAssets; AP=$tradePay; OtherWL=$otherWcLiab
            Nwc=$nwc; Fixed=$fixed; Lease=$lease; Deferred=$deferred; Assets=$assets; OpLiab=$opLiab; Debt=$debt; Equity=$equity
            DT=$o.DT; DYield=$o.DYield; NT=$o.NT; NLoaded=$o.NLoaded; NYield=$o.NYield
            RailOrders=$o.RailOrders; RailYield=$o.RailYield; Containers=$o.Box; BrokerOrders=$o.BrokerOrders; BrokerYield=$o.BrokerYield
            OperatingLabor=$o.Wages; TruckBought=$o.TLPurchased; TruckRepair=$o.TLRepair; TruckClaims=$o.TLClaims
            RailBought=$o.RailPurchased; BrokeragePaid=$o.BrokerPurchased; LeaseBookings=$origLease
            LeaseCollections=$leasePrincipal; LeaseResidual=$leaseResidual; Resale=$disposals; GrowthCapex=$growthCapex
        })
        $priorTrucks=$trucks; $priorBox=$o.Box; $lastRevenue=$o.Revenue
    }
    $final=$rows[9]
    $g=$s.Growth
    $return=$rate
    if($cases[$id].Moat) { $return=$s.MoatR }
    if($rate -le $g) { throw 'Discount rate must exceed growth.' }
    $terminalEbit=$final.EBIT*(1+$g)
    $terminalNopat=$terminalEbit*(1-$s.Tax)
    $terminalIncome=($terminalEbit-$final.Debt*$costDebt)*(1-$s.Tax)
    $terminalInvest=$g/$return*$terminalNopat
    $terminalBorrow=$capital.L*$terminalInvest
    if($noNew) { $terminalBorrow=[decimal]0 }
    $terminalCf=$terminalIncome-$terminalInvest+$terminalBorrow
    $terminalValue=$terminalCf/($rate-$g)
    $raw=($pv+$terminalValue*$df+$capital.Excess)/$shares
    return @{
        Value=(Max0 $raw); Raw=$raw; Rows=$rows; PV=$pv; TV=$terminalValue; TVPV=$terminalValue*$df; R=$return
        TermNI=$terminalIncome; TermNOPAT=$terminalNopat; TermInv=$terminalInvest; TermBorrow=$terminalBorrow
        TermCF=$terminalCf; TermEbit=$terminalEbit; TermRev=$final.Revenue*(1+$g)
    }
}

function Weighted($s,[decimal]$rate,[bool]$noNew,[bool]$fixedRatios) {
    $result=[decimal]0
    foreach($id in $cases.Keys) {
        $val=Model $id $s $rate $noNew $fixedRatios
        $result+=$cases[$id].P*$val.Value
    }
    return $result
}

$check=[decimal]121
for($y=1;$y -le 2;$y++) { $check/= [decimal]1.1 }
if($check -ne 100) { throw 'Known discounting check failed.' }
$sum=[decimal]0
foreach($case in $cases.Values) { $sum+=$case.P }
if($sum -ne 1) { throw 'Probabilities do not sum to one.' }
$state=$initial.Clone()
if($Version -eq 'Final') { foreach($key in $after.Keys) { $state[$key]=$after[$key] } }

$c=Get-Opening $state
'Mode {0} | Treasury {1} | ERP {2} | r {3} | Shares {4} | Excess {5:N3} | Cash excess {6:N3} | Bridge cash movement before dividends {7:N3} | IC {8:N3} | L {9:N8} | Opening debt {10:N3}' -f $Version,$treasury,$erp,$baseRate,$shares,$c.Excess,$c.CashExcess,$c.BridgeDelta,$c.BookInvest,$c.L,$c.Debt
'Opening carry | op cash {0:N2} | NWC {1:N2} | fixed {2:N2} | leases {3:N2} | other op assets {4:N2} | other op liability {5:N2} | deferred {6:N2}' -f $c.Cash,$c.Nwc,$c.Fixed,$c.Lease,$c.Other,$staticOperatingLiabilities,$c.Deferred
$results=@{}
foreach($id in $cases.Keys) {
    $v=Model $id $state $baseRate $false $false
    $results[$id]=$v
    $minus=Model $id $state ($baseRate-[decimal]0.01) $false $false
    $plus=Model $id $state ($baseRate+[decimal]0.01) $false $false
    $no=Model $id $state $baseRate $true $false
    $frozen=Model $id $state $baseRate $false $true
    '{0} {1}: weighted p {2:N2}; value/share {3:N4}, raw {4:N4}, PV periods {5:N2}, PV terminal {6:N2}; sensitivities {7:N4} / {8:N4} / {9:N4} / {10:N4}' -f $id,$cases[$id].Name,$cases[$id].P,$v.Value,$v.Raw,$v.PV,$v.TVPV,$minus.Value,$plus.Value,$no.Value,$frozen.Value
    if($id -eq 'E') {
        'E stress assets {0:N2}; claims {1:N2}' -f $v.StressAssets,$v.StressClaims
        continue
    }
    $last=$v.Rows[9]
    '{0} terminal | R {1:P3} | reinvestment rate {2:P3} | Rev {3:N2} | EBIT {4:N2} | NI {5:N2} | NOPAT {6:N2} | Investment {7:N2} | Borrow {8:N2} | FCFE {9:N2} | TV {10:N2} | Margin {11:P2} | P10 revenue growth {12:P2}' -f $id,$v.R,($state.Growth/$v.R),$v.TermRev,$v.TermEbit,$v.TermNI,$v.TermNOPAT,$v.TermInv,$v.TermBorrow,$v.TermCF,$v.TV,($last.EBIT/$last.Revenue),$last.Growth
    if($Details) {
        'P|D/N/I/L/O+F|Revenue|TL/Rail/Broker/Other EBIT|EBIT/margin|Int/book tax/cash tax|NI|DA|Capex/WC/Other|Borrow|FCFE'
        foreach($p in $v.Rows) {
            '{0}|{1:N0}/{2:N0}/{3:N0}/{4:N0}/{5:N0}|{6:N0}|{7:N0}/{8:N0}/{9:N0}/{10:N0}|{11:N0}/{12:P1}|{13:N0}/{14:N0}/{15:N0}|{16:N0}|{17:N0}|{18:N0}/{19:N0}/{20:N0}|{21:N0}|{22:N0}' -f $p.Y,$p.Dedicated,$p.Network,$p.I,$p.Logistics,$p.OtherFuel,$p.Rev,$p.TL,$p.Rail,$p.Broker,$p.Other,$p.EBIT,($p.EBIT/$p.Rev),$p.Interest,$p.BookTax,$p.CashTax,$p.NI,$p.DA,$p.Capex,$p.WC,$p.OtherInv,$p.Borrow,$p.FCFE
        }
        'P|Cash/NWC|Fixed|Lease|Gross assets|Operating liabilities|Debt|Operating equity|DCF PV|Remaining tax loss'
        foreach($p in $v.Rows) {
            '{0}|{1:N0}/{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}' -f $p.Y,$p.Cash,$p.Nwc,$p.Fixed,$p.Lease,$p.Assets,$p.OpLiab,$p.Debt,$p.Equity,$p.PV,$p.RemainingLoss
        }
        'P|Ded trucks/rev per week(000)|Network loaded MM miles/USD per mile|Rail 000 orders/USD per order/boxes|Broker 000 orders/USD per order'
        foreach($p in $v.Rows) {
            '{0}|{1:N0}/{2:N2}|{3:N1}/{4:N2}|{5:N0}/{6:N0}/{7:N0}|{8:N0}/{9:N0}' -f $p.Y,$p.DT,$p.DYield,$p.NLoaded,$p.NYield,($p.RailOrders*1000),$p.RailYield,$p.Containers,($p.BrokerOrders*1000),$p.BrokerYield
        }
    }
}
$weighted=[decimal]0
foreach($id in $cases.Keys) { $weighted+=$cases[$id].P*$results[$id].Value }
'Weighted share value {0:N6}' -f $weighted
if (-not $SkipScreen) {
    $screen=foreach($key in $bounds.Keys) {
        $low=$state.Clone(); $high=$state.Clone()
        $low[$key]=$bounds[$key][0]; $high[$key]=$bounds[$key][1]
        $valLow=Weighted $low $baseRate $false $false
        $valHigh=Weighted $high $baseRate $false $false
        [pscustomobject]@{Key=$key;Low=$low[$key];High=$high[$key];ValLow=$valLow;ValHigh=$valHigh;Spread=[math]::Abs([decimal]($valHigh-$valLow))}
    }
    foreach($s in ($screen | Sort-Object Spread -Descending)) {
        '{0} {1} to {2} | endpoint values {3:N4} / {4:N4} | spread {5:N4}' -f $s.Key,$s.Low,$s.High,$s.ValLow,$s.ValHigh,$s.Spread
    }
}
