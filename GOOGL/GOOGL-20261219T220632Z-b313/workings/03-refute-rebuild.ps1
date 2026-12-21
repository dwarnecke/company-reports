param([ValidateSet('Audit','Final')][string]$Mode = 'Final')
$ErrorActionPreference = 'Stop'

# Filed inputs and judgment drivers transcribed from the model, in USD/share billions.
$valuationDate = [datetime]'2026-12-19'
$treasury = 0.0498d
$premium = 0.0462d
$baseRate = $treasury + $premium
$g = 0.035d
$shares = 12.455d
$equityFloor = 0d
$laterYears = 12d/92d
$elapsed = 1d-$laterYears
$initialLiabilities = 126.118d+3.705d
$newFinancing = 6d*1.0704d+6d*1.0704d/1.5453d+5d
$equipmentBills = 35.921d
$minCash = 16d
$leaseBook = 20.273d-20.508d
$preference = 19.25d*0.0625d
$operatingCashQ4 = 44d-2d-8d+9.50d+8.80d-6d
$sepCapitalCosts = 200d-131.953d
$sepWorking = 72.784d+13.308d+10.370d-21.975d+(35.921d-21.398d)-17.729d-11.051d-12.600d-5.328d
$sepAcquired = 58.117d+8.817d
$sepCapital = 372.827d-$equipmentBills+$sepAcquired+$sepWorking+$leaseBook+$minCash
$leverage = $initialLiabilities/$sepCapital
$openingPpe = 372.827d+$elapsed*($sepCapitalCosts-9.10d)
$openingIntang = $sepAcquired-$elapsed*0.40d
$openingWorking = $sepWorking+6d*$elapsed
$openingWip = 145.270d+$sepCapitalCosts*$elapsed*0.48d-10d
$openingDebt = $initialLiabilities+$newFinancing
$openingCapital = $openingPpe-$equipmentBills+$openingIntang+$openingWorking+$leaseBook+$minCash
$nonopCash = 174.714d+$elapsed*($operatingCashQ4-$sepCapitalCosts-0.60d)+$newFinancing-12.294d*0.22d-$preference/4d
$excess = $nonopCash-$minCash+90.384d*0.81d+135.230d*0.76d+4d-13.807d-1d-7d-2d
$brokerSettlement = 3.886d
$anthropicCash = 10d
$anthropicShares = 1.774959745d
$anthropicClose = 155.07d
$privateEquityPool = 128.169d
$spaceShares = 0.555043560d
$spaceClose = 154d
$spaceCarrying = 83.733871462d
$assetShiftAnt = ($anthropicShares*$anthropicClose-$privateEquityPool)*0.76d-$anthropicCash
$assetShiftSpace = ($spaceShares*$spaceClose-$spaceCarrying)*0.81d

