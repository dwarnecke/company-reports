param([switch]$WriteFiles)
$ErrorActionPreference='Stop'
# Filed inputs in CAD millions unless noted. The modeled path arrays below come from the submitted driver ledger.
$fx=[decimal]1.0704/[decimal]1.5461
$rate=[decimal]0.0484+[decimal]0.0462
$g=[decimal]0.025
$n=[decimal]435.572041
$partial=[decimal]15/92
$nextFY=[decimal]350/365
$ownership=[decimal]0.49
$pDebt0=([decimal]996.952+12.092)*$fx
$wDebt0=[decimal]4868.338*$fx*$ownership
$access=([decimal]859.820-245.947)*$fx-150
$book=[decimal]7233.845*$fx+$pDebt0+$wDebt0-$access
$leverage=($pDebt0+$wDebt0)/$book
$cash=$access+([decimal]110*77/92)-([decimal]435.532978*0.24*$fx)
$pBook=$book-([decimal]2613.219*$fx+$wDebt0)
$wBook=$book-$pBook
$pWC0=([decimal]305.064+828.516+232.815-563.140-262.684-46.959-17.067)*$fx-35
$wWC0=([decimal]3055.312-3456.335)*$fx*$ownership
$pPPE0=([decimal]3595.789+33.834)*$fx+70
$wPPE0=([decimal]7077.816+3305.507)*$fx*$ownership
$prob=[ordered]@{A=.35;B=.20;C=.15;D=.10;E=.02;F=.02;G=.02;H=.01;I=.05;J=.05;K=.01;L=.02}
$names=@{A='Staged Greenfields';B='Low-Cost Supply';C='Constrained Supply';D='Fleet Buildout';E='Mine Impairment';F='Qualified Competition';G='Westinghouse Restructuring';H='Cameco Restructuring';I='Adverse Tax';J='Paducah Commercialization';K='Conversion Interruption';L='Inkai Severance'}
# Scenario driver ledger. Independent engine below computes income, funding, claims and discounting.
$term = @{
    A=@(94,100,75,42,60,73,83,90,89,85)
    B=@(94,85,62,36,51,57,63,64,62,60)
    C=@(94,115,92,48,80,101,112,119,117,115)
}
$marketLinked = @{
    A=@(0,72.72,68.17,60.83,82.67,83.67,84.67,85.67,85.28,86.28)
    B=@(0,64.39,58.44,49.72,54.89,55.89,59.67,59.28,56.11,55.72)
    C=@(0,83.83,79.28,70.56,110.44,117.00,122.17,125.94,126.94,127.94)
}
$sales = @{
    A=@(0,29,25,23,32,33,34,35,34,34)
    B=@(0,28,24,22,30,30,30,30,29,29)
    C=@(0,31,27,24,34,35,36,37,37,37)
    E=@(0,28,23,20,28,28,28,27,26,26)
    L=@(0,29,24,22,31,32,33,34,33,33)
}
# Physical million pounds. Tier-one projections after attribution, before sales.
$mcArthur = @(0,13.6,14.9,15.3,15.3,15.3,15.3,15.3,15.3,15.3)
$cigar = @(0,10.1,10.2,10.3,10.3,10.3,10.3,10.3,4.1,.4)
$mineUnit = @(0,21,22,22,21,21,22,23,24,24)
$prCap = @(0,350,335,265,270,250,240,244,250,255)
$prDa = @(0,212,220,225,230,236,238,240,232,225)
$fuelVol = @(0,13.9,14,13.1,14.3,14.7,15,15.3,15.5,15.65)
$lockedPrice = @(0,63,64,65,66,67,68,69,70,71)
$fixedWeight = [decimal]0.28
$fuelPrice = @{
    A=@(0,32.0,31.9,32.0,32.25,33.7,34.5,35.2,35.5,36)
    B=@(0,29.5,28.5,26.5,26.65,27.0,27.1,27.3,27.55,27.7)
    C=@(0,34,35,36,39.85,40.4,41.5,42,42.05,42.4)
    K=@(0,24.5,25,25,26.85,27.6,28.5,29,30,30.6)
}
$fuelUnitsLost = @(0,4.6,4.9,4.8,4.8,4.4,3.7,3.2,2.8,2.45)
$wCore = @(0,2250,2310,2360,2390,2440,2480,2520,2560,2620)
$wBuild = @(0,405,430,460,510,550,570,635,702,730)
$wBuildD = @(0,535,750,1020,1260,1590,1810,2020,2220,2280)
$wCoreF = @(0,2220,2220,2200,2150,2100,2070,2050,2000,1920)
$wDa = @(0,274,270,260,245,225,210,194,181,170)
$wCap = @(0,231,236,222,190,155,155,158,162,165)
$wDebtRate = @(0,.073,.074,.074,.066,.064,.064,.063,.063,.063)
$prDebtRate = @(0,.050,.050,.050,.052,.054,.054,.054,.054,.054)
$prTaxBenefit = @(12,14,12,9,6,3,0,0,0,0)
$wTaxBenefit = @(7,10,10,8,6,4,0,0,0,0)
$jCapital = @(0,35,65,82,70,48,28,20,18,16)
$jSales = @(0,0,0,0,0,45,120,230,305,320)

