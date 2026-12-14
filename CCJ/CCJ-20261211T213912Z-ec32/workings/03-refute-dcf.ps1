param([switch]$Schedules, [switch]$FinalCheck)

$ErrorActionPreference = 'Stop'
$fx = 1.4371d
$discount = 0.0493d + 0.0462d
$growth = 0.0225d
$finalStage = 10
$common = 435.532978d
$options = 0.039063d
$shares = $common + $options
$quarterFraction = 20d/92d
$risk = [ordered]@{ A=0.35d; B=0.25d; C=0.08d; D=0.20d; E=0.05d; F=0.05d; G=0.02d }
$names = [ordered]@{ A='Contracted Fuel'; B='Funded Fleet'; C='Laser Commercialization'; D='Supply Rebalance'; E='Reload Erosion'; F='Mine Impairment'; G='Parent Restructuring' }
$printedOriginal = [ordered]@{ A=18.3605d; B=24.4186d; C=19.5302d; D=10.2445d; E=15.8593d; F=7.8227d; G=0d }
$originalFade = @{ A=19.8951d; B=25.1155d; C=21.0600d; D=11.1672d; E=17.4367d; F=8.7229d; G=0d }
$anchors = @{A=@(3096d,3703d); B=@(3625d,4562d); C=@(3240d,3916d); D=@(2276d,2650d); E=@(3096d,3703d); F=@(2384d,2930d)}

# Each row holds calendar 2027–2036 assumptions entered as units, not forecast cash flows.
$volumes = @{A=@(31,33,34,35,33,33,33,33,33,33); B=@(31,33,35,37,36,37,38,38,38,38); C=@(31,33,34,35,34,34,34,34,34,34); D=@(31,32,32,32,29,30,30,30,30,30); F=@(31,30,28,27,24,24,25,25,25,25)}
$mined = @{A=@(21,23,25,25,24,24,25,25,24,22); B=@(21,23,25,26,25,26,27,27,27,26); C=@(21,23,25,25,24,24,25,25,24,22); D=@(21,22,23,22,21,22,23,23,22,21); F=@(21,17,12,11,11,11,11,11,10,9)}
$blends = @{A=@(70,75,83,88,81,85,87,88,89,91); B=@(70,76,85,93,88,92,95,96,97,99); C=@(70,75,83,89,83,87,89,90,92,94); D=@(70,72,74,76,65,65,65,66,67,68); F=@(70,75,83,88,81,85,86,87,88,90)}
$fuelVolume = @{A=@(14d,14.2d,14.5d,14.2d,14.6d,14.9d,15.1d,15.2d,15.3d,15.4d); B=@(14d,14.4d,14.9d,14.8d,15.5d,15.8d,16.1d,16.3d,16.5d,16.7d); C=@(14d,14.2d,14.5d,14.2d,14.6d,14.9d,15.1d,15.2d,15.3d,15.4d); D=@(14d,14.2d,14.3d,14d,14.3d,14.5d,14.6d,14.7d,14.8d,14.9d); F=@(14d,14.1d,14.2d,14d,14.4d,14.6d,14.8d,15d,15.1d,15.2d)}

function Compound([decimal]$factor, [int]$periods) {
    $total = 1d
    for ($i=0; $i -lt $periods; $i++) { $total *= $factor }
    return $total
}
if ((Compound 0.9d 2)*100d -ne 81d) { throw 'Decimal check failed.' }

