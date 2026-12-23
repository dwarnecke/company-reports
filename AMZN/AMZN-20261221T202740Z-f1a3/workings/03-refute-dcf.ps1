param([ValidateSet("Prior","Stub","Notes","Final")][string]$Revision="Final")
$ErrorActionPreference = 'Stop'
# USD billions, years from 2026-12-21. Filed, quoted, and judgment inputs follow.
$Treasury = .0498
$ERP = .0462
$Growth = .035
$Shares = 10.945138306
$Tax = .22
$CashTaxes = @( .14,.16,.18,.195,.205,.215,.22 )
$AntPrice = 155.07
$ApplyStub=$Revision -in @("Stub","Notes","Final")
$ApplyNote=$Revision -in @("Notes","Final")
$AddGrid=$Revision -eq "Final"
$FiledNineMonthSales=584.069
$FiledNineMonthAWS=125.803
$GuidedQuarterRevenue=243.5
$EstimatedQuarterAWS=53.197
$QuarterStoreSales=$GuidedQuarterRevenue-$EstimatedQuarterAWS
$NoteMaturityPrincipal=@(1.5733,1.3,1.3,1.417)
$NoteMaturityYears=@(7.25,8.08,8.42,8.92)
$GridCoreDelivery=@(1,.965,.91,.89,.88,.88,.89,.91,.92,.92)
$GridAIDelivery=@(.96,.86,.77,.69,.67,.68,.71,.74,.77,.77)
$GridExpense=@(.010,.024,.064,.061,.045,.030,.024,.020,.016,.015)
$SeptemberDebt = 173.125+6.827+.380+14.495+9.726
$MinimumCash = 28.5
$Trapped = 6
$SeptemberOtherCapital = 23.743+9.197
$SeptemberContent = 22.5
$CapexPayable = 27+21.473
$SeptemberWC = 42.632+52.6+28.8+9.3+7.5-158.715-(77.559-6.827-1.866-14.093-.380-.426)-21.708-6.5
$Q4Day = 10/92
$Elapsed = 1-$Q4Day
$Cash = 114.226+12.96-1.385+$Elapsed*(59-47.812-3.5)
$OpeningDebt = $SeptemberDebt+13-$Elapsed*3.5
$OpeningPPE = @((313.009+9+.73*$Elapsed*(58-17)),(145.087+4+.21*$Elapsed*(58-17)),(36.263+1.503+.06*$Elapsed*(58-17)))
$OpeningWC = $SeptemberWC-8*$Elapsed
$OpeningContent = $SeptemberContent+1*$Elapsed
$OpenRev = @(179,473,176)
$PretaxDebtRate = .055
$CouponSubsidy = 13*($PretaxDebtRate-.0075)
$CaseNames = @{A='Cloud Migration';B='Inference Standard';C='AI Funding Reversal';D='Marketplace Unbundling';E='Cloud Portability';F='Auction Repricing';G='Agent Checkout';H='Logistics Network';I='Satellite Connectivity';J='Funding Restructuring';K='Grid Rationing'}
$Prob = @{A=.40;B=.15;C=.10;D=.10;E=.05;F=.05;G=.05;H=.05;I=.04;J=.01;K=0}
if($AddGrid){$Prob.A=.35;$Prob.K=.05}
$Return = @{A=.14;B=.16;C=.12;D=.14;E=.115;F=.14;G=.14;H=.14;I=.14;K=.14}
$Research = @{A=@(1430,2250);B=@(1680,2950);C=@(1150,1680);D=@(1320,2060);E=@(1260,1920);F=@(1400,2180);G=@(1300,1960);H=@(1520,2470);I=@(1442,2290);K=@(1300,2100)}
# Effective core workload capacity and accelerator-equivalent billions of potential hours.
# The latter index includes parallel service layers, hardware generations and billing equivalents.
$Core = @(188,231,267,291,335,389,448,505,553,584)
$Train = @(12.2,17.3,22.8,25.1,30.3,38.4,46.2,54.4,61.7,67.2)
$Infer = @(34,61.9,79.7,90,107.5,162.7,233.2,288.1,348.3,386.4)
$AwsVariants = @{
 B=@(@(188,239,304,358,429,491,581,670,752,834),@(12.8,21,29.8,37.2,48.8,56.2,67,75.9,85.3,95.4),@(37.4,68.3,103.8,138.8,205.8,275.1,382.2,494.2,603.9,706.1))
 C=@(@(181,218,228,246,253,284,324,365,404,428),@(11.3,16.9,13.8,15.1,11.1,13.3,16.7,19.8,22.4,24.6),@(28.1,44.6,37.4,40,27.4,39.2,57.9,77.1,99.6,108.8))
 E=@(@(187,223,261,276,310,370,444,510,579,618),@(12.3,14.7,16.9,18,20.9,26.1,32.1,38.1,44.9,48.8),@(28.2,42.2,48.6,44.2,46.3,71.9,101.8,137,180.3,194.9))
}
$OpeningContracts = @(64,79,83,82,73,58,45,26,11,0)
$HistoricalROIC = @((36.852*.79/216.99),(68.59*.79/251.35),(79.975*.79/328.02))
$StoreBase = @(281,24,192,81,56,8)
# Annual unit, transaction or account growth rates, before pricing. Online, physical, 3P, ads, subs, other.
$StoreDrivers = @(
 @(8,7,2,6,6,7,6,5,3.5,2.5),
 @(4,5,3,5,5,6,6,5,4,2.8),
 @(9,8,2,7,7,7,7,6,4.5,3.8),
 @(13,12,3,11,11,11,9,8,5,4.5),
 @(8,8,5,7,7,7,6,5,4,3.5),
 @(11,11,4,10,9,9,8,7,5,4)
)
$StorePrices = @(.02,.02,.018,.015,.02,.02)
$AwsAdds = @(224,257,245,243,240,261,292,310,315,0)
$AwsAddsVariants = @{
 B=@(251,315,339,387,445,516,610,687,728,755)
 C=@(211,148,95,88,91,104,123,140,149,0)
 E=@(212,222,169,155,149,155,169,183,205,0)
 K=@(222,238,223,213,205,209,236,255,272,0)
}
$StoreAddPlan = @(61,66,54,59,63,67,72,75,78,0)
$LeoSub = @(.14,.7,2.3,6.25,12.5,16.5,21,27,33.5,35)
$LeoWholesale = @(.06,.45,1.1,2.3,3,5,8,10,12,13)
$LeoAdds = @(2,4,6,7,8,9,10,12,13,14)
$AgentDelivery = @(0,.2,.5,1,2,3,4.5,6.5,9,12)
$Methods = @('base','lower','higher','nodebt','peak','peakall')
$RecoveryYear = 3
$RecoveryAssets = [ordered]@{Cash=35;ReceivablesAndInventory=77;DataCentersAndLogistics=190;ContentAndIntangibles=18;InvestmentStakes=66;Other=14}
$RecoveryClaims = [ordered]@{DebtAndFinanceLiabilities=305;TradeAndAccruals=127;CustomerClaims=24;LeaseAndPurchaseRejection=61;RestructuringAndTax=24}