$ids = @('A','B','C','D','E','F','G','H')
$names = @('Search Adapts','Assistant Bypass','Distribution Opens','TPU Platform','Compute Commoditizes','Commerce Interface','Waymo Scales','Funding Break')
$probabilities = @(0.30d,0.20d,0.10d,0.15d,0.10d,0.10d,0.04d,0.01d)
$stated = @(140.80d,48.61d,83.86d,161.48d,132.27d,184.04d,144.03d,0d)
$statedTests = @{
    A=@(171.3831d,119.2002d,123.1012d,112.8379d); B=@(54.9095d,43.7978d,36.7887d,28.2592d)
    C=@(96.7123d,74.0323d,68.2426d,60.4535d); D=@(202.0135d,133.3254d,137.6406d,163.6118d)
    E=@(158.9831d,113.3039d,116.9315d,109.7617d); F=@(225.4122d,154.7906d,164.5378d,150.8910d)
    G=@(176.0572d,121.4465d,124.7332d,112.5667d); H=@(0d,0d,0d,0d)
}
$spreads = @(0.029d,0d,0d,0.044d,0.019d,0.044d,0.024d)
$refunds = @(0.014d,0.014d,0.017d,0.017d,0.025d,0.014d,0.014d)
$size5 = @(785d,625d,685d,880d,725d,855d,801d)
$size10 = @(1165d,850d,980d,1455d,1020d,1350d,1260d)
$productNames = @('Search','Video','Network','Subs','Play','Devices','Core','AI','Systems','Apps','Waymo','Other','Merchant')
$q4 = @(69d,13d,7.70d,8.95d,4.35d,2.50d,13.5d,16.1d,5.9d,4d,0.33d,0.20d,0d)
$fy27 = @(312d,55d,30d,37d,18d,10d,57d,80d,26d,16d,1.83d,0.35d,0d)
$fy27q4 = @(0.265d,0.279d,0.252d,0.268d,0.270d,0.330d,0.285d,0.290d,0.330d,0.276d,0.29d,0.25d,0d)
$search5 = @{ A=1.22d*0.88d*1.05d; B=1.02d*0.61d*0.98d; C=1.06d*0.73d*1.02d; F=1.25d*0.97d*1.08d }
$search10 = @{ A=1.57d*0.88d*1.08d; B=1.10d*0.45d*0.93d; C=1.24d*0.66d*1.02d; F=1.62d*1.02d*1.15d }
$cloud5 = @{
    A=@(1.50d*0.96d; 2.77d*0.66d; 1.04d*0.74d; 1.32d*1.12d)
    D=@(1.65d*0.98d; 3.15d*0.68d; 2.00d*0.85d; 1.42d*1.12d)
    E=@(1.34d*0.91d; 2.22d*0.54d; 0.60d*0.68d; 1.32d*1.12d)
}
$cloud10 = @{
    A=@(2.32d*0.90d; 7.10d*0.46d; 1.35d*0.60d; 1.65d*1.16d)
    D=@(2.60d*0.93d; 10.80d*0.56d; 3.83d*0.62d; 1.85d*1.16d)
    E=@(2.03d*0.83d; 5.60d*0.34d; 0.60d*0.58d; 1.65d*1.16d)
}
$legacyDep = @(0d,35d,34d,31d,27d,22d,17d,13d,11d,10d,9d,8d,7d,6d,5d,5d,4d,4d,4d,3d,3d)
$wipRelease = @(0d,0.42d,0.33d,0.18d,0.07d)
$computeCurve = @(0d,1.45d,1.38d,1.18d,1.04d,0.93d,0.80d,0.72d,0.64d,0.58d,0.54d)
$serverDep = 0.62d/6d
$facilityDep = 0.38d/24d
$currentDep = 0.225d*($serverDep+$facilityDep)

function Pow-Dec([decimal]$base,[int]$n) {
    $result = 1d
    for ($m=1; $m -le $n; $m++) { $result *= $base }
    $result
}
function Step-Dec([decimal]$low,[decimal]$high,[decimal]$weight) { $low + ($high-$low)*$weight }
function Root-Dec([decimal]$ratio,[int]$n) {
    $lower = 0d
    $upper = 4d
    for ($i=1;$i -le 54;$i++) {
        $middle = ($lower+$upper)/2d
        if ((Pow-Dec $middle $n) -gt $ratio) { $upper=$middle } else { $lower=$middle }
    }
    ($lower+$upper)/2d
}
function Sum-Dec($items) {
    $total=0d
    foreach($item in $items) { $total += $item }
    $total
}
if (121d/(Pow-Dec 1.10d 2) -ne 100d) { throw 'Discount test failed' }
if ((Sum-Dec $probabilities) -ne 1d -or $baseRate -ne 0.0960d) { throw 'Constants check failed' }

