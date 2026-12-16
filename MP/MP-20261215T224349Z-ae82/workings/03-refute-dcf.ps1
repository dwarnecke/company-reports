# Independent calculation from filed balance sheet and Model's physical driver inputs.
# USDm, million shares, kt, USD/kg. Run from any directory.
param([switch]$Save)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '03-refute-drivers.ps1')

[decimal]$discount=[decimal]0.0484+[decimal]0.0462
[decimal]$growth=0.025
[decimal]$ordinaryTax=[decimal]0.21+[decimal]0.79*[decimal]0.045
[decimal]$shareCount=178.267976
$shareCount += [decimal]13.320013+[decimal]4.574550+[decimal]0.962070+[decimal]0.421371
$probabilities=[ordered]@{A=[decimal]0.50;B=[decimal]0.15;C=[decimal]0.15;D=[decimal]0.10;E=[decimal]0.05;F=[decimal]0.05}
$names=[ordered]@{A='Contracted Scale';B='Commercial Expansion';C='Commissioning Ceiling';D='Federal Support Break';E='Financial Restructuring';F='Motor Substitution'}
$priorValue=@{A=[decimal]0.063;B=[decimal]3.994;C=[decimal]0;D=[decimal]0;E=[decimal]0;F=[decimal]0}

# Filed September 30 inputs. Cash flow since September 30 is Model's estimate.
[decimal]$liquid = [decimal]260.336+[decimal]1077.575
[decimal]$funded = [decimal]862.8+150+[decimal]30.34
[decimal]$normalCash=150
[decimal]$septEquity=[decimal]1950.099+[decimal]413.611
[decimal]$septPlant=1757.949
[decimal]$septPpa=176.759
[decimal]$septWorking=[decimal]176.139+[decimal]117.032+[decimal]64.074+[decimal]57.638+[decimal]19.082
$septWorking -= [decimal]80.184+[decimal]109.650+[decimal]32.304+[decimal]88.121
[decimal]$septIC=$septEquity+$funded-$liquid+$normalCash
[decimal]$defaultLeverage=$funded/$septIC
[decimal]$decFraction=[decimal]76/92
[decimal]$available=$liquid+($q4CashOperating+$q4CashInterestIncome-$q4Cap-$q4OtherReinvestment-$q4Debit)*$decFraction
[decimal]$openPpe=$septPlant+($q4Cap-$q4PhysicalDA)*$decFraction
[decimal]$openPpa=$septPpa-$q4PpaDA*$decFraction
[decimal]$openWc=$septWorking+$q4WC*$decFraction
[decimal]$openOther=$septIC-$septPlant-$septPpa-$normalCash-$septWorking+$q4OtherReinvestment*$decFraction
[decimal]$openDebt=$funded-$q4Debit*$decFraction

