param([switch]$Save)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '03-refute-drivers.ps1')
# Q3 10-Q balance sheet, then the disclosed November tender terms, USD bn.
$balance = @{cash=12.153; ar=66.533; stock=24.802; other=4.137; ap=78.642
    ppe=296.955; longA=66.337; longL=85.505; debt=34.250; eq=265.789; nci=6.731}
# Latest host government profit-oil share versus early cost-recovery ceiling.
$royalty=[decimal]0.02
$contractorFactor=([decimal]1-[decimal]0.398-$royalty)/(([decimal]1-$royalty)*([decimal]0.75+([decimal]1-[decimal]0.75)/2))
$tenderTerms = @(
    @(0.128679,896.86,0.01900), @(0.097790,892.94,0.02150),
    @(0.705413,957.85,0.03482), @(0.832675,872.59,0.04227)
)
$shareCount=[decimal]4.10145
$rate=[decimal]0.0508+[decimal]0.0462
$fundingRate=[decimal]0.048
# Cash-flow statements, FY2025 + nine months 2026 - nine months 2025.
$capitalizedRatio=([decimal]1.534+[decimal]0.818-[decimal]1.140)/
    ([decimal]28.358+[decimal]20.175-[decimal]20.908)
$initialCash=[decimal]6
$baseWC=[decimal]$balance.ar+$balance.stock+$balance.other-$balance.ap
$baseLong=[decimal]$balance.longA-$balance.longL
$baseIC=$initialCash+[decimal]$balance.ppe+$baseWC+$baseLong
$leverage=[decimal]$balance.debt/$baseIC
if ($baseIC+[decimal]$balance.cash-$initialCash-ne [decimal]$balance.debt+$balance.eq+$balance.nci) {throw 'Filed opening bridge'}
$probe=[decimal]100/([decimal]1.1*[decimal]1.1)
if ([decimal]::Round($probe,6)-ne [decimal]82.644628) {throw 'Decimal arithmetic'}
$tenderFace=[decimal]0; $tenderCash=[decimal]0; $coupon=[decimal]0
foreach($bond in $tenderTerms) {
    $tenderFace += [decimal]$bond[0]
    $tenderCash += [decimal]$bond[0]*[decimal]$bond[1]/1000
    $coupon += [decimal]$bond[0]*[decimal]$bond[2]
}