function Get-Revenue([string]$id,[int]$length,[int]$stage) {
    $first = [decimal[]]::new(13)
    $path = @{}
    for($year=1;$year -le $length;$year++) { $path[$year]=[decimal[]]::new(13) }
    for($i=0;$i -lt 13;$i++) { $first[$i]=$fy27[$i]+$laterYears*($q4[$i]-$fy27[$i]*$fy27q4[$i]) }
    $searchCase = if($search5.ContainsKey($id)) { $id } else { 'A' }
    $cloudCase = if($cloud5.ContainsKey($id)) { $id } else { 'A' }
    $subFactor = if($id -eq 'B') { 0.90d } elseif($id -eq 'C') { 0.96d } else { 1d }
    $playFactor = if($id -eq 'B') { 0.90d } elseif($id -eq 'C') { 0.92d } else { 1d }
    $checkout = if($id -eq 'F' -and $stage -lt 1) { 0.02d } else { 0d }
    $waymo5 = if($id -eq 'G') { 1.4d*17d } else { 0.48d*17d }
    $waymo10 = if($id -eq 'G') { 6.1d*18d } else { 18d }
    $p5 = @(0.975d*$search5[$searchCase]; 1.42d*1.10d; 0.83d*1.14d; 1.52d*1.12d*$subFactor; 1.23d*0.92d*$playFactor; 1.15d*1.03d) + $cloud5[$cloudCase]
    $p10 = @(0.975d*$search10[$searchCase]; 1.83d*1.18d; 0.71d*1.22d; 2.33d*1.14d*$subFactor; 1.60d*0.89d*$playFactor; 1.28d*1.03d) + $cloud10[$cloudCase]
    $last15 = @(1.28d,1.28d,1.06d,1.28d,1.28d,1.28d,1.35d,1.53d,1.23d,1.28d,1.28d,1.28d,1.28d)
    $last20 = @(1.48d,1.48d,1.11d,1.48d,1.48d,1.48d,1.58d,1.81d,1.45d,1.48d,1.48d,1.48d,1.48d)
    $breaks = if($length -eq 20) { @(1,5,10,15,20) } else { @(1,5,10) }
    for($i=0;$i -lt 13;$i++) {
        $path[1][$i]=$first[$i]
        $path[5][$i]=if($i -lt 10) { $first[$i]*$p5[$i] } else { @($waymo5;1.65d;250d*$checkout)[$i-10] }
        $path[10][$i]=if($i -lt 10) { $first[$i]*$p10[$i] } else { @($waymo10;2d;1500d*$checkout)[$i-10] }
        if($length -eq 20) { $path[15][$i]=$path[10][$i]*$last15[$i]; $path[20][$i]=$path[10][$i]*$last20[$i] }
        for($j=1;$j -lt $breaks.Count;$j++) {
            $start=$breaks[$j-1]; $stop=$breaks[$j]; $knownLast=$stop
            $startValue=$path[$start][$i]; $interpolationEnd=$path[$stop][$i]
            if($startValue -eq 0d -or $interpolationEnd -eq 0d) {
                for($yr=$start+1;$yr -lt $stop;$yr++) { $path[$yr][$i]=Step-Dec $startValue $interpolationEnd (($yr-$start)/[decimal]($stop-$start)) }
                continue
            }
            $lastGrowth = 0d
            if($stop -eq $length) {
                $lastGrowth = if($i -in 7,10,12) { $g+0.018d } elseif($i -in 2,8) { $g-0.010d } else { $g+0.006d }
                if($id -eq 'D') { $lastGrowth=if($i -eq 7){$g+0.006d}else{$g+0.001d} }
                if($id -eq 'B' -and $i -eq 0) { $lastGrowth=-0.025d }
            } elseif($stop -eq 10 -and $i -in 6,7,9) { $lastGrowth=0.095d }
            if($lastGrowth -ne 0d) { $knownLast--; $interpolationEnd /= 1d+$lastGrowth }
            $factor=Root-Dec ($interpolationEnd/$startValue) ($knownLast-$start)
            for($yr=$start+1;$yr -le $knownLast;$yr++) { $path[$yr][$i]=$startValue*(Pow-Dec $factor ($yr-$start)) }
        }
    }
    $y2=Sum-Dec ($path[2][0..2]); $y3=Sum-Dec ($path[3][0..2])
    $shrink=[math]::Min(0.95d,0.95d*$y2/$y3)
    for($i=0;$i -lt 3;$i++) { $path[3][$i]*=$shrink; $path[4][$i]*=0.99d }
    return $path
}

