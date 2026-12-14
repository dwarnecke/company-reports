param([switch]$Save)
$ErrorActionPreference = 'Stop'
# USD millions, millions of securities, rates as decimals except driver knots in percentage points.
$valuationDate = [datetime]'2026-12-11'
$rate = [decimal]0.0493 + [decimal]0.0462
$longGrowth = [decimal]0.025
$commonShares = [decimal]102.801615
$exchangeables = [decimal]5.115961
$awards = [decimal]0.025
$shares = $commonShares + $exchangeables + $awards
$cash = [decimal]1159.872 - [decimal]131.3 + [decimal]190
$cashFloor = [decimal]400
$accessReserve = [decimal]130
$derivativeAsset = [decimal]8.885
$opDerivativeLiability = [decimal]2.542
$investmentHedge = [decimal]8.965
$openingDrawnDebt = [decimal]0
$bookEquity = [decimal]4715.541
$capital = $bookEquity - ([decimal]1159.872 - $cashFloor - $accessReserve)
$debtShare = $openingDrawnDebt / $capital
$firstNine = @(4686.218,1405.176,1139.234)
$fourth = @(2085,590,405)
$yearSales = [decimal]7230.628 + ([decimal]3030 + [decimal]3130)/2
$leftQ4 = [decimal]0.54
$firstFY27 = [decimal]0.845
$q4Rates = @(@(36.4,9.8,25.4),@(22.9,12.6,24.0),@(30.4,16.3,28.8))
$q4Central = [decimal]382
$q4Sbc = [decimal]27
$q4Capex = [decimal]0.52*([decimal]635-[decimal]429.738)
$q4Da = [decimal]145
$q4IncomeTax = [decimal]0.305
$cashFootwear = [decimal]16
$bookFootwear = ([decimal]30+[decimal]35)/2*(1-$q4IncomeTax)
$mix = @(@(0.475,0.425,0.10),@(0.49,0.43,0.08),@(0.41,0.38,0.21))
$openingStock = [decimal]1994.100 - 150
$tradeAssetsGross = [decimal]239.036 + [decimal]194.570 + 20
$tradeLiabsGross = [decimal]335.646 + [decimal]715.717 + [decimal]166.164 + [decimal]268.719 + [decimal]33.026 - 40
$netTaxOpening = [decimal]526.847 - [decimal]106.078
$netTaxRelease = $netTaxOpening - ([decimal]352.469-[decimal]43.948)
$taxReleaseFractions = @(0.50,0.32,0.18)
$openingPpe = [decimal]2058.762 + 34
$openingOther = [decimal]333.547 + 7
$otherLiab = [decimal]69.261
$goodwillIntangibles = [decimal]173.416 + [decimal]0.584
$openingLeaseLiab = [decimal]345.346 + [decimal]1832.172
$leaseGap = $openingLeaseLiab - [decimal]1979.188
$leaseWeight = @(0.58,0.22,0.20)
$merchandiseMove = [decimal]0.40
$usCompMove = [decimal]-0.55
$capexMove = [decimal]-0.25
$size5 = @(14300,11500,8800,10500)
$size10 = @(20500,14700,9600,13000)
$estateAssets = @(150,720,135,277.5,175,50)
$estateClaims = @(350,330,520,150,700,150)
$stressPeriod = 4
# Filed results are FY25 / FY26 9M / FY25 9M, respectively.
$actual = [ordered]@{
    Revenue=@(11102.600,7230.628,7461.799); EBIT=@(2210.615,996.782,1398.325)
    NI=@(1579.183,715.721,992.312); Tax=@(659.784,312.734,433.390)
    Pretax=@(2238.967,1028.455,1425.702); DA=@(496.228,423.243,361.703)
    Capex=@(680.802,429.738,497.602); SBC=@(62.203,73.301,37.805)
}
$latestRefund = [decimal]219.9
$proxyContest = [decimal]24.8
$latestRefundInterest = [decimal]7.9
$recentQuarterSales = [decimal]2343.394
$recentQuarterEbit = [decimal]266.183
$recentQuarterRefund = [decimal]85.5
# Stated operating drivers transcribed from Model, without importing its functions or schedules.
$scenarios = @(
    @{
        Id='A'; Name='Global Premium'; Probability=[decimal]0.35; F27=@(-6,10,4)
        Space=@(@(1,2,2.4,2.5,2.5,2,2.0,1.4,1),@(7,9,9,8,7,6,5,3,2),@(6,8,9,9,8,7,6,4,2.5))
        Comp=@(@(1.5,4,5.5,5.5,5.5,4.5,4.5,3,2.1),@(4,5,6,6,6,5.5,5,4,2.7),@(3,5,6,6.5,6.5,5.5,5.5,4,2.7))
        Digital=@(1.0,1.8,2.2); Other=@(1.3,3.0,4.8); Basket=@(2,2,2)
        C1=@(@(34.0,10.8,28.0),@(23.0,14.1,26.8),@(29.8,17.8,32.5))
        C3=@(@(32.8,10.1,27.2),@(23.2,13.5,26.6),@(29.1,16.8,31.4))
        C6=@(@(31.4,9.3,25.8),@(23.2,12.9,25.9),@(28.5,15.6,30.2))
        C10=@(@(31.7,9.7,26.0),@(24.0,13.2,26.0),@(28.9,15.6,30.1))
        Central=@(14.8,13.8,12.7,12.9); Sbc=@(0.95,0.86,0.82,0.80)
        Capex=@(6.3,6.6,6.7,6.3); DA=@(5.1,5.0,4.8,4.8); OtherCap=@(1.05,1.10,1.10,1.05)
        InvDays=@(190,177,169,172); PayDays=@(41,43,44,43); Tax=@(30.5,29.7,29.2,29.0)
        R=[decimal]0.13
    },
    @{
        Id='B'; Name='Core Franchise'; Probability=[decimal]0.40; F27=@(-8,7,2)
        Space=@(@(0,1,1.2,1.3,1.4,1.4,1.7,1.4,1),@(5,4,4,3.5,3.5,3,3,2.5,2),@(4.5,4.2,4,4,4,4,4,3,2))
        Comp=@(@(0,2,3.3,3.8,3.6,3.6,3.6,3.0,2.1),@(1,1,1.5,2,2.5,2.5,2.5,2.5,2),@(0,1.1,2,2.5,3,3.0,3.2,3.1,2.3))
        Digital=@(0.8,1.0,1.3); Other=@(1,1.4,3.8); Basket=@(1.7,1.8,1.8)
        C1=@(@(34.5,11.0,28.2),@(23.4,14.4,27.0),@(30.3,18.1,33.0))
        C3=@(@(33.3,10.7,27.8),@(24.2,14.5,27.3),@(30.3,17.8,32.5))
        C6=@(@(32.8,10.1,27.1),@(24.9,14.6,27.2),@(30.0,16.8,31.8))
        C10=@(@(32.9,10.1,26.9),@(25.3,14.8,27.2),@(30.0,16.7,31.7))
        Central=@(15.2,14.8,14.0,13.7); Sbc=@(0.95,0.88,0.82,0.80)
        Capex=@(6.0,5.9,5.9,5.7); DA=@(5.2,5.0,4.7,4.55); OtherCap=@(1.0,1.00,1.0,1.0)
        InvDays=@(198,185,180,180); PayDays=@(40,41,42,42); Tax=@(30.5,29.8,29.5,29.5)
        R=$null
    },
    @{
        Id='C'; Name='Premium Erosion'; Probability=[decimal]0.20; F27=@(-11,2,-1)
        Space=@(@(-2,-2.5,-2.0,-0.7,-0.4,-0.2,0,0,0),@(2,1.7,1.5,1.5,1,1,1,1,1),@(1.5,1.0,0.5,0.6,0.8,0.8,1,1,1))
        Comp=@(@(-6,-4,-2,-0.8,1.7,1.8,1.8,1.9,2.0),@(0,-1,0,0.3,2,2.2,2.4,2.4,2.0),@(-1.5,-0.8,-0.1,0.5,2.3,2.3,2.5,2.5,2.1))
        Digital=@(0.2,0.4,0.5); Other=@(1.1,1.0,1.5); Basket=@(0.1,0.7,0.6)
        C1=@(@(35.1,11.5,28.5),@(24.1,14.9,27.4),@(31.0,18.8,33.2))
        C3=@(@(36.4,12.1,29.6),@(26.2,16.0,28.2),@(32.5,18.8,33.0))
        C6=@(@(35.4,11.2,27.9),@(27.3,15.8,27.5),@(32.0,17.7,32.0))
        C10=@(@(35.2,10.7,27.2),@(27.5,15.7,27.3),@(31.8,17.3,31.7))
        Central=@(15.5,16.1,15.6,15.0); Sbc=@(0.95,0.9,0.83,0.75)
        Capex=@(5.3,4.5,4.8,5.0); DA=@(5.5,5.2,4.9,4.5); OtherCap=@(0.95,0.85,0.85,0.85)
        InvDays=@(211,213,199,192); PayDays=@(37,36,37,38); Tax=@(30.5,30.5,30.0,29.8)
        R=$null
    },
    @{
        Id='D'; Name='China Exclusion'; Probability=[decimal]0.04; F27=@(-7,6,3)
        Space=@(@(0.5,1.4,1.8,1.8,1.8,1.6,1.7,1.4,1.2),@(-73,-22,0,0,0,0,0,0,0),@(5,6,6.5,6.5,6,5.5,5,4,2.5))
        Comp=@(@(0.7,3,4.1,4.3,4.2,4.2,4.0,3,2.2),@(-51,-14,2,2.5,2.5,2.5,2.5,2.5,2.5),@(1.4,3.5,4,4.5,4.2,4.0,3.9,3.4,2.6))
        Digital=@(0.9,0.0,1.6); Other=@(1.1,0.0,4.0); Basket=@(1.8,1.5,1.7)
        C1=@(@(34.4,11.0,28.2),@(23.4,14.3,27.0),@(30.0,18.0,32.8))
        C3=@(@(33.8,10.8,28.0),@(31.8,23.0,34.0),@(30.0,17.3,31.9))
        C6=@(@(32.8,10.3,27.2),@(30.2,18.9,31.0),@(29.6,16.2,30.9))
        C10=@(@(33.1,10.3,27.0),@(30.2,18.4,30.8),@(29.9,16.0,30.6))
        Central=@(15.2,15.6,14.0,13.6); Sbc=@(0.95,0.90,0.84,0.79)
        Capex=@(6.0,5.3,5.8,5.85); DA=@(5.25,5.0,4.8,4.65); OtherCap=@(1.0,0.95,1.00,1.0)
        InvDays=@(203,201,185,181); PayDays=@(39,39,41,42); Tax=@(30.5,30.3,29.8,29.5)
        R=$null
    }
)