function Derive-OperatingPeriod ($d,[int]$n,[string]$id) {
    $u=[decimal]0.365
    $age=[Math]::Max(0,$n-1)
    $index=1+[decimal]0.02*$age
    $trough=$n-eq 2
    $crack=[decimal]$d.Crack-[decimal]0.8*[decimal][Math]::Min(5,[Math]::Max(0,$n-2))/5
    $brent=[decimal]$d.Brent
    $boe=[decimal]$d.Boe; $perm=[decimal]$d.Perm; $guy=[decimal]$d.Guy
    $chem=[decimal]$d.Chem; $spec=[decimal]$d.Spec; $fuel=[decimal]$d.Fuel
    $capacity=[decimal]$d.Capacity
    $affiliateVolume=[decimal]0.76+[decimal]0.012*$age
    if($trough){$affiliateVolume-=[decimal]0.07}
    $rest=$boe-$perm-$guy-$affiliateVolume
    $oil=$perm*[decimal]0.54+$guy*[decimal]0.94+$rest*[decimal]0.66
    $ngl=$perm*[decimal]0.24+$rest*[decimal]0.06
    $internationalGas=6*($rest*[decimal]0.28+$guy*[decimal]0.06)
    $gas=[decimal]2.90+[decimal]0.07*$age
    if($n-eq 0){$gas=[decimal]3.35}
    if($trough){$gas=[decimal]2.35}
    $realized=($oil*($brent-4)+$ngl*[decimal]0.34*$brent+$perm*[decimal]1.32*$gas+
        $internationalGas*($gas+[decimal]1.75+($brent-75)*[decimal]0.035))*$u
    $agency=$boe*($brent*[decimal]0.166+4)*$u
    $upShare=[decimal]0.387
    if($trough){$upShare=[decimal]0.34}
    $upRevenue=($realized+$agency)*$upShare
    $liftAdj=[decimal]0; $fiscal=[decimal]0; $depletionAdj=[decimal]0; $drillAdj=[decimal]0
    $since=[Math]::Max(0,$n-2)
    if($id-eq 'B'){$liftAdj=[decimal]0.14*$since}
    if($id-eq 'D'){$fiscal=[decimal]0.54*[Math]::Min($since,4)}
    if($id-eq 'E'){$liftAdj=[decimal]0.52*$since; $depletionAdj=[decimal]0.20*$since; $drillAdj=[decimal]0.16*$since}
    $liftUnit=($perm*[decimal]10.7+$guy*[decimal]6.3+$rest*[decimal]12.7)*$index+$perm*$liftAdj
    $upDda=$boe*$u*[decimal]11.40*$index+$depletionAdj
    $upEbit=$realized*[decimal]0.971+$agency*[decimal]0.01-$liftUnit*$u-
        (($boe-$affiliateVolume)*2*$u+[decimal]0.85)*$index-$fiscal-$upDda
    $upCapex=$boe*$u*[decimal]10.6*$index+[decimal]$d.Project+$drillAdj
    if($trough){$upCapex-=[decimal]1.5}

    $run=$capacity*[decimal]$d.Rate
    $own=$run*[decimal]1.025
    $motor=[decimal]0.41; $distillate=[decimal]0.32
    if($id-eq 'C'){$motor-=[decimal]0.009*$since; $distillate+=[decimal]0.00585*$since}
    $mix=[decimal]1-$motor-$distillate
    $premium=$motor*([decimal]0.92*$crack+[decimal]1.2)+$distillate*([decimal]1.43*$crack+[decimal]2.5)+
        $mix*([decimal]0.55*$crack-[decimal]1.8)
    $bridge=34*$index
    if($trough){$bridge-=8}
    $fuelRevenue=$fuel*$u*($brent+$premium+$bridge)
    $site=$index*$capacity/[decimal]4.46
    $fuelDda=[decimal]1.62*$site
    $fuelEbit=$u*($own*($premium+[decimal]0.75)+($fuel-$own)*[decimal]1.8*$index-$run*[decimal]4.30*$index)-
        [decimal]6.5*$site-$fuelDda
    $fuelCapex=$run*$u*[decimal]1.58*$index

    $chemMix=[decimal]0.37+[decimal]0.004*$age
    $chemRevenue=$chem/1000*(($brent-70)*(3-$chemMix)+$index*(925+295*$chemMix))
    $discount=[decimal]0
    if($n-lt 4){$discount=65-11*$age}
    if($trough){$discount=145}
    if($id-eq 'C'-and $n-ge 5){$discount+=21}
    $chemDda=[decimal]1.31*$index*$chem/22
    $chemEbit=($chem*(148+170*$chemMix-$discount)/1000-[decimal]2.05)*$index-$chemDda
    $chemCapex=$chem*[decimal]0.060*$index
    $specRevenue=$spec/1000*(2281*$index+($brent-69)*[decimal]5.5)
    $specMix=[decimal]0.30-[decimal]0.006*$age
    $specSpread=(842-307*$specMix)*$index
    if($trough){$specSpread-=110}
    $specDda=[decimal]0.27*$index
    $specEbit=$spec*$specSpread/1000-[decimal]2.03*$index-$specDda
    $specCapex=$spec*[decimal]0.067*$index
    $closeExpense=[decimal]0; $closeCapital=[decimal]0
    if($id-eq 'C'-and $n-ge 5-and $n-le 8){$closeExpense=[decimal]0.52; $closeCapital=[decimal]0.40}
    $corpRevenue=[decimal]0.10*$index
    $corpEbit=-[decimal]5.97*$index-$closeExpense
    $depreciation=$upDda+$fuelDda+$chemDda+$specDda+[decimal]1.25*$index
    $sales=$upRevenue+$fuelRevenue+$chemRevenue+$specRevenue+$corpRevenue
    $ebit=$upEbit+$fuelEbit+$chemEbit+$specEbit+$corpEbit
    $opex=$sales-$ebit-$depreciation
    $ar=$sales*50/365
    $otherCurrent=$sales*[decimal]0.008
    $stockDays=35; $apDays=77
    if($trough){$stockDays=44; $apDays=75}
    $stock=$opex*$stockDays/365; $ap=$opex*$apDays/365
    $affiliate=[Math]::Max([decimal]0.4,(5+($brent-72)*[decimal]0.060)*$affiliateVolume/[decimal]0.76)
    $minority=[Math]::Max([decimal]0.30,[decimal]0.90*$index+($brent-70)*[decimal]0.016)
    $opTaxRate=[decimal]0.285
    if($id-eq 'B'){$opTaxRate+=[decimal]0.012}
    if($id-eq 'C'){$opTaxRate-=[decimal]0.010}
    $credit=[decimal]0
    if($n-ge 1-and $n-le 4){$credit=[decimal]0.3}
    return @{
        Revenue=$sales; EBIT=$ebit; DA=$depreciation; Capex=$upCapex+$fuelCapex+$chemCapex+$specCapex+[decimal]0.68*$index
        Other=([decimal]0.55+[decimal]0.020*[decimal]$d.Project)*$index+$closeCapital
        Tax=[Math]::Max([decimal]0,$ebit*$opTaxRate-$credit); OpTaxRate=$opTaxRate
        Affiliate=$affiliate; Minority=$minority; AR=$ar; Inventory=$stock; AP=$ap; OtherCurrent=$otherCurrent
        UpEBIT=$upEbit; FuelEBIT=$fuelEbit; ChemEBIT=$chemEbit; SpecialtyEBIT=$specEbit; CorpEBIT=$corpEbit
        UpRev=$upRevenue; FuelRev=$fuelRevenue; ChemRev=$chemRevenue; SpecialtyRev=$specRevenue; CorpRev=$corpRevenue
        BOE=$boe; Fuel=$fuel; Brent=$brent; Guy=$guy; SBC=[decimal]0.92*$index
    }
}