$Rate = $Treasury+$ERP
$SeptemberIC = 508.862+$SeptemberOtherCapital+$SeptemberContent+$SeptemberWC+$MinimumCash
$Leverage = $SeptemberDebt/$SeptemberIC
$OperatingCashGrowth = $MinimumCash/($OpenRev[0]+$OpenRev[1]+$OpenRev[2])
$OpeningIC = ($OpeningPPE | Measure-Object -Sum).Sum+$OpeningContent+$SeptemberOtherCapital+$OpeningWC+$MinimumCash
$BaseCash = $Cash-$MinimumCash-$Trapped

function Excess-Assets($id,$assetRate=$Rate) {
    $mark = if($id -eq 'C') { .57 } else {1}
    $openAi = if($id -eq 'C') { 20 } else {42.5}
    $newFundingLoss = if($id -eq 'C') {5} else {3}
    $stock = 1.936452353*$AntPrice*$mark*.88
    $stock = $stock-.24*[math]::Max(0.0,$stock-12.41)
    $noteEquity = .60*1.547676309*$AntPrice*$mark*.88
    $noteTax = .24*[math]::Max(0.0,$noteEquity-.60*5.5903)
    $note = ($noteEquity-$noteTax)/[math]::Pow(1+$Rate,3.5)+.40*5.5903/[math]::Pow(1+$Rate,4)
    if($ApplyNote){
        $laterConversion = if($id -eq 'C'){.10}else{.30}
        $laterYears = if($id -eq 'C'){7.0}else{6.0}
        $atMaturity = 1-.60-$laterConversion
        $lateEquity=$laterConversion*1.547676309*$AntPrice*$mark*.88
        $lateEquity-=.24*[math]::Max(0.0,$lateEquity-$laterConversion*5.5903)
        $cashPV=0.0
        for($i=0;$i -lt $NoteMaturityYears.Count;$i++){
            $cashPV+=$atMaturity*$NoteMaturityPrincipal[$i]/[math]::Pow(1+$assetRate,$NoteMaturityYears[$i])
        }
        $note=($noteEquity-$noteTax)/[math]::Pow(1+$assetRate,3.5)+$lateEquity/[math]::Pow(1+$assetRate,$laterYears)+$cashPV
    }
    [pscustomobject]@{ExcessCash=$BaseCash;AntStock=$stock;AntNote=$note;OpenAI=$openAi;Other=3;FutureFundingLoss=$newFundingLoss;Total=$BaseCash+$stock+$note+$openAi+3-$newFundingLoss}
}