function Get-Rebuilt([int]$index,[int]$stage,[decimal]$rate,[bool]$newDebt,[bool]$stalledFade) {
    $id=$ids[$index]
    if($id -eq 'H') {
        $raw=(370d+105d+85d+45d-245d-230d-135d-25d)/$shares/(Pow-Dec (1d+$rate) 5)
        return @{ Id=$id; Value=[math]::Max($equityFloor,$raw); Raw=$raw }
    }
    $end=10; $hold=7
    if($id -eq 'D') { $end=20; $hold=15 }
    $R=if($spreads[$index] -eq 0d) { $rate } else { $baseRate+$spreads[$index] }
    if(($stage -ge 2 -and $id -eq 'F') -or ($stage -ge 3 -and $id -eq 'D')) { $R=0.125d }
    $netExcess=$excess
    if($stage -ge 4){$netExcess-=$brokerSettlement}
    if($stage -ge 5){$netExcess+=$assetShiftAnt}
    if($stage -ge 6){$netExcess+=$assetShiftSpace}
    $path=Get-Revenue $id $end $stage
    $merchantActivity=if($id -eq 'F' -and $stage -ge 1){Get-Revenue $id $end 0}else{$path}
    $ppe=$openingPpe; $intangible=$openingIntang; $working=$openingWorking; $cash=$minCash
    $debt=$openingDebt; $equity=$openingCapital-$openingDebt; $distributions=0d
    $dtl=0d; $denominator=1d; $pv=0d
    $rows = [System.Collections.Generic.List[object]]::new()
    $capexHistory=[decimal[]]::new($end+1); $cohort=[decimal[]]::new($end+1)
    for($t=1;$t -le $end;$t++) {
        $search,$video,$network,$subs,$play,$devices,$core,$ai,$systems,$apps,$waymo,$other,$merchant=$path[$t]
        $ads=$search+$video+$network
        $services=$ads+$subs+$play+$devices+$merchant
        $cloud=$core+$ai+$systems+$apps
        $bets=$waymo+$other
        $sales=$services+$cloud+$bets
        $tenth=[math]::Min(1d,($t-1)/9d); $fifth=[math]::Min(1d,($t-1)/4d); $eighth=[math]::Min(1d,($t-1)/7d)
        $blend=[math]::Max(0d,($t-$hold)/[decimal]($end-$hold))
        $taxRate=Step-Dec 0.19d 0.205d $eighth
        $loanRate=Step-Dec 0.054d 0.052d $eighth
        if($id -eq 'E' -and $t -in 3,4,5) { $loanRate+=0.004d }
        $interest=$debt*$loanRate
        $pref=if($t -lt 3){$preference}elseif($t -eq 3){$preference/2d}else{0d}
        $tacRate=Step-Dec 0.169d 0.161d $tenth
        $traffic=1d+0.44d*$tenth
        if($id -eq 'B') { $tacRate+=0.018d*$tenth; $traffic-=0.19d*$tenth }
        if($id -eq 'C') { $tacRate-=0.037d*$tenth; $traffic-=0.12d*$tenth }
        $tac=$search*$tacRate+$network*0.68d
        $content=0.50d*($video+0.27d*$subs)
        $serving=(22d*$traffic+$search*(Step-Dec 0.011d 0.036d $tenth))*(Step-Dec 1d 1.08d $tenth)
        $direct=$devices*0.79d+$play*0.16d+$merchantActivity[$t][12]*0.36d+$subs*0.14d
        $servicePayroll=35d*(1d+0.032d*($t-1))+$services*(Step-Dec 0.128d 0.109d $tenth)
        $serviceSbc=$services*(Step-Dec 0.046d 0.040d $tenth)
        $cloudSbc=$cloud*(Step-Dec 0.060d 0.048d $tenth)
        $betsSbc=0.82d+0.028d*$bets
        $sharedSbc=$sales*(Step-Dec 0.0085d 0.0060d $tenth)
        $aiRate=Step-Dec 0.365d 0.36d $tenth
        if($id -eq 'D') { $aiRate-=0.057d*$tenth }
        if($id -eq 'E') { $aiRate+=0.113d*$tenth }
        $cloudRun=0.285d*$core+$aiRate*$ai+$systems*(Step-Dec 0.79d 0.74d $tenth)+0.26d*$apps
        $cloudPayroll=7.5d*(1d+0.035d*($t-1))+$cloud*(Step-Dec 0.085d 0.071d $tenth)
        $fleetEnd=if($id -eq 'G'){0.63d}else{0.82d}
        $fleet=($waymo*(Step-Dec 1.18d $fleetEnd $tenth))+$other*0.85d+4.5d*(1d+0.035d*($t-1))
        $shared=$sales*(Step-Dec 0.044d 0.026d $tenth)
        $preDepSvc=$services-$tac-$content-$serving-$direct-$servicePayroll-$serviceSbc
        $preDepCloud=$cloud-$cloudRun-$cloudPayroll-$cloudSbc
        $preDepBets=$bets-$fleet-$betsSbc
        $preDepShared=-$shared-$sharedSbc
        $preDep=$preDepSvc+$preDepCloud+$preDepBets+$preDepShared

        $ar=$sales*(Step-Dec 53d 50d $fifth)/365d
        $inventory=($systems+$devices)*(Step-Dec 0.365d 0.29d $fifth)+$sales*0.003d
        $otherOp=$sales*0.019d
        $trade=($tac+$content+$serving+$direct+$cloudRun+$fleet)*(Step-Dec 0.061d 0.071d $fifth)
        $accrued=$sales*(Step-Dec 0.032d 0.030d $fifth)+($tac+$content)*0.114d+$sales*0.010d
        $deferred=$cloud*0.077d+$subs*0.095d
        $closeWorking=$ar+$inventory+$otherOp-$trade-$accrued-$deferred
        $closeCash=$minCash*$sales/625d
        if($t -eq 1){$closeCash=[math]::Max($minCash,$closeCash)}
        $wcUse=$closeCash-$cash+$closeWorking-$working
        $purchases=$sales*0.005d
        $amort=[math]::Max(0.4d,1.31d*(Pow-Dec 0.89d ($t-1))+($intangible-$openingIntang)*0.055d)
        $taxGap=if($t -le 3){0.022d}elseif($t -le 5){0.009d}elseif($t -le 7){-0.006d}else{0d}
        $taxTiming=($preDep-$interest)*$taxGap
        if($taxGap -ge 0d){$taxTiming=[math]::Max(0d,$taxTiming)}
        if($t -le 4){$taxTiming+=0.15d}
        $otherUse=$purchases-$taxTiming

        $commissioned=0d
        if($t -le 4){$commissioned=$openingWip*$wipRelease[$t]}
        if($t -gt 1){$commissioned+=0.40d*$capexHistory[$t-1]}
        if($t -gt 2){$commissioned+=0.15d*$capexHistory[$t-2]}
        $baseDa=$amort+$legacyDep[$t]+0.5d*$commissioned*($serverDep+$facilityDep)
        for($j=1;$j -lt $t;$j++) {
            $serverFraction=if($t-$j -lt 6){1d}elseif($t-$j -eq 6){0.5d}else{0d}
            $baseDa+=$cohort[$j]*($facilityDep+$serverFraction*$serverDep)
        }
        $compute=$computeCurve[[math]::Min($t,10)]
        if($id -eq 'D'){$compute*=1d+0.12d*$tenth}
        if($id -eq 'E'){$compute*=1d-0.19d*$tenth}
        $fleetCap=if($id -eq 'G'){0.48d}else{0.35d}
        $grossCapacity=$services*(Step-Dec 0.090d 0.067d $tenth)+($core+0.90d*$ai)*$compute+$sales*(Step-Dec 0.035d 0.020d $tenth)+$fleetCap*$waymo
        if($t -eq 1){$grossCapacity=260d+$laterYears*($sepCapitalCosts-78d)}
        if($id -eq 'E' -and $t -eq 2){$grossCapacity=[math]::Max(217d,$grossCapacity)}
        $reinvestOnEbit=$g/$R*(1d-$taxRate)
        $grossSteady=($baseDa-$wcUse-$otherUse+($preDep-$baseDa)*$reinvestOnEbit)/(1d-$currentDep*(1d-$reinvestOnEbit))
        $capex=Step-Dec $grossCapacity $grossSteady $blend
        $da=$baseDa+$currentDep*$capex
        $dep=$da-$amort
        $svcDep=Step-Dec 0.38d 0.28d $tenth
        $betsDep=if($id -eq 'G'){Step-Dec 0.021d 0.075d $tenth}else{0.021d}
        $refund=if($t -eq 3){$refunds[$index]*$sales}else{0d}
        $oiServices=$preDepSvc-$svcDep*$dep-$refund
        $oiCloud=$preDepCloud-(1d-$svcDep-$betsDep-0.091d)*$dep-$amort
        $oiBets=$preDepBets-$betsDep*$dep
        $oiShared=$preDepShared-0.091d*$dep
        if($stalledFade -and $t -gt $hold) {
            $fixed=$rows[$hold-1]; $scale=$sales/$fixed.Revenue
            $capex=$fixed.Capex*$scale; $da=$fixed.DA*$scale; $dep=$da-$amort
            $oiServices=$fixed.ServiceEbit*$scale; $oiCloud=$fixed.CloudEbit*$scale
            $oiBets=$fixed.BetsEbit*$scale; $oiShared=$fixed.SharedEbit*$scale
            $closeWorking=$fixed.Wc*$scale; $closeCash=$fixed.OpCash*$scale
            $wcUse=$closeWorking-$working+$closeCash-$cash
        }
        $ebit=$oiServices+$oiCloud+$oiBets+$oiShared
        $tax=[math]::Max(0d,($ebit-$interest)*$taxRate)
        $nci=[math]::Max(0d,($oiBets+[math]::Max(0d,0.04d*$other))*(1d-$taxRate)*0.12d)
        $ni=$ebit-$interest-$tax-$pref-$nci
        $netInvestment=$capex-$da+$wcUse+$otherUse
        $borrowing=if($newDebt){$leverage*$netInvestment}else{0d}
        $ownerCash=$ni+$da-$capex-$wcUse-$otherUse+$borrowing
        $debt+=$borrowing; $distributions+=$ownerCash
        $equity=$openingCapital-$openingDebt+(Sum-Dec ($rows | ForEach-Object {$_.NI}))+$ni-$distributions
        $ppe+=$capex-$dep; $intangible+=$purchases-$amort; $dtl+=$taxTiming
        $capital=$ppe-$equipmentBills+$intangible+$leaseBook+$closeWorking+$closeCash-$dtl
        if([math]::Abs($capital-$debt-$equity) -gt 0.00000001d -or $ppe -lt 0d) { throw "Balance check failed $id/$t" }
        $cohort[$t]=$commissioned+0.45d*$capex; $capexHistory[$t]=$capex
        $denominator*=1d+$rate; $pv+=$ownerCash/$denominator
        $working=$closeWorking; $cash=$closeCash
        $rows.Add([pscustomobject]@{ T=$t; End=$valuationDate.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$sales; Ads=$ads;
            Search=$search; YouTube=$video; Network=$network; Subscriptions=$subs; Play=$play; Devices=$devices; Merchant=$merchant;
            Core=$core; Ai=$ai; Systems=$systems; Apps=$apps; Waymo=$waymo; Other=$other; Services=$services; Cloud=$cloud; Bets=$bets;
            Tac=$tac; Content=$content; Serve=$serving; SvcOther=$direct+$servicePayroll; CloudRun=$cloudRun; CloudStaff=$cloudPayroll;
            BetsCosts=$fleet; SharedCosts=$shared; Sbc=$serviceSbc+$cloudSbc+$betsSbc+$sharedSbc; ServiceEbit=$oiServices;
            CloudEbit=$oiCloud; BetsEbit=$oiBets; SharedEbit=$oiShared; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax;
            CashTax=$tax-$taxTiming; Preferred=$pref; Nci=$nci; NI=$ni; DA=$da; Capex=$capex; WcSpend=$wcUse; OtherNet=$otherUse;
            OtherGross=$purchases; NetInvest=$netInvestment; Borrow=$borrowing; Fcfe=$ownerCash; Pv=$ownerCash/$denominator;
            PPE=$ppe; Intang=$intangible; Ar=$ar; Inventory=$inventory; OperatingOther=$otherOp; TradeAp=$trade; Accrued=$accrued;
            Deferred=$deferred; Wc=$working; OpCash=$cash; OperatingDtax=$dtl; Capital=$capital; Debt=$debt; OpEquity=$equity })
    }
    $last=$rows[$end-1]
    $termSales=$last.Revenue*(1d+$g)
    $termEbit=$last.EBIT*(1d+$g)
    $nopat=$termEbit*(1d-$taxRate)
    $termInterest=0.052d*$debt
    $termNi=$nopat-$termInterest*(1d-$taxRate)-$last.Nci*(1d+$g)
    $termInvest=$g*$nopat/$R
    $termBorrow=if($newDebt){$leverage*$termInvest}else{0d}
    $termOwner=$termNi-$termInvest+$termBorrow
    $tv=$termOwner/($rate-$g)
    $tvPresent=$tv/$denominator
    $raw=($pv+$tvPresent+$netExcess)/$shares
    return @{ Id=$id; Value=[math]::Max($equityFloor,$raw); Raw=$raw; Rows=$rows; R=$R; Reinvest=$g/$R; AnnualPv=$pv;
        TerminalSales=$termSales; TerminalNopat=$nopat; TerminalInterest=$termInterest; TerminalNi=$termNi; TerminalInvest=$termInvest;
        TerminalBor=$termBorrow; TerminalFcfe=$termOwner; TerminalValue=$tv; TerminalPv=$tvPresent; Assets=$netExcess }
}