function Derive-Opening([bool]$settled,[bool]$replay,[bool]$netCapex,[bool]$currentEntitlement) {
    $stubDrivers=$quarter.Clone()
    if($currentEntitlement){$stubDrivers.Guy=[decimal]$stubDrivers.Guy*$contractorFactor}
    $q=Derive-OperatingPeriod $stubDrivers 0 'A'
    if($replay){$q.Tax-=[decimal]0.3}
    if($netCapex){$q.Capex*=1-$capitalizedRatio}
    $elapsed=[decimal]65/365
    $realization=[decimal]0.40*65/92
    $qWC=$q.AR+$q.Inventory+$q.OtherCurrent-$q.AP
    $wc=$baseWC+($qWC-$baseWC)*$realization
    $interest=[decimal]$balance.debt*$fundingRate*$elapsed
    # The base normalization already charges interest through cut. For the
    # accepted bonds, strip only coupons from the 10 days after November 24.
    $debt=[decimal]$balance.debt; $payment=[decimal]0
    if($settled){$debt-=$tenderFace; $payment=$tenderCash; $interest-=$coupon*[decimal]10/365}
    $income=($q.EBIT-$q.Tax+$q.Affiliate-$q.Minority)*$elapsed-$interest*[decimal]0.77
    $deployments=($q.Capex-$q.DA+$q.Other)*$elapsed
    $buybacks=([decimal]20-[decimal]15.110)*65/92
    $dividend=[decimal]1.07*[decimal]4.079222444
    $cash=[decimal]$balance.cash+$income-$deployments-($wc-$baseWC)-2-$buybacks-$dividend-$payment
    $excess=[Math]::Max([decimal]0,$cash-$initialCash)
    $ppe=[decimal]$balance.ppe+($q.Capex-$q.DA)*$elapsed
    $long=$baseLong+$q.Other*$elapsed+2
    $eq=[decimal]$balance.eq+$income-$buybacks-$dividend-$excess
    if($settled){$eq+=$tenderFace-$tenderCash}
    $diff=$initialCash+$ppe+$wc+$long-$debt-$eq-[decimal]$balance.nci
    if([Math]::Abs($diff)-gt [decimal]0.000000001){throw "Cut does not balance: $diff"}
    return @{Quarter=$q; Debt=$debt; Excess=$excess; Cash=$cash; PPE=$ppe; WC=$wc; Long=$long; Equity=$eq;
        Income=$income; Dividend=$dividend; Buyback=$buybacks; Interest=$interest}
}