function Revenue-Path($id) {
    $p = @()
    $awsPath = if($AwsVariants.ContainsKey($id)) {,$AwsVariants[$id]} else {,@($Core,$Train,$Infer)}
    $last = if($id -eq 'B') {20} else {10}
    $awsPrior = @(112,31,36)
    $prices = @(1.0,5.0,3.0)
    $lastStore = $StoreBase.Clone()
    for($t=1;$t -le $last;$t++) {
        $i=$t-1
        $fiscalAws = @(0.0,0.0,0.0)
        $aws = @(0.0,0.0,0.0)
        $capacity = @(0.0,0.0,0.0)
        $util = @( .76,.73,.74 )
        if($t -eq 3) { $util=@(.73,.65,.65) }
        if($id -eq 'C' -and $t -ge 2 -and $t -le 4) {$util=@(.72,.52,.50)}
        if($id -eq 'B' -and $t -gt 5) {$util=@(.80,.78,.83)}
        $priceGrowth = @(-.012,-.058,-.085)
        if($id -eq 'E' -and $t -le 7) {$priceGrowth=@(-.035,-.085,-.105)}
        if($t -ge 8) {$priceGrowth=@(-.007,-.035,-.042)}
        for($j=0;$j -lt 3;$j++) {
            $prices[$j] = $prices[$j]*(1+$priceGrowth[$j])
            if($t -le 10) {
                $capacity[$j] = $awsPath[$j][$i]
                if($id -eq 'K'){
                    $delivery=if($j -eq 0){$GridCoreDelivery[$i]}else{$GridAIDelivery[$i]}
                    $capacity[$j]*=$delivery
                }
                $fiscalAws[$j] = $capacity[$j]*$util[$j]*$prices[$j]
            } else {
                $tail = @( .105,.08,.205 )
                $floor = @( .04,.035,.052 )
                $fiscalAws[$j] = $awsPrior[$j]*(1+[math]::Max($floor[$j],$tail[$j]-(($t-11)*@( .009,.006,.018 )[$j])))
                $capacity[$j] = $fiscalAws[$j]/$prices[$j]/$util[$j]
            }
            $futureQ4Weight = if($t -eq 1) {.28} else {.275}
            $priorQ4Weight = if($t -eq 1) {53.197/179} elseif($t -eq 2) {.28} else {.275}
            $aws[$j] = $capacity[$j]*$util[$j]*$prices[$j]+$Q4Day*($priorQ4Weight*$awsPrior[$j]-$futureQ4Weight*$fiscalAws[$j])
        }
        $awsPrior = $fiscalAws
        $take = .30
        if($id -eq 'D') {$take=.30-.059*[math]::Min(1.0,[math]::Max(0.0,($t-1)/5))}
        $addsH=0.0
        $subsI=0.0
        if($id -eq 'H') {$addsH=@(1,4,9,18,32,52,75,100,130,138)[[math]::Min($i,9)]}
        if($id -eq 'I') {$subsI=$LeoSub[$i]*.80+$LeoWholesale[$i]}
        $reported = @(0.0,0.0,0.0,0.0,0.0,0.0)
        for($j=0;$j -lt 6;$j++){
            $unit = if($t -le 10) {$StoreDrivers[$j][$i]/100} else {[math]::Max(.018,.041-(($t-11)*.0023))}
            $asp=$StorePrices[$j]
            if($id -eq 'C' -and $t -le 5) {$unit-=.017}
            if($id -eq 'D' -and $t -ge 2 -and $t -le 8) { $unit-=@( .012,.004,.023,.025,.011,.010 )[$j] }
            if($id -eq 'G' -and $t -ge 2) {$unit-=@( .022,.006,.039,.05,.023,.00 )[$j]}
            if($id -eq 'F' -and $j -eq 3) {$asp-=if($t -ge 2 -and $t -le 6){.065}else{.012}}
            if($id -eq 'H' -and $j -in @(0,1,2) -and $t -ge 2 -and $t -le 8) {$unit+=.009}
            $prior=$lastStore[$j]
            $lastStore[$j]=$prior*(1+$unit)*(1+$asp)
            $adj = if($j -eq 2){$take/.30}else{1}
            $season = if($t -eq 1 -and $ApplyStub){$QuarterStoreSales/(($StoreBase|Measure-Object -Sum).Sum)}elseif($t -eq 1){.292}else{.283}
            $reported[$j]=$adj*($lastStore[$j]+$Q4Day*($season*$prior-.283*$lastStore[$j]))
        }
        if($id -eq 'G'){$reported[5]+=$AgentDelivery[$i]}
        $internationalFraction = .274+[math]::Min(.026,.002*$t)
        $intlRevenue = 0.0
        $northRevenue = 0.0
        $north = @(0.0,0.0,0.0,0.0,0.0,0.0)
        $intl = $north.Clone()
        for($j=0;$j -lt 6;$j++) {
            $mixAdjustment = @( .011,-.098,.024,-.045,-.013,-.045 )[$j]
            $intl[$j] = $reported[$j]*($internationalFraction+$mixAdjustment)
            $north[$j] = $reported[$j]-$intl[$j]
            $intlRevenue+=$intl[$j]
            $northRevenue+=$north[$j]
        }
        $northRevenue+=.86*$addsH+.67*$subsI
        $intlRevenue+=.14*$addsH+.33*$subsI
        $p+=[pscustomobject]@{
          T=$t;AWS=($aws|Measure-Object -Sum).Sum;Core=$aws[0];Training=$aws[1];Inference=$aws[2];NA=$northRevenue;Intl=$intlRevenue
          N=$north;I=$intl;Take=$take;GMV=$reported[2]/$take;Ads=$reported[3];H=$addsH;Leo=$subsI
          CoreCapacity=$capacity[0];TrainingCapacity=$capacity[1];InferenceCapacity=$capacity[2];TrainingPrice=$prices[1];InferencePrice=$prices[2];TrainingUtil=$util[1];InferenceUtil=$util[2]
        }
    }
    $p
}