function Lower([decimal]$left,[decimal]$right) { [math]::Min($left,$right) }
function Higher([decimal]$left,[decimal]$right) { [math]::Max($left,$right) }
function Compound([decimal]$rate,[int]$count) {
    [decimal]$value=1
    for($period=0;$period -lt $count;$period++){ $value*=1+$rate }
    $value
}
function AnnualDays([int]$year) { 365+[int][datetime]::IsLeapYear($year) }
function CashTaxLedger($taxBase,$ebitda,$coupon,$balances,[decimal]$ppaBook,[decimal]$taxDA,[decimal]$federalCredit) {
    [decimal]$stateTaxBase=$taxBase-$coupon+$ppaBook-$taxDA
    [decimal]$stateOffset=Lower $balances.State (Higher 0 ($stateTaxBase*[decimal]0.65))
    [decimal]$stateTax=[decimal]0.045*(Higher 0 ($stateTaxBase-$stateOffset))
    $balances.State+=(Higher 0 (-$stateTaxBase))-$stateOffset
    [decimal]$deduction=Lower ($balances.Interest+$coupon) (Higher 0 (($ebitda-$federalCredit)*[decimal]0.30))
    $balances.Interest+=$coupon-$deduction
    [decimal]$federalTaxBase=$taxBase+$ppaBook-$taxDA-$deduction-$stateTax-$federalCredit
    [decimal]$federalOffset=Lower $balances.Federal (Higher 0 ($federalTaxBase*[decimal]0.80))
    $balances.Federal+=(Higher 0 (-$federalTaxBase))-$federalOffset
    [decimal]$federalTax=(Higher 0 ($federalTaxBase-$federalOffset))*[decimal]0.21
    [decimal]$creditTake=Lower $balances.Credits ($federalTax*[decimal]0.75)
    $balances.Credits-=$creditTake
    $stateTax+$federalTax-$creditTake
}
function RefiCoupon([string]$id) {
    switch ($id) {
        'C' { [decimal]0.080 }
        'D' { [decimal]0.087 }
        'F' { [decimal]0.076 }
        default { [decimal]0.070 }
    }
}
function DebtCoupon([string]$id,[int]$year,[decimal]$outstanding) {
    [decimal]$convertExposure=0
    [decimal]$federalExposure=0
    [decimal]$equipmentExposure=0
    if($year -lt 2030){ $convertExposure=Lower $outstanding ([decimal]862.8) }
    if($year -eq 2030){ $convertExposure=Lower $outstanding ([decimal]862.8*75/365) }
    if($year -lt 2037){ $federalExposure=Lower ($outstanding-$convertExposure) 150 }
    if($year -eq 2037){ $federalExposure=Lower ($outstanding-$convertExposure) ([decimal]150*228/365) }
    if($year -lt 2031){ $equipmentExposure=Lower ($outstanding-$convertExposure-$federalExposure) (Higher 0 ([decimal]30.34-5*($year-2027))) }
    [decimal]$marketExposure=$outstanding-$convertExposure-$federalExposure-$equipmentExposure
    $convertExposure*[decimal]0.03+$federalExposure*[decimal]0.0538+$equipmentExposure*[decimal]0.0725+$marketExposure*(RefiCoupon $id)
}
function CalendarLedger([string]$id,[int]$year,$last,[bool]$cashTiming) {
    $d=$paths[$id]
    $i=$year-2027
    if ($i -le 9) {
        [decimal]$ind=$d.I[$i]
        [decimal]$ten=$d.X[$i]
        [decimal]$new=0
        if ($d.ContainsKey('New')) { $new=$d.New[$i] }
        [decimal]$oxideSold=$d.O[$i]
        [decimal]$capacity=$d.Q[$i]
        [decimal]$magnetAsk=$d.M[$i]
        [decimal]$oxideAsk=$d.P[$i]
        [decimal]$products=$d.U[$i]
        [decimal]$ore=$reeThroughput[$i]
        [decimal]$precursor=$precursors[$i]
        [decimal]$construction=$d.K[$i]+$d.H[$i]
        [decimal]$grant=$projectGrants[$i]
        [decimal]$inventory=@(75,123,141,109,80,56,39,24,11,0)[$i]
        [decimal]$headOffice=46+@(0,3,6,7,4,2,1,0,0,0)[$i]
        [decimal]$stockPay=46+[decimal]1.25*$i
        [decimal]$mineOH=@(88,93,97,100,96,92,91,91,91,91)[$i]
        [decimal]$oldPlantOH=@(23,26,29,31,32,33,33,33,33,33)[$i]
        [decimal]$newPlantOH=0
        if ($d.XCap -gt 0){ $newPlantOH=@(3,10,27,35,39,42,43,43,43,43)[$i] }
        [decimal]$newDep=@(0,0,20,50,66,71,74,77,79,80)[$i]
        if($id -eq 'C'){ $newPlantOH*=[decimal]0.8; $newDep=@(0,0,0,22,31,36,40,44,46,46)[$i] }
        if($id -eq 'D'){
            $grant*=[decimal]0.36; $inventory*=[decimal]0.55
            $mineOH-=7; $oldPlantOH-=4; $headOffice-=8; $newDep=0
        }
        if($id -eq 'B' -and $i -ge 5){ $inventory+=36 }
        [decimal]$phys=79+4*$i+$newDep
        if($id -eq 'B' -and $i -ge 5){ $phys+=9*($i-4) }
        [decimal]$replace=95*([decimal]0.73+[decimal]0.023*$i)+[decimal]0.62*$newDep
        [decimal]$other=@(8,13,17,13,10,9,9,8,8,8)[$i]
    } else {
        [decimal]$expansion=$incrementB[$i-10]
        [decimal]$ind=$last.Ind
        [decimal]$ten=$last.Ten
        [decimal]$new=$last.New*(1+$expansion)
        [decimal]$oxideSold=$last.OxideSold*(1+$expansion)
        [decimal]$capacity=$last.OxideCapacity
        [decimal]$magnetAsk=$last.MagnetAsk*(1+$expansion*[decimal]0.68)
        [decimal]$oxideAsk=$last.OxideAsk*(1+$expansion*[decimal]0.60)
        [decimal]$products=$last.OtherSales*(1+$expansion)
        [decimal]$ore=$last.Ore
        [decimal]$precursor=0
        [decimal]$construction=@(135,110,100,82,64,57,51,46,37,35)[$i-10]
        [decimal]$grant=0
        [decimal]$inventory=@(36,34,31,28,22,18,13,9,5,0)[$i-10]
        [decimal]$headOffice=$last.Corporate*(1+$expansion*[decimal]0.52)
        [decimal]$stockPay=$last.SBC*(1+$expansion*[decimal]0.55)
        [decimal]$mineOH=$last.MaterialsFixed*(1+$expansion*[decimal]0.66)
        [decimal]$oldPlantOH=$last.OldPlantOH*(1+$expansion*[decimal]0.55)
        [decimal]$newPlantOH=$last.NewPlantOH*(1+$expansion*[decimal]0.55)
        [decimal]$phys=$last.PhysicalDA*(1+$expansion*[decimal]0.60)
        [decimal]$replace=$last.Replacement*(1+$expansion*[decimal]0.65)
        [decimal]$other=$last.Other*(1+$expansion*[decimal]0.70)
    }
    if ($i -ge 2 -and $id -in 'C','D','F') {
        [decimal]$progress=Lower 1 ([decimal]($i-1)/5)
        $cuts=@{C=@(12,18,7,13,18,8,46,15);D=@(17,23,9,0,23,9,27,19);F=@(7,14,8,10,16,8,35,12)}[$id]
        $ore-=$cuts[0]*$progress; $mineOH-=$cuts[1]*$progress; $oldPlantOH-=$cuts[2]*$progress; $newPlantOH-=$cuts[3]*$progress
        $stockPay-=$cuts[4]*$progress; $headOffice-=$cuts[5]*$progress; $phys-=$cuts[6]*$progress; $replace-=$cuts[7]*$progress
    }
    if($i -ge 5){ $replace=Higher $replace ($phys*(Lower ([decimal]0.94) ([decimal]0.78+[decimal]0.04*($i-5)))) }
    [decimal]$magnetTonnes=$ind+$ten+$new
    [decimal]$intOxide=Lower ($magnetTonnes*[decimal]0.4) (Higher 0 ($capacity-$oxideSold))
    [decimal]$externalInputs=$magnetTonnes*[decimal]0.4-$intOxide
    [decimal]$buffer=if($i -lt 4){[decimal]0.17}else{[decimal]0.04}
    [decimal]$oxideProduced=Lower $capacity ($oxideSold+$intOxide+$buffer)
    [decimal]$separationRate=24+@(10,6,4,2,0,0,0,0,0,0)[[int](Lower $i 9)]
    [decimal]$magnetRate=29+@(13,8,5,3,1,0,0,0,0,0)[[int](Lower $i 9)]
    [decimal]$mine=$ore*[decimal]1.45
    if($i -gt 9){
        $mine*=$oxideAsk/100
        $separationRate*=$oxideAsk/100
        $magnetRate*=$magnetAsk/88
    }
    [decimal]$externalPrice=$oxideAsk+8
    [decimal]$materialsSales=$oxideSold*$oxideAsk+$products
    [decimal]$materialCash=$mine+$oxideProduced*$separationRate+$mineOH+$products/2
    [decimal]$magnetSales=$magnetTonnes*$magnetAsk+$precursor
    [decimal]$magnetCash=$magnetTonnes*$magnetRate+$externalInputs*$externalPrice+$oldPlantOH+$newPlantOH+[decimal]0.73*$precursor
    [decimal]$ppa=0
    if($year -le 2035 -and ($id -ne 'D' -or $year -eq 2027)){
        [decimal]$spread=110-$benchmark[$i]
        $ppa=$oxideProduced*(Higher 0 $spread)
        if($d.XCap -ge 7 -and $i -ge 4){ $ppa-=$oxideProduced*[decimal]0.3*(Higher 0 (-$spread)) }
        if($id -eq 'D'){ $ppa/=2 }
    }
    [decimal]$priceDelta=0
    [decimal]$support=0
    [decimal]$guarantee=0
    [decimal]$invoicedAtCost=0
    [decimal]$eligibleMargin=0
    $expiry=if($id -eq 'C'){2040}else{2039}
    if($ten -gt 0 -and $year -lt $expiry -and $id -ne 'D'){
        [decimal]$intensity=$intOxide/$magnetTonnes
        [decimal]$allowable=$magnetRate+$intensity*($separationRate+9)+([decimal]0.4-$intensity)*$externalPrice+$newPlantOH/$ten
        $invoicedAtCost=$allowable*$ten*$d.CustomerGov
        $priceDelta=$invoicedAtCost-$magnetAsk*$ten*$d.CustomerGov
        $eligibleMargin=($magnetAsk-$allowable)*$ten+$priceDelta-7
        $guarantee=140*(Compound ([decimal]0.02) ($year-2025))*(Lower 1 ($d.XCap/7))
        if($i -eq 2 -and $id -ne 'C'){ $guarantee*=[decimal]0.55 }
        if($i -eq 3){ $guarantee*=if($id -eq 'C'){[decimal]0.7}else{[decimal]0.84} }
        $support=Higher 0 ($guarantee-$eligibleMargin)
        if($eligibleMargin -gt $guarantee -and $d.XCap -ge 7 -and $i -ge 4){
            [decimal]$excess=$eligibleMargin-$guarantee
            $support=-(Lower 30 $excess)-(Higher 0 ($excess-30))/2
        }
    }
    [decimal]$credit=0
    if($year -le 2033){
        $credit=[decimal]0.096*($oxideProduced*$separationRate+$mine+[decimal]0.80*$mineOH)
        if($year -ge 2031){$credit*=[decimal](2034-$year)/4}
    }
    [decimal]$customerPrepay=@(95,125,144,136,109,75,47,16,0,0)[[int](Lower $i 9)]
    if($id -in 'C','D'){$customerPrepay=Higher (70-8*$i) ($customerPrepay*[decimal]0.42)}
    [decimal]$coreWc=[decimal]0.19*($materialsSales+$magnetSales+$priceDelta)+$inventory+20-$customerPrepay+[decimal]0.75*$credit
    [decimal]$contractWc=-$support*90/365
    if($cashTiming){$contractWc=$support-$guarantee}
    [pscustomobject]@{
        M=$materialsSales; G=$magnetSales+$priceDelta; PriceDelta=$priceDelta; Settlement=$support; Guarantee=$guarantee; GovernmentInvoice=$invoicedAtCost
        PPA=$ppa; Credit=$credit; MaterialsCash=$materialCash; MagnetCash=$magnetCash; Corporate=$headOffice; SBC=$stockPay
        PhysicalDA=$phys; Capex=$construction+$replace-$grant; GrossCap=$construction+$replace; Grant=$grant; Other=$other; WC=$coreWc+$ppa*50/365+$contractWc
        ContractWC=$contractWc; Ore=$ore; OxideProduced=$oxideProduced; OxideSold=$oxideSold; OxideCapacity=$capacity; OxideAsk=$oxideAsk; OtherSales=$products
        Ind=$ind; Ten=$ten; New=$new; MagnetAsk=$magnetAsk; InternalFeed=$intOxide; ExternalFeed=$externalInputs
        MaterialsFixed=$mineOH; OldPlantOH=$oldPlantOH; NewPlantOH=$newPlantOH; Replacement=$replace; EligibleMargin=$eligibleMargin
    }
}