function Derive-Forecast([string]$id,$start,[decimal]$r,[bool]$newDebt,[bool]$freeze,[bool]$netCapex,[bool]$currentEntitlement) {
    $plan=$plans[$id]
    if($id-eq 'F') {
        $residual=[decimal]78-26-44-23
        return [pscustomobject]@{ID=$id; Name=$plan.Name; Probability=[decimal]$plan.Prob; Raw=$residual/$shareCount; Value=[decimal]0}
    }
    $netDebt=$start.Debt; $wc=$start.WC; $ppe=$start.PPE; $long=$start.Long; $equity=$start.Equity
    $pv=[decimal]0; $annuity=[decimal]1
    $annual=@(for($year=1;$year-le 10;$year++){
        $input=@{}
        foreach($field in $quarter.Keys){$input[$field]=$plan[$field][$year-1]}
        if($currentEntitlement){
            $earlier=[decimal]$input.Guy
            $input.Guy=$earlier*$contractorFactor
            # 2027 issuer group guidance already reflects PSC entitlement.
            # In later years, keep other basin volumes fixed.
            if($year-ge 2){$input.Boe=[decimal]$input.Boe-($earlier-$input.Guy)}
        }
        $o=Derive-OperatingPeriod $input $year $id
        if($netCapex){$o.Capex*=1-$capitalizedRatio}
        if($year-eq 1){
            foreach($field in @('Revenue','EBIT','DA','Capex','Other','Tax','Affiliate','Minority','UpEBIT',
                'FuelEBIT','ChemEBIT','SpecialtyEBIT','CorpEBIT','UpRev','FuelRev','ChemRev','SpecialtyRev','CorpRev','BOE','Fuel','Brent','Guy','SBC')){
                $o[$field]=($o[$field]*338+$start.Quarter[$field]*27)/365
            }
        }
        if($year-eq 7){
            $ratios=@{}
            foreach($field in @('EBIT','Capex','DA','AR','Inventory','AP','OtherCurrent')){$ratios[$field]=$o[$field]/$o.Revenue}
        }
        if($freeze-and $year-ge 8){
            foreach($field in $ratios.Keys){$o[$field]=$ratios[$field]*$o.Revenue}
            $o.Tax=[Math]::Max([decimal]0,$o.EBIT*$o.OpTaxRate)
        }
        $targetWC=$o.AR+$o.Inventory+$o.OtherCurrent-$o.AP
        $wcSpend=$targetWC-$wc
        $investment=$o.Capex-$o.DA+$o.Other+$wcSpend
        $debtDraw=[decimal]0
        if($newDebt){$debtDraw=$investment*$leverage}
        $int=$netDebt*$fundingRate
        $tax=$o.Tax-[Math]::Min($o.Tax,$int*[decimal]0.23)
        $commonNopat=$o.EBIT-$o.Tax+$o.Affiliate-$o.Minority
        $net=$o.EBIT+$o.Affiliate-$o.Minority-$int-$tax
        $cf=$net+$o.DA-$o.Capex-$o.Other-$wcSpend+$debtDraw
        $wc=$targetWC
        $netDebt+=$debtDraw; $ppe+=$o.Capex-$o.DA; $long+=$o.Other
        $equity+=$investment-$debtDraw
        $balanceError=$initialCash+$ppe+$wc+$long-$netDebt-$equity-[decimal]$balance.nci
        if([Math]::Abs($balanceError)-gt [decimal]0.000000001){throw "$id/$year balance $balanceError"}
        $annuity/=(1+$r)
        $pv+=$cf*$annuity
        [pscustomobject][ordered]@{
            ID=$id; P=$year; Revenue=$o.Revenue; EBIT=$o.EBIT; Margin=$o.EBIT/$o.Revenue; DA=$o.DA; Capex=$o.Capex
            Affiliate=$o.Affiliate; Minority=$o.Minority; NOPAT=$commonNopat; SBC=$o.SBC; Interest=$int; Tax=$tax
            NetIncome=$net; WCInvestment=$wcSpend; Other=$o.Other; NetInvestment=$investment; Borrow=$debtDraw
            OwnerCF=$cf; Discount=$annuity; PV=$cf*$annuity; Debt=$netDebt; Equity=$equity; PPE=$ppe
            NWC=$wc; OtherNetOp=$long; InvestedCapital=$initialCash+$ppe+$wc+$long; NCI=$balance.nci; Balance=$balanceError
            UpRev=$o.UpRev; FuelRev=$o.FuelRev; ChemRev=$o.ChemRev; SpecRev=$o.SpecialtyRev; CorpRev=$o.CorpRev
            UpEBIT=$o.UpEBIT; FuelEBIT=$o.FuelEBIT; ChemEBIT=$o.ChemEBIT; SpecEBIT=$o.SpecialtyEBIT; CorpEBIT=$o.CorpEBIT
            Brent=$o.Brent; BOE=$o.BOE; Fuel=$o.Fuel; Guy=$o.Guy
        }
    })
    $last=$annual[-1]
    $growth=[decimal]0.020+[decimal]$plan.GrowthDiff
    $return=$r
    if($plan.Moat){$return=[decimal]0.113}
    $endingNopat=$last.NOPAT*(1+$growth)
    $endingInvestment=$endingNopat*$growth/$return
    $endingLoan=[decimal]0
    if($newDebt){$endingLoan=$endingInvestment*$leverage}
    $endingInterest=$netDebt*$fundingRate
    $endingNet=$endingNopat-$endingInterest*[decimal]0.77
    $endingCF=$endingNet-$endingInvestment+$endingLoan
    $pvTerminal=$endingCF/($r-$growth)*$annuity
    $raw=($pv+$pvTerminal+$start.Excess)/$shareCount
    return [pscustomobject][ordered]@{
        ID=$id; Name=$plan.Name; Probability=[decimal]$plan.Prob; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)
        PV=$pv; PVTerminal=$pvTerminal; Excess=$start.Excess; TerminalNOPAT=$endingNopat
        TerminalInvestment=$endingInvestment; TerminalInterest=$endingInterest; TerminalNetIncome=$endingNet
        TerminalCF=$endingCF; TerminalValue=$endingCF/($r-$growth); Return=$return; Growth=$growth; Rows=$annual
    }
}

