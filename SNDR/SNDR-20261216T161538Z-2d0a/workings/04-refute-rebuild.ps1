param([switch]$Details)
$ErrorActionPreference = 'Stop'

# USD and share counts in millions. Filed opening inputs and independently entered forecast anchors.
$rate = [decimal]0.0484 + [decimal]0.0462
$growth = [decimal]0.025
$shareCount = ([decimal]83029500 + 92344393 + 900000) / 1000000
$grossDebt = [decimal]50 + 340 + 3.6
$cash = [decimal]326.2
$marketables = [decimal]33.8
$ventureEquity = [decimal]137.3 + 3.4
$ventureNotes = [decimal]12.9 + 3.0
$minimumCash = [decimal]105
$bookCapital = [decimal]3097.4 + $grossDebt - ($cash + $marketables - $minimumCash) - $ventureEquity - $ventureNotes
$debtShare = $grossDebt / $bookCapital
$elapsedQ4 = [decimal]77 / 92
$remainingQ4 = [decimal]15 / 92
$nextCalendar = [decimal]350 / 365
$taxRate = [decimal]0.25
$federalRate = [decimal]0.21
$lossLimit = [decimal]0.80
$q4Estimate = [decimal[]](445,203,291,355,56,214,49,20,7,-4,107,128.8,11.1,6,5.3,1.5,4.5,2.5,-30,8)
$septNwc = [decimal]733.7 + 81.5 + 44.3 + 121.8 - 268 - 115.1 - 153.8 - 145.4
$septFixed = [decimal]2653.5 + 71.5 + 67.8
$septLease = [decimal]90.4 + 156.2
$otherOpLiabilities = [decimal]112.8 + 120.3
$otherOpAssets = $bookCapital - ($minimumCash + $septNwc + $septFixed + $septLease - [decimal]592.1 - $otherOpLiabilities)
$quarterOperatingIncome = $q4Estimate[6]+$q4Estimate[7]+$q4Estimate[8]+$q4Estimate[9]
$quarterCashChange = $quarterOperatingIncome - $q4Estimate[14] + $q4Estimate[15] - $q4Estimate[13] + $q4Estimate[10] - $q4Estimate[11] + $q4Estimate[16] - $q4Estimate[17] - $q4Estimate[18] - $q4Estimate[19]
$dividends = ([decimal]83029500 + 92344393)/1000000 * [decimal]0.20
$excess = $cash + $quarterCashChange*$elapsedQ4 - $dividends - $minimumCash + $marketables + $ventureEquity*[decimal]0.5 + $ventureNotes*[decimal]0.85

# P1/P5/P7/P10 inputs: dedicated tractors/yield in thousands, network tractors/miles in thousands/yield,
# rail orders in millions/yield/boxes, brokerage orders in millions/yield, lease units in thousands/yield in thousands.
$baseline = [decimal[]](8360,4.25,3350,86,2.82,.449,2500,26600,.970,1490,1.81,104)
$paths = [ordered]@{
    A = @{
        Probability = [decimal]0.60; Name = 'Dedicated Retention'; Bias = [decimal[]](-.006,0,-.003); Exit = [decimal]0; Growth = [decimal]0.033
        P5 = [decimal[]](9090,4.55,3500,85,2.80,.484,2583,28200,1.000,1480,1.93,112)
        P7 = [decimal[]](8070,4.36,2720,78,2.43,.443,2410,26900,.879,1370,1.65,102)
        P10 = [decimal[]](10200,5.09,3700,86,3.14,.520,2980,30000,1.100,1618,2.01,119)
    }
    B = @{
        Probability = [decimal]0.20; Name = 'Rail Conversion'; Bias = [decimal[]](-.006,-.005,-.004); Exit = [decimal]0; Growth = [decimal]0.041
        P5 = [decimal[]](9090,4.55,3350,85,2.77,.660,2650,33000,1.100,1500,1.93,112)
        P7 = [decimal[]](8070,4.36,2610,78,2.40,.625,2450,32500,.957,1390,1.65,102)
        P10 = [decimal[]](10200,5.09,3330,86,3.14,.920,2990,41500,1.240,1694,2.06,119)
    }
    C = @{
        Probability = [decimal]0.15; Name = 'Fleet Displacement'; Bias = [decimal[]](.014,0,0); Exit = [decimal]1; Growth = [decimal]0.021
        P5 = [decimal[]](5580,4.31,3260,83,2.80,.464,2586,27600,.946,1427,1.7,110)
        P7 = [decimal[]](4780,4.17,2540,77,2.40,.422,2370,26600,.810,1280,1.38,102)
        P10 = [decimal[]](5600,4.46,3380,84,2.99,.494,2935,28400,.960,1510,1.68,117)
    }
    D = @{
        Probability = [decimal]0.04; Name = 'Autonomous Disintermediation'; Bias = [decimal[]](.008,.012,.005); Exit = [decimal]1; Growth = [decimal]0.022
        P5 = [decimal[]](8850,4.46,2800,84,2.76,.477,2474,27600,.999,1482,1.84,112)
        P7 = [decimal[]](7720,4.28,2170,75,2.37,.421,2310,26300,.866,1360,1.58,104)
        P10 = [decimal[]](9600,5.01,1900,83,2.85,.461,2646,27000,1.040,1538,1.86,117)
    }
}
$stressProbability = [decimal]0.01
$fuelRate = [decimal[]](0,.53,.505,.48,.47,.47,.455,.44,.465,.485,.50)
$cycleCost = [decimal[]](0,0,.001,.001,0,0,.006,.013,.005,.002,0)
$resizeProgress = [decimal[]](0,0,.10,.30,.50,.68,.78,.87,.93,.97,1)
$cExitCost = [decimal[]](0,0,3,12,24,22,12,8,0,0,0)
$dExitCost = [decimal[]](0,0,0,0,9,12,15,12,0,0,0)
$timing = [decimal[]](0,12,8,4,2,0,0,0,0,0,0)
$stateCredits = [decimal[]](0,1.5,1.5,1.5,1.5,1.5,1.5,.5,.5,.5,0)