function FiscalStub([int]$stage) {
    $uraniumRevenue = (30d*93.50d-1888d)/$fx
    $fuelRevenue = (630d-381d)/$fx
    $otherRevenue = (15d-2278.201d+1888d+381d)/$fx
    $uraniumGross = $uraniumRevenue-(30d*68.5d-1361d)/$fx
    $fuelGross = $fuelRevenue-(13.5d*34.65d-294.550d)/$fx
    $headOffice = (350d-260.139d+32.5d-27.953d+52.5d-36.472d)/$fx
    $plantOperatingProfit = $uraniumGross+$fuelGross-$headOffice
    $westSales = 2550d-0.49d*5360.459d/$fx
    $westAmortization = 282.5d-0.49d*594.854d/$fx
    $westNineMonthEbitda = 427d
    if ($stage -ge 1) { $westNineMonthEbitda=330d }
    $westEbit = 370d-$westNineMonthEbitda/$fx-$westAmortization
    $westInvestment = 52d
    if ($stage -ge 2) { $westInvestment=180d-146d/$fx }
    return @{
        Sales=$uraniumRevenue+$fuelRevenue+$otherRevenue; EBIT=$plantOperatingProfit; U=9.5d; Own=6.4d; F=4.9d
        USales=$uraniumRevenue; FSales=$fuelRevenue; UGross=$uraniumGross; FGross=$fuelGross
        DA=(296d-203.436d)/$fx; Capex=(465d-321.505d)/$fx; ClosureGap=0d
        WSales=$westSales; WEbit=$westEbit; WDa=$westAmortization; WCapex=$westInvestment; WInterest=32d
        WProject=0d; WNi=($westEbit-32d)*0.9d; InkNi=6d; InkCash=0d; GNi=0d; GCash=0d
    }
}