function Add-Amounts($values) {
    [decimal]$sum = 0
    foreach ($entry in $values) { $sum += [decimal]$entry }
    $sum
}

function Blend-Driver([int]$year, $values) {
    $knotYears = @(1,3,6,10)
    for ($k = 1; $k -lt $knotYears.Count; $k++) {
        if ($year -le $knotYears[$k]) {
            $fraction = [decimal]($year-$knotYears[$k-1])/($knotYears[$k]-$knotYears[$k-1])
            return (1-$fraction)*[decimal]$values[$k-1]+$fraction*[decimal]$values[$k]
        }
    }
    throw 'Forecast period exceeds the driver range.'
}

function Discount-Year([decimal]$discount, [int]$period) {
    [decimal]$product = 1
    for ($index=1; $index -le $period; $index++) { $product *= 1+$discount }
    $product
}

function Check-Equal([decimal]$left, [decimal]$right, [string]$line) {
    if ([math]::Abs($left-$right) -gt [decimal]0.000000001) {
        throw "$line differs: $left versus $right"
    }
}

function Rebuild([int]$stage, [decimal]$discount, [bool]$hold, [bool]$noNewDebt) {
    $hedgeClaim = [decimal]0
    $startTradeAssets = $tradeAssetsGross - $derivativeAsset
    $startTradeLiabs = $tradeLiabsGross
    if ($stage -ge 1) {
        $startTradeAssets = $tradeAssetsGross
        $startTradeLiabs = $tradeLiabsGross - $investmentHedge
        $hedgeClaim = $investmentHedge
    }
    $excess = $cash - $cashFloor - $accessReserve - $hedgeClaim
    $funding = $debtShare
    if ($noNewDebt) { $funding = [decimal]0 }
    foreach ($case in $scenarios) {
        $periods = [System.Collections.Generic.List[object]]::new()
        $regionChannel = @($null,$null,$null)
        $regionSpace = @([decimal]1,[decimal]1,[decimal]1)
        $priorSales = $yearSales
        $taxAsset = $netTaxOpening
        $netWorking = $cashFloor+$openingStock+$startTradeAssets+$netTaxOpening-$startTradeLiabs
        $netPpe = $openingPpe
        $longOther = $openingOther
        $leases = $openingLeaseLiab
        $openingAssets = $cashFloor+$openingStock+$startTradeAssets+$netTaxOpening+$openingPpe+$openingOther+$goodwillIntangibles+$leases-$leaseGap
        $openingLiabs = $startTradeLiabs+$leases+$otherLiab
        $equity = $openingAssets-$openingLiabs-$openingDrawnDebt
        $initialEquity = $equity
        $debt = $openingDrawnDebt
        $presentCash = [decimal]0
        $fiscal27Revenue = [decimal]0
        $fiscal27Operating = [decimal]0
        $savedQ4Operating = [decimal]0
        for ($n = 1; $n -le 10; $n++) {
            $market = [decimal]1
            $fixedCycle = [decimal]0
            $cycleCosts = @(0,0,0,0)
            switch ($n) {
                7 { $market=[decimal]0.890; $cycleCosts=@(0.75,0.90,0.60,0.65) }
                8 { $market=[decimal]1.12; $cycleCosts=@(0.25,0.20,0,0.10) }
                9 { $market=[decimal]1.003; $fixedCycle=[decimal]0.5 }
                10 { $fixedCycle=[decimal]1 }
            }
            $phase = [decimal]($n-1)/9
            $q4Operating = [decimal]-$q4Central - $q4Sbc
            $reachFactor = [decimal]1
            if ($n -ge 7) { $reachFactor = [decimal]0.5 }
            if ($n -eq 10) { $reachFactor = [decimal]0.25 }
            $areaSales = @([decimal]0,[decimal]0,[decimal]0)
            $product = [decimal]0; $occupancy = [decimal]0; $selling = [decimal]0
            for ($j = 0; $j -le 2; $j++) {
                $cost = @(
                    (Blend-Driver $n @($case.C1[$j][0],$case.C3[$j][0],$case.C6[$j][0],$case.C10[$j][0]))+$merchandiseMove*$phase+[decimal]$cycleCosts[0]+[decimal]0.10*$fixedCycle
                    (Blend-Driver $n @($case.C1[$j][1],$case.C3[$j][1],$case.C6[$j][1],$case.C10[$j][1]))+[decimal]$cycleCosts[1]+[decimal]0.15*$fixedCycle
                    (Blend-Driver $n @($case.C1[$j][2],$case.C3[$j][2],$case.C6[$j][2],$case.C10[$j][2]))+[decimal]$cycleCosts[2]+[decimal]0.10*$fixedCycle
                )
                if ($n -eq 1) {
                    $fy27Region = ([decimal]$firstNine[$j]+[decimal]$fourth[$j])*(1+[decimal]$case.F27[$j]/100)
                    $fiscal27Revenue += $fy27Region
                    $fiscal27Operating += $fy27Region*(1-(Add-Amounts $cost)/100)
                    $q4Operating += [decimal]$fourth[$j]*(1-(Add-Amounts $q4Rates[$j])/100)
                    $stubNow = [decimal]$fourth[$j]*$leftQ4
                    $stubNext = $fy27Region*$firstFY27
                    $areaSales[$j] = $stubNow+$stubNext
                    $regionChannel[$j] = @(foreach ($weight in $mix[$j]) { $areaSales[$j]*[decimal]$weight })
                    $product += ($stubNow*[decimal]$q4Rates[$j][0]+$stubNext*$cost[0])/100
                    $occupancy += ($stubNow*[decimal]$q4Rates[$j][1]+$stubNext*$cost[1])/100
                    $selling += ($stubNow*[decimal]$q4Rates[$j][2]+$stubNext*$cost[2])/100
                } else {
                    $space = 1+[decimal]$case.Space[$j][$n-2]/100
                    $comp = [decimal]$case.Comp[$j][$n-2]
                    if ($n -le 6 -and $j -eq 0 -and $case.Id -ne 'C') { $comp += $usCompMove }
                    # Price and the companion traffic/conversion input multiply to mature comp.
                    $demand = (1+$comp/100)*$market
                    $digital = 1+[decimal]$case.Digital[$j]*$reachFactor/100
                    $partner = 1+[decimal]$case.Other[$j]*$reachFactor/100
                    if ($case.Id -eq 'D' -and $j -eq 1 -and $n -eq 2) {
                        $digital = [decimal]0.23; $partner = [decimal]0.32
                    }
                    $regionSpace[$j] *= $space
                    $regionChannel[$j][0] *= $space*$demand
                    $regionChannel[$j][1] *= $digital*$demand
                    $regionChannel[$j][2] *= $partner*$demand
                    $areaSales[$j] = Add-Amounts $regionChannel[$j]
                    $product += $areaSales[$j]*$cost[0]/100
                    $occupancy += $areaSales[$j]*$cost[1]/100
                    $selling += $areaSales[$j]*$cost[2]/100
                }
            }
            $sales = Add-Amounts $areaSales
            $centralPct = (Blend-Driver $n $case.Central)+[decimal]$cycleCosts[3]+[decimal]0.10*$fixedCycle
            $sbcPct = Blend-Driver $n $case.Sbc
            $taxRate = (Blend-Driver $n $case.Tax)/100
            $central = $sales*$centralPct/100
            $sbc = $sales*$sbcPct/100
            $capex = $sales*((Blend-Driver $n $case.Capex)+$capexMove)/100
            $da = $sales*(Blend-Driver $n $case.DA)/100
            if ($n -eq 1) {
                $savedQ4Operating = $q4Operating
                $central = $leftQ4*$q4Central+$firstFY27*$fiscal27Revenue*$centralPct/100
                $sbc = $leftQ4*$q4Sbc+$firstFY27*$fiscal27Revenue*$sbcPct/100
                $fiscal27Operating -= $fiscal27Revenue*($centralPct+$sbcPct)/100
                $capex = $q4Capex+$firstFY27*$fiscal27Revenue*[decimal]$case.Capex[0]/100
                $da = $leftQ4*$q4Da+$firstFY27*$fiscal27Revenue*[decimal]$case.DA[0]/100
            }
            $other = $sales*(Blend-Driver $n $case.OtherCap)/100
            $inventoryDays = Blend-Driver $n $case.InvDays
            if ($n -eq 7) { $inventoryDays += 10 }
            if ($n -eq 8) { $inventoryDays += 3 }
            $stock = $product*$inventoryDays/365
            $tradeAssets = $sales*[decimal]0.041
            $tradeLiabs = $product*(Blend-Driver $n $case.PayDays)/365+$sales*[decimal]0.108
            $operatingCash = $cashFloor*$sales/$yearSales
            $taxReleased = [decimal]0
            if ($n -le 3) { $taxReleased = $netTaxRelease*[decimal]$taxReleaseFractions[$n-1] }
            $taxAsset -= $taxReleased
            $ebit = $sales-($product+$occupancy+$selling+$central+$sbc)
            if ($n -eq 6) {
                $freeze = @(($product/$sales),($occupancy/$sales),($selling/$sales),($central/$sales),($sbc/$sales),($capex/$sales),($da/$sales),(($stock+$tradeAssets-$tradeLiabs)/$sales))
            }
            if ($hold -and $n -gt 6) {
                $product = $sales*$freeze[0]; $occupancy = $sales*$freeze[1]; $selling = $sales*$freeze[2]
                $central = $sales*$freeze[3]; $sbc = $sales*$freeze[4]
                $ebit = $sales-($product+$occupancy+$selling+$central+$sbc)
                $capex = $sales*$freeze[5]; $da = $sales*$freeze[6]
                $stock = $sales*$freeze[7]-$tradeAssets+$tradeLiabs
            }
            $newWorking = $operatingCash+$stock+$tradeAssets+$taxAsset-$tradeLiabs
            $wcChange = $newWorking-$netWorking
            $netWorking = $newWorking
            $interest = $debt*[decimal]0.06
            $tax = ($ebit-$interest)*$taxRate
            if ($n -eq 1) { $tax = $q4Operating*$leftQ4*$q4IncomeTax+$fiscal27Operating*$firstFY27*$taxRate }
            $income = $ebit-$interest-$tax
            $cashExit = [decimal]0
            if ($n -eq 1) { $cashExit = $cashFootwear }
            if ($n -eq 2 -and $case.Id -eq 'D') { $cashExit = [decimal]225 }
            if ($n -eq 3 -and $case.Id -eq 'C') { $cashExit = [decimal]35 }
            $bookExit = $cashExit
            if ($stage -ge 3 -and $n -eq 1) { $bookExit = $bookFootwear }
            $netSpend = $capex+$wcChange+$other+$cashExit-$da
            $draw = $funding*$netSpend
            $owner = $income-$netSpend+$draw
            $factor = Discount-Year $discount $n
            $debt += $draw
            $netPpe += $capex-[decimal]0.82*$da
            $longOther += $other-[decimal]0.18*$da
            $leaseIndex = Add-Amounts @(for ($j = 0; $j -le 2; $j++) { $regionSpace[$j]*[decimal]$leaseWeight[$j] })
            $leases = $openingLeaseLiab*$leaseIndex*(1+[decimal]0.018*($n-1))
            $equity += $income-$cashExit-$owner
            $assets = $operatingCash+$stock+$tradeAssets+$taxAsset+$netPpe+$longOther+$goodwillIntangibles+$leases-$leaseGap
            $liabs = $tradeLiabs+$otherLiab+$leases
            $residual = $assets-$liabs-$debt-$equity
            Check-Equal $residual 0 "$($case.Id) P$n balance sheet"
            Check-Equal (Add-Amounts $areaSales) (Add-Amounts @(foreach ($region in $regionChannel) { Add-Amounts $region })) "$($case.Id) P$n channel revenue"
            Check-Equal $income ($ebit-$tax-$interest) "$($case.Id) P$n net income"
            Check-Equal $owner ($income-$bookExit+$da-$capex-$wcChange-$other+($bookExit-$cashExit)+$draw) "$($case.Id) P$n owner cash"
            $presentCash += $owner/$factor
            $periods.Add([pscustomobject]@{
                ID=$case.Id; Period=$n; Date=$valuationDate.AddYears($n).ToString('yyyy-MM-dd')
                Sales=$sales; ActualGrowth=$sales/$priorSales-1; Americas=$areaSales[0]; China=$areaSales[1]; ROW=$areaSales[2]
                Product=$product; Occupancy=$occupancy; LocalSelling=$selling; Central=$central; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$sales
                Tax=$tax; TaxCash=$tax-$taxReleased; IncomeNorm=$income; IncomeCommon=$income-$bookExit; ExitCharge=$bookExit; ExitCash=$cashExit
                DA=$da; Capex=$capex; WC=$wcChange; OtherSpend=$other; Borrow=$draw; Owner=$owner; DiscountFactor=$factor; PV=$owner/$factor
                OpCash=$operatingCash; Inventory=$stock; TradeAssets=$tradeAssets; TaxPrepaid=$taxAsset; PPE=$netPpe; OtherAssets=$longOther; Goodwill=$goodwillIntangibles
                ROU=$leases-$leaseGap; TradeLiabs=$tradeLiabs; LeaseLiabs=$leases; OtherLiabs=$otherLiab; Debt=$debt; Assets=$assets; Liabs=$liabs; Equity=$equity; Balance=$residual
            })
            $priorSales = $sales
        }
        $last = $periods[9]
        $newReturn = $discount
        if ($stage -lt 2 -and $case.Id -eq 'A') { $newReturn = [decimal]$case.R }
        $terminalRevenue = $last.Sales*(1+$longGrowth)
        $terminalEbit = $last.EBIT*(1+$longGrowth)
        $terminalNopat = $terminalEbit*(1-$taxRate)
        $terminalIncome = ($terminalEbit-$debt*[decimal]0.06)*(1-$taxRate)
        $reinvestment = $longGrowth*$terminalNopat/$newReturn
        $terminalWc = ($netWorking-$taxAsset)*$longGrowth
        $terminalDa = $last.DA*(1+$longGrowth)
        $terminalOther = $last.OtherSpend*(1+$longGrowth)
        $terminalCapex = $reinvestment+$terminalDa-$terminalOther-$terminalWc
        $terminalBorrow = $funding*$reinvestment
        $terminalOwner = $terminalIncome-$reinvestment+$terminalBorrow
        Check-Equal $reinvestment ($terminalCapex-$terminalDa+$terminalWc+$terminalOther) "$($case.Id) terminal investment"
        $terminalUnpv = $terminalOwner/($discount-$longGrowth)
        $terminalPV = $terminalUnpv/(Discount-Year $discount 10)
        $raw = ($presentCash+$terminalPV+$excess)/$shares
        [pscustomobject]@{
            ID=$case.Id; Name=$case.Name; Probability=$case.Probability; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=$periods
            Fiscal27Sales=$fiscal27Revenue; Fiscal27EBIT=$fiscal27Operating; FY26Q4Ebit=$savedQ4Operating
            OpeningTradeAssets=$startTradeAssets; OpeningTradeLiabs=$startTradeLiabs; OpeningAssets=$openingAssets; OpeningLiabs=$openingLiabs; OpeningEquity=$initialEquity
            Excess=$excess; ExplicitPV=$presentCash; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; NOPAT=$terminalNopat
            TerminalIncome=$terminalIncome; R=$newReturn; ReinvestShare=$longGrowth/$newReturn; TerminalInvest=$reinvestment
            TerminalCapex=$terminalCapex; TerminalDa=$terminalDa; TerminalWc=$terminalWc; TerminalOther=$terminalOther; TerminalBorrow=$terminalBorrow
            TerminalOwner=$terminalOwner; TerminalValue=$terminalUnpv; TerminalPV=$terminalPV
        }
    }
    $estateShortfall = (Add-Amounts $estateAssets)-(Add-Amounts $estateClaims)
    if ($noNewDebt) { $estateShortfall += [decimal]$estateClaims[0] }
    $raw = $estateShortfall/(Discount-Year $discount $stressPeriod)/$shares
    [pscustomobject]@{ID='E';Name='Financial Restructuring';Probability=[decimal]0.01;Raw=$raw;Value=[math]::Max([decimal]0,$raw); Estate=$estateShortfall}
}