function Run-Case($id,$method,$path,$peak) {
    $discount = switch($method){lower {$Rate-.01} higher {$Rate+.01} default {$Rate}}
    $debt = $OpeningDebt
    $lev=if($method -eq 'nodebt'){0}else{$Leverage}
    $ppe=$OpeningPPE.Clone()
    $capAssets=$SeptemberOtherCapital
    $content=$OpeningContent
    $wc=$OpeningWC
    $minimum=$MinimumCash
    $capital=$OpeningIC
    $eq=$OpeningIC-$OpeningDebt
    $oldRev=$OpenRev.Clone()
    $result=@()
    $pv=0.0
    $newLossCarry=0.0
    $lastT=$path.Count
    for($i=0;$i -lt $lastT;$i++) {
        $n=$path[$i]
        $t=$n.T
        $revenue=$n.AWS+$n.NA+$n.Intl
        $sr=@($n.AWS,$n.NA,$n.Intl)
        $totalStores=$n.NA+$n.Intl
        $cloudAdds = if($AwsAddsVariants.ContainsKey($id) -and $t -le 10){$AwsAddsVariants[$id][$i]} elseif($t -le 10){$AwsAdds[$i]} else{0}
        $storeAdds = if($t -le 10){$StoreAddPlan[$i]} else{0}
        if($id -eq 'H' -and $t -le 9){$storeAdds+=2+1.2*$t}
        if($id -in @('C','D','G') -and $t -le 9){$storeAdds-= [math]::Min(10.0,1.1*$t)}
        if($t -eq 1){
            $cloudAdds+=$Q4Day*(39-.27*$cloudAdds)
            $storeAdds+=$Q4Day*(19-.27*$storeAdds)
        }
        $aging = if($t -le 4){.164+.0035*$t}else{.178}
        if($id -eq 'C' -and $t -ge 2 -and $t -le 4){$aging+=.02}
        if($t -ge 10 -and ($id -ne 'B' -or $t -gt 10)) {
            $increment = if($id -eq 'B'){1.65-.054*($t-11)}elseif($id -eq 'C'){.90}else{1.02}
            $targetAwsInvestment=$increment*($n.AWS-$oldRev[0])
            $cloudAdds=($aging*$ppe[0]+$targetAwsInvestment)/(1-.23*$aging)
        }
        if($t -ge 10){
            $storeAdds=(.104*($ppe[1]+$ppe[2])+.42*($totalStores-$oldRev[1]-$oldRev[2]))/(1-.30*.104)
        }
        if($id -eq 'I'){$storeAdds+=$LeoAdds[$i]}
        $adds=@($cloudAdds,($storeAdds*.77),($storeAdds*.23))
        $da=@(($aging*($ppe[0]+.23*$adds[0])),(.106*($ppe[1]+.30*$adds[1])),(.099*($ppe[2]+.30*$adds[2])))
        $mediaDA=($n.N[4]+$n.I[4])*.43
        $mediaAdd=$mediaDA+[math]::Max(0.0,.21*($totalStores-$oldRev[1]-$oldRev[2])*.065)
        $intanDA=1.15*[math]::Pow(1.023,$t-1)
        $mna=$intanDA
        if($t -eq 1) {$mna+=if($id -eq 'I'){10.9}else{4.1}}
        $minimum2=$revenue*$OperatingCashGrowth
        $awsWCDiscipline = if($id -eq 'C') {.009} elseif($id -eq 'E'){.015}else{-.005}
        $float = $CapexPayable*[math]::Pow([math]::Max(.45,($cloudAdds+$storeAdds)/220),.60)
        $tradeWAWS = ($awsWCDiscipline*$n.AWS)+.011*$n.Core-.08*$float
        $tradeWN = -.064*$n.NA-.72*$float
        $tradeWI = -.056*$n.Intl-.20*$float
        $wc2 = $tradeWAWS+$tradeWN+$tradeWI
        if($t -eq 1){$wc2=.35*$OpeningWC+.65*$wc2}
        $wcUse=$wc2-$wc+$minimum2-$minimum
        $cycle = if($t -eq 2){.32}elseif($t -eq 3){1}elseif($t -eq 4){.48}elseif($t -eq 5){.13}else{0}
        if($id -eq 'C'){$cycle=@(0,.72,1,.70,.28,0,0,0,0,0)[$i]}
        if($id -eq 'B' -and $t -in @(13,14,15)) {$cycle+=@(.25,.60,.24)[$t-13]}
        $awsPower=.147*$n.Core+.22*$n.Training+.183*$n.Inference
        $awsTech=($n.Core*.117+$n.Training*.132+$n.Inference*.131)*(1-.010*[math]::Min($t-1,9))
        $awsSvc=(.092-.0011*[math]::Min($t-1,10))*$n.AWS
        $awsSbc=(.034-.0007*[math]::Min($t-1,10))*$n.AWS
        $awsCycle=(.057*$cycle+$(if($t -ge 6){.011}else{0}))*$n.AWS
        $awsExtra=if($id -eq 'C'){(.026+.065*$cycle)*$n.AWS}elseif($id -eq 'E'){(.033+.008*$cycle)*$n.AWS}elseif($id -eq 'B'){.019*$n.Inference}else{0}
        if($id -eq 'K'){$awsExtra+=$GridExpense[$i]*$n.AWS}
        $aiCompetition= .036*($n.Training+$n.Inference)*[math]::Min(1.0,$t/7)
        $ebitAws = $n.AWS-$awsPower-$awsTech-$awsSvc-$awsSbc-$awsCycle-$awsExtra-$aiCompetition-$da[0]
        $ebitStores=@(0.0,0.0)
        $sbcStores=@(0.0,0.0)
        $fulfillCosts=@(0.0,0.0)
        $goodsCosts=@(0.0,0.0)
        $storeSupport=@(0.0,0.0)
        for($k=0;$k -lt 2;$k++){
            $cat=if($k -eq 0){$n.N}else{$n.I}
            $rev=$sr[$k+1]
            $weight=if($k -eq 0){.86}else{.14}
            $leoWeight=if($k -eq 0){.67}else{.33}
            $merch=($cat[0]+$cat[1])*@( .736,.758 )[$k]
            $packageIndex=$cat[0]/[math]::Pow(1.02,$t)+.45*$cat[2]/$n.Take
            $fulfill=(.194+.016*$k)*[math]::Pow(1.016,$t)*(1-.008*[math]::Min($t,12))*$packageIndex
            if($id -eq 'D'){$fulfill*=(1-.13*[math]::Min(1.0,$t/6))}
            if($id -eq 'H'){$fulfill*=(1-.04*[math]::Min(1.0,$t/7))}
            $paymentAndReturns=.043*($cat[0]+$cat[1])+.041*$cat[2]+.095*$cat[3]+.23*$cat[4]+.67*$cat[5]
            $technologyMarketing=(.093+.017*$k-.0009*[math]::Min(10,$t-1))*($rev-$weight*$n.H-$leoWeight*$n.Leo)
            $sbc=(.027-.00055*[math]::Min(11,$t-1))*$rev
            $contentAM=$mediaDA*$cat[4]/($n.N[4]+$n.I[4])
            $underload=.038*$cycle*$rev
            $storeNetwork=(.121+.002*$k+$(if($t -ge 6){.008}else{0}))*($rev-$weight*$n.H-$leoWeight*$n.Leo)
            $compet=(.014+.003*$k)*$rev+$storeNetwork
            if($id -eq 'D'){$compet+=.004*[math]::Min($t,4)*$rev+$(if($t -in @(2,3)){4.0*$weight}else{0})}
            if($id -eq 'F' -and $t -in @(2,3)){ $compet+=3.5*$weight }
            if($id -eq 'G'){ $compet+=.005*[math]::Min($t,5)*$rev }
            $leoCashCost=.86-.025*[math]::Min(10,$t)
            $expansions=$weight*(.60*.90+.40*.925)*$n.H+$leoWeight*($leoCashCost*$n.Leo+$(if($id -eq 'I'){[math]::Max(0.0,4-.38*$t)}else{[math]::Max(0.0,2-.45*$t)}))
            $ebitStores[$k]=$rev-$merch-$fulfill-$paymentAndReturns-$technologyMarketing-$sbc-$contentAM-$underload-$compet-$expansions-$da[$k+1]-$intanDA*@(.75,.25)[$k]
            $sbcStores[$k]=$sbc
            $fulfillCosts[$k]=$fulfill
            $goodsCosts[$k]=$merch
            $storeSupport[$k]=$paymentAndReturns+$technologyMarketing+$underload+$compet+$expansions
        }
        $ebit=$ebitAws+$ebitStores[0]+$ebitStores[1]
        if($t -eq 1){
            $q4BaseEbit=@(20.2,9.3,1.5)
            $ebitAws+=$Q4Day*($q4BaseEbit[0]-.28*$ebitAws)
            $ebitStores[0]+=$Q4Day*($q4BaseEbit[1]-.286*$ebitStores[0])
            $ebitStores[1]+=$Q4Day*($q4BaseEbit[2]-.280*$ebitStores[1])
            $ebit=$ebitAws+$ebitStores[0]+$ebitStores[1]
        }
        $capex=($adds|Measure-Object -Sum).Sum
        $dep=($da|Measure-Object -Sum).Sum+$intanDA+$mediaDA
        $other=$mediaAdd+$mna
        if($null -ne $peak -and (($method -eq 'peak' -and $t -ge $peak.T) -or $method -eq 'peakall')){
            $ebit=$peak.Margin*$revenue
            $adds=@(($peak.AwsAddsRatio*$n.AWS),($peak.NAAddsRatio*$n.NA),($peak.IntlAddsRatio*$n.Intl))
            $capex=$peak.Capex/$peak.Revenue*$revenue
            $dep=$peak.DA/$peak.Revenue*$revenue
            $wc2=$peak.WC/$peak.Revenue*$revenue
            $wcUse=$wc2-$wc+$minimum2-$minimum
            $da=@(($peak.AwsDARatio*$n.AWS),($peak.NADARatio*$n.NA),($peak.IntlDARatio*$n.Intl))
            # Hold total ratios exactly as segment weights change.
            $addRatio=$capex/(($adds|Measure-Object -Sum).Sum)
            $daRatio=($dep-$intanDA-$mediaDA)/(($da|Measure-Object -Sum).Sum)
            for($j=0;$j -lt 3;$j++){$adds[$j]*=$addRatio;$da[$j]*=$daRatio}
        }
        $netInv=$capex-$dep+$wcUse+$other
        $borrowing=$lev*$netInv
        $debtRate=$PretaxDebtRate+$(if($id -eq 'C' -and $t -le 5){.009}else{0})
        $interest=$debt*$debtRate-$(if($t -le 3){$CouponSubsidy}elseif($t -eq 4){$CouponSubsidy*24/365}else{0})
        $pt=$ebit-$interest
        $ctr=$CashTaxes[[math]::Min($i,$CashTaxes.Count-1)]
        $newLossUse=[math]::Min($newLossCarry,.80*[math]::Max(0.0,$pt))
        $newLossCarry+=[math]::Max(0.0,-$pt)-$newLossUse
        $cashTax=[math]::Max(0.0,($pt-$newLossUse)*$ctr)
        $bookTax=[math]::Max(0.0,$pt*$Tax)
        $netIncome=$pt-$bookTax
        $normalized=$pt-$cashTax
        $owner=$normalized-$netInv+$borrowing
        $debt+=$borrowing
        for($j=0;$j -lt 3;$j++){$ppe[$j]+=$adds[$j]-$da[$j]}
        $content+=$mediaAdd-$mediaDA
        $capAssets+=$mna-$intanDA
        $wc=$wc2
        $minimum=$minimum2
        $capital=($ppe|Measure-Object -Sum).Sum+$content+$capAssets+$wc+$minimum
        $eq+=$normalized-$owner
        $check=$capital-$debt-$eq
        if([math]::Abs($check) -gt 1e-6){throw "Balance sheet fails ${id} ${method} year ${t}: $check"}
        $pv+=$owner/[math]::Pow(1+$discount,$t)
        $result += [pscustomobject][ordered]@{
            T=$t;Year=2026+$t;Revenue=$revenue;AWS=$n.AWS;NA=$n.NA;Intl=$n.Intl;Core=$n.Core;Training=$n.Training;Inference=$n.Inference
            Ads=$n.Ads;GMV=$n.GMV;Take=$n.Take;AltLogistics=$n.H;Leo=$n.Leo;IntlOnline=$n.I[0];IntlPhysical=$n.I[1];IntlSeller=$n.I[2];IntlAds=$n.I[3];IntlSubs=$n.I[4];IntlOther=$n.I[5]
            NAOnline=$n.N[0];NAPhysical=$n.N[1];NASeller=$n.N[2];NAAds=$n.N[3];NASubs=$n.N[4];NAOther=$n.N[5]
            TrainingCapacity=$n.TrainingCapacity;InferenceCapacity=$n.InferenceCapacity;TrainingPrice=$n.TrainingPrice;InferencePrice=$n.InferencePrice;TrainingUtil=$n.TrainingUtil;InferenceUtil=$n.InferenceUtil;OpeningContractRevenue=$(if($t -le 10){$OpeningContracts[$i]*$(if($id -eq 'C'){.80}else{1})}else{0});OtherAWSRevenue=$n.AWS-$(if($t -le 10){$OpeningContracts[$i]*$(if($id -eq 'C'){.80}else{1})}else{0})
            AWSDirect=$awsPower;AWSTech=$awsTech;AWSSupport=$awsSvc+$awsExtra+$awsCycle+$aiCompetition;AWSSBC=$awsSbc
            NAGoods=$goodsCosts[0];IntlGoods=$goodsCosts[1];NAFulfill=$fulfillCosts[0];IntlFulfill=$fulfillCosts[1];NASupport=$storeSupport[0];IntlSupport=$storeSupport[1]
            EbitAWS=$ebitAws;EbitNA=$ebitStores[0];EbitIntl=$ebitStores[1];EBIT=$ebit;Margin=$ebit/$revenue;SBC=$awsSbc+$sbcStores[0]+$sbcStores[1]
            Interest=$interest;BookTax=$bookTax;CashTax=$cashTax;CashTaxLossUse=$newLossUse;CashTaxLossCarry=$newLossCarry;CommonNI=$netIncome;NormalizedNI=$normalized;NetInvestment=$netInv;Borrowing=$borrowing;OwnerCF=$owner;DiscountedOwnerCF=$owner/[math]::Pow(1+$discount,$t)
            Capex=$capex;DA=$dep;WCUse=$wcUse;OtherReinvest=$other;WC=$wc;CapexSupplierFloat=$float;Content=$content;OtherOperatingAssets=$capAssets;MinCash=$minimum
            AwsAddsRatio=$adds[0]/$n.AWS;NAAddsRatio=$adds[1]/$n.NA;IntlAddsRatio=$adds[2]/$n.Intl;AwsDARatio=$da[0]/$n.AWS;NADARatio=$da[1]/$n.NA;IntlDARatio=$da[2]/$n.Intl
            AwsPPE=$ppe[0];NAPPE=$ppe[1];IntlPPE=$ppe[2];IC=$capital;Debt=$debt;OpEquity=$eq;Check=$check;Cycle=$cycle
        }
        $oldRev=$sr
    }
    $last=$result[-1]
    $termEbit=$last.EBIT*(1+$Growth)
    $termInterest=$debt*$PretaxDebtRate
    $nopat=$termEbit*(1-$Tax)
    $termNI=($termEbit-$termInterest)*(1-$Tax)
    $newR=$Return[$id]
    $termInvestment=$Growth/$newR*$nopat
    $termBorrow=$lev*$termInvestment
    $termCF=$termNI-$termInvestment+$termBorrow
    $termDA=$last.DA*(1+$Growth)
    $termWC=($last.WC+$last.MinCash)*$Growth
    $termOther=$last.OtherReinvest*(1+$Growth)
    $termCapex=$termInvestment+$termDA-$termWC-$termOther
    $termCapital=$last.IC+$termInvestment
    $termDebt=$last.Debt+$termBorrow
    $termEquity=$last.OpEquity+$termNI-$termCF
    if([math]::Abs($termCapital-$termDebt-$termEquity) -gt 1e-6){throw "Terminal balance sheet fails in $id $method"}
    $termValue=$termCF/($discount-$Growth)
    $pvTerm=$termValue/[math]::Pow(1+$discount,$lastT)
    $ex=(Excess-Assets $id $discount).Total
    $optionRefShares=13/341.23
    # At fair value above the cap only, solve equity per share net of the uncovered conversion claim.
    $unfloored=($pv+$pvTerm+$ex)/$Shares
    if($unfloored -gt 524.96){$unfloored=($pv+$pvTerm+$ex+$optionRefShares*524.96)/($Shares+$optionRefShares)}
    $value=[math]::Max(0.0,$unfloored)
    [pscustomobject]@{Rows=$result;PV=$pv;TermPV=$pvTerm;TermValue=$termValue;TermRevenue=$last.Revenue*(1+$Growth);TermEBIT=$termEbit;TermNI=$termNI;TermNOPAT=$nopat;TermInvestment=$termInvestment;TermBorrow=$termBorrow;TermCF=$termCF;TermCapex=$termCapex;TermDA=$termDA;TermWC=$termWC;TermOther=$termOther;TermDebt=$termDebt;TermIC=$termCapital;TermEquity=$termEquity;Excess=$ex;Value=$value;Unfloored=$unfloored;R=$newR;Reinvest=$Growth/$newR;Peak=($result | Sort-Object @{Expression='Margin';Descending=$true},T | Select-Object -First 1).T}
}