$baseAdmin=@(0,235,228,215,220,217,215,213,208,210)
$baseOther=@(0,17,16,15,18.825,17,16,16,16,16.6)
$coreRamp=@(0,.012,.013,.014,.011,.009,.006,.004,.001,0)
$lostMcArthur=@(0,2,4,6,7.5,7.5,7.5,7.5,7.5,7.5)
$lostInkai=@(0,3.6,2,.6,.4,.25,.2,.2,.2,.2)
$spotGap=@(0,7,9,12,10,8,7,6,5,5)
function N([decimal]$a,[int]$digits=2){$a.ToString("F$digits",[cultureinfo]::InvariantCulture)}
function RoundCent([decimal]$amount){[decimal]::Round($amount,2,[MidpointRounding]::AwayFromZero)}
function P1([string]$id){
    $uRevenue=([decimal](2805-1888)*$fx)*$partial+[decimal]30.1*67.5*$nextFY
    $fuelRevenue=([decimal]630-381.4)*$fx*$partial+[decimal]13.65*31.8*$nextFY
    $misc=[decimal]12*$partial+15*$nextFY
    $uDelivered=([decimal]30-20.5)*$partial+[decimal]30.1*$nextFY
    $fuelDelivered=([decimal]13.5-8.6)*$partial+[decimal]13.65*$nextFY
    $uCost=(([decimal]30*68.5-1360.5)*$fx-(177-105))*$partial+[decimal]30.1*39.6*$nextFY
    $fuelCost=(([decimal]13.5*34.65-295)*$fx-12)*$partial+[decimal]13.65*21.7*$nextFY
    $parentDa=[decimal]64*$partial+213*$nextFY
    $parentCapex=([decimal]465-321.505)*$fx*$partial+365*$nextFY
    $admin=([decimal]355*$fx/4)*$partial+237*$nextFY
    $wNew=[decimal]100*$partial+369*$nextFY
    $wCore=([decimal]2540-[decimal]5360.459*$fx*$ownership-100)*$partial+2230*$nextFY
    $westDa=([decimal]282.5-[decimal]594.854*$fx*$ownership)*$partial+277*$nextFY
    $westCapex=[decimal]60*$partial+230*$nextFY
    $wOp=$wCore*[decimal]0.185+$wNew*[decimal]0.13-20-$westDa
    if($id -eq 'K'){$fuelRevenue-=80;$fuelDelivered-=2.5;$fuelCost-=30;$parentCapex+=18}
    if($id -eq 'G'){$wCore=0;$wNew=0;$westDa=0;$westCapex=0;$wOp=0}
    @{
        Pr=$uRevenue+$fuelRevenue+$misc; Wr=$wCore+$wNew
        Pe=$uRevenue+$fuelRevenue-$uCost-$fuelCost-$parentDa-$admin; We=$wOp
        Ink=[decimal]94; Gle=[decimal]0; Pd=$parentDa; Wd=$westDa
        Pc=$parentCapex; Wc=$westCapex; Pwc=[decimal]368; Wwc=$(if($id -eq 'G'){0}else{-110})
        OpOther=[decimal]20; Prate=[decimal]0.043; Wrate=[decimal]0.073
        Ud=$uDelivered; Asp=$uRevenue/$uDelivered; Own=[decimal]22.05; IP=[decimal]4.15; ICost=$null
    }
}
function Driver([string]$id,[int]$year,[decimal]$infl,[int]$stage){
    if($year -eq 1){return P1 $id}
    $i=$year-1
    $market=if($id -in 'B','C'){$id}else{'A'}
    $volKey=if($sales.ContainsKey($id)){$id}else{$market}
    $fuelKey=if($id -in 'B','C','K'){$id}else{'A'}
    $delivery=[decimal]$sales[$volKey][$i]
    $asp=[decimal]0.28*$lockedPrice[$i]+[decimal]0.72*$marketLinked[$market][$i]
    $benchmark=[decimal]$term[$market][$i]
    $trough=if($i -ge 2 -and $i -le 5){1}else{0}
    $ownOre=[decimal]$mcArthur[$i]+[decimal]$cigar[$i]
    if($id -eq 'E'){$ownOre-=[decimal]$lostMcArthur[$i]}
    if($id -eq 'B' -and $i -in 2,3){$ownOre-=[decimal]2.5}
    if($id -eq 'C' -and $i -ge 5){$ownOre+=[decimal]0.38*($i-4)}
    $ink=if($id -eq 'L'){[decimal]$lostInkai[$i]}else{[decimal]4.2}
    $own=[math]::Min([decimal]($delivery-[decimal]3.2),$ownOre)
    $own=[math]::Min([decimal]($delivery-$ink),$own)
    $external=$delivery-$ink-$own
    $unitMine=[decimal]$mineUnit[$i]-[decimal]2*$i/9
    $marketBasis=[decimal]0.6*$benchmark+[decimal]0.4*$asp
    $inkBasis=if($stage -ge 1){$benchmark-[decimal]$spotGap[$i]}else{$marketBasis}
    $inkCost=$ink*$inkBasis*[decimal]0.95
    $royalties=[math]::Max([decimal]0,$asp-$unitMine)*$own*[decimal]0.095
    $care=[decimal]45+27*$trough+[decimal]3.6*[math]::Max(0,$i-6)
    if($id -eq 'E'){$care+=25}
    $uc=$inkCost+$royalties+$own*$unitMine+$external*$marketBasis*[decimal]0.92+$care+$delivery*[decimal]1.35
    $fv=[decimal]$fuelVol[$i]
    if($id -eq 'C'){$fv+=[decimal]0.25}
    if($id -eq 'K'){$fv-=[decimal]$fuelUnitsLost[$i]}
    $fp=[decimal]$fuelPrice[$fuelKey][$i]
    $fs=[decimal]10-[decimal]1.75*$trough
    if($id -eq 'B'){$fs-=[decimal]2.2}
    if($id -eq 'C'){$fs+=3}
    if($id -eq 'K'){$fs-=[decimal]4.5}
    $fuelRev=$fv*$fp
    $fCash=$fv*($fp-$fs-[decimal]2.45)
    $gleSales=if($id -eq 'J'){[decimal]$jSales[$i]}else{[decimal]0}
    $gleInvest=if($id -eq 'J'){[decimal]$jCapital[$i]}else{[decimal]0}
    $otherRev=[decimal]$baseOther[$i]+$gleSales-$(if($id -eq 'B'){5}else{0})
    $pr=$delivery*$asp+$fuelRev+$otherRev
    $pc=[decimal]$prCap[$i]
    switch($id){
        B {$pc-=18+14*$trough}
        C {$pc+=22+6*$i}
        E {$pc-=20}
        K {$pc+=18}
    }
    $pd=[decimal]$prDa[$i]
    $pe=$delivery*$asp+$fuelRev-$uc-$fCash-$pd-[decimal]$baseAdmin[$i]+$gleSales*[decimal]0.07
    $pw=$pr*([decimal]0.19-[decimal]0.02*$trough)+17*[math]::Max(0,6-$i)
    $wBuildSales=[decimal]$wBuild[$i];$wCoreSales=[decimal]$wCore[$i]
    $wcm=[decimal]0.19-[decimal]$coreRamp[$i]
    $wbm=[decimal]0.155
    $wd=[decimal]$wDa[$i];$wc=[decimal]$wCap[$i]
    switch($id){
        D {
            $wBuildSales=[decimal]$wBuildD[$i];$wbm=[decimal]0.17
            $wd+=$wBuildSales*[decimal]0.013;$wc+=36+$wBuildSales*[decimal]0.015
        }
        F {
            $wCoreSales=[decimal]$wCoreF[$i];$wcm-=[decimal]0.055*$i/9
            $wbm=[decimal]0.15;$wc+=8
        }
        G {$wCoreSales=0;$wBuildSales=0;$wd=0;$wc=0}
    }
    $wr=$wCoreSales+$wBuildSales
    $we=$wCoreSales*$wcm+$wBuildSales*$wbm-$wd
    $ww=-[decimal]0.027*$wCoreSales+[decimal]0.018*$wBuildSales
    @{
        Pr=$pr*$infl; Wr=$wr*$infl; Pe=$pe*$infl; We=$we*$infl
        Ink=$ink/[decimal]4.2*([decimal]82+($benchmark-85)*[decimal]1.3)*$infl
        Gle=$gleSales/320*([decimal]48-22.4)*$infl
        Pd=$pd*$infl;Wd=$wd*$infl;Pc=$pc*$infl;Wc=$wc*$infl;Pwc=$pw*$infl;Wwc=$ww*$infl
        OpOther=(24+$own*[decimal]1.25*[math]::Max(0,$i-5)+$gleInvest)*$infl
        Prate=[decimal]$prDebtRate[$i];Wrate=[decimal]$wDebtRate[$i]
        Ud=$delivery;Asp=$asp*$infl;Own=$own;IP=$ink;ICost=$inkCost*$infl
    }
}
function ValueCase([string]$id,[int]$stage,[decimal]$disc,[bool]$zeroDebt,[bool]$freeze){
    if($id -eq 'H'){
        $gross=[decimal]4290;$claim=[decimal]4500
        return [pscustomobject]@{ID=$id;Value=[decimal]0;Raw=($gross-$claim)/(1+$disc)/$n;Rows=@();Pv=0;Tv=0;Gov=0;TermNOPAT=0;TermNI=0;TermInvest=0;TermBorrow=0;TermCash=0;R=0;Equity=0}
    }
    $hasWest=[int]($id -ne 'G')
    $bankP=$pDebt0;$bankW=$wDebt0*$hasWest
    $balanceP=$pBook;$balanceW=$wBook*$hasWest
    $eqP=$balanceP-$bankP;$eqW=$balanceW-$bankW
    $ppeP=$pPPE0;$ppeW=$wPPE0*$hasWest
    $wcP=$pWC0;$wcW=$wWC0*$hasWest
    $otherP=$balanceP-$ppeP-$wcP;$otherW=$balanceW-$ppeW-$wcW
    $scale=[decimal]1;$den=[decimal]1;$cashPV=[decimal]0
    $periods=[System.Collections.Generic.List[object]]::new()
    $qualifying=[decimal]350
    $leverageUsed=if($zeroDebt){[decimal]0}else{$leverage}
    for($year=1;$year -le 10;$year++){
        $i=$year-1
        $q=Driver $id $year $scale $stage
        if($freeze -and $year -ge 8){
            $year7=$periods[6]
            $ratioP=$q.Pr/$year7.Pr
            $q.Pe=$ratioP*$year7.Pe;$q.Pc=$ratioP*$year7.Pc;$q.Pd=$ratioP*$year7.Pd;$q.Pwc=$ratioP*$year7.Pwc
            if($hasWest){
                $ratioW=$q.Wr/$year7.Wr
                $q.We=$ratioW*$year7.We;$q.Wc=$ratioW*$year7.Wc;$q.Wd=$ratioW*$year7.Wd;$q.Wwc=$ratioW*$year7.Wwc
            }
        }
        $debtCostP=$bankP*$q.Prate;$debtCostW=$bankW*$q.Wrate
        $taxP=[math]::Max([decimal]0,($q.Pe-$debtCostP)*[decimal]0.269-[decimal]$prTaxBenefit[$i])
        $taxW=[math]::Max([decimal]0,($q.We-$debtCostW)*[decimal]0.25-[decimal]$wTaxBenefit[$i]*$hasWest)
        $netP=$q.Pe-$debtCostP-$taxP+$q.Ink+$q.Gle
        $netW=$q.We-$debtCostW-$taxW
        $spec=[decimal]0
        if($id -eq 'I' -and $year -eq 4){$spec=200}
        if($id -ne 'I'){if($year -eq 4){$spec=-70};if($year -eq 5){$spec=-20}}
        if($id -eq 'G' -and $year -le 3){$spec+=@(45,65,30)[$i]}
        # D: four $500m commitments in contracted dollars, 49% attributable, not funded by DOE debt.
        $proj=if($stage -ge 2 -and $id -eq 'D' -and $year -in 2,3,4,5){[decimal]500*$ownership}else{[decimal]0}
        $capNetP=$q.Pc-$q.Pd;$capNetW=$q.Wc-$q.Wd
        $wcInvestmentP=$q.Pwc-$wcP;$wcInvestmentW=$q.Wwc-$wcW
        $reinvestP=$capNetP+$wcInvestmentP+$q.OpOther
        $reinvestW=$capNetW+$wcInvestmentW
        $newP=$leverageUsed*$reinvestP;$newW=$leverageUsed*$reinvestW
        $ownerP=$netP-$reinvestP-$spec+$newP
        $ownerW=$netW-$reinvestW-$proj+$newW
        $bankP+=$newP;$bankW+=$newW
        $ppeP+=$capNetP;$ppeW+=$capNetW
        $wcP=$q.Pwc;$wcW=$q.Wwc
        $otherP+=$q.OpOther;$otherW+=$proj
        $eqP+=$netP-$ownerP-$spec;$eqW+=$netW-$ownerW
        $asset=$ppeP+$ppeW+$wcP+$wcW+$otherP+$otherW
        $debt=$bankP+$bankW;$equity=$eqP+$eqW
        $ocf=$ownerP+$ownerW
        $checkOcf=$netP+$netW+$q.Pd+$q.Wd-$q.Pc-$q.Wc-$wcInvestmentP-$wcInvestmentW-$q.OpOther-$spec-$proj+$newP+$newW
        if([math]::Abs($asset-$debt-$equity) -gt [decimal]0.000001 -or [math]::Abs($ocf-$checkOcf) -gt [decimal]0.000001){
            throw "Annual cash or balance identity failed for $id year $year"
        }
        $den*=1+$disc
        $cashPV+=$ocf/$den
        if($ownerW -gt 0){$qualifying+=$ownerW/$ownership}
        $periods.Add([pscustomobject]@{
            ID=$id;P=$year;Pr=$q.Pr;Wr=$q.Wr;Pe=$q.Pe;We=$q.We;NI=$netP+$netW;WestNI=$netW
            Interest=$debtCostP+$debtCostW;Taxes=$taxP+$taxW;Ink=$q.Ink;Gle=$q.Gle
            Pd=$q.Pd;Wd=$q.Wd;Pc=$q.Pc;Wc=$q.Wc;Pwc=$q.Pwc;Wwc=$q.Wwc
            DWC=$wcInvestmentP+$wcInvestmentW;Other=$q.OpOther+$spec+$proj;Project=$proj;Borrow=$newP+$newW
            OCF=$ocf;NOA=$asset;Debt=$debt;Eq=$equity;Ud=$q.Ud;ASP=$q.Asp;Own=$q.Own;InkPounds=$q.IP;InkCost=$q.ICost;Df=1/$den
        })
        $scale*=[decimal]1.02
    }
    $R=[decimal]0.11
    if($id -in 'F','G'){$R=if($stage -ge 3){$disc}else{[decimal]0.105}}
    $R=[math]::Max($R,$disc)
    $pNOPAT=(($q.Pe*(1-[decimal]0.269))+$q.Ink+$q.Gle)*(1+$g)
    $wNOPAT=$q.We*[decimal]0.75*(1+$g)
    $niP=$pNOPAT-$bankP*$q.Prate*(1-[decimal]0.269)
    $niW=$wNOPAT-$bankW*$q.Wrate*[decimal]0.75
    $capitalSpend=($pNOPAT+$wNOPAT)*$g/$R
    $f11=$niW+$niP-$capitalSpend*(1-$leverageUsed)
    $government=[decimal]0
    if($id -eq 'D'){
        $forWest=($niW-$wNOPAT*$g/$R*(1-$leverageUsed))/$ownership
        $threshold=[decimal]17500-$qualifying
        $gvDen=$den
        while($threshold -gt 0 -and $forWest -gt 0){
            $gvDen*=1+$disc
            if($forWest -ge $threshold){
                $government=[decimal]0.2*$ownership*($forWest-$threshold+$forWest*(1+$g)/($disc-$g))/$gvDen
                break
            }
            $threshold-=$forWest
            $forWest*=1+$g
        }
    }
    $termValue=$f11/($disc-$g)/$den
    $unfloored=($cashPV+$termValue+$cash-$government)/$n
    [pscustomobject]@{
        ID=$id;Value=[math]::Max([decimal]0,$unfloored);Raw=$unfloored;Rows=$periods;Pv=$cashPV;Tv=$termValue;Gov=$government
        TermNOPAT=$pNOPAT+$wNOPAT;TermNI=$niP+$niW;TermInvest=$capitalSpend;TermBorrow=$leverageUsed*$capitalSpend;TermCash=$f11;R=$R
    }
}
if(([decimal]121 / [decimal]1.1 / [decimal]1.1) -ne 100){throw 'Known decimal calculation failed'}
$sum=[decimal]0
foreach($x in $prob.Values){$sum+=[decimal]$x}
if([math]::Abs($sum-1) -gt [decimal]0.000000001){throw 'Probabilities do not sum to one'}
$cases=foreach($stage in 0..3){foreach($id in $prob.Keys){ValueCase $id $stage $rate $false $false}}
# Cases computed before loading the old outputs. Only the following assertions read the previous schedules.
$oldRows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$oldValues=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$testFields=@{Pr='ParentRevenue';Wr='WRevenue';Pe='PEBIT';We='WEBIT';NI='NI';OCF='OCF';NOA='NOA';Debt='Debt';Eq='Equity';Df='DF'}
foreach($x in $cases[0..11]){
    $m=$oldValues | Where-Object ID -eq $x.ID
    $difference=[math]::Abs([decimal]$m.Value-$x.Value)
    if($difference -gt [decimal]0.00000001){throw "Stage zero valuation difference in $($x.ID): $difference"}
    foreach($a in $x.Rows){
      $b=$oldRows | Where-Object {$_.ID -eq $a.ID -and $_.P -eq $a.P}
      foreach($field in $testFields.Keys){
        $difference=[math]::Abs([decimal]$a.$field-[decimal]$b.($testFields[$field]))
        if($difference -gt [decimal]0.000001){throw "Stage zero mismatch $($a.ID) P$($a.P) $field $difference"}
      }
    }
}
$values=foreach($i in 0..11){
   $first=$cases[$i];$f1=$cases[$i+12];$f2=$cases[$i+24];$f3=$cases[$i+36];$id=$first.ID
   $lo=ValueCase $id 3 ($rate-[decimal]0.01) $false $false
   $hi=ValueCase $id 3 ($rate+[decimal]0.01) $false $false
   $nb=ValueCase $id 3 $rate $true $false
   $fr=ValueCase $id 3 $rate $false $true
   $old=$oldValues | Where-Object ID -eq $id
   $oldFr=ValueCase $id 0 $rate $false $true
   if([math]::Abs($oldFr.Value-[decimal]$old.PreFade) -gt [decimal]0.00000001){throw 'Original fade mismatch'}
   [pscustomobject]@{
      ID=$id; Name=$names[$id]; Probability=[decimal]$prob[$id]
      Old=$first.Value; F1=$f1.Value; F2=$f2.Value; Final=$f3.Value; Raw=$f3.Raw
      M100=$lo.Value; P100=$hi.Value; ZeroBorrow=$nb.Value; Frozen=$fr.Value
      PV=$f3.Pv; TV=$f3.Tv; Gov=$f3.Gov; TerminalNI=$f3.TermNI; TerminalNOPAT=$f3.TermNOPAT
      TerminalInvestment=$f3.TermInvest; TerminalBorrow=$f3.TermBorrow; TerminalCash=$f3.TermCash; R=$f3.R
   }
}
$lastRows=foreach($x in $cases[36..47]){$x.Rows}
'Opening assets/excess/debt/IC/L ' + (@((N ([decimal]859.820*$fx)),(N $cash),(N ($pDebt0+$wDebt0)),(N $book),(N $leverage 10)) -join '/')
'Each heading below is original, F1, F2 and final followed by unrounded weighted values and weights times printed cents'
foreach($col in @('Old','F1','F2','Final')){
    $unrounded=[decimal]0;$printed=[decimal]0
    foreach($val in $values){$unrounded+=$val.Probability*$val.$col;$printed+=$val.Probability*(RoundCent $val.$col)}
    "$col $(N $unrounded 8) $(N $printed 8)"
}
foreach($x in $values){
   @($x.ID,(N $x.Old),(N $x.F1),(N $x.F2),(N $x.Final),(N $x.M100),(N $x.P100),(N $x.ZeroBorrow),(N $x.Frozen),(N $x.PV),(N $x.TV),(N $x.Gov),(N $x.TerminalNI),(N $x.TerminalNOPAT),(N $x.TerminalInvestment),(N $x.TerminalBorrow),(N $x.TerminalCash)) -join '|'
}
if($WriteFiles){
    $values | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-values.csv')
    $lastRows | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-annual.csv')
}