Check-Equal (Discount-Year ([decimal]0.1) 2) ([decimal]1.21) 'Known discount'
Check-Equal ([decimal]6/([decimal]0.08-[decimal]0.02)) 100 'Known terminal value'
Check-Equal (Add-Amounts $firstNine) ([decimal]7230.628) 'Filed nine-month sales'
Check-Equal ($opDerivativeLiability+$investmentHedge) ([decimal]11.507) 'Filed currency-forward liabilities'
Check-Equal (Add-Amounts $fourth) 3080 'Guidance midpoint'

$before = @(Rebuild 0 $rate $false $false)
$hedgeFixed = @(Rebuild 1 $rate $false $false)
$moatFixed = @(Rebuild 2 $rate $false $false)
$corrected = @(Rebuild 3 $rate $false $false)
$minus = @(Rebuild 3 ($rate-[decimal]0.01) $false $false)
$plus = @(Rebuild 3 ($rate+[decimal]0.01) $false $false)
$held = @(Rebuild 3 $rate $true $false)
$zeroBorrow = @(Rebuild 3 $rate $false $true)
$beforeHeld = @(Rebuild 0 $rate $true $false)
Check-Equal $corrected[0].FY26Q4Ebit ([decimal]521.315) 'Q4 guidance EBIT bridge'
Check-Equal (Add-Amounts $corrected.Probability) 1 'Probability sum'
$results = for ($i=0; $i -lt $corrected.Count; $i++) {
    $base = $corrected[$i]
    $step = [decimal]0.05
    if ($base.Probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($base.Probability % $step -ne 0) { throw "Probability increment failed for $($base.ID)" }
    [pscustomobject]@{
        ID=$base.ID;Name=$base.Name;Probability=$base.Probability
        Before=[decimal]::Round($before[$i].Value,2);F1=[decimal]::Round($hedgeFixed[$i].Value,2)
        F2=[decimal]::Round($moatFixed[$i].Value,2);Value=[decimal]::Round($base.Value,2);Unfloored=[decimal]::Round($base.Raw,2)
        Minus100=[decimal]::Round($minus[$i].Value,2);Plus100=[decimal]::Round($plus[$i].Value,2)
        NoBorrow=[decimal]::Round($zeroBorrow[$i].Value,2);Held=[decimal]::Round($held[$i].Value,2);BeforeHeld=[decimal]::Round($beforeHeld[$i].Value,2)
    }
}
$roundedWeight = [decimal]::Round((Add-Amounts ($results | ForEach-Object { $_.Probability*$_.Value })),2)
$priorWeight = [decimal]::Round((Add-Amounts ($results | ForEach-Object { $_.Probability*$_.Before })),2)
$hedgeWeight = [decimal]::Round((Add-Amounts ($results | ForEach-Object { $_.Probability*$_.F1 })),2)
$decoded = (ConvertTo-Json -InputObject @($results | ForEach-Object {
    [ordered]@{name=$_.Name;probability=$_.Probability;fair_value=$_.Value}
}) -Depth 3) | ConvertFrom-Json
for ($i=0; $i -lt $decoded.Count; $i++) {
    if (@($decoded[$i].PSObject.Properties.Name).Count -ne 3) { throw 'JSON schema failed' }
    Check-Equal ([decimal]$decoded[$i].probability) $results[$i].Probability 'JSON probability'
    Check-Equal ([decimal]$decoded[$i].fair_value) $results[$i].Value 'JSON value'
    if ($decoded[$i].name -cne $results[$i].Name) { throw 'JSON name failed' }
}
$original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
for ($i=0; $i -lt $original.Count; $i++) {
    Check-Equal $results[$i].Before ([decimal]$original[$i].Value) "$($results[$i].ID) original value"
    Check-Equal $results[$i].BeforeHeld ([decimal]$original[$i].HoldRatios) "$($results[$i].ID) original fade"
}
$sizeCheck = for ($i=0; $i -lt 4; $i++) {
    $path = $corrected[$i]
    [pscustomobject]@{
        ID=$path.ID; P5=[decimal]::Round($path.Rows[4].Sales,1); P10=[decimal]::Round($path.Rows[9].Sales,1)
        GapP5=[decimal]::Round(100*($path.Rows[4].Sales/[decimal]$size5[$i]-1),2)
        GapP10=[decimal]::Round(100*($path.Rows[9].Sales/[decimal]$size10[$i]-1),2)
        P1Ebit=[decimal]::Round($path.Rows[0].EBIT,1); P1NI=[decimal]::Round($path.Rows[0].IncomeCommon,1)
    }
}
$trailing = @{}
foreach ($key in $actual.Keys) {
    $trailing[$key] = [decimal]$actual[$key][0]+[decimal]$actual[$key][1]-[decimal]$actual[$key][2]
}
$ttmTax = $trailing.Tax/$trailing.Pretax
$normEbit = $trailing.EBIT-$latestRefund
$normNI = $trailing.NI-($latestRefund+$latestRefundInterest)*(1-$ttmTax)
$ttmCapital = (([decimal]4502.023-[decimal]1035.862)+([decimal]4715.541-[decimal]1159.872))/2
$fy25Capital = (([decimal]4324.047-[decimal]1984.336)+([decimal]4961.840-[decimal]1807.202))/2
$reportFields = [ordered]@{ Sales='Sales';EBIT='EBIT';DandA='DA';CapitalSpending='Capex';WorkingCapitalSpend='WCInvestment';CommonNI='NetIncomeCommon';Owner='OwnerCash';Assets='Assets';OpLiabilities='Liabilities';Equity='Equity' }
$inputSchedules = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv'))
$lineCount = 0
foreach ($path in $before[0..3]) {
    foreach ($item in $path.Rows) {
        $priorRow = $inputSchedules | Where-Object { $_.ID -eq $path.ID -and [int]$_.Year -eq $item.Period }
        $checks = @($item.Sales,$item.EBIT,$item.DA,$item.Capex,$item.WC,$item.IncomeCommon,$item.Owner,$item.Assets,$item.Liabs,$item.Equity)
        for ($j=0; $j -lt $checks.Count; $j++) {
            $field = @($reportFields.Values)[$j]
            Check-Equal $checks[$j] ([decimal]$priorRow.$field) "$($path.ID) $($item.Period) $field"
            $lineCount++
        }
    }
}
'History USDm: TTM sales {0:N3}, EBIT {1:N3}, normalized ex-refund EBIT {2:N3}, further ex-proxy EBIT {3:N3}, net income {4:N3}, normalized net ex-refund {5:N3}, D&A {6:N3}, capex {7:N3}, SBC {8:N3}, latest quarter normalized margin {9:P2}.' -f $trailing.Revenue,$trailing.EBIT,$normEbit,($normEbit+$proxyContest),$trailing.NI,$normNI,$trailing.DA,$trailing.Capex,$trailing.SBC,(($recentQuarterEbit-$recentQuarterRefund)/$recentQuarterSales)
'Prior ROIC proxies FY25 {0:P2}, TTM adjusted {1:P2}. Compared {2} original forecast cells after the independent build.' -f (([decimal]$actual.EBIT[0]*(1-[decimal]$actual.Tax[0]/[decimal]$actual.Pretax[0]))/$fy25Capital),($normEbit*(1-$ttmTax)/$ttmCapital),$lineCount
$results | Format-Table -AutoSize | Out-String -Width 200
$sizeCheck | Format-Table -AutoSize | Out-String -Width 200
'Printed weights: before {0:N2}, after F1 {1:N2}, final {2:N2}. Exact effects: F1 {3:N6}; F2 {4:N6}.' -f $priorWeight,$hedgeWeight,$roundedWeight,((Add-Amounts ($hedgeFixed | ForEach-Object { $_.Value*$_.Probability }))-(Add-Amounts ($before | ForEach-Object { $_.Value*$_.Probability }))),((Add-Amounts ($moatFixed | ForEach-Object { $_.Value*$_.Probability }))-(Add-Amounts ($hedgeFixed | ForEach-Object { $_.Value*$_.Probability })))
if ($Save) {
    $results | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $corrected | Where-Object { $_.Rows } | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation -Encoding UTF8
    $corrected | Where-Object { $_.Rows } | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation -Encoding UTF8
}