function CalendarSupportTail([string]$id,[int]$year,$anchor) {
    $ending=if($id -eq 'C'){2040}else{2039}
    if($year -ge $ending){ return @{PriceDelta=0;Settlement=0;Guarantee=0;GovernmentInvoice=0} }
    if($year -eq 2036){ return $anchor }
    [decimal]$scale=Compound $growth ($year-2036)
    [decimal]$threshold=140*(Compound ([decimal]0.02) ($year-2025))*(Lower 1 ($paths[$id].XCap/7))
    [decimal]$eligible=$anchor.EligibleMargin*$scale
    [decimal]$delta=Higher 0 ($threshold-$eligible)
    if ($eligible -gt $threshold -and $paths[$id].XCap -ge 7) {
        $excess=$eligible-$threshold
        $delta=-(Lower 30 $excess)-(Higher 0 ($excess-30))/2
    }
    @{ PriceDelta=$anchor.PriceDelta*$scale; Settlement=$delta; Guarantee=$threshold; GovernmentInvoice=$anchor.GovernmentInvoice*$scale }
}
function RunValuation([string]$id,[int]$stage,[decimal]$rate,[switch]$NoDebt,[switch]$Freeze) {
    $cashTiming=$stage -ge 1
    $productionTax=$stage -ge 2
    $terminalFunding=$stage -ge 3
    $moatGate=$stage -ge 4
    $preferenceDate=$stage -ge 5
    [decimal]$excess=$available-$normalCash
    if($id -eq 'E'){
        [decimal]$pref=$preferredFloor*(Compound ([decimal]0.0175) 17)
        if($preferenceDate){$pref=$preferredFloor*(Compound ([decimal]0.0175) 16)*(1+[decimal]0.07*75/360)}
        [decimal]$total=245+58+131+795+32-1260-191-83-$pref
        [decimal]$raw=$total/(Compound $rate 4)/$shareCount
        return [pscustomobject]@{ID=$id; Raw=$raw; Value=(Higher 0 $raw); Preference=$pref; Waterfall=$total}
    }
    [decimal]$leverage=switch($id) { 'D' {0} {$_ -in 'C','F'} {[decimal]0.28} default {$defaultLeverage} }
    if($NoDebt){$leverage=0}
    $d=$paths[$id]
    $previous=[pscustomobject]@{
        M=[decimal]107.9; G=[decimal]19.4; PriceDelta=0; Settlement=0; Guarantee=0; GovernmentInvoice=0; PPA=11; Credit=8
        MaterialsCash=70; MagnetCash=15; Corporate=13; SBC=13; PhysicalDA=22; Capex=[decimal]136.25; GrossCap=[decimal]136.25; Grant=0; Other=3
        WC=$septWorking+$q4WC; ContractWC=0; Ind=[decimal]0.055; Ten=0; New=0; OxideSold=[decimal]1.05; InternalFeed=[decimal]0.022; ExternalFeed=0
        OxideProduced=[decimal]1.08; Ore=12; OxideAsk=98; MagnetAsk=80
    }
    $carry=@{Federal=[decimal]390.7;State=[decimal]106.6;Interest=[decimal]0;Credits=[decimal]22}
    [decimal]$plant=$openPpe
    [decimal]$contractAsset=$openPpa
    [decimal]$wc=$openWc
    [decimal]$residualAssets=$openOther
    [decimal]$debt=$openDebt
    [decimal]$equity=$normalCash+$plant+$contractAsset+$wc+$residualAssets-$debt
    [decimal]$pvOwner=0
    [decimal]$runningCF=0
    [decimal]$maxNeed=0
    [decimal]$denom=1
    $years=[System.Collections.Generic.List[object]]::new()
    $columns=@('M','G','PriceDelta','Settlement','Guarantee','GovernmentInvoice','PPA','Credit','MaterialsCash','MagnetCash','Corporate',
               'SBC','PhysicalDA','Capex','GrossCap','Grant','Other','Ind','Ten','New','OxideSold','InternalFeed','ExternalFeed','OxideProduced','Ore')
    for($period=1;$period -le $d.End;$period++){
        $year=2026+$period
        $curr=CalendarLedger $id $year $previous $cashTiming
        $oldDays=if($period -eq 1){92}else{AnnualDays ($year-1)}
        $days=AnnualDays $year
        [decimal]$curFrac=1-[decimal]16/$days
        [decimal]$prevFrac=[decimal]16/$oldDays
        $flow=@{}
        foreach($k in $columns){$flow[$k]=$curFrac*$curr.$k+$prevFrac*$previous.$k}
        [decimal]$revenue=$flow.M+$flow.G
        [decimal]$adjustedSales=$revenue-$flow.PriceDelta
        [decimal]$adjustedEBIT=$adjustedSales-$flow.MaterialsCash-$flow.MagnetCash-$flow.Corporate-$flow.SBC-$flow.PhysicalDA
        [decimal]$depr=$flow.PhysicalDA
        [decimal]$cap=$flow.Capex
        [decimal]$nextWC=$curr.WC*$curFrac+$previous.WC*(1-$curFrac)
        [decimal]$contractPosition=-$flow.Settlement*90/365
        [decimal]$ppaPosition=$flow.PPA*50/365
        if($cashTiming){
            $contractPosition=$curr.ContractWC*$curFrac+$previous.ContractWC*(1-$curFrac)
            $dayAdvance=([decimal]16/$days)*($curr.GovernmentInvoice+$curr.Guarantee)
            $contractPosition-=$dayAdvance
            $nextWC-=$dayAdvance
            $ppaPosition=($curr.PPA*$curFrac+$previous.PPA*(1-$curFrac))*50/365
        }
        [int]$beforeFade=if($id -eq 'B'){15}else{7}
        if($Freeze -and $period -gt $beforeFade){
            $frozen=$years[$beforeFade-1]
            $adjustedEBIT=$adjustedSales*$frozen.CoreMargin
            $depr=$adjustedSales*$frozen.PhysDA/$frozen.CoreRevenue
            $cap=$adjustedSales*$frozen.Capex/$frozen.CoreRevenue
            $nextWC=$adjustedSales*$frozen.CoreWC/$frozen.CoreRevenue+$ppaPosition+$contractPosition
        }
        [decimal]$ppaAm=$contractAsset
        if($period -eq 1){$ppaAm=Lower $contractAsset ($q4PpaDA*$prevFrac+45*$curFrac)}
        elseif($id -ne 'D' -or $period -ne 2){$ppaAm=Lower $contractAsset 45}
        [decimal]$reportedEBIT=$adjustedEBIT+$flow.PriceDelta+$flow.PPA+$flow.Settlement+$flow.Credit-$ppaAm
        [decimal]$coupon=DebtCoupon $id $year $debt
        [decimal]$extraTaxDA=0
        if($period -le 5){$extraTaxDA=[decimal]0.22*(Higher 0 ($cap-$depr))}
        [decimal]$creditExcluded=0
        if($productionTax){$creditExcluded=$flow.Credit}
        [decimal]$tax=CashTaxLedger $reportedEBIT ($reportedEBIT+$depr+$ppaAm) $coupon $carry $ppaAm $extraTaxDA $creditExcluded
        [decimal]$earnings=$reportedEBIT-$coupon-$tax
        [decimal]$moveWC=$nextWC-$wc
        [decimal]$investment=$cap-$depr-$ppaAm+$moveWC+$flow.Other
        [decimal]$raised=$investment*$leverage
        if($period -eq 4){
            if($id -eq 'D'){$raised-=520}
            if($id -in 'C','F'){$raised-=280}
        }
        [decimal]$owner=$earnings+$depr+$ppaAm-$cap-$moveWC-$flow.Other+$raised
        $denom*=1+$rate
        $pvOwner+=$owner/$denom
        $runningCF+=$owner
        $maxNeed=Higher $maxNeed (-$runningCF)
        $plant+=$cap-$depr
        $contractAsset-=$ppaAm
        $wc=$nextWC
        $residualAssets+=$flow.Other
        $debt+=$raised
        $equity+=$earnings-$owner
        [decimal]$ic=$normalCash+$plant+$contractAsset+$wc+$residualAssets
        if([math]::Abs($ic-$debt-$equity) -gt [decimal]0.00000001){throw "Balance $id $period"}
        $years.Add([pscustomobject][ordered]@{
            ID=$id;Period=$period;Year=$year;Materials=$flow.M;Magnetics=$flow.G;Revenue=$revenue
            NdPrExternal=$flow.OxideSold;Independence=$flow.Ind;TenX=$flow.Ten;OtherMagnet=$flow.New;BoughtFeed=$flow.ExternalFeed
            PPA=$flow.PPA;PriceDelta=$flow.PriceDelta;Settlement=$flow.Settlement;Credit=$flow.Credit;GovernmentInvoice=$flow.GovernmentInvoice;Threshold=$flow.Guarantee
            MaterialsCash=$flow.MaterialsCash;MagnetCash=$flow.MagnetCash;Corporate=$flow.Corporate;SBC=$flow.SBC
            EBIT=$reportedEBIT;Interest=$coupon;Tax=$tax;NetIncome=$earnings;DA=$depr+$ppaAm;PhysDA=$depr;Capex=$cap
            dWC=$moveWC;OtherInvestment=$flow.Other;NetInvestment=$investment;Borrow=$raised;OwnerCF=$owner;Discount=1/$denom;PV=$owner/$denom
            PPE=$plant;WC=$wc;OtherAssets=$residualAssets;PPAAsset=$contractAsset;InvestedCapital=$ic;Debt=$debt;Equity=$equity
            ContractWC=$contractPosition;PPAWC=$ppaPosition;CoreRevenue=$adjustedSales;CoreEBIT=$adjustedEBIT
            CoreWC=$wc-$ppaPosition-$contractPosition;CoreMargin=$adjustedEBIT/$adjustedSales
        })
        $previous=$curr
    }
    $last=$years[$years.Count-1]
    [decimal]$newReturn=$rate
    if(-not $moatGate -and $id -in 'C','D'){$newReturn=Higher $rate ([decimal]0.105)}
    [decimal]$terminalEBIT=$last.CoreEBIT*(1+$growth)
    [decimal]$nopat=$terminalEBIT-$ordinaryTax*(Higher 0 $terminalEBIT)
    [decimal]$terminalInv=$growth/$newReturn*$nopat
    [decimal]$terminalBorrow=$leverage*$terminalInv
    [decimal]$interestBase=(RefiCoupon $id)*$debt
    [decimal]$netBase=$terminalEBIT-$interestBase-(Higher 0 ($terminalEBIT-$interestBase))*$ordinaryTax
    [decimal]$cashBase=$netBase-$terminalInv+$terminalBorrow
    [decimal]$gordon=$cashBase/($rate-$growth)
    [decimal]$finitePV=0
    [decimal]$financingPV=0
    [decimal]$forwardDebt=$debt
    [decimal]$factor=$denom
    [decimal]$scale=1
    [decimal]$oldPosition=$last.ContractWC
    [decimal]$oldPpaPosition=0
    if($cashTiming){$oldPpaPosition=$last.PPAWC}
    $oldContract=$previous
    $tail=[System.Collections.Generic.List[object]]::new()
    [int]$projection=if($terminalFunding){500}else{12}
    for ($j=1;$j -le $projection;$j++){
        $year=2026+$d.End+$j
        $factor*=1+$rate
        [decimal]$operatingEbit=$terminalEBIT*$scale
        [decimal]$gordonCoupon=$interestBase*$scale
        [decimal]$actualCoupon=$gordonCoupon
        [decimal]$finiteBorrow=0
        if($terminalFunding){
            $actualCoupon=DebtCoupon $id $year $forwardDebt
            [decimal]$afterTaxDelta=$gordonCoupon-$actualCoupon
            $afterTaxDelta+=$ordinaryTax*((Higher 0 ($operatingEbit-$gordonCoupon))-(Higher 0 ($operatingEbit-$actualCoupon)))
            $financingPV+=$afterTaxDelta/$factor
        }
        if($j -le 12){
            [decimal]$premium=0
            [decimal]$trueup=0
            [decimal]$position=0
            if($d.End -eq 10 -and $id -in 'A','C','F'){
                if($cashTiming){
                    $support=CalendarSupportTail $id $year $previous
                    [decimal]$lateFrac=[decimal]16/(AnnualDays $year)
                    [decimal]$earlyFrac=[decimal]16/(AnnualDays ($year-1))
                    $premium=(1-$lateFrac)*$support.PriceDelta+$earlyFrac*$oldContract.PriceDelta
                    $trueup=(1-$lateFrac)*$support.Settlement+$earlyFrac*$oldContract.Settlement
                    $position=(1-$lateFrac)*($support.Settlement-$support.Guarantee)+$lateFrac*($oldContract.Settlement-$oldContract.Guarantee)
                    $position-=$lateFrac*($support.Guarantee+$support.GovernmentInvoice)
                    $oldContract=$support
                } else {
                    $exp=if($id -eq 'C'){2040}else{2039}
                    [decimal]$portion=if($year -lt $exp){1}elseif($year -eq $exp){[decimal]16/365}else{0}
                    $premium=$last.PriceDelta*$scale*$portion
                    $trueup=($last.Settlement+$d.XCap/7*140*(Compound ([decimal]0.02) 11)*((Compound ([decimal]0.02) $j)-1))*$portion
                    $position=-$trueup*90/365
                }
            }
            [decimal]$timingWC=$position-$oldPosition-$oldPpaPosition
            $finiteBorrow=$leverage*$timingWC
            $oldPpaPosition=0
            $oldPosition=$position
            [decimal]$increment=$premium+$trueup
            [decimal]$coreTax=(Higher 0 ($operatingEbit-$actualCoupon))*$ordinaryTax
            [decimal]$combinedEBIT=$operatingEbit+$increment
            [decimal]$withTax=CashTaxLedger $combinedEBIT ($combinedEBIT+$last.PhysDA*(1+$growth)*$scale) $actualCoupon $carry 0 0 0
            [decimal]$taxDelta=$withTax-$coreTax
            if($increment -eq 0 -and $taxDelta -gt 0 -and -not $terminalFunding){$taxDelta=0}
            [decimal]$cashDelta=$increment-$taxDelta-(1-$leverage)*$timingWC
            if([math]::Abs($cashDelta) -gt [decimal]0.001){
                $finitePV+=$cashDelta/$factor
                $tail.Add([pscustomobject]@{ID=$id;Year=$year;PriceDelta=$premium;TrueUp=$trueup;WC=$timingWC;Tax=$taxDelta;OwnerCF=$cashDelta;PV=$cashDelta/$factor})
            }
        }
        if($terminalFunding){
            [decimal]$scheduledBorrow=$terminalBorrow*$scale+$finiteBorrow
            [decimal]$actualBorrow=Higher (-$forwardDebt) $scheduledBorrow
            $forwardDebt+=$actualBorrow
            $financingPV+=($actualBorrow-$scheduledBorrow)/$factor
        }
        $scale*=1+$growth
    }
    [decimal]$pvGordon=$gordon/$denom
    [decimal]$raw=($excess+$pvOwner+$pvGordon+$finitePV+$financingPV)/$shareCount
    [pscustomobject][ordered]@{
        ID=$id;Raw=$raw;Value=(Higher 0 $raw);Rows=$years;Tail=$tail;PeakFunding=$maxNeed
        EBIT=$terminalEBIT;NOPAT=$nopat;R=$newReturn;Reinvest=$terminalInv;Borrow=$terminalBorrow;TerminalOwnerCF=$cashBase
        Terminal=$gordon;PVForecast=$pvOwner;PVTerminal=$pvGordon;PVFinite=$finitePV;PVDebt=$financingPV;Excess=$excess
    }
}
if((Compound ([decimal]0.10) 2) -ne [decimal]1.21 -or [math]::Round(([decimal]100/(Compound ([decimal]0.10) 2)),4) -ne [decimal]82.6446){throw 'Discount convention test'}
[decimal]$pSum=0
foreach($p in $probabilities.Values){$pSum+=$p}
if([math]::Abs($pSum-1) -gt [decimal]0.000000001){throw 'Probabilities fail'}
'Opening L={0:P8} excess={1:F6}, r={2:P4}, shares={3:F6}, probabilities={4:F9}' -f $defaultLeverage,($available-$normalCash),$discount,$shareCount,$pSum
$versions=@{}
$change=[System.Collections.Generic.List[object]]::new()
for($stage=0;$stage -le 5;$stage++){
    $map=[ordered]@{}
    [decimal]$weighted=0
    foreach($id in $probabilities.Keys){
        $map[$id]=RunValuation $id $stage $discount
        $weighted+=$probabilities[$id]*$map[$id].Value
        if($stage -gt 0){
            $old=$versions[$stage-1][$id]
            $change.Add([pscustomobject]@{Stage=$stage;ID=$id;Old=$old.Value;New=$map[$id].Value;OldRaw=$old.Raw;NewRaw=$map[$id].Raw
                WeightedEffect=$probabilities[$id]*($map[$id].Value-$old.Value)})
        }
    }
    $versions[$stage]=$map
    'Stage {0} weighted {1:F9} | {2}' -f $stage,$weighted,(@(foreach($id in $map.Keys){'{0} {1:F6} ({2:F6} raw)' -f $id,$map[$id].Value,$map[$id].Raw}) -join ' | ')
}
if($Save){
    $versions[0].Values | Where-Object ID -NE 'E' | ForEach-Object Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline-check.csv') -NoTypeInformation
    $versions[0].Values | Where-Object ID -NE 'E' | ForEach-Object Tail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline-tail.csv') -NoTypeInformation
    $versions[0].Values | Select-Object -ExcludeProperty Rows,Tail -Property * | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline-values.csv') -NoTypeInformation
}
$corrected=$versions[5]
[decimal]$printedWeighted=0
$sensitivities=@()
foreach($id in $corrected.Keys){
    $old=$versions[0][$id]
    $new=$corrected[$id]
    if([math]::Round($old.Value,3) -ne $priorValue[$id]){throw "Inherited check $id expected $($priorValue[$id]) retrieved $($old.Value)"}
    if($id -ne 'E'){
        '{0} P1 rev/NI {1:F4}/{2:F4} P2 {3:F4}/{4:F4} P5/P10 {5:F4}/{6:F4} final GM {7:P3} funding {8:F2}' -f $id,$new.Rows[0].Revenue,$new.Rows[0].NetIncome,$new.Rows[1].Revenue,$new.Rows[1].NetIncome,$new.Rows[4].Revenue,$new.Rows[9].Revenue,$new.Rows[$new.Rows.Count-1].CoreMargin,$new.PeakFunding
        '{0} terminal EBIT/NOPAT/R/inv/borr/owner/Gordon {1:F4} {2:F4} {3:P4} {4:F4} {5:F4} {6:F4} {7:F4}, PV explicit/Gordon/finite/debt {8:F4}/{9:F4}/{10:F4}/{11:F4}' -f $id,$new.EBIT,$new.NOPAT,$new.R,$new.Reinvest,$new.Borrow,$new.TerminalOwnerCF,$new.Terminal,$new.PVForecast,$new.PVTerminal,$new.PVFinite,$new.PVDebt
    }
    $sensitivities+= [pscustomobject]@{ID=$id;Less=(RunValuation $id 5 ($discount-[decimal]0.01)).Value
        More=(RunValuation $id 5 ($discount+[decimal]0.01)).Value
        NoBorrow=(RunValuation $id 5 $discount -NoDebt).Value;Frozen=(RunValuation $id 5 $discount -Freeze).Value}
    $printedWeighted+=$probabilities[$id]*[math]::Round($new.Value,2)
}
'Printed weighted fair value {0:F2}, underlying printed mix {1:F6}' -f $printedWeighted,$printedWeighted
$sensitivities | Format-Table
$change | Where-Object { [math]::Abs($_.OldRaw-$_.NewRaw) -gt [decimal]0.0000001 } | Format-Table
if($Save){
    $change | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv') -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $corrected.Values | Where-Object ID -NE 'E' | ForEach-Object Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv') -NoTypeInformation
    $corrected.Values | Where-Object ID -NE 'E' | ForEach-Object Tail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-finite-cash.csv') -NoTypeInformation
    $corrected.Values | Select-Object -ExcludeProperty Rows,Tail -Property * | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-values.csv') -NoTypeInformation
    $outcomes=[System.Collections.Generic.List[string]]::new()
    foreach ($id in $corrected.Keys) { 
        $outcomes.Add('  {' + ('"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $names[$id],$probabilities[$id],$corrected[$id].Value) + '}')
    }
    $json='['+[Environment]::NewLine+($outcomes -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
    $confirmed=($json | ConvertFrom-Json)
    [decimal]$jsonValue=0
    [decimal]$jsonP=0
    foreach ($of in $confirmed) {
        $jsonP+=[decimal]$of.probability
        $jsonValue+=[decimal]$of.probability*[decimal]$of.fair_value
        if(($of.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'JSON field check'}
    }
    if($confirmed.Count -ne 6 -or $jsonP -ne 1 -or $jsonValue -ne $printedWeighted){throw 'JSON totals check'}
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}