function FractionalDriver([decimal[]]$from,[decimal[]]$to,[decimal]$fraction) {
    $result = for ($i=0; $i -lt $from.Length; $i++) { $from[$i]*(1-$fraction) + $to[$i]*$fraction }
    return ,([decimal[]]$result)
}

function CalculateOperations([decimal[]]$u,[decimal]$activity,[decimal]$lease,[int]$year,[string]$id) {
    $driver = $paths[$id]
    $step = [decimal]($year-1)/9
    $ratePressure = $cycleCost[$year]
    $dedicated = $u[0]*$activity
    $network = $u[2]*$activity
    $trucks = $dedicated+$network
    $railOrders = $u[5]*$activity
    $boxes = $u[7]*(1+$activity)/2
    $brokerOrders = $u[8]*$activity
    $leaseSales = $u[10]*$u[11]*$activity
    $leaseInterest = $lease*[decimal]0.13
    $networkMileage = $network*$u[3]/1000
    $dedicatedRevenue = $dedicated*$u[1]*52/1000
    $networkRevenue = $networkMileage*$u[4]
    $roadRevenue = $dedicatedRevenue + $networkRevenue
    $railRevenue = $railOrders*$u[6]
    $brokerRevenue = $brokerOrders*$u[9]
    $roadFuel = $fuelRate[$year]*($networkMileage + $dedicated*[decimal]0.075)
    $railFuel = 790*$railOrders*$fuelRate[$year]
    $revenue = $roadRevenue + $railRevenue + $brokerRevenue + $roadFuel + $railFuel + 8*$brokerOrders + $leaseSales + $leaseInterest + 12
    $resize = [decimal[]](0,0,0,0,0,0)
    if ($id -eq 'C') { $resize = [decimal[]](.33,.061,.065,15,15,$cExitCost[$year]) }
    if ($id -eq 'D') { $resize = [decimal[]](.20,.035,.030,10,8,$dExitCost[$year]) }
    $progress = $resizeProgress[$year]
    $labor = ($dedicated*[decimal]0.093 + $network*[decimal]0.105)*(1+[decimal]0.212*$step)*(1-$progress*$resize[1])
    $contracting = $roadRevenue*([decimal]0.092+[decimal]0.004*$step-$ratePressure/3)
    $repair = $trucks*([decimal]0.028+[decimal]0.007*$step)*(1-$progress*$resize[2])
    $claims = $roadRevenue*([decimal]0.04+[decimal]0.003*$step)
    $siteCosts = 275*(1+[decimal]0.18*$step)*([decimal]0.63+[decimal]0.37*$trucks/11710)*(1-$progress*$resize[0])
    $pricingAndExit = $roadRevenue*(($driver.Bias[0]+[decimal]0.004)*$step+$ratePressure)+$resize[5]
    $truckDa = $trucks*([decimal]0.028+[decimal]0.004*$step)
    $truckProfit = $roadRevenue - $labor - $contracting - $repair - $claims - $siteCosts - $pricingAndExit - $truckDa - $roadFuel*[decimal]0.018
    $railDa = $boxes*([decimal]0.00195+[decimal]0.00025*$step)
    $railCost = $railRevenue*([decimal]0.575+$driver.Bias[1]*$step+$ratePressure/2) + $railOrders*(395+75*$step+150+36*$step+78+25*$step) + 52*(1+[decimal]0.18*$step) + $railDa + $railFuel*[decimal]0.008
    $brokerDa = [decimal]1.5*(1+$step/4)
    $brokerCost = $brokerRevenue*([decimal]0.800+($driver.Bias[2]+[decimal]0.006)*$step+$ratePressure/3) + $brokerOrders*(104+24*$step+144+37*$step-$resize[3]*$progress) + 11*(1+[decimal]0.15*$step) + $brokerDa
    $otherDa = 58*(1+[decimal]0.17*$step)
    $otherProfit = $leaseSales*[decimal]0.095+$leaseInterest+12-[decimal]21.4*(1+[decimal]0.18*$step)-$otherDa+$resize[4]*$progress
    return @{
        Truck=$truckProfit; Rail=$railRevenue-$railCost; Broker=$brokerRevenue-$brokerCost; Other=$otherProfit
        EBIT=$truckProfit+$railRevenue-$railCost+$brokerRevenue-$brokerCost+$otherProfit
        Revenue=$revenue; RailRevenue=$railRevenue; Trucks=$trucks; Boxes=$boxes; LeaseSales=$leaseSales; DA=$truckDa+$railDa+$brokerDa+$otherDa
    }
}