$openOld=Derive-Opening $false $true $false $false
$openStub=Derive-Opening $false $false $false $false
$openTender=Derive-Opening $true $false $false $false
$openCapital=Derive-Opening $true $false $true $false
$openNew=Derive-Opening $true $false $true $true
$old=@(foreach($id in $plans.Keys){Derive-Forecast $id $openOld $rate $true $false $false $false})
$stub=@(foreach($id in $plans.Keys){Derive-Forecast $id $openStub $rate $true $false $false $false})
$tender=@(foreach($id in $plans.Keys){Derive-Forecast $id $openTender $rate $true $false $false $false})
$capital=@(foreach($id in $plans.Keys){Derive-Forecast $id $openCapital $rate $true $false $true $false})
$new=@(foreach($id in $plans.Keys){Derive-Forecast $id $openNew $rate $true $false $true $true})
# Compare independent equations to published model only after the recomputation.
$model=Import-Csv (Join-Path $PSScriptRoot '02-model-revised-values.csv')
$modeledRows=Import-Csv (Join-Path $PSScriptRoot '02-model-revised-schedules.csv')
$maps=@{Revenue='Revenue';EBIT='EBIT';DA='DDA';Capex='Capex';NetIncome='NetIncome';NOPAT='NOPAT';
    WCInvestment='WCInvestment';Other='Other';Borrow='Borrowing';OwnerCF='OwnerCF';Discount='DiscountFactor';
    Debt='Debt';Equity='Equity';PPE='PPE';NWC='NWC';OtherNetOp='OtherNetOpAssets';InvestedCapital='InvestedCapital'}