function Get-Tests([int]$index,[int]$stage) {
    (Get-Rebuilt $index $stage ($baseRate-0.01d) $true $false).Value
    (Get-Rebuilt $index $stage ($baseRate+0.01d) $true $false).Value
    (Get-Rebuilt $index $stage $baseRate $false $false).Value
    (Get-Rebuilt $index $stage $baseRate $true $true).Value
}

'Rate={0} shares={1} excess={2:N6} leverage={3:P8} opening-debt={4:N6} opening-capital={5:N6}' -f $baseRate,$shares,$excess,$leverage,$openingDebt,$openingCapital
$baseline=@{}; $final=@{}; $priorRounded=0d; $afterRounded=0d; $afterExact=0d
$oldRaw=0d; $maxDiff=0d
for($i=0;$i -lt $ids.Count;$i++) {
    $id=$ids[$i]; $baseline[$id]=Get-Rebuilt $i 0 $baseRate $true $false
    $case=$baseline[$id]
    if([math]::Round($case.Value,2) -ne $stated[$i]) { throw "Baseline price failed for $id" }
    $tests=@(Get-Tests $i 0)
    for($j=0;$j -lt 4;$j++) {
        if([math]::Abs($tests[$j]-$statedTests[$id][$j]) -gt 0.00006d){throw "Published sensitivity $j differs for $id"}
    }
    $oldRaw+=$case.Value*$probabilities[$i]; $priorRounded+=$stated[$i]*$probabilities[$i]
    'Rebuilt {0}: {1:N8} raw {2:N8}' -f $id,$case.Value,$case.Raw
    if($id -eq 'H'){continue}
    if([math]::Abs($case.Rows[4].Revenue/$size5[$i]-1d) -gt 0.25d -or [math]::Abs($case.Rows[9].Revenue/$size10[$i]-1d) -gt 0.25d){ throw "Size check $id" }
    $published=Import-Csv "02-model-schedule-$id.csv"
    foreach($row in $case.Rows) {
        foreach($field in $row.PSObject.Properties.Name | Where-Object {$_ -notin @('End')}) {
            $reference=[decimal]$published[$row.T-1].$field
            $difference=[math]::Abs($row.$field-$reference)
            $maxDiff=[math]::Max($maxDiff,$difference)
            if($difference -gt 0.00000001d){throw "Published row discrepancy $id period $($row.T) field $field $difference"}
        }
    }
    $p1=$case.Rows[0]; $p2=$case.Rows[1]
    'P1/P2 {0}: sales {1:N5}/{2:N5} NI {3:N5}/{4:N5} FCFE {5:N5}/{6:N5}; P5/P10 sales {7:N5}/{8:N5}; TV cap use {9:N5}' -f $id,$p1.Revenue,$p2.Revenue,$p1.NI,$p2.NI,$p1.Fcfe,$p2.Fcfe,$case.Rows[4].Revenue,$case.Rows[9].Revenue,$case.TerminalInvest
}
'Original underlying={0:N8} printed-table sum={1:N8} largest baseline schedule difference={2}' -f $oldRaw,$priorRounded,$maxDiff
if($Mode -eq 'Audit'){return}