$summary=@()
$detail=@()
$terminals=@()
$allScenarios=@()
foreach($id in 'A','B','C','D','E','F','G','H','I','K'){
    if($id -eq 'K' -and !$AddGrid){continue}
    $p=Revenue-Path $id
    $base=Run-Case $id 'base' $p
    $peak=$base.Rows[$base.Peak-1]
    $sensitivity=@{}
    foreach($m in $Methods){if($m -ne 'base'){$sensitivity[$m]=Run-Case $id $m $p $peak}}
    $summary+=[pscustomobject][ordered]@{ID=$id;Name=$CaseNames[$id];Probability=$Prob[$id];Value=$base.Value;Lower=$sensitivity.lower.Value;Higher=$sensitivity.higher.Value;NoBorrow=$sensitivity.nodebt.Value;PeakRatios=$sensitivity.peak.Value;PeakWholePath=$sensitivity.peakall.Value;PeakYear=$base.Peak;P5=$base.Rows[4].Revenue;P10=$base.Rows[9].Revenue;Research5=$Research[$id][0];Research10=$Research[$id][1];LastGrowth=$base.Rows[-1].Revenue/$base.Rows[-2].Revenue-1;LastMargin=$base.Rows[-1].Margin;MinMargin=($base.Rows|Measure-Object Margin -Minimum).Minimum}
    $terminals+=[pscustomobject][ordered]@{ID=$id;Year=$base.Rows[-1].Year+1;Revenue=$base.TermRevenue;EBIT=$base.TermEBIT;NOPAT=$base.TermNOPAT;NI=$base.TermNI;Reinvest=$base.TermInvestment;Borrow=$base.TermBorrow;CF=$base.TermCF;Capex=$base.TermCapex;DA=$base.TermDA;WC=$base.TermWC;Other=$base.TermOther;Debt=$base.TermDebt;IC=$base.TermIC;Equity=$base.TermEquity;TV=$base.TermValue;PVPeriods=$base.PV;PVTerminal=$base.TermPV;Excess=$base.Excess;R=$base.R;ReinvestRate=$base.Reinvest;Value=$base.Value}
    foreach($row in $base.Rows){$detail+=$row | Select-Object @{n='ID';e={$id}},*}
    foreach($mode in $sensitivity.Keys){foreach($row in $sensitivity[$mode].Rows){$allScenarios+=$row | Select-Object @{n='ID';e={$id}},@{n='Mode';e={$mode}},*}}
}
$assetSum=($RecoveryAssets.Values|Measure-Object -Sum).Sum
$claimSum=($RecoveryClaims.Values|Measure-Object -Sum).Sum
$shortfall=$assetSum-$claimSum
$unfloored=$shortfall/[math]::Pow(1+$Rate,$RecoveryYear)/$Shares
$unflooredLow=$shortfall/[math]::Pow(1+$Rate-.01,$RecoveryYear)/$Shares
$unflooredHigh=$shortfall/[math]::Pow(1+$Rate+.01,$RecoveryYear)/$Shares
$summary+=[pscustomobject][ordered]@{ID='J';Name=$CaseNames.J;Probability=$Prob.J;Value=[math]::Max(0.0,$unfloored);Lower=[math]::Max(0.0,$unflooredLow);Higher=[math]::Max(0.0,$unflooredHigh);NoBorrow=[math]::Max(0.0,($shortfall+36)/[math]::Pow(1+$Rate,$RecoveryYear)/$Shares);PeakRatios=0;PeakWholePath=0;PeakYear=$null;P5=$null;P10=$null;Research5=$null;Research10=$null;LastGrowth=$null;LastMargin=$null;MinMargin=$null}
$weightedNoBorrow=($summary|ForEach-Object {$_.Probability*$_.NoBorrow}|Measure-Object -Sum).Sum
$affiliatePriceEffect=10*(1-.24)*.88*(1.936452353+.60*1.547676309/[math]::Pow(1+$Rate,3.5)+$(if($ApplyNote){.30*1.547676309/[math]::Pow(1+$Rate,6)}else{0}))/$Shares
$weighted=($summary|ForEach-Object {$_.Probability*$_.Value}|Measure-Object -Sum).Sum
if([math]::Abs(($summary|Measure-Object -Property Probability -Sum).Sum-1) -gt 1e-9){throw 'Probability mismatch.'}
$summary | Export-Csv (Join-Path $PSScriptRoot ('03-refute-outcomes-'+$Revision+'.csv')) -NoTypeInformation
$detail | Export-Csv (Join-Path $PSScriptRoot ('03-refute-annual-'+$Revision+'.csv')) -NoTypeInformation
$terminals | Export-Csv (Join-Path $PSScriptRoot ('03-refute-terminal-'+$Revision+'.csv')) -NoTypeInformation
if($AddGrid){$allScenarios | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivity-annual.csv') -NoTypeInformation}
[pscustomobject]@{Rate=$Rate;Shares=$Shares;Leverage=$Leverage;SeptemberIC=$SeptemberIC;SeptemberDebt=$SeptemberDebt;OpeningIC=$OpeningIC;OpeningDebt=$OpeningDebt;OpeningWC=$OpeningWC;StartingCash=$Cash;ExcessCash=$BaseCash;Excess=(Excess-Assets 'A').Total;ExcessC=(Excess-Assets 'C').Total;RecoveryAssets=$assetSum;RecoveryClaims=$claimSum;RecoveryShortfall=$shortfall;RecoveryUnfloored=$unfloored;Weighted=$weighted;WeightedWithoutNewBorrowing=$weightedNoBorrow;AffiliatePriceEffectPerTen=$affiliatePriceEffect;HistoricalROIC=($HistoricalROIC -join ' / ')}|Format-List
Excess-Assets 'A' | Format-List
Excess-Assets 'C' | Format-List
$summary|Format-Table -AutoSize
$terminals|Format-Table -AutoSize












