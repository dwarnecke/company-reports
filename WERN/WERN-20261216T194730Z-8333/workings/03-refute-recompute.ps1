param([switch]$Legacy,[switch]$SkipAmortForecast,[switch]$Full)
$ErrorActionPreference = 'Stop'

# Reported inputs and stated scenario drivers. USD millions unless a unit is specified.
[decimal]$shares=60.305156
[decimal]$r=[decimal]0.0484+[decimal]0.0462
[decimal]$g=.0275
[decimal]$workingCash=30
[decimal]$cash=39.200
[decimal]$facility=375
[decimal]$facilityRate=.049
[decimal]$receivables=517.080
[decimal]$openingARBacking=$facility/$receivables
[decimal]$sepDebt=[decimal]428+[decimal]44.353
[decimal]$escrowAndEarnout=30
[decimal]$ecmRedemption=26.9
[decimal]$claim=$escrowAndEarnout+$ecmRedemption
[decimal]$invested=$sepDebt+[decimal]1359.770+$claim-($cash-$workingCash)-[decimal]124.600+[decimal]14.833
[decimal]$L=$sepDebt/$invested
[decimal]$sepEquipment=[decimal]1816.150+[decimal]44.443+[decimal]6.843
[decimal]$sepWC=$workingCash+$receivables-$facility+[decimal]132.771-[decimal]129.053-[decimal]285.507+$claim
[decimal]$sepOther=$invested-$sepWC-$sepEquipment
[decimal]$q4Capex=[decimal]197.5-[decimal]28.654
[decimal]$q4Expense=$facility*$facilityRate/4
[decimal]$q4EBIT=29-$q4Expense
[decimal]$q4Interest=12.1-$q4Expense
[decimal]$q4WC=-35
[decimal]$q4DA=80
[decimal]$q4Amort=2.2
[decimal]$q4Pre=[decimal]77/92
[decimal]$q4Post=[decimal]15/92
[decimal]$nextYear=[decimal]350/365
[decimal]$q4LeasePrincipal=16.6
[decimal]$cashPre=$cash+[decimal]33.3-[decimal]8.397+$q4Pre*(($q4EBIT-$q4Interest)*[decimal]0.75+$q4DA-$q4Capex-$q4WC-$q4LeasePrincipal)
[decimal]$cashDraw=[math]::Max([decimal]0,$workingCash-$cashPre)
[decimal]$openingDebt=$sepDebt+[decimal]37+$cashDraw-$q4LeasePrincipal*$q4Pre
[decimal]$excess=[decimal]98.5+$cashPre+$cashDraw-$workingCash
[decimal]$taxRate=.25
[decimal]$debtRate=.056
$prob=[ordered]@{A=[decimal]0.55;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.07;E=[decimal]0.03}
$cycle=[decimal[]](1,1,1,1,1,1,.975,.956,.991,1)
# 10-Q Note 5. Scale the previous post-2031 runoff to the unamortized balance.
[decimal[]]$filedAmort=(8.9,8.9,8.9,8.9,8.7)
[decimal]$balanceAfter2031=[decimal]60.721-$q4Amort-4*[decimal]8.9-[decimal]8.7
[decimal]$laterLegacyTotal=15.5
$path = @{
 A=@{
  D=@(7290,7500,7680,7890,8070,8300,8110,7850,8220,8375)
  RateD=@(5100,5250,5370,5490,5600,5725,5660,5520,5910,6035)
  O=@(1810,1850,1850,1860,1880,1900,1800,1700,1840,1880)
  RateO=@(3.05,3.15,3.21,3.30,3.39,3.47,3.25,3.10,3.56,3.64)
  Log=@(750,770,795,815,844,870,838,805,879,900)
  Prod=@(1,.986,.979,.978,.978,.977,.986,.996,.979,.978)
  Spread=@(.151,.154,.158,.159,.159,.160,.148,.142,.158,.157)
 }
 B=@{
  D=@(7290,7850,8500,9200,9800,10450,10550,10350,11150,11450)
  RateD=@(5100,5270,5430,5590,5750,5900,5820,5690,6080,6160)
  O=@(1810,1900,1960,1990,2030,2100,1980,1880,2060,2100)
  RateO=@(3.05,3.17,3.24,3.35,3.43,3.53,3.30,3.15,3.62,3.70)
  Log=@(750,800,865,925,990,1065,1050,1010,1130,1160)
  Prod=@(1,.993,.986,.979,.972,.963,.971,.980,.956,.954)
  Spread=@(.151,.155,.159,.160,.161,.162,.149,.144,.161,.160)
 }
 C=@{
  D=@(7290,6800,6250,6100,6030,6060,5780,5520,5890,6020)
  RateD=@(5100,5150,5200,5260,5340,5440,5360,5290,5660,5770)
  O=@(1810,1730,1610,1590,1560,1560,1480,1390,1490,1530)
  RateO=@(3.05,3.12,3.16,3.24,3.32,3.41,3.19,3.04,3.49,3.60)
  Log=@(750,757,765,770,775,780,750,721,771,788)
  Prod=@(1,1.010,1.022,1.012,.990,.976,.961,.952,.954,.955)
  Spread=@(.151,.151,.149,.150,.152,.154,.141,.135,.153,.153)
 }
 D=@{
  D=@(7290,7460,7530,7530,7470,7410,7160,6850,7080,7180)
  RateD=@(5100,5230,5330,5380,5400,5480,5350,5210,5580,5710)
  O=@(1810,1800,1720,1600,1450,1320,1150,1000,1110,1130)
  RateO=@(3.05,3.13,3.10,3.05,3.00,3.03,2.81,2.67,3.04,3.12)
  Log=@(750,765,780,790,787,787,751,707,765,784)
  Prod=@(1,.987,.979,.974,.965,.955,.930,.919,.915,.912)
  Spread=@(.151,.154,.154,.152,.151,.150,.137,.130,.146,.147)
 }
}

