$ErrorActionPreference='Stop'
# Independent operating reconstruction. No earlier forecast or schedule is imported.
$rate=.096; $growth=.035; $shares=10.945138306
$debt0=214.4334348; $capital0=523.0483478; $L=204.553/492.744
$netAssets=@{A=416.471;B=416.471;C=275.568;D=416.471;E=416.471;F=416.471;G=416.471;H=416.471;I=416.471;K=416.471}
$returns=@{A=.14;B=.16;C=.12;D=.14;E=.115;F=.14;G=.14;H=.14;I=.14;K=.14}
$taxRates=@(.14,.16,.18,.195,.205,.215,.22)
# Q3 2026 10-Q Note 8 product sales, FY25 Q4 from Amazon FY25 earnings release Supplemental Financial Information.
$nineMonths=@(203.156,17.289,134.850,56.689,41.163,5.119)
$lastHoliday=@(82.988,5.855,52.816,21.317,13.122,1.709)
$storeQ4=243.5-53.197
$holidayTotal=($lastHoliday|Measure-Object -Sum).Sum
$store26 = for($j=0;$j -lt 6;$j++) {$nineMonths[$j]+$lastHoliday[$j]*$storeQ4/$holidayTotal}
$aws26=@(116.0,29.0,34.0)
$cloudUnits=@(1.32,1.30,1.15,1.17,1.16,1.15,1.14,1.11,1.08,1.07)
$trainingUnits=@(1.46,1.47,1.16,1.28,1.25,1.21,1.19,1.15,1.13,1.09)
$inferenceUnits=@(1.98,1.89,1.32,1.44,1.44,1.40,1.34,1.28,1.20,1.13)
$storeUnits=@(
 @(1.081,1.067,1.014,1.063,1.061,1.061,1.054,1.045,1.033,1.026),
 @(1.033,1.040,1.013,1.049,1.046,1.047,1.046,1.044,1.036,1.025),
 @(1.104,1.087,1.029,1.080,1.072,1.069,1.060,1.052,1.041,1.032),
 @(1.151,1.131,1.028,1.100,1.097,1.091,1.085,1.078,1.064,1.043),
 @(1.091,1.079,1.034,1.070,1.064,1.060,1.057,1.049,1.039,1.032),
 @(1.097,1.089,1.021,1.090,1.084,1.080,1.071,1.063,1.054,1.036)
)
$priceFactors=@(1.018,1.017,1.013,1.010,1.018,1.020)
$intlSplit=@(.285,.172,.305,.229,.264,.231)
$awsAdds=@(219,247,231,220,235,255,274,297,312,0)
$storesAdds=@(59,63,55,56,61,65,69,71,73,0)
$capacityShift=@{
B=@(1.00,1.08,1.22,1.37,1.50,1.57,1.61,1.64,1.66,1.67)
C=@(.92,.68,.53,.48,.45,.49,.55,.60,.63,.64)
E=@(.94,.82,.76,.71,.68,.70,.72,.74,.75,.76)
}
$costCycle=@(0,.23,1,.65,.23,.12,.12,.12,.12,.12)
$modes=@('base','low','high','self','peak')
$caseText=@{
 A='Cloud Migration';B='Inference Standard';C='AI Funding Reversal';D='Marketplace Unbundling';E='Cloud Portability'
 F='Auction Repricing';G='Agent Checkout';H='Logistics Network';I='Satellite Connectivity';J='Funding Restructuring';K='Grid Rationing'
}
function Build-Operations($key) {
    $stores=$store26.Clone()
    $core=$aws26[0]; $train=$aws26[1]; $infer=$aws26[2]
    $lastFiscalCloud=$core+$train+$infer
    $lastFiscalStore=($stores|Measure-Object -Sum).Sum
    $lastPeriodCloud=$lastFiscalCloud; $lastPeriodStore=$lastFiscalStore
    $cloudAssets=348; $storeAssets=203
    $media=23.4; $trade=-107.2; $minimum=28.5
    $balance=$capital0
    $expectedYears=if($key -eq 'B'){20}else{10}
    for($year=1;$year -le $expectedYears;$year++){
        $index=$year-1
        if($year -le 10){
            $core *= $cloudUnits[$index]*.989
            $train *= $trainingUnits[$index]*.942
            $infer *= $inferenceUnits[$index]*.922
        }else{
            $core *= (1+[math]::Max(.039,.105-.008*($year-11)))
            $train *= (1+[math]::Max(.035,.083-.006*($year-11)))
            $infer *= (1+[math]::Max(.053,.190-.016*($year-11)))
        }
        $useShock=if($year -eq 3){.92}elseif($year -eq 4){.96}else{1.0}
        if($capacityShift.ContainsKey($key)){
            $adjust=$capacityShift[$key][[math]::Min(9,$index)]
            $coreWeight=if($key -eq 'B'){1+.38*($adjust-1)}elseif($key -eq 'C'){1+.32*($adjust-1)}else{1+.58*($adjust-1)}
        }else{$adjust=1.0;$coreWeight=1.0}
        if($key -eq 'K'){
            $coreWeight=@(1,.975,.92,.90,.89,.89,.90,.92,.93,.93)[$index]
            $adjust=@(.965,.88,.79,.70,.68,.70,.72,.75,.78,.78)[$index]
        }
        $coreRevenue=$core*$coreWeight
        $trainingRevenue=$train*$adjust*$useShock
        $inferenceRevenue=$infer*$adjust*$useShock
        $fiscalCloud=$coreRevenue+$trainingRevenue+$inferenceRevenue
        $cloudStub=if($year -eq 1){53.197}else{.278*$lastFiscalCloud}
        $cloudRev=$fiscalCloud+(10/92)*($cloudStub-.278*$fiscalCloud)
        $lastFiscalCloud=$fiscalCloud
        $s=@(0.0,0.0,0.0,0.0,0.0,0.0)
        for($j=0;$j -lt 6;$j++){
            $units=if($year -le 10){$storeUnits[$j][$index]}else{1+[math]::Max(.018,.037-.002*($year-11))}
            if($key -eq 'C' -and $year -le 5){$units-=.015}
            if($key -eq 'D' -and $year -ge 2 -and $year -le 8){$units-=@( .012,.004,.018,.023,.010,.008 )[$j]}
            if($key -eq 'G' -and $year -ge 2){$units-=@( .019,.005,.039,.048,.021,0 )[$j]}
            if($key -eq 'H' -and $year -ge 2 -and $year -le 8 -and $j -le 2){$units+=.008}
            $price=$priceFactors[$j]
            if($key -eq 'F' -and $j -eq 3){$price-=if($year -in 2,3,4,5,6){.066}else{.009}}
            $stores[$j]*=$units*$price
            $s[$j]=$stores[$j]
            if($key -eq 'D' -and $j -eq 2){$s[$j]*=1-.19*[math]::Min(1.0,($year-1)/5)}
        }
        $extras=0.0
        if($key -eq 'G'){$s[5]+=@(0,.2,.5,1,2,3,4.5,6.5,9,12)[$index]}
        if($key -eq 'H'){$extras=@(1,4,10,19,32,52,74,101,126,138)[$index]}
        if($key -eq 'I'){$extras=@(.2,1,3,7,13,19,25,32,38,41)[$index]}
        $fiscalStore=($s|Measure-Object -Sum).Sum+$extras
        $storeStub=if($year -eq 1){$storeQ4}else{.289*$lastFiscalStore}
        $storeRev=$fiscalStore+(10/92)*($storeStub-.289*$fiscalStore)
        $lastFiscalStore=$fiscalStore
        $intl=0.0
        for($j=0;$j -lt 6;$j++){$intl+=$s[$j]*($intlSplit[$j]+[math]::Min(.027,.0018*$year))}
        $intl+=$extras*$(if($key -eq 'I'){.33}else{.14})
        $intl*=$storeRev/$fiscalStore
        $na=$storeRev-$intl
        $sales=$storeRev+$cloudRev
        $shock=if($year -le 10){$costCycle[$index]}elseif($year -in 13,14,15){@(.35,.65,.32)[$year-13]}else{.12}
        $awsCap=if($year -lt 10){$awsAdds[$index]}else{($cloudAssets*.169+[math]::Max(0.0,($cloudRev-$lastPeriodCloud))*1.04)/(1-.23*.169)}
        if($key -eq 'B'){$awsCap=if($year -le 10){$awsCap*(1.15+.10*$year)}else{($cloudAssets*.169+[math]::Max(0.0,($cloudRev-$lastPeriodCloud))*1.28)/(1-.23*.169)}}
        if($key -eq 'C' -and $year -le 9){$awsCap*=@(.96,.62,.45,.43,.43,.48,.51,.54,.57)[$index]}
        if($key -eq 'E' -and $year -le 9){$awsCap*=@(.95,.83,.71,.66,.65,.64,.65,.68,.70)[$index]}
        if($key -eq 'K' -and $year -lt 10){$awsCap*=@(.995,.95,.91,.91,.88,.86,.88,.91,.93)[$index]}
        $storeCap=if($year -lt 10){$storesAdds[$index]}else{($storeAssets*.102+($storeRev-$lastPeriodStore)*.42)/(1-.25*.102)}
        if($key -eq 'H'){$storeCap+=3+1.0*$year}
        if($key -eq 'I'){$storeCap+=@(.8,3,5,7,8,9,10,11,13,14)[$index]}
        if($key -in 'C','D','G'){$storeCap-=[math]::Min(8.0,.91*$year)}
        $cloudDep=.169*($cloudAssets+.23*$awsCap)
        if($key -eq 'C' -and $year -in 2,3,4){$cloudDep+=.022*$cloudAssets}
        $storeDep=.102*($storeAssets+.25*$storeCap)
        $mediaDep=.425*$s[4]
        $cashContent=$mediaDep+.015*[math]::Max(0.0,$storeRev-$lastPeriodStore)
        $intangDep=1.20*[math]::Pow(1.018,$index)
        $other=$cashContent+$intangDep+$(if($year -eq 1){if($key -eq 'I'){10.9}else{4.1}}else{0})
        $goods=(.746+.005*$intl/$storeRev)*($s[0]+$s[1])
        $take=if($key -eq 'D'){.30-.057*[math]::Min(1.0,($year-1)/5)}else{.30}
        $packages=$s[0]/[math]::Pow(1.018,$year)+.44*$s[2]/$take
        $fulfillment=.202*$packages*[math]::Pow(1.008,$year)
        if($key -eq 'D'){$fulfillment*=1-.12*[math]::Min(1.0,$year/6)}
        if($key -eq 'H'){$fulfillment*=1-.04*[math]::Min(1.0,$year/7)}
        $storeVariable=.041*($s[0]+$s[1])+.043*$s[2]+.103*$s[3]+.21*$s[4]+.66*$s[5]
        $storeSupport=(.235-.0012*[math]::Min(10,$year))*($storeRev-$extras)
        $storeStock=(.027-.00050*[math]::Min(10,$year-1))*$storeRev
        $storeDisruption=.037*$shock*$storeRev
        if($key -eq 'D'){$storeDisruption+=.013*[math]::Min(1.0,$year/4)*$storeRev+$(if($year -in 2,3){4}else{0})}
        if($key -eq 'F' -and $year -in 2,3){$storeDisruption+=3.5}
        if($key -eq 'G'){$storeDisruption+=.022*[math]::Min(1.0,$year/5)*$storeRev}
        $newService=if($key -eq 'H'){.911*$extras}elseif($key -eq 'I'){(.86-.025*$year)*$extras+[math]::Max(0.0,4-.38*$year)}else{[math]::Max(0.0,2-.45*$year)}
        $storeEbit=$storeRev-$goods-$fulfillment-$storeVariable-$storeSupport-$storeStock-$storeDisruption-$newService-$mediaDep-$storeDep-$intangDep
        $cloudInputs=.159*$coreRevenue+.223*$trainingRevenue+.197*$inferenceRevenue
        $cloudRND=.124*$cloudRev*(1-.009*[math]::Min(10,$year-1))
        $cloudSupport=(.094-.001*[math]::Min(9,$year-1))*$cloudRev
        $cloudSBC=(.034-.0007*[math]::Min(10,$year-1))*$cloudRev
        $cloudCost=.055*$shock*$cloudRev+.034*($trainingRevenue+$inferenceRevenue)*[math]::Min(1.0,$year/7)
        if($key -eq 'B'){$cloudCost+=.020*$inferenceRevenue}
        if($key -eq 'C'){$cloudCost+=(.023+.061*$shock)*$cloudRev}
        if($key -eq 'E'){$cloudCost+=.036*$cloudRev}
        if($key -eq 'K'){$cloudCost+=@( .011,.025,.062,.058,.043,.029,.022,.019,.015,.014 )[$index]*$cloudRev}
        $cloudEbit=$cloudRev-$cloudInputs-$cloudRND-$cloudSupport-$cloudSBC-$cloudCost-$cloudDep
        if($year -eq 1){
            $cloudEbit+=(10/92)*(20.2-.278*$cloudEbit)
            $storeEbit+=(10/92)*(10.8-.289*$storeEbit)
        }
        $ebit=$cloudEbit+$storeEbit
        $capex=$awsCap+$storeCap
        $da=$cloudDep+$storeDep+$mediaDep+$intangDep
        $float=48.5*[math]::Pow([math]::Max(.45,$capex/220),.60)
        $wc2=-.065*$na-.057*$intl+.008*$cloudRev-$float
        if($key -eq 'C'){$wc2+=.014*$cloudRev}
        if($key -eq 'E'){$wc2+=.020*$cloudRev}
        if($year -eq 1){$wc2=.35*$trade+.65*$wc2}
        $cash2=.0345*$sales
        $wcUse=$wc2-$trade+$cash2-$minimum
        $inv=$capex-$da+$wcUse+$other
        $balance+=$inv
        [pscustomobject]@{ID=$key;P=$year;Sales=$sales;NA=$na;Intl=$intl;AWS=$cloudRev;AWSCore=$coreRevenue;AWSTraining=$trainingRevenue;AWSInference=$inferenceRevenue;EBIT=$ebit;CloudEBIT=$cloudEbit;StoreEBIT=$storeEbit;Goods=$goods;Fulfill=$fulfillment;StoreSupport=$storeSupport;StoreVariable=$storeVariable;StoreCycle=$storeDisruption;CloudInputs=$cloudInputs;CloudRD=$cloudRND;CloudSupport=$cloudSupport;CloudCycle=$cloudCost;SBC=$cloudSBC+$storeStock;Capex=$capex;DA=$da;WC=$wc2;WCUse=$wcUse;Other=$other;NetInvestment=$inv;OperatingCapital=$balance}
        $cloudAssets+=$awsCap-$cloudDep; $storeAssets+=$storeCap-$storeDep
        $trade=$wc2; $minimum=$cash2; $media+=$cashContent-$mediaDep
        $lastPeriodCloud=$cloudRev; $lastPeriodStore=$storeRev
    }
}
function Audit-Value($key,$ops) {
    $cum=0.0; $debt=$debt0; $loss=0.0; $updated=@()
    foreach($row in $ops) {
        $period=$row.P
        $interest=$debt*(.055+$(if($key -eq 'C' -and $period -le 5){.009}else{0}))-$(if($period -le 3){.6175}elseif($period -eq 4){.6175*24/365}else{0})
        $beforeTax=$row.EBIT-$interest
        $lossUse=[math]::Min($loss,.8*[math]::Max(0.0,$beforeTax))
        $loss+=[math]::Max(0.0,-$beforeTax)-$lossUse
        $cashTax=[math]::Max(0.0,($beforeTax-$lossUse)*$taxRates[[math]::Min(6,$period-1)])
        $ni=$beforeTax-$cashTax
        $borrow=$L*$row.NetInvestment
        $owner=$ni-$row.NetInvestment+$borrow
        $cum+=$owner/[math]::Pow(1+$rate,$period)
        $debt+=$borrow
        $updated+=$row | Select-Object *,@{n='Interest';e={$interest}},@{n='NI';e={$beforeTax-[math]::Max(0.0,.22*$beforeTax)}},@{n='NormalizedNI';e={$ni}},@{n='Debt';e={$debt}},@{n='OwnerCF';e={$owner}}
    }
    $last=$ops[-1]
    $terminalNopat=$last.EBIT*(1+$growth)*.78
    $terminalInvestment=$growth/$returns[$key]*$terminalNopat
    $terminalFlow=$terminalNopat-$debt*.055*.78-($terminalInvestment*(1-$L))
    $pvTerminal=$terminalFlow/($rate-$growth)/[math]::Pow(1+$rate,$ops.Count)
    [pscustomobject]@{ID=$key;Value=($cum+$pvTerminal+$netAssets[$key])/$shares;P1=$ops[0].Sales;P1EBIT=$ops[0].EBIT;P2=$ops[1].Sales;P5=$ops[4].Sales;P10=$ops[9].Sales;LastMargin=$last.EBIT/$last.Sales;PVOperating=$cum;PVTerminal=$pvTerminal;Rows=$updated}
}
$results=@()
$ledger=@()
foreach($id in 'A','B','C','D','E','F','G','H','I','K'){
    $operating=@(Build-Operations $id)
    $built=Audit-Value $id $operating
    $ledger+=$built.Rows
    $results+=$built|Select-Object * -ExcludeProperty Rows
}
# J stressed sales of installed buildings/equipment, ordinary assets and equity positions less priority claims.
# Independent gross recoveries 180+88+72+29+24, compared with claims 302+117+74+28.
$results+=[pscustomobject]@{ID='J';Value=[math]::Max(0.0,(393-521)/[math]::Pow(1+$rate,3)/$shares)}
$results|Export-Csv (Join-Path $PSScriptRoot '03-refute-independent.csv') -NoTypeInformation
$ledger|Export-Csv (Join-Path $PSScriptRoot '03-refute-independent-annual.csv') -NoTypeInformation
$results|Format-Table -AutoSize