function SegmentCalendar([string]$id,[int]$i,[int]$stage,[decimal]$westInterest) {
    $profile = $id
    if ($id -eq 'E') { $profile='A' }
    $spotCycle = @(1d,0.98d,0.89d,0.80d,0.965d,0.99d,1d,1d,1d,1d)[$i]
    $u = $volumes[$profile][$i]*@(1d,1d,0.96d,0.89d,0.98d,1d,1d,1d,1d,1d)[$i]
    $own = [math]::Min($u,[decimal]$mined[$profile][$i])
    if ($stage -ge 4 -and $i -ge 8 -and $id -ne 'F') {
        $cigar = @(3.927d,0.382d)[$i-8]*57.418d/54.547d
        $own = [math]::Min($own,15.334d+$cigar)
    }
    $unshockedPrice = [decimal]$blends[$profile][$i]
    $fixedFraction = @(0.43d,0.41d,0.37d,0.33d,0.28d,0.25d,0.22d,0.20d,0.20d,0.20d)[$i]
    $indexedFraction = @(0.49d,0.46d,0.44d,0.44d,0.46d,0.46d,0.46d,0.45d,0.45d,0.45d)[$i]
    $fixedPrice = 62d*(Compound 1.023d $i)
    $price = $fixedFraction*$fixedPrice + ($unshockedPrice-$fixedFraction*$fixedPrice)*$spotCycle
    $newPrice = ($unshockedPrice-$fixedFraction*$fixedPrice+4d*$indexedFraction)*$spotCycle/(1d-$fixedFraction)
    if ($i -eq 3) { $price *= 0.94d }
    $price *= 1d-0.035d*@(0d,0d,0d,0d,0d,0d,0d,0.33d,0.67d,1d)[$i]
    $fade = @(0d,0d,0.05d,0.10d,0.20d,0.35d,0.50d,0.70d,0.85d,1d)[$i]
    $mineCash = @(25d,25.5d,26.5d,29.5d,29.5d,29.5d,30d,31.5d,33d,34d)[$i]-3d*$fade
    $boughtCash = [math]::Max(33d,$unshockedPrice*(0.48d+0.52d*$spotCycle)-5d)
    $project = @(75d,88d,80d,70d,64d,58d,49d,36d,22d,10d)[$i]
    $disruption = 0d
    switch ($id) {
        B { $project += 32d }
        D { $project *= 0.55d }
        F {
            $project = @(75d,85d,92d,60d,35d,26d,20d,16d,12d,10d)[$i]
            $disruption = @(0d,10d,35d,55d,48d,35d,20d,10d,5d,0d)[$i]
            if ($i -gt 0) { $mineCash+=5d; $boughtCash+=5d }
        }
    }
    $miningCapex = $own*(11d+3d*$fade)+$project
    if ($stage -ge 10 -and $i -lt 2) {
        # Keep the operating-path differences and reset the common near-term capital base.
        $oldCommonCapital = @(381d,395.035d)[$i]
        $revisedCommonCapital = @(500d,410d)[$i]/$fx
        $miningCapex += $revisedCommonCapital-$oldCommonCapital
    }
    $care = 23d
    if ($stage -ge 5) { $care=(64.5d-4.2d*4d/3d)/$fx*(Compound 1.02d $i) }
    $royalty = 3.8d+0.10d*[math]::Max(0d,$price-62d)
    if ($stage -ge 6) {
        $profitTier = 29.60d/2.20462262d/$fx*(Compound 1.0225d ($i+2))
        $profitBase = [math]::Max(0d,$price-$mineCash-$miningCapex/$own-2d)
        $royalty = $price*0.0725d + 0.10d*[math]::Min($profitBase,$profitTier) + 0.15d*[math]::Max(0d,$profitBase-$profitTier)
    }
    $uDepletion = (48d+5.5d*$own)*(Compound 1.019d $i)
    $uSales = $u*$price
    $uGross = $uSales-$own*($mineCash+$royalty)-($u-$own)*$boughtCash-1.4d*$u-$care-$uDepletion
    if ($i -eq 3) { $uGross-=21d }
    $f = $fuelVolume[$profile][$i]
    $fPrice = @(34d,35.5d,37d,37d,39.8d,41.5d,43d,44.5d,46d,47d)[$i]
    if ($id -eq 'B') { $fPrice+=0.8d*$i }
    if ($id -eq 'D') { $fPrice-=0.65d*$i }
    $fSales = $f*$fPrice
    $fDepreciation = 22d*(Compound 1.026d $i)
    $fGross = $fSales-$f*21.8d*(Compound 1.028d $i)-14d-$fDepreciation
    $sales = $uSales+$fSales+12d*(Compound 1.0225d $i)
    $office = 271d*(Compound 1.02d $i)
    if ($id -eq 'F') { $office+=@(0d,8d,15d,20d,12d,7d,0d,0d,0d,0d)[$i] }
    $closureAccrual = 20d*(Compound 1.0225d $i)-2d
    $capex = $miningCapex+45d*(Compound 1.023d $i)+8d
    if ($i -eq 0) { $capex+=22d }
    $wcPercent = 0.18d+@(0d,0d,0.025d,0.046d,0.023d,0.015d,0.010d,0.005d,0.001d,0d)[$i]
    if ($id -eq 'F' -and ($stage -lt 8 -or $i -gt 0)) { $wcPercent+=0.035d }

    $plantSales = @(266,269,273,276,280,283,286,289,292,295)[$i]*8.1d*(Compound 1.023d $i)
    $plantMargin = 0.19d-@(0.023d,0.018d,0.013d,0.008d,0.005d,0.002d,0d,0d,0d,0d)[$i]
    if ($id -eq 'E') {
        $plantSales *= @(1d,0.99d,0.96d,0.91d,0.86d,0.83d,0.82d,0.82d,0.82d,0.82d)[$i]
        $plantMargin -= @(0d,0.005d,0.010d,0.019d,0.028d,0.035d,0.04d,0.041d,0.041d,0.041d)[$i]
    }
    $ordinaryBuild = @(390d,420d,480d,540d,575d,600d,615d,625d,640d,655d)[$i]
    $fleet = 0d
    $projectEquity = 0d
    if ($id -eq 'B') {
        $fleet=@(0d,30d,140d,320d,610d,980d,1250d,1300d,1330d,1360d)[$i]
        $projectEquity=@(0d,10d,55d,105d,90d,40d,0d,0d,0d,0d)[$i]
    }
    $wDa = @(280d,271d,258d,243d,226d,210d,193d,181d,180d,182d)[$i]+0.047d*$fleet
    $wSales = $plantSales+$ordinaryBuild+$fleet
    $wEbit = $plantSales*$plantMargin+($ordinaryBuild+$fleet)*@(0.09d,0.10d,0.105d,0.11d,0.12d,0.125d,0.13d,0.135d,0.138d,0.14d)[$i]-$wDa
    $wTax = [math]::Max(0d,$wEbit-$westInterest)*0.24d
    $inkaiNi = @(4.2d,4.3d,4.4d,4.4d,4.4d,4.4d,4.5d,4.5d,4.5d,4.5d)[$i]*0.54d*0.77d*[math]::Max(8d,0.95d*[math]::Max(28d,$newPrice-6d)-27d)
    $inkCash = $inkaiNi*0.89d
    if ($i -eq 0) { $inkCash=112d }
    $gleIncome = 0d
    $gleSpend = 0d
    if ($id -eq 'C') {
        $gleIncome = 0.49d*3.8d*0.76d*($price-49d)*@(0d,0d,0d,0d,0d,0.25d,0.52d,0.72d,0.88d,1d)[$i]
        $gleSpend = 320d*@(0d,0.02d,0.08d,0.18d,0.24d,0.26d,0.15d,0.07d,0d,0d)[$i]
    }
    return @{
        Sales=$sales; EBIT=$uGross+$fGross-$office-$closureAccrual; U=$u; Own=$own; F=$f
        USales=$uSales; FSales=$fSales; UGross=$uGross; FGross=$fGross
        DA=$uDepletion+$fDepreciation+5d; Capex=$capex; WC=$sales*$wcPercent; ClosureGap=2d+$disruption
        WSales=$wSales; WEbit=$wEbit; WDa=$wDa
        WCapex=0.045d*$plantSales+0.10d*$ordinaryBuild+0.095d*$fleet+@(82d,111d,125d,107d,0d,0d,0d,0d,0d,0d)[$i]
        WWC=0.035d*$plantSales+0.095d*($ordinaryBuild+$fleet); WInterest=$westInterest
        WProject=$projectEquity; WNi=$wEbit-$westInterest-$wTax; InkNi=$inkaiNi; InkCash=$inkCash; GNi=$gleIncome; GCash=0.88d*$gleIncome-$gleSpend
    }
}