function Build-Operations($case,[int]$i,[decimal]$infl,[bool]$correctAmort){
    $d=$path[$case]
    [decimal]$seats=$d.D[$i]
    [decimal]$spotSeats=$d.O[$i]
    [decimal]$loads=$d.Log[$i]
    [decimal]$prod=$infl*[decimal]$d.Prod[$i]
    [decimal]$wage=1+[decimal]0.012*[math]::Min([decimal]1,[decimal]$i/4)
    [decimal]$tractorPrice=1+[decimal]0.65*($infl-1)
    [decimal]$dMiles=$seats*52*1760
    [decimal]$oneMiles=$spotSeats*52*2330*$cycle[$i]
    [decimal]$loadShare=switch($i){6{.832};7{.820};default{.847}}
    [decimal]$diesel=[decimal]4.40/[decimal]7.55*[decimal]0.95
    [decimal]$recovery=if($i -eq 0){.96}else{.975}
    [decimal]$fuelD=$dMiles*$diesel/1e6
    [decimal]$fuelO=$oneMiles*$diesel/1e6
    [decimal]$salesD=$seats*52*[decimal]$d.RateD[$i]/1e6+$fuelD*$recovery
    [decimal]$salesO=$oneMiles*$loadShare*[decimal]$d.RateO[$i]*(1-[decimal]0.01*[math]::Min([decimal]1,[decimal]$i/4))/1e6+$fuelO*$recovery+34*$infl
    [decimal]$salesLog=$loads*([decimal]0.56*1480+[decimal]0.13*1730+[decimal]0.31*510)*$infl*$cycle[$i]/1000
    [decimal]$salesOther=75*$infl
    [decimal]$sales=$salesD+$salesO+$salesLog+$salesOther

    [decimal]$maintD=$dMiles*[decimal]0.305*$prod/1e6
    [decimal]$maintO=$oneMiles*[decimal]0.305*$prod/1e6
    [decimal]$dd=$seats*52*595*$tractorPrice/1e6
    [decimal]$do=$spotSeats*52*665*$tractorPrice/1e6
    [decimal]$dl=12*$infl*([decimal]0.5+[decimal]0.5*$loads/750)
    [decimal]$acqAmort=8-[decimal]0.7*$i
    if($correctAmort){
        if($i -le 4){$acqAmort=$filedAmort[$i]}
        else{$acqAmort*=$balanceAfter2031/$laterLegacyTotal}
    }
    [decimal]$da=$dd+$do+$dl+7*$infl+$acqAmort
    [decimal]$fixedFleet=(35+[decimal]0.0015*($seats+$spotSeats-9100))*$infl
    [decimal]$rentD=$seats*52*470*$infl/1e6
    [decimal]$rentO=$spotSeats*52*492*$infl/1e6
    [decimal]$exit=0
    [decimal]$corporateReduction=0
    if($case -eq 'C' -and $i -ge 5){
        $rentD*=[decimal]0.96
        $rentO*=[decimal]0.96
        $corporateReduction=7*$infl
        if($i -eq 5){$exit=12}
        if($i -eq 6){$exit=7}
    }
    [decimal]$purchased=$salesLog*(1-[decimal]$d.Spread[$i])
    [decimal]$ar=$sales*$(if($i -in 6,7){49}else{47})/365
    [decimal]$pledged=$ar*$openingARBacking
    if($i -eq 0){$pledged=[math]::Min($pledged,$facility)}
    [decimal]$facilityFees=$pledged*$facilityRate
    [decimal]$ap=($purchased+$rentD+$rentO+$maintD+$maintO)*33/365
    [decimal]$wc=$workingCash+$ar-$pledged-[decimal]0.029*$sales-$ap
    [decimal]$payD=$seats*52*2600*$prod*$wage/1e6
    [decimal]$payO=$spotSeats*52*3080*$prod*$wage/1e6
    [decimal]$profitD=$salesD-$payD-$maintD-$fuelD-$dMiles*[decimal]0.273*$infl/1e6-$rentD-$dd-$acqAmort-$fixedFleet*[decimal]0.75-$exit
    [decimal]$profitO=$salesO-$payO-$maintO-$fuelO-$oneMiles*([decimal]0.170*[decimal]1.04+[decimal]0.103)*$infl/1e6-$rentO-$do-$fixedFleet*[decimal]0.25
    [decimal]$profitLog=$salesLog-$purchased-70*$infl*([decimal]0.42+[decimal]0.58*$loads/750)-41*$infl*([decimal]0.55+[decimal]0.45*$loads/750)-$dl
    [decimal]$sbc=12*$infl
    [decimal]$profitOther=$salesOther-(84+[decimal]0.002*($seats+$spotSeats-9100))*$infl+$corporateReduction-$facilityFees-7*$infl-$sbc
    return @{Sales=$sales;Ebit=$profitD+$profitO+$profitLog+$profitOther;DA=$da;Amort=$acqAmort;WC=$wc;Trucks=$seats+$spotSeats;Pledge=$pledged;PledgeFees=$facilityFees;SBC=$sbc;MetalIndex=$tractorPrice}
}
function Recompute($case,[decimal]$rate,[string]$sensitivity,[bool]$old){
    if($case -eq 'E'){
        [decimal]$proceeds=30+[decimal]535.007*[decimal]0.82+$sepEquipment*[decimal]0.47+65+36
        [decimal]$priority=$openingDebt+$facility+129+253+100+70+65+$claim
        [decimal]$raw=($proceeds-$priority)/(1+$rate)/$shares
        return @{Raw=$raw;Value=[math]::Max([decimal]0,$raw);Proceeds=$proceeds;Priority=$priority}
    }
    [bool]$correctAmort=!($old -or $SkipAmortForecast)
    [decimal]$lastWC=$sepWC+$q4Pre*$q4WC
    [decimal]$fleet=$sepEquipment+$q4Pre*($q4Capex-$q4DA)
    [decimal]$other=$sepOther
    if(!$old){$fleet+=$q4Amort*$q4Pre; $other-=$q4Amort*$q4Pre}
    [decimal]$debt=$openingDebt
    [decimal]$equity=$fleet+$lastWC+$other-$debt
    [decimal]$priorSeats=8830
    [decimal]$discountFactor=1
    [decimal]$infl=1
    [decimal]$federalCredit=3
    [decimal]$stateCredit=.25
    [decimal]$nol=0
    [decimal]$pv=0
    $rows=@()
    $freeze=@{}
    for($i=0;$i -lt 10;$i++){
        $year=Build-Operations $case $i $infl $correctAmort
        [decimal]$deltaSeats=$year.Trucks-$priorSeats
        [decimal]$runningSpend=$year.Trucks*[decimal]31.5*$year.MetalIndex/1000+25*$infl
        if($i -in 6,7){$runningSpend*=[decimal]0.93}
        [decimal]$newUnitCash=if($deltaSeats -ge 0){.160}else{.085}
        if($i -eq 9 -and $case -in 'C','D' -and $deltaSeats -gt 0){$newUnitCash*=[decimal]0.6}
        [decimal]$capex=$runningSpend+$deltaSeats*$newUnitCash*$infl
        [decimal]$otherSpend=2*$infl
        if($case -eq 'B'){$otherSpend+=[math]::Max([decimal]0,$deltaSeats)*[decimal]0.010}
        if($case -eq 'D' -and $i -ge 3){$otherSpend+=3*$infl}
        if($i -ge 8){$otherSpend/=2}
        if($i -eq 0){
            $year.Sales=$year.Sales*$nextYear+[decimal]970*$q4Post
            $year.Ebit=$year.Ebit*$nextYear+$q4EBIT*$q4Post
            $year.DA=$year.DA*$nextYear+$q4DA*$q4Post
            $year.Amort=$year.Amort*$nextYear+$q4Amort*$q4Post
            $year.WC=$year.WC*$nextYear+($lastWC+$q4WC*$q4Post)*(1-$nextYear)
            $capex=$capex*$nextYear+$q4Capex*$q4Post
        }
        if($i -eq 5){
            $freeze=@{Ebit=$year.Ebit/$year.Sales;DA=$year.DA/$year.Sales;WC=$year.WC/$year.Sales;Capex=$capex/$year.Sales}
        }
        if($i -gt 5 -and $sensitivity -eq 'freeze'){
            foreach($key in 'Ebit','DA','WC'){$year[$key]=$freeze[$key]*$year.Sales}
            $capex=$freeze.Capex*$year.Sales
        }
        [decimal]$interest=$debt*$debtRate
        [decimal]$pretax=$year.Ebit-$interest
        [decimal]$positive=[math]::Max([decimal]0,$pretax)
        [decimal]$used=[math]::Min($nol,[decimal]0.8*$positive)
        $nol+=[math]::Max([decimal]0,-$pretax)-$used
        [decimal]$tax=$positive*$taxRate-$used*[decimal]0.21
        [decimal]$fedUse=[math]::Min($federalCredit,[math]::Min([decimal]0.6,[math]::Max([decimal]0,$tax)))
        $federalCredit-=$fedUse
        $tax-=$fedUse
        [decimal]$stateUse=[math]::Min($stateCredit,[math]::Min([decimal]0.05,[math]::Max([decimal]0,$tax)))
        $stateCredit-=$stateUse
        $tax-=$stateUse
        [decimal]$ni=$pretax-$tax
        [decimal]$investment=$capex-$year.DA+$year.WC-$lastWC+$otherSpend
        [decimal]$borrow=if($sensitivity -eq 'cash'){0}else{$L*$investment}
        if($case -in 'C','D' -and $i -in 6,7){
            [decimal]$troughIndex=if($i -eq 6){$infl*[decimal]1.022}else{$infl}
            $trough=Build-Operations $case 7 $troughIndex $correctAmort
            if($sensitivity -eq 'freeze'){
                $trough.Ebit=$trough.Sales*$freeze.Ebit
                $trough.DA=$trough.Sales*$freeze.DA
            }
            [decimal]$limit=[math]::Max([decimal]0,[decimal]3.5*($trough.Ebit+$trough.DA+$trough.SBC+$trough.PledgeFees)+$workingCash-$trough.Pledge)
            $borrow=[math]::Min($borrow,$limit-$debt)
        }
        [decimal]$normalOwner=$ni-$investment+$borrow
        [decimal]$flow=$normalOwner-$(if($i -eq 0){$claim}else{0})
        $discountFactor/=1+$rate
        $pv+=$flow*$discountFactor
        [decimal]$amort=if($old){0}else{$year.Amort}
        $fleet+=$capex-$year.DA+$amort
        $other+=$otherSpend-$amort
        $lastWC=$year.WC
        $equity+=$ni-$normalOwner
        $debt+=$borrow
        [decimal]$assets=$fleet+$other+$lastWC
        if([math]::Abs($assets-$equity-$debt) -gt [decimal]0.000000001){throw "Unbalanced: $case $i"}
        $priorSeats=$year.Trucks
        $rows+=[pscustomobject]@{P=$i+1;Sales=$year.Sales;EBIT=$year.Ebit;NI=$ni;DA=$year.DA;Capex=$capex;WC=$lastWC;OtherSpend=$otherSpend;Debt=$debt;Equity=$equity;Equipment=$fleet;OtherOperating=$other;IC=$assets;Borrow=$borrow;FCFE=$flow;Discount=$discountFactor}
        $infl*=[decimal]1.022
    }
    [decimal]$return=if($old -and $case -eq 'B'){.11}else{$rate}
    [decimal]$termEbit=$rows[-1].EBIT*(1+$g)
    [decimal]$termTaxable=$termEbit-$debt*$debtRate
    [decimal]$termNI=$termTaxable*(1-$taxRate)
    [decimal]$nopat=$termEbit*(1-$taxRate)
    [decimal]$termInvestment=$g*$nopat/$return
    [decimal]$termBorrow=if($sensitivity -eq 'cash'){0}else{$L*$termInvestment}
    [decimal]$termCF=$termNI-$termInvestment+$termBorrow
    [decimal]$terminal=$termCF/($rate-$g)
    [decimal]$tail=0
    [decimal]$tailDiscount=$discountFactor
    for($yr=11;$yr -le 30 -and $nol -gt 0 -and $termTaxable -gt 0;$yr++){
        $tailDiscount/=1+$rate
        [decimal]$use=[math]::Min($nol,[decimal]0.8*$termTaxable)
        $tail+=$use*[decimal]0.21*$tailDiscount
        $nol-=$use
        $termTaxable*=1+$g
    }
    [decimal]$raw=($pv+$terminal*$discountFactor+$tail+$excess)/$shares
    return @{Rows=$rows;R=$return;NOPAT=$nopat;TerminalNI=$termNI;TI=$termInvestment;TB=$termBorrow;TC=$termCF;TV=$terminal;TVPV=$terminal*$discountFactor;FlowPV=$pv;Shield=$tail;Raw=$raw;Value=[math]::Max([decimal]0,$raw)}
}