$lastWeights=$priorRounded
'Excess asset increments: broker {0:N6}; Anthropic {1:N6}; SpaceX {2:N6}; Final {3:N6}' -f (-$brokerSettlement),$assetShiftAnt,$assetShiftSpace,($excess-$brokerSettlement+$assetShiftAnt+$assetShiftSpace)
for($stage=1;$stage -le 6;$stage++) {
    $affected=if($stage -eq 3){@('D')}elseif($stage -le 2){@('F')}else{$ids[0..6]}
    $nextWeights=$lastWeights
    foreach($changedId in $affected) {
        $i=[array]::IndexOf($ids,$changedId)
        $before=if($final.ContainsKey($changedId)){$final[$changedId]}else{$baseline[$changedId]}
        $after=Get-Rebuilt $i $stage $baseRate $true $false
        $priceMove=[math]::Round($after.Value,2)-[math]::Round($before.Value,2)
        $nextWeights+=$priceMove*$probabilities[$i]
        'Change {0} {1}: {2:N2} -> {3:N2}' -f $stage,$changedId,$before.Value,$after.Value
        $final[$changedId]=$after
    }
    'Correction {0}: weighted {1:N8} -> {2:N8}; shown effect {3:+0.00;-0.00;0.00}' -f $stage,$lastWeights,$nextWeights,([math]::Round($nextWeights,2)-[math]::Round($lastWeights,2))
    $lastWeights=$nextWeights
}