function ParticipationPV([decimal]$lastDistribution,[decimal]$alreadyPaid,[decimal]$rate) {
    $gross = $lastDistribution*(1d+$growth)/0.49d
    $df = 1d/(1d+$rate)
    $sum = $alreadyPaid
    for ($j=0; $j -lt 200; $j++) {
        $next = $sum+$gross
        if ($next -ge 17500d) {
            $crossing = [math]::Min($gross,$next-17500d)
            return 0.20d*0.49d*$df*($crossing + $gross*(1d+$growth)/($rate-$growth))
        }
        $sum = $next
        $gross *= 1d+$growth
        $df /= 1d+$rate
    }
    throw 'Participation threshold outside forecast arithmetic.'
}

function Rebuild([string]$id,[int]$stage,[decimal]$rate=$discount,[string]$mode='Base') {
    if ($id -eq 'G') {
        $raw = (415d+540d+440d-235d-694d-330d-240d-80d)/(Compound (1d+$rate) 4)/$shares
        return [pscustomobject]@{ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw}
    }
    $stub = FiscalStub $stage
    $openingDebt = 996.952d/$fx
    $opCash = 220d
    $septCash = 859.820d/$fx
    $openingIC = (996.952d+7233.876d-555.061d-859.820d)/$fx+$opCash
    $debt = $openingDebt
    $leverage = $debt/$openingIC
    if ($mode -eq 'NoDebt') { $leverage=0d }
    $openingWC = (305.064d+828.516d+232.815d+288.294d-563.140d-46.959d-262.684d)/$fx
    $fixedAssets = (3595.789d+33.834d)/$fx
    $investee = 2959.597d/$fx
    $otherAssets = $openingIC-$openingWC-$fixedAssets-$investee-$opCash
    $elapsed = 1d-$quarterFraction
    $stubTaxable = $stub.EBIT-$debt*0.0515d/4d
    $cashPast = ($stubTaxable*0.731d+$stub.DA-$stub.Capex+85d)*$elapsed
    $cashExcess = $septCash-$opCash+$cashPast-$common*0.24d/$fx+$options*15.27d/$fx
    $fixedAssets += ($stub.Capex-$stub.DA)*$elapsed
    $investee += ($stub.WNi+$stub.InkNi)*$elapsed
    $wc = $openingWC-85d*$elapsed
    $book = $fixedAssets+$investee+$wc+$otherAssets+$opCash-$debt
    $westWC = 110d
    $westInterest = 0.082d*0.49d*(4868.338d-347.857d)/$fx
    $taxPool = 47d
    $cumulative = 0d
    $sumPV = 0d
    $df = 1d
    $prior = $stub
    $previousFraction = $quarterFraction
    $records = @(for ($i=0; $i -lt 10; $i++) {
        $calendar = SegmentCalendar $id $i $stage $westInterest
        $year = 2027+$i
        $yearDays = ([datetime]::new($year+1,1,1)-[datetime]::new($year,1,1)).Days
        $weight = 1d-20d/$yearDays
        $period = @{}
        foreach ($key in $calendar.Keys) {
            $period[$key] = $calendar[$key]*$weight
            if ($prior.ContainsKey($key)) { $period[$key] += $prior[$key]*$previousFraction }
        }
        foreach ($key in @('WC','WWC')) {
            $period[$key]=$calendar[$key]
            if ($i -gt 0) { $period[$key]+=(1d-$weight)*($prior[$key]-$calendar[$key]) }
        }
        if ($stage -ge 3) {
            $period.InkCash=112d
            if ($i -gt 0) { $period.InkCash=0.89d*$prior.InkNi }
        }
        $prior = $calendar
        $previousFraction = 1d-$weight
        if ($mode -eq 'Hold' -and $i -gt 6) {
            foreach ($key in @('EBIT','DA','Capex','WC')) { $period[$key]=$stable[$key]*$period.Sales/$stable.Sales }
            foreach ($key in @('WEbit','WDa','WCapex','WWC')) { $period[$key]=$stable[$key]*$period.WSales/$stable.WSales }
            $westTaxable = $period.WEbit-$period.WInterest
            $period.WNi=$westTaxable-[math]::Max(0d,$westTaxable)*0.24d
        }
        if ($i -eq 6) { $stable=$period }
        $wChange=$period.WWC-$westWC
        $wCash=$period.WNi+$period.WDa-$period.WCapex-$wChange-$period.WProject
        if ($i -eq 0) { $wCash=[math]::Min(55d,$wCash) }
        $westWC=$period.WWC
        $qualifies = $id -eq 'B' -and $stage -lt 7
        if ($qualifies -and $wCash -gt 0d) {
            $newCumulative = $cumulative+$wCash/0.49d
            if ($i -ge 3) { $wCash-=0.098d*([math]::Max(0d,$newCumulative-17500d)-[math]::Max(0d,$cumulative-17500d)) }
            $cumulative=$newCumulative
        }
        $incomeFromHoldings=$period.WNi+$period.InkNi+$period.GNi
        $retentions=$incomeFromHoldings-$wCash-$period.InkCash-$period.GCash
        $coupon=@(0.048d,0.051d,0.0525d,0.0535d,0.054d,0.0545d,0.055d,0.055d,0.055d,0.055d)[$i]
        if ($id -eq 'F' -and $i -gt 0) { $coupon+=0.006d }
        $interest=$coupon*$debt
        $preTax=$period.EBIT-$interest
        $taxBeforeCredits=0.269d*[math]::Max(0d,$preTax)
        $taxPool+=0.45d*0.269d*[math]::Max(0d,-$preTax)
        $credit=[math]::Min($taxPool,[math]::Min(18d,$taxBeforeCredits))
        $taxPool-=$credit
        $tax=$taxBeforeCredits-$credit
        $ni=$preTax-$tax+$incomeFromHoldings
        $dWC=$period.WC-$wc
        $otherInv=$retentions+$period.ClosureGap
        $netCapex=$period.Capex-$period.DA
        $borrowing=$leverage*($netCapex+$dWC+$otherInv)
        $owner=$preTax-$tax+$wCash+$period.InkCash+$period.GCash-$netCapex-$dWC-$period.ClosureGap+$borrowing
        if ([math]::Abs($owner-($ni-$netCapex-$dWC-$otherInv+$borrowing)) -gt 1e-16d) { throw 'Different FCFE representations.' }
        $df /= 1d+$rate
        $sumPV += $owner*$df
        $debt+=$borrowing; $fixedAssets+=$netCapex; $investee+=$retentions; $otherAssets+=$period.ClosureGap; $wc=$period.WC
        $book+=$ni-$owner
        if ([math]::Abs(($fixedAssets+$investee+$wc+$otherAssets+$opCash)-($book+$debt)) -gt 1e-16d) { throw 'Balance error.' }
        [pscustomobject]@{
            P=$i+1; Revenue=$period.Sales; EBIT=$period.EBIT; Margin=$period.EBIT/$period.Sales; NI=$ni; Capex=$period.Capex; DA=$period.DA
            Interest=$interest; Tax=$tax; DeltaWC=$dWC; OtherInvestment=$otherInv; Borrowing=$borrowing; Cash=$owner; PVCash=$owner*$df
            PPE=$fixedAssets; Inv=$investee; WC=$wc; OtherAsset=$otherAssets; OpCash=$opCash; Debt=$debt; Book=$book
            Owned=$period.Own; Delivered=$period.U; USales=$period.USales; UGross=$period.UGross; FVolume=$period.F; FSales=$period.FSales; FGross=$period.FGross
            WSales=$period.WSales; WEbit=$period.WEbit; WCash=$wCash; WNi=$period.WNi; WCapex=$period.WCapex; WDA=$period.WDa; WDeltaWC=$wChange; WProject=$period.WProject
            InkNI=$period.InkNi; InkCash=$period.InkCash; GN=$period.GNi; GC=$period.GCash
        }
    })
    $last = $records[9]
    $terminalOperating = $period.EBIT*(1d+$growth)
    $wTerminalPretax = $period.WEbit*(1d+$growth)-$period.WInterest
    $terminalHoldings = $wTerminalPretax-0.24d*[math]::Max(0d,$wTerminalPretax)+($period.InkNi+$period.GNi)*(1d+$growth)
    $nopat = 0.731d*$terminalOperating + $terminalHoldings
    $terminalNi = $nopat-0.731d*$debt*$coupon
    $terminalReturn=0.115d
    if ($id -eq 'F' -or ($stage -ge 9 -and $id -eq 'D')) { $terminalReturn=$rate }
    $netInvest = $growth/$terminalReturn*$nopat
    $cash11 = $terminalNi-(1d-$leverage)*$netInvest
    $govPV=0d
    if ($id -eq 'B' -and $stage -lt 7) { $govPV=ParticipationPV $last.WCash $cumulative $rate }
    $terminal = $cash11/($rate-$growth)-$govPV
    $terminalReportedNI=$terminalNi-$govPV*($rate-$growth)
    $claim = 145d/(Compound (1d+$rate) 5)
    $raw = ($sumPV+$df*$terminal+$cashExcess+$claim)/$shares
    return [pscustomobject]@{
        ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$records; PVP=$sumPV; PVT=$terminal*$df; PVClaim=$claim; Excess=$cashExcess; L=$leverage
        NOPAT=$nopat; TNI=$terminalReportedNI; NetInvestment=$netInvest; TermDebt=$leverage*$netInvest; TermCash=$cash11-$govPV*($rate-$growth)
        R=$terminalReturn; Terminal=$terminal; Gap5=$records[4].Revenue/$anchors[$id][0]-1d; Gap10=$last.Revenue/$anchors[$id][1]-1d
    }
}