function ValuePath([string]$id,[decimal]$discount,[bool]$returnCorrection,[bool]$taxCorrection,[bool]$noBorrow,[bool]$freeze) {
    $driver = $paths[$id]
    $debt = $grossDebt - $q4Estimate[17]*$elapsedQ4
    $operatingCash = $minimumCash
    $tradeCapital = $septNwc+$elapsedQ4*$q4Estimate[18]
    $fixed = $septFixed+$elapsedQ4*($q4Estimate[11]-$q4Estimate[10])
    $lease = $septLease+$elapsedQ4*$q4Estimate[19]
    $deferred = [decimal]592.1+$elapsedQ4*($q4Estimate[12]-$q4Estimate[13])
    $equity = $operatingCash+$tradeCapital+$fixed+$lease+$otherOpAssets-$deferred-$otherOpLiabilities-$debt
    $previousTrucks = [decimal]11742
    $previousBoxes = [decimal]26331
    $losses = [decimal]0
    $pv = [decimal]0
    $factor = [decimal]1
    $annual = [Collections.Generic.List[object]]::new()
    for ($year=1; $year -le 10; $year++) {
        $step = [decimal]($year-1)/9
        if ($year -le 5) { $u = FractionalDriver $baseline $driver.P5 ([decimal]($year-1)/4) }
        elseif ($year -le 7) { $u = FractionalDriver $driver.P5 $driver.P7 ([decimal]($year-5)/2) }
        else { $u = FractionalDriver $driver.P7 $driver.P10 (@{8=[decimal]0.40;9=[decimal]0.86;10=[decimal]1}[$year]) }
        $activity = [decimal]1
        if ($year -eq 7 -or $year -eq 9) {
            $fixedRevenue = 12+$lease*[decimal]0.13
            $revenueAtFull = (CalculateOperations $u 1 $lease $year $id).Revenue
            if ($year -eq 7) { $target = $annual[4].Revenue*[decimal]0.8 }
            else { $target = (CalculateOperations $driver.P10 1 $lease 10 $id).Revenue/(1+$driver.Growth) }
            $activity = ($target-$fixedRevenue)/($revenueAtFull-$fixedRevenue)
        }
        $op = CalculateOperations $u $activity $lease $year $id
        $equipmentIndex = 1+[decimal]0.19*$step
        $replacement = $equipmentIndex*[decimal]1.10*($op.Trucks*[decimal]0.0298+$op.Boxes*[decimal]0.00217+61)
        $usedProceeds = $equipmentIndex*($op.Trucks*[decimal]0.007+$op.Boxes*[decimal]0.00032+11)
        if ($year -ge 2 -and $driver.Exit -eq 1 -and $previousTrucks -gt $op.Trucks) { $usedProceeds += ($previousTrucks-$op.Trucks)*[decimal]0.035 }
        $growthEquipment = [math]::Max([decimal]0,$op.Trucks-$previousTrucks)*[decimal]0.074 + [math]::Max([decimal]0,$op.Boxes-$previousBoxes)*[decimal]0.015
        $capex = $replacement-$usedProceeds+$growthEquipment
        $revenue = $op.Revenue; $ebit = $op.EBIT; $da = $op.DA
        if ($year -eq 1) {
            $quarterRevenue = $q4Estimate[0]+$q4Estimate[1]+$q4Estimate[2]+$q4Estimate[3]+$q4Estimate[4]+$q4Estimate[5]
            $revenue = $revenue*$nextCalendar+$quarterRevenue*$remainingQ4
            $ebit = $ebit*$nextCalendar+$quarterOperatingIncome*$remainingQ4
            $da = $da*$nextCalendar+$q4Estimate[10]*$remainingQ4
            $capex = $capex*$nextCalendar+$q4Estimate[11]*$remainingQ4
        }
        $priorEbit = $ebit
        $receivables = $revenue*(44-$step)/365
        $otherCurrentAssets = $revenue*[decimal]0.0416
        $otherCurrentLiab = $revenue*[decimal]0.0696
        if ($freeze -and $year -gt 5) {
            $frozen = $annual[4]
            $multiplier = $revenue/$frozen.Revenue
            $ebit = $frozen.Ebit*$multiplier
            $capex = $frozen.Capex*$multiplier
            $da = $frozen.DA*$multiplier
        }
        # Recompute payable from the actual EBIT used in this variant.
        $payables = ($revenue-$ebit)*17/365
        $closingTradeCapital = $receivables+$otherCurrentAssets-$otherCurrentLiab-$payables
        if ($freeze -and $year -gt 5) {
            $closingTradeCapital=$frozen.TradeCapital*$multiplier
            $receivables=$closingTradeCapital-$otherCurrentAssets+$otherCurrentLiab+$payables
            $oldPayables=($revenue-$priorEbit)*17/365
            if ($year -eq 10) { $classificationDelta=$payables-$oldPayables }
        }
        $closingCash = $minimumCash*$revenue/6250
        $workingInvestment = $closingCash+$closingTradeCapital-$operatingCash-$tradeCapital
        $leaseInvestment = $op.LeaseSales*[decimal]0.345-$lease*([decimal]0.255+[decimal]0.078)
        $debtRate = [decimal]0.056+[decimal]0.005*$step
        $interest = $debt*$debtRate
        $pretax = $ebit-$interest
        $positive = [math]::Max([decimal]0,$pretax)
        $used = [math]::Min($losses,$positive*$lossLimit)
        $losses += [math]::Max([decimal]0,-$pretax)-$used
        $bookTax = $positive*$taxRate
        $tailOfQ4 = [decimal]0
        if ($year -eq 1) { $tailOfQ4 = $remainingQ4*($q4Estimate[12]-$q4Estimate[13]) }
        $cashTax = [math]::Max([decimal]0,$bookTax-$used*$taxRate-$timing[$year]-$stateCredits[$year]-$tailOfQ4)
        $net = $pretax-$bookTax
        $taxInvestment = $cashTax-$bookTax
        $netReinvestment = $capex-$da+$workingInvestment+$leaseInvestment+$taxInvestment
        $borrow = [math]::Max(-$debt,$netReinvestment*$debtShare)
        if ($noBorrow) { $borrow = [decimal]0 }
        $owner = $net-$netReinvestment+$borrow
        $factor /= 1+$discount
        $pv += $owner*$factor
        $debt += $borrow; $equity += $net-$owner; $deferred -= $taxInvestment
        $lease += $leaseInvestment; $fixed += $capex-$da; $operatingCash = $closingCash; $tradeCapital = $closingTradeCapital
        $assets = $operatingCash+$receivables+$otherCurrentAssets+$fixed+$lease+$otherOpAssets
        $operatingObligations = $otherOpLiabilities+$deferred+$otherCurrentLiab+$payables
        $residual = $assets-$operatingObligations-$debt-$equity
        if ([math]::Abs($residual) -gt [decimal]0.000001) { throw "Balance sheet mismatch $id/$year $residual" }
        $annual.Add(@{Revenue=$revenue; Ebit=$ebit; DA=$da; Capex=$capex; TradeCapital=$tradeCapital; Net=$net; Borrow=$borrow; Owner=$owner; Interest=$interest; Tax=$bookTax; Capital=$assets-$operatingObligations; Residual=$residual; CashTax=$cashTax; OtherInvestment=$leaseInvestment+$taxInvestment; WC=$workingInvestment})
        $previousTrucks = $op.Trucks; $previousBoxes = $op.Boxes
    }
    $finalEbit = $annual[9].Ebit
    $terminalEbit = $finalEbit*(1+$growth)
    $terminalNet = ($terminalEbit-$debt*$debtRate)*(1-$taxRate)
    $terminalNopat = $terminalEbit*(1-$taxRate)
    $capitalReturn = $discount
    if (-not $returnCorrection -and $id -ne 'C') { $capitalReturn = [decimal]0.105 }
    $terminalInvestment = $terminalNopat*$growth/$capitalReturn
    $terminalBorrowing = $terminalInvestment*$debtShare
    if ($noBorrow) { $terminalBorrowing = [decimal]0 }
    $terminalOwner = $terminalNet-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($discount-$growth)
    $tailPv = [decimal]0
    $tail = [Collections.Generic.List[object]]::new()
    $availableLoss = $losses
    $tailFactor = $factor
    $tailEbit = $finalEbit
    $tailDebt = $debt
    if ($taxCorrection) {
        for ($year=11; $availableLoss -gt 0 -and $year -le 40; $year++) {
            $tailEbit *= 1+$growth
            $pretax = [math]::Max([decimal]0,$tailEbit-$tailDebt*$debtRate)
            $deduction = [math]::Min($availableLoss,$pretax*$lossLimit)
            $availableLoss -= $deduction
            $saving = $deduction*$federalRate
            $tailFactor /= 1+$discount
            $tailPv += $saving*$tailFactor
            $tail.Add(@{Year=$year; Pretax=$pretax; Deduction=$deduction; Remaining=$availableLoss; Saving=$saving; PV=$saving*$tailFactor})
            if (-not $noBorrow) { $tailDebt += $tailEbit*(1-$taxRate)*$growth/$capitalReturn*$debtShare }
        }
    }
    $raw = ($pv+$terminalValue*$factor+$excess+$tailPv)/$shareCount
    return @{
        Raw=$raw; Value=[math]::Max([decimal]0,$raw); Annual=$annual; Explicit=$pv; TerminalPv=$terminalValue*$factor
        Rate=$capitalReturn; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner; TerminalNopat=$terminalNopat; TerminalNet=$terminalNet
        TerminalValue=$terminalValue; Carry=$losses; Tail=$tail; TailPv=$tailPv; TerminalEbit=$terminalEbit; TerminalRevenue=$annual[9].Revenue*(1+$growth); ClassificationDelta=$classificationDelta
    }
}