$payload = [System.Collections.Generic.List[string]]::new()
for($i=0;$i -lt $ids.Count;$i++) {
    $id=$ids[$i]
    $case=if($final.ContainsKey($id)){$final[$id]}else{$baseline[$id]}
    $v=[math]::Round($case.Value,2)
    $afterRounded+=$probabilities[$i]*$v; $afterExact+=$probabilities[$i]*$case.Value
    $payload.Add(('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $names[$i],$probabilities[$i],$v))
    if(!$final.ContainsKey($id)){continue}
    $independent=Get-Rebuilt $i 6 $baseRate $true $false
    if($independent.Value -ne $case.Value -or $case.TerminalInvest -ne $case.TerminalNopat*$g/$case.R){throw "Final independent rerun check $id"}
    if([math]::Abs($case.Rows[4].Revenue/$size5[$i]-1d) -gt 0.25d -or [math]::Abs($case.Rows[9].Revenue/$size10[$i]-1d) -gt 0.25d){throw "Corrected size check $id"}
    if($id -in 'D','F'){$case.Rows | Export-Csv "03-refute-schedule-$id.csv" -NoTypeInformation}
    $last=$case.Rows[-1]
    'Corrected {0}: R {1:P2} reinvested {2:P2} annual PV {3:N6} terminal sales {4:N6} NOPAT {5:N6} terminal interest {6:N6} NI {7:N6} investment {8:N6} borrow {9:N6} cash {10:N6} TV {11:N6} terminal PV {12:N6} per-share {13:N8} P5/P10 sales {14:N4}/{15:N4} last margin {16:P4} excess {17:N6}' -f $id,$case.R,$case.Reinvest,$case.AnnualPv,$case.TerminalSales,$case.TerminalNopat,$case.TerminalInterest,$case.TerminalNi,$case.TerminalInvest,$case.TerminalBor,$case.TerminalFcfe,$case.TerminalValue,$case.TerminalPv,$case.Value,$case.Rows[4].Revenue,$case.Rows[9].Revenue,$last.Margin,$case.Assets
    'Sensitivity {0} {1:N2} {2:N2} {3:N2} {4:N2}' -f (@($id)+@(Get-Tests $i 6))
}
$json='['+[environment]::NewLine+($payload -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$parsed=ConvertFrom-Json $json
$jsonP=0d; $jsonWeighted=0d
for($i=0;$i -lt $ids.Count;$i++) {
    if(($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $names[$i]){ throw 'JSON shape/name check failed' }
    $p=[decimal]$parsed[$i].probability
    if($p -ne $probabilities[$i] -or ($p -ge 0.1d -and $p%0.05d -ne 0d) -or $p%0.01d -ne 0d){ throw 'Probability rule failed' }
    $jsonP+=$p; $jsonWeighted+=$p*[decimal]$parsed[$i].fair_value
}
if($jsonP -ne 1d -or $jsonWeighted -ne $afterRounded -or $afterRounded -ne $lastWeights){ throw 'Final weighted result check failed' }
'Final exact {0:N8} from printed table {1:N8} displayed {1:N2}' -f $afterExact,$afterRounded
$json