function Weighted($series) {
    $total=0d
    foreach ($id in $names.Keys) { $total += $series[$id].Value*$risk[$id] }
    return $total
}
function Build-Portfolio([int]$stage) {
    $map = [ordered]@{}
    foreach ($id in $names.Keys) { $map[$id]=Rebuild $id $stage }
    return $map
}

$original = Build-Portfolio 0
foreach ($id in $names.Keys) {
    if ([math]::Round($original[$id].Value,4) -ne $printedOriginal[$id]) { throw "Independent replication discrepancy $id $($original[$id].Value)" }
    $fadeCheck=(Rebuild $id 0 $discount Hold).Value
    if ([math]::Round($fadeCheck,4) -ne $originalFade[$id]) { throw "Independent original fade discrepancy $id $fadeCheck" }
    '{0} baseline {1:N6} original fade {2:N6}' -f $id,$original[$id].Value,$fadeCheck
}
$previous = $original
for ($step=1; $step -le $finalStage; $step++) {
    $next = Build-Portfolio $step
    'F{0} weighted {1:N6} to {2:N6} delta {3:N6}' -f $step,(Weighted $previous),(Weighted $next),((Weighted $next)-(Weighted $previous))
    foreach ($id in $names.Keys) {
        if ($next[$id].Value -ne $previous[$id].Value) { 'F{0} {1} {2:N6} to {3:N6}' -f $step,$id,$previous[$id].Value,$next[$id].Value }
    }
    $previous = $next
}
$final = $previous
$prob = 0d; $fromPrinted=0d
$json = @(foreach($id in $names.Keys){
    $prob+=$risk[$id]
    $rounded=[math]::Round($final[$id].Value,2)
    $fromPrinted+=$risk[$id]*$rounded
    [ordered]@{name=$names[$id]; probability=$risk[$id]; fair_value=$rounded}
})
if ([math]::Abs($prob-1d) -gt 1e-9d) { throw 'Probability check failed.' }
if ([math]::Round($fromPrinted,2) -ne [math]::Round((Weighted $final),2)) { throw 'Printed valuation does not round to the same cent.' }
'Weighted final {0:N6}; printed weighted {1:N6}' -f (Weighted $final),$fromPrinted
for ($p=0; $p -lt 2; $p++) {
    $revenue=0d; $earnings=0d
    foreach ($id in 'A','B','C','D','E','F') {
        $revenue+=$risk[$id]*$final[$id].Rows[$p].Revenue
        $earnings+=$risk[$id]*$final[$id].Rows[$p].NI
    }
    'P{0} weighted Revenue {1:N6} NI {2:N6} EPS {3:N6}; A EPS {4:N6}' -f ($p+1),$revenue,$earnings,($earnings/$shares),($final.A.Rows[$p].NI/$shares)
}
foreach ($id in $names.Keys) {
    if ($id -eq 'G') { continue }
    $v=$final[$id]
    'Summary {0}: {1:N4} | P1 Rev/NI {2:N3}/{3:N3} | P2 {4:N3}/{5:N3} | P5/P10 {6:N3}/{7:N3} | gap {8:P2}/{9:P2} | P10/OIC {10:P2}/{11:N1}' -f $id,$v.Value,$v.Rows[0].Revenue,$v.Rows[0].NI,$v.Rows[1].Revenue,$v.Rows[1].NI,$v.Rows[4].Revenue,$v.Rows[9].Revenue,$v.Gap5,$v.Gap10,$v.Rows[9].Margin,($v.Rows[9].Debt+$v.Rows[9].Book)
    'Terminal {0}: NOPAT {1:N3} NI {2:N3} invest {3:N3} debt {4:N3} Cash {5:N3} TV {6:N3} Explicit PV {7:N3} Terminal PV {8:N3} Excess {9:N3} Tax asset {10:N3}' -f $id,$v.NOPAT,$v.TNI,$v.NetInvestment,$v.TermDebt,$v.TermCash,$v.Terminal,$v.PVP,$v.PVT,$v.Excess,$v.PVClaim
    'Sensitivity {0}: {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $id,(Rebuild $id $finalStage ($discount-0.01d)).Value,(Rebuild $id $finalStage ($discount+0.01d)).Value,(Rebuild $id $finalStage $discount NoDebt).Value,(Rebuild $id $finalStage $discount Hold).Value
}