$known = [decimal]121
for ($i=0; $i -lt 2; $i++) { $known /= [decimal]1.10 }
if ($known -ne 100) { throw 'Known discounting check failed' }
$probabilityTotal = $stressProbability
foreach ($path in $paths.Values) { $probabilityTotal += $path.Probability }
if ($probabilityTotal -ne 1) { throw 'Probability error' }
$stressAssets = [decimal]0.28*2653.5+50+[decimal]0.60*610+[decimal]0.50*$septLease+40+30
$stressClaims = [decimal]800+180+395+570+130
$stressRaw = ($stressAssets-$stressClaims)/$shareCount
for($i=0;$i -lt 3;$i++) { $stressRaw /= 1+$rate }
'Opening | r {0:P3} | shares {1:F6} | IC {2:F3} | L {3:P6} | excess {4:F6} | debt {5:F6} | operating WC {6:F4}' -f $rate,$shareCount,$bookCapital,$debtShare,$excess,($grossDebt-$q4Estimate[17]*$elapsedQ4),($septNwc+$q4Estimate[18]*$elapsedQ4)
$weighted = [decimal[]](0,0,0)
$printedWeighted = [decimal]0
$consensusModel = [ordered]@{P1Revenue=[decimal]0; P1Net=[decimal]0; P2Revenue=[decimal]0; P2Net=[decimal]0}
foreach ($id in $paths.Keys) {
    $prob = $paths[$id].Probability
    $old = ValuePath $id $rate $false $false $false $false
    $gate = ValuePath $id $rate $true $false $false $false
    $final = ValuePath $id $rate $true $true $false $false
    $minus = ValuePath $id ($rate-[decimal]0.01) $true $true $false $false
    $plus = ValuePath $id ($rate+[decimal]0.01) $true $true $false $false
    $no = ValuePath $id $rate $true $true $true $false
    $hold = ValuePath $id $rate $true $true $false $true
    $originalFreeze = ValuePath $id $rate $false $false $false $true
    $weighted[0] += $prob*$old.Value; $weighted[1] += $prob*$gate.Value; $weighted[2] += $prob*$final.Value
    $printedWeighted += $prob*[math]::Round($final.Value,2,[MidpointRounding]::AwayFromZero)
    $consensusModel.P1Revenue += $prob*$final.Annual[0].Revenue; $consensusModel.P1Net += $prob*$final.Annual[0].Net
    $consensusModel.P2Revenue += $prob*$final.Annual[1].Revenue; $consensusModel.P2Net += $prob*$final.Annual[1].Net
    '{0} | original {1:F8} | return gate {2:F8} | final {3:F8} | pre-fade original {4:F6} | final sensitivities {5:F6} / {6:F6} / {7:F6} / {8:F6}' -f $id,$old.Value,$gate.Value,$final.Value,$originalFreeze.Value,$minus.Value,$plus.Value,$no.Value,$hold.Value
    '{0} terminal | rev {1:F4} | EBIT {2:F4} | NI {3:F4} | NOPAT {4:F4} | reinvest {5:F4} | borrow {6:F4} | CF {7:F4} | TV {8:F4} | TVPV {9:F4} | tail PV {10:F4} | explicit PV {11:F4} | NOL {12:F4}' -f $id,$final.TerminalRevenue,$final.TerminalEbit,$final.TerminalNet,$final.TerminalNopat,$final.TerminalInvestment,$final.TerminalBorrowing,$final.TerminalOwner,$final.TerminalValue,$final.TerminalPv,$final.TailPv,$final.Explicit,$final.Carry
    '{0} operating | P1 revenue {1:F6} / EBIT {2:F6} / NI {3:F6} | P2 {4:F6} / {5:F6} | P5/10 revenues {6:F4}/{7:F4} | P5/10 margins {8:P4}/{9:P4} | P5/10 invested capital {10:F4}/{11:F4} | frozen accrual classification {12:F4}' -f $id,$final.Annual[0].Revenue,$final.Annual[0].Ebit,$final.Annual[0].Net,$final.Annual[1].Revenue,$final.Annual[1].Net,$final.Annual[4].Revenue,$final.Annual[9].Revenue,($final.Annual[4].Ebit/$final.Annual[4].Revenue),($final.Annual[9].Ebit/$final.Annual[9].Revenue),$final.Annual[4].Capital,$final.Annual[9].Capital,$hold.ClassificationDelta
    foreach ($t in $final.Tail) { '{0} tax tail | P{1} | pretax {2:F4} | deduction {3:F4} | remains {4:F4} | savings {5:F4} | PV {6:F4}' -f $id,$t.Year,$t.Pretax,$t.Deduction,$t.Remaining,$t.Saving,$t.PV }
    if ($Details) {
        for ($i=0;$i -lt 10;$i++) {
            $yr=$final.Annual[$i]
            '{0} P{1} | EBIT {2:F6} | NI {3:F6} | D&A {4:F6} | capex {5:F6} | WC {6:F6} | other {7:F6} | debt change {8:F6} | FCFE {9:F6} | balance residual {10:F9}' -f $id,($i+1),$yr.Ebit,$yr.Net,$yr.DA,$yr.Capex,$yr.WC,$yr.OtherInvestment,$yr.Borrow,$yr.Owner,$yr.Residual
        }
    }
}
'E | gross proceeds {0:F4} | claims {1:F4} | raw {2:F8} | final {3:F2}' -f $stressAssets,$stressClaims,$stressRaw,([math]::Max([decimal]0,$stressRaw))
'Weighted original {0:F8} | return gate {1:F8} | final {2:F8} | from printed per-share values {3:F8}' -f $weighted[0],$weighted[1],$weighted[2],$printedWeighted
'Weighted model | P1 revenue {0:F6} | net {1:F6} | EPS {2:F6} | P2 revenue {3:F6} | net {4:F6} | EPS {5:F6}' -f $consensusModel.P1Revenue,$consensusModel.P1Net,($consensusModel.P1Net/$shareCount),$consensusModel.P2Revenue,$consensusModel.P2Net,($consensusModel.P2Net/$shareCount)