$comparisons=@(foreach($v in $old){
    $expected=$model | Where-Object ID -eq $v.ID
    foreach($a in $v.Rows){
        $source=$modeledRows | Where-Object {$_.ID-eq $v.ID-and [int]$_.P-eq $a.P}
        foreach($field in $maps.Keys){
            if([Math]::Abs([decimal]$a.$field-[decimal]$source.($maps[$field]))-gt [decimal]0.000000001){
                throw "$($v.ID) P$($a.P) $field differs: $($a.$field) versus $($source.($maps[$field]))"
            }
        }
    }
    if([Math]::Abs($v.Value-[decimal]$expected.Value)-gt [decimal]0.000000001){throw "$($v.ID) base comparison failed"}
    [pscustomobject]@{ID=$v.ID; Reported=[decimal]$expected.Value; Independent=$v.Value}
})
$sens=@(foreach($id in $plans.Keys){
    [pscustomobject][ordered]@{
        ID=$id
        Minus100=(Derive-Forecast $id $openNew ($rate-[decimal]0.01) $true $false $true $true).Value
        Plus100=(Derive-Forecast $id $openNew ($rate+[decimal]0.01) $true $false $true $true).Value
        NoNew=(Derive-Forecast $id $openNew $rate $false $false $true $true).Value
        HoldP7=(Derive-Forecast $id $openNew $rate $true $true $true $true).Value
    }
})
$wOld=[decimal]0; $wNew=[decimal]0; $wPrinted=[decimal]0; $prob=[decimal]0
$final=@(foreach($v in $new){
    $p=[decimal]$v.Probability; $prob+=$p
    $wNew+=$p*$v.Value
    $shown=[decimal]::Round($v.Value,2)
    $wPrinted+=$p*$shown
    if($p-ge [decimal]0.10-and $p%[decimal]0.05-ne 0){throw "Probability increment at $($v.ID)"}
    if($p%[decimal]0.01-ne 0){throw "Probability increment at $($v.ID)"}
    [pscustomobject][ordered]@{name=$v.Name; probability=$p; fair_value=$shown}
})
foreach($v in $old){$wOld+=$v.Probability*$v.Value}
if($prob-ne 1){throw 'Probabilities do not reconcile'}
"r=$rate  L=$leverage  filed IC=$baseIC  discount check=$probe"
"Tender face=$tenderFace  cash consideration=$tenderCash  face less price=$($tenderFace-$tenderCash) annual coupon=$coupon"
"Base opening cash=$($openOld.Cash) excess=$($openOld.Excess) debt=$($openOld.Debt); adjusted cash=$($openNew.Cash) excess=$($openNew.Excess) debt=$($openNew.Debt)"
"Final opening PP&E=$($openNew.PPE) NWC=$($openNew.WC) other=$($openNew.Long) book equity=$($openNew.Equity) Guyana factor=$contractorFactor"
$bridge=@(for($i=0;$i-lt $old.Count;$i++){
    $a=$old[$i]; $b=$stub[$i]; $c=$tender[$i]; $d=$capital[$i]; $e=$new[$i]
    [pscustomobject][ordered]@{ID=$a.ID; P=$a.Probability; Original=$a.Value; Stub=$b.Value; Tender=$c.Value; Capital=$d.Value; Final=$e.Value}
})
"Original=$wOld Corrected=$wNew Printed=$wPrinted Effect=$($wNew-$wOld) capitalized interest share=$capitalizedRatio"
$bridge | Format-Table -AutoSize
foreach($column in 'Original','Stub','Tender','Capital','Final'){
    $weighted=[decimal]0
    foreach($item in $bridge){$weighted+=$item.P*$item.$column}
    "$column weighted: $weighted"
}
$comparisons | Format-Table -AutoSize
$new | Select-Object ID,Probability,Value,PV,PVTerminal,TerminalInvestment | Format-Table -AutoSize
$sens | Format-Table -AutoSize
$packed=ConvertTo-Json -InputObject $final -Depth 3
$decoded=ConvertFrom-Json -InputObject $packed
if($decoded.Count-ne $final.Count){throw 'JSON object count'}
for($i=0;$i-lt $final.Count;$i++){
    $j=$decoded[$i]; $f=$final[$i]
    if(@($j.PSObject.Properties).Count-ne 3){throw 'JSON fields'}
    if($j.name-ne $f.name-or [decimal]$j.probability-ne $f.probability-or [decimal]$j.fair_value-ne $f.fair_value){throw 'JSON data'}
}
if($Save){
    $bridge | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-change-bridge.csv')
    $new | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-values.csv')
    $new | Where-Object ID -ne F | ForEach-Object {$_.Rows} | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $sens | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $packed | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
}