[decimal]$check=121
1..2 | ForEach-Object {$check/=[decimal]1.1}
if([decimal]::Round($check,12) -ne 100){throw 'Known PV failed'}
[decimal]$pTotal=0
foreach($p in $prob.Values){$pTotal+=$p}
if($pTotal -ne 1){throw 'Probability check failed'}
'INPUTS | R={0} | g={1} | shares={2} | IC={3} | L={4:F8} | WC={5} | opening debt={6:F6} | excess={7:F3}' -f $r,$g,$shares,$invested,$L,$sepWC,$openingDebt,$excess
[decimal]$sum=0
[decimal]$printed=0
foreach($case in $prob.Keys){
    $base=Recompute $case $r '' $Legacy.IsPresent
    $lo=Recompute $case ($r-[decimal]0.01) '' $Legacy.IsPresent
    $hi=Recompute $case ($r+[decimal]0.01) '' $Legacy.IsPresent
    $cashCase=Recompute $case $r 'cash' $Legacy.IsPresent
    $freezeCase=Recompute $case $r 'freeze' $Legacy.IsPresent
    'SUMMARY|{0}|{1:F2}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}' -f $case,$prob[$case],$base.Value,$base.Raw,$lo.Value,$hi.Value,$cashCase.Value,$freezeCase.Value
    $sum+=$prob[$case]*$base.Value
    $printed+=$prob[$case]*[decimal]::Round($base.Value,2)
    if($case -eq 'E'){
        'RECOVERY|{0:F6}|{1:F6}' -f $base.Proceeds,$base.Priority
        continue
    }
    'TERMINAL|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}|{11:F6}' -f $case,$base.R,$base.NOPAT,$base.TerminalNI,$base.TI,$base.TB,$base.TC,$base.TV,$base.TVPV,$base.FlowPV,$base.Shield,$base.Rows[-1].Discount
    foreach($row in $base.Rows){
        if(!$Full -and $row.P -notin 1,2,5,6,10){continue}
        'YEAR|{0}|{1}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}|{11:F6}|{12:F6}|{13:F6}|{14:F6}|{15:F6}|{16:F6}' -f $case,$row.P,$row.Sales,$row.EBIT,$row.NI,$row.DA,$row.Capex,$row.WC,$row.OtherSpend,$row.Borrow,$row.FCFE,$row.Equipment,$row.OtherOperating,$row.IC,$row.Debt,$row.Equity,$row.Discount
    }
}
'WEIGHTED|{0:F8}|{1:F8}|{2:F2}' -f $sum,$printed,[decimal]::Round($printed,2)