if ($Schedules) {
    foreach ($id in 'A','B','C','D','E','F') {
        "### $id $($names[$id])"
        '| P | Owned/U gross | EBIT/NI | W NI/cash | Inkai cash | D&A/capex | ΔWC/other | Borrow/FCFE/PV | PP&E/investments/WC | Other/debt/equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $final[$id].Rows) {
            '| {0} | {1:N1}/{2:N1} | {3:N1}/{4:N1} | {5:N1}/{6:N1} | {7:N1} | {8:N1}/{9:N1} | {10:N1}/{11:N1} | {12:N1}/{13:N1}/{14:N1} | {15:N1}/{16:N1}/{17:N1} | {18:N1}/{19:N1}/{20:N1} |' -f $row.P,$row.Owned,$row.UGross,$row.EBIT,$row.NI,$row.WNi,$row.WCash,$row.InkCash,$row.DA,$row.Capex,$row.DeltaWC,$row.OtherInvestment,$row.Borrowing,$row.Cash,$row.PVCash,$row.PPE,$row.Inv,$row.WC,$row.OtherAsset,$row.Debt,$row.Book
        }
    }
}

if ($FinalCheck) {
    foreach ($id in 'A','B','C','D','E','F') {
        $case=$final[$id]
        $loanFraction=$case.L
        $directPV=0d
        foreach ($row in $case.Rows) {
            $reinvestment=$row.Capex-$row.DA+$row.DeltaWC+$row.OtherInvestment
            $directPV += ($row.NI-(1d-$loanFraction)*$reinvestment)/(Compound (1d+$discount) $row.P)
        }
        $netTerminal=$growth*$case.NOPAT/$case.R
        $directValue=($directPV+($case.TNI-(1d-$loanFraction)*$netTerminal)/(($discount-$growth)*(Compound (1d+$discount) 10))+$case.Excess+$case.PVClaim)/$shares
        if ([math]::Abs($directValue-$case.Value) -gt 1e-16d) { throw "Final terminal or cash flow mismatch for $id." }
    }
    $encoded = ConvertTo-Json -InputObject $json -Compress
    $parsed = ConvertFrom-Json -InputObject $encoded
    if ($parsed.Count -ne $names.Count) { throw 'Wrong JSON length.' }
    for ($i=0; $i -lt $parsed.Count; $i++) {
        if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $json[$i].name -or [decimal]$parsed[$i].probability -ne $json[$i].probability -or [decimal]$parsed[$i].fair_value -ne $json[$i].fair_value) { throw 'JSON mismatch.' }
        if ($json[$i].probability -ge 0.10d -and $json[$i].probability % 0.05d -ne 0d) { throw 'Invalid probability step.' }
    }
    $encoded
}
