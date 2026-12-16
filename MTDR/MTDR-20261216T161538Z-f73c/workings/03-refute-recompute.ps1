param([switch]$Export)
$ErrorActionPreference='Stop'
# Valuation constants and booked amounts in USD millions. Scenario paths are inputs from Model.
$date=[datetime]'2026-12-16'
$rate=[decimal]0.0484+[decimal]0.0462
$share=[decimal]123.827774
$weight=[decimal]4967.908/([decimal]4967.908+[decimal]6415.262)
$mi=[decimal]0.49
$j=[decimal]0.84
$owned=1-$mi*$j
$costL=[decimal]5.62
$supportedSbc=[decimal]32
# Closing balance proxy uses reported proceeds less reported financing repayments.
$saleLeaseback=[decimal]24.000-[decimal]0.684
$otherFinanceLeases=[decimal]2.288
$currentFinanceLeases=[decimal]1.113
$annualProntoIncentive=[decimal]10
$effectiveIncentiveTax=[decimal]0.21
$g=[decimal]0.02
$taxRate=[decimal]0.25
$roll=[decimal]0.071
$cash=[decimal]70.113
$wcOpening=[decimal]584.976+211.697+90.657+53.308+236.786-([decimal]878.503+378.406+79.564+97.561-180.994-27.804-80.386-69.242-4.470)
$otherOpening=[decimal]239.263+54.864-200.985-1205.997-180.994-27.804-63.75
$tangOpening=[decimal]12880.951+1455
$intOpening=[decimal]263.883-2.75
$aroOpening=[decimal]263.091
$debOpening=[decimal]4650
$jdebOpening=[decimal]1652
$minorOpening=[decimal]364.854
$capOpening=$cash+$wcOpening+$otherOpening+$tangOpening+$intOpening-$aroOpening
$openingCommon=$capOpening-$debOpening-$jdebOpening-$minorOpening
$legacyRates=@([decimal]0.065,[decimal]0.0625,[decimal]0.06)
$tranches=@([decimal]900,[decimal]750,[decimal]750)
$maturities=@([datetime]'2032-04-15',[datetime]'2033-04-15',[datetime]'2034-04-15')
$hedges=@(-7,-2,3,0,0,0,0,0,0,0)
$survival=@(1,0.70,0.48,0.39,0.34,0.31,0.28,0.26,0.24,0.23)
if(([decimal]121/([decimal]1.1*[decimal]1.1)) -ne 100){throw 'Decimal discount test failed'}
function Low([decimal]$x,[decimal]$y){if($x -lt $y){$x}else{$y}}
function High([decimal]$x,[decimal]$y){if($x -gt $y){$x}else{$y}}
# Well count is an operated-equivalent net completion proxy. Product paths calibrate per-well cohorts.
# Oil in thousand b/d, gas in MMcf/day, capex and property cash in USDm.
$oilA = @(0,145,120,139,155,156,155,153,150,150)
$gasA = @(0,650,576,646,700,724,742,752,757,760)
$oilPriceABC = @(0,72,37,52,63,64,64.5,65,65.1,66)
$gasPrice = @(0,3.03,1.52,2.25,2.80,2.85,2.92,2.98,3.02,3.05)
$scenarios = [ordered]@{
 A=@{ Name='Core Replacement'; Prob=[decimal]0.50; Oil=$oilA; Gas=$gasA; OPrice=$oilPriceABC
      Wells=@(115,118,67,102,123,121,119,116,107,104); MidCap=@(245,300,150,225,210,185,195,195,213,220)
      Acq=@(90,110,45,100,135,135,150,145,139,145); ThirdGas=@(440,520,477,525,550,575,600,612,620,630)
      Marketing=@(226,228,207,225,234,238,239,240,243,244); UpCost=@(1,1.01,1.06,1.05,1.04,1.05,1.07,1.08,1.09,1.09)
      Depl=@(1,1.01,1.02,1.00,1.00,1.00,1.00,1.00,1.00,1.00) }
 B=@{ Name='Repeatable Expansion'; Prob=[decimal]0.20; Oil=@(0,150,127,155,185,199,211,216,221,225)
      Gas=@(0,677,608,708,850,940,1010,1050,1085,1120); OPrice=$oilPriceABC
      Wells=@(115,125,74,118,147,157,157,155,155,154); MidCap=@(245,325,175,300,300,303,292,298,302,310)
      Acq=@(90,155,55,145,180,197,215,211,212,220); ThirdGas=@(440,540,496,590,655,715,760,798,821,835)
      Marketing=@(226,245,218,254,281,305,319,339,350,360); UpCost=@(1,1.01,1.06,1.04,1.01,1.02,1.03,1.04,1.04,1.05)
      Depl=@(1,1.01,1.03,1.03,1.02,1.03,1.04,1.04,1.04,1.05) }
 C=@{ Name='Inventory Exhaustion'; Prob=[decimal]0.15; Oil=@(0,140,111,117,121,110,99,88,82.5,82)
      Gas=@(0,630,550,592,620,599,576,550,542,540); OPrice=$oilPriceABC
      Wells=@(115,111,55,81,90,79,70,62,59,62); MidCap=@(245,240,110,143,140,130,130,125,125,128)
      Acq=@(90,88,30,67,82,72,66,60,65,68); ThirdGas=@(440,500,450,462,484,473,459,450,448,451)
      Marketing=@(226,217,194,209,212,207,203,200,201,202); UpCost=@(1,1.02,1.09,1.10,1.13,1.18,1.23,1.25,1.27,1.28)
      Depl=@(1,1.02,1.03,1.00,0.97,0.95,0.92,0.89,0.86,0.84) }
 D=@{ Name='Oil Displacement'; Prob=[decimal]0.10; Oil=@(0,141,113,124,130,121,114,109,101.5,100)
      Gas=@(0,648,574,660,730,748,758,766,772,780); OPrice=@(0,69,34,45,53,51,49,46,46.4,47)
      Wells=@(115,113,57,89,96,87,80,74,72,70); MidCap=@(245,255,120,185,179,170,159,150,149,149)
      Acq=@(90,100,32,70,95,85,82,78,76,78); ThirdGas=@(440,505,463,500,535,552,566,574,581,589)
      Marketing=@(226,226,199,224,230,234,239,240,244,247); UpCost=@(1,1.01,1.08,1.08,1.10,1.13,1.15,1.16,1.17,1.17)
      Depl=@(1,1.01,1.02,0.96,0.90,0.84,0.80,0.77,0.75,0.74) }
 E=@{ Name='Credit Restructuring'; Prob=[decimal]0.05 }
}


function Audit([string]$id,[decimal]$r,[int]$stage,[bool]$noBorrow,[bool]$hold) {
    $leaseFinance=if($stage -ge 6){($saleLeaseback+$otherFinanceLeases)}else{[decimal]0}
    $financeCurrent=if($stage -ge 6){$currentFinanceLeases}else{[decimal]0}
    $debtWeight=([decimal]4967.908+$leaseFinance)/([decimal]4967.908+$leaseFinance+[decimal]6415.262)
    $discount=[decimal]1
    if($id -eq 'E'){
        for($k=0;$k -lt 3;$k++){$discount*=1+$r}
        $assetRecovery=[decimal]300*10+115*3+80
        $jvRecovery=High 0 ([decimal]230*5.5-$jdebOpening)
        $equity=($assetRecovery+(1-$mi)*$jvRecovery-425-$debOpening-$leaseFinance)/$discount
        return [pscustomobject]@{Value=(High 0 ($equity/$share)); Raw=$equity/$share; PV=$equity; TVPV=[decimal]0}
    }
    $path=$scenarios[$id]
    $debt=$debOpening+$leaseFinance; $jDebt=$jdebOpening; $cEquity=$openingCommon; $mEquity=$minorOpening
    $nwc=$wcOpening+$financeCurrent; $mwc=[decimal]12; $aro=$aroOpening
    $tangible=$tangOpening; $intangible=$intOpening; $deferred=[decimal]1205.997
    $taxLoss=[decimal]75; $credits=[decimal]10
    $oldOil=[decimal]90; $oldGas=[decimal]390
    $vintageO=New-Object decimal[] 10; $vintageG=New-Object decimal[] 10
    $rows=New-Object System.Collections.Generic.List[object]
    $previousCap=$capOpening+$leaseFinance; $pv=[decimal]0; $prontoPv=[decimal]0
    $p1Gas=([decimal]618*15+606*350)/365
    $p1Price=([decimal]2.20*15+[decimal]2.78*350)/365
    for($i=0;$i -lt 10;$i++){
        $p=$i+1
        $start=$date.AddYears($i); $end=$date.AddYears($p)
        $actualDays=[decimal]($end-$start).Days
        $days=if($stage -ge 1){$actualDays}else{[decimal]365}
        $f=1+[decimal]0.019*$i
        $oil=if($i -eq 0){[decimal]137}else{[decimal]$path.Oil[$i]}
        $gas=if($i -eq 0){$p1Gas}else{[decimal]$path.Gas[$i]}
        $op=if($i -eq 0){([decimal]76*15+71*350)/365}else{[decimal]$path.OPrice[$i]}
        $mp=if($i -eq 0){$p1Price}else{[decimal]$gasPrice[$i]}
        $oLegacy=$oldOil; $gLegacy=$oldGas
        for($v=0;$v -lt $i;$v++){
            $oLegacy+=$vintageO[$v]*[decimal]$survival[$i-$v]
            $gLegacy+=$vintageG[$v]*[decimal]$survival[$i-$v]
        }
        $vintageO[$i]=$oil-$oLegacy; $vintageG[$i]=$gas-$gLegacy
        if($vintageO[$i] -le 0 -or $vintageG[$i] -le 0){throw "Unsupported cohort in $id/$p"}
        $oldOil*=[decimal]0.76; $oldGas*=[decimal]0.76
        $daily=$days/1000
        $boe=($oil+$gas/6)*$daily
        $or=$oil*$op*$daily
        $gr=$gas*$mp*$daily
        if($i -eq 0 -and $stage -ge 1){$gr=([decimal]618*2.20*15+[decimal]606*2.78*350)/1000}
        $field=$or+$gr
        $thirdG=[decimal]$path.ThirdGas[$i]; $thirdW=110+[decimal]0.15*$thirdG; $thirdO=14+[decimal]0.012*$thirdG
        $internalG=$gas*[decimal]0.69; $internalW=$oil*[decimal]1.66; $internalO=$oil*[decimal]0.24
        $fee=$daily*$f*([decimal]0.78*$thirdG+[decimal]1.01*$thirdW+[decimal]0.74*$thirdO)
        $internalFee=$daily*$f*[decimal]1.48*([decimal]0.78*$internalG+[decimal]1.01*$internalW+[decimal]0.74*$internalO)
        $marketing=[decimal]$path.Marketing[$i]*$mp*$daily
        $marketingCost=$marketing*[decimal]0.76
        $rev=$field+$fee+$marketing
        $loe=$boe*$costL*$f*[decimal]$path.UpCost[$i]
        $transport=($boe*[decimal]0.96+[decimal]13.5)*$f
        $productionTax=$field*[decimal]0.066+$boe*[decimal]0.77*$f
        $midCost=$f*(47+$daily*([decimal]0.32*($internalG+$thirdG)+[decimal]0.49*($internalW+$thirdW)+[decimal]0.21*($internalO+$thirdO)))
        $gna=(142+$boe*[decimal]0.095)*$f
        $sbc=if($stage -ge 5){$supportedSbc*$f}else{28*$f}
        $depl=$boe*([decimal]15.45+[decimal]0.10*$i)*[decimal]$path.Depl[$i]
        $mDda=77*$f+[decimal]0.026*($internalG+$thirdG)
        $amort=Low $intangible ([decimal]13.305)
        $dd=$depl+$mDda+$amort
        $acc=$aro*[decimal]0.045; $plug=6+[decimal]1.2*$i
        $newAro=[decimal]0.075*$path.Wells[$i]
        $dce=[decimal]$path.Wells[$i]*(11500+65*$i)*805*$f*[decimal]1.43/1000000
        $mc=[decimal]$path.MidCap[$i]; $misc=5*$f; $acres=[decimal]$path.Acq[$i]
        if($i -eq 0){
            $dce=$dce*350/365+[decimal]360*15/92
            $mc=$mc*350/365+[decimal]125*15/92
        }
        $nextMwc=(($fee+$marketing)*44-($midCost+$marketingCost)*61)/$days
        $nextWc=$nextMwc+($field*44-($loe+$transport+$productionTax+$gna)*72)/$days+$loe*[decimal]0.10+$dce*[decimal]0.014-$field*[decimal]0.064
        $up=$field-$loe-$transport-$productionTax-$internalFee-$depl-$acc
        $mid=$fee+$internalFee+$marketing-$marketingCost-$midCost-$mDda-$amort
        $ebit=$up+$mid-$gna-$sbc
        if($p -eq 8){
            $ratios=@{Dce=$dce/$rev; Mc=$mc/$rev; Misc=$misc/$rev; Md=$mDda/$rev
                Dda=$dd/$rev; Nwc=$nextWc/$rev; Mwc=$nextMwc/$rev; Ebit=$ebit/$rev}
        } elseif($hold -and $p -gt 8){
            $dce=$ratios.Dce*$rev; $mc=$ratios.Mc*$rev; $misc=$ratios.Misc*$rev
            $mDda=$ratios.Md*$rev; $dd=$ratios.Dda*$rev; $depl=$dd-$mDda-$amort
            $up=$field-$loe-$transport-$productionTax-$internalFee-$depl-$acc
            $mid=$fee+$internalFee+$marketing-$marketingCost-$midCost-$mDda-$amort
            $ebit=$ratios.Ebit*$rev; $nextWc=$ratios.Nwc*$rev; $nextMwc=$ratios.Mwc*$rev
        }
        $jEbit=($mid+$amort)*$j-$amort
        $jDda=$j*$mDda+$amort
        $jEbitda=$jEbit+$jDda
        $cap=$dce+$mc+$misc
        $other=$acres+$plug-$acc
        $wcInvestment=$nextWc-$nwc
        $net=$cap-$dd+$wcInvestment+$other
        $jNet=$j*($mc+$nextMwc-$mwc)-$jDda
        $float=[decimal]0.068; $jRate=$roll
        if($p -eq 3){$float+=[decimal]0.013; $jRate+=[decimal]0.008}
        $fixed=Low 2400 $debt
        if($stage -ge 3){
            $couponDollars=[decimal]0
            for($t=0;$t -lt 3;$t++){
                $couponDays=Low $actualDays (High 0 ([decimal]($maturities[$t]-$start).Days))
                $couponDollars+=$tranches[$t]*($couponDays*$legacyRates[$t]+($actualDays-$couponDays)*$roll)/$actualDays
            }
            $pInt=$fixed*$couponDollars/2400+($debt-$fixed)*$float
        } else {
            $q=if($p -le 5){[decimal]0}elseif($p -eq 6){[decimal]0.375}elseif($p -eq 7){[decimal]0.6875}else{[decimal]1}
            $pInt=$fixed*([decimal]0.06265625*(1-$q)+$roll*$q)+($debt-$fixed)*$float
        }
        $jInt=$jDebt*$jRate
        $nci=($jEbit-$jInt)*$mi
        $pre=$ebit-$pInt-$jInt-$nci+[decimal]$hedges[$i]
        $bookTax=(High 0 $pre)*$taxRate
        $timing=if($stage -ge 2){
            $dce*[decimal]0.82+$mc*[decimal]0.68*$owned-[decimal]0.76*($depl+$owned*$mDda)
        }else{
            $dce*[decimal]0.82+$mc*[decimal]0.68-[decimal]0.76*($depl+$j*$mDda)
        }
        $taxable=$pre-$timing
        $income=High 0 $taxable
        $used=Low $taxLoss ($income*[decimal]0.8)
        $taxLoss=$taxLoss-$used+(High 0 (-$taxable))
        $beforeCredit=High 0 ($income*$taxRate-$used*[decimal]0.21)
        $creditUsed=Low $beforeCredit $credits
        $credits-=$creditUsed
        $cashTax=$beforeCredit-$creditUsed
        $ni=$pre-$cashTax; $bookNi=$pre-$bookTax

        $pEbitda=$ebit-$jEbit+$dd-$jDda+$sbc+$acc+[decimal]$hedges[$i]
        $pLimit=High 0 (Low ($pEbitda*[decimal]3.5+[decimal]11.756) ([decimal]2400+2750-53.1))
        $jLimit=High 0 (Low ($jEbitda*5) ($jEbitda/($jRate*[decimal]2.5)))
        $pBorrow=$debtWeight*($net-$jNet); $jBorrow=$debtWeight*$jNet
        if($noBorrow){$pBorrow=Low 0 $pBorrow; $jBorrow=Low 0 $jBorrow}
        $pBorrow=High (-$debt) (Low $pBorrow ($pLimit-$debt))
        $jBorrow=High (-$jDebt) (Low $jBorrow ($jLimit-$jDebt))
        $distributionLimit=High 0 (Low ($jEbitda*[decimal]4.5) ([decimal]850+1400-22.9-140))
        $blocked=High 0 ($jDebt+$jBorrow-$distributionLimit)
        $availableJvCash=High 0 ($jEbit-$jInt-$jNet+$jBorrow)
        $jBorrow-=Low $blocked $availableJvCash
        $commonNet=$net-$mi*$jNet
        $commonBorrow=$pBorrow+(1-$mi)*$jBorrow
        $pronto=if($stage -ge 7 -and $p -le 2){$annualProntoIncentive*(1-$effectiveIncentiveTax)}else{[decimal]0}
        $flow=$ni-$commonNet+$commonBorrow
        $mFlow=$nci-$mi*($jNet-$jBorrow)
        $debt+=$pBorrow; $jDebt+=$jBorrow
        $cEquity+=$bookNi-$flow; $mEquity+=$nci-$mFlow
        $tangible+=$cap+$acres+$newAro-$dd+$amort
        $intangible-=$amort
        $aro+=$acc+$newAro-$plug
        $taxMovement=$bookTax-$cashTax
        $deferred+=$taxMovement
        $otherOp=$otherOpening+$leaseFinance-$financeCurrent+1205.997-$deferred
        $capital=$cash+$tangible+$intangible+$nextWc+$otherOp-$aro
        $residual=$capital-$debt-$jDebt-$cEquity-$mEquity
        $assetsCheck=$capital-$previousCap-$net+$taxMovement
        if([math]::Abs([decimal]$residual) -gt [decimal]0.000001 -or [math]::Abs([decimal]$assetsCheck) -gt [decimal]0.000001){
            throw "$id/$p reconciliation: $residual; $assetsCheck"
        }
        $discount*=1+$r
        $discounted=$flow/$discount
        $pv+=$discounted
        $prontoPv+=$pronto/$discount
        $rows.Add([pscustomobject]@{
            Id=$id; P=$p; End=$end.ToString('yyyy-MM-dd'); Days=$days
            Oil=$oil; Gas=$gas; OilSales=$or; GasSales=$gr; FeeSales=$fee; Marketing=$marketing; InternalFee=$internalFee
            Revenue=$rev; UpEbit=$up; MidEbit=$mid; Ebit=$ebit; Margin=$ebit/$rev
            LeaseOp=$loe; Transport=$transport; ProdTax=$productionTax; MidCost=$midCost; MarketingCost=$marketingCost
            CashGna=$gna; Sbc=$sbc; Dda=$dd; Accretion=$acc; CommonDda=$dd-$mi*$jDda
            ParentInt=$pInt; JvInt=$jInt; Nci=$nci; BookTax=$bookTax; BookCommon=$bookNi; CashTax=$cashTax; NiCommon=$ni
            Dce=$dce; MidCap=$mc; Capex=$cap; WcInv=$wcInvestment; Other=$other; NetInv=$net; CommonNetInv=$commonNet
            ParentBorrow=$pBorrow; JvBorrow=$jBorrow; CommonBorrow=$commonBorrow; ProntoIncentive=$pronto; Flow=$flow; Pv=$discounted
            Cash=$cash; Tangible=$tangible; Intang=$intangible; Wc=$nextWc; OtherOperating=$otherOp; DeferredTax=$deferred
            Aro=$aro; Invested=$capital; ParentDebt=$debt; JvDebt=$jDebt; CommonEquity=$cEquity; NciEquity=$mEquity
            BalanceResidual=$residual; JvEbit=$jEbit; ParentEbitda=$pEbitda; JvEbitda=$jEbitda; Nol=$taxLoss
        })
        $nwc=$nextWc; $mwc=$nextMwc; $previousCap=$capital
    }
    $last=$rows[9]
    $te=($last.Ebit-$mi*$last.JvEbit)*(1+$g)
    $fixed=Low 2400 $debt
    $ti=$fixed*$roll+($debt-$fixed)*[decimal]0.068+(1-$mi)*$jDebt*$roll
    $pret=$te-$ti
    $tx=if($stage -ge 4){(High 0 $pret)*$taxRate}else{$pret*$taxRate}
    $netIncome=$pret-$tx
    $nopat=$te*(1-$taxRate)
    $investment=$g/$r*$nopat
    $borrow=if($noBorrow){[decimal]0}else{$investment*$debtWeight}
    $owner=$netIncome-$investment+$borrow
    $tv=$owner/($r-$g)
    $tvpv=$tv/$discount
    $raw=($pv+$tvpv+$prontoPv)/$share
    [pscustomobject]@{Value=(High 0 $raw); Raw=$raw; PV=$pv; IncentivePv=$prontoPv; TV=$tv; TVPV=$tvpv; Rows=$rows;
        TNopat=$nopat; TInvestment=$investment; TInterest=$ti; TTax=$tx; TNi=$netIncome; TBorrow=$borrow; TFlow=$owner}
}

function Cents([decimal]$number){[decimal]::Round($number,2,[MidpointRounding]::AwayFromZero)}
$evolution=New-Object System.Collections.Generic.List[object]
$summary=New-Object System.Collections.Generic.List[object]
$compact=New-Object System.Collections.Generic.List[object]
$compare=New-Object System.Collections.Generic.List[object]
for($stage=0;$stage -le 7;$stage++){
    $weighted=[decimal]0
    foreach($id in $scenarios.Keys){
        $x=Audit $id $rate $stage $false $false
        $prob=$scenarios[$id].Prob
        $weighted+= (Cents $x.Value)*$prob
        $evolution.Add([pscustomobject]@{Stage=$stage; Id=$id; Share=(Cents $x.Value); Raw=$x.Raw})
        if($stage -eq 0 -and $id -ne 'E'){
            $past=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
            foreach($field in @('Revenue','Ebit','ParentInt','CashTax','NiCommon','CommonNetInv','CommonBorrow','Flow','Pv','Invested','CommonEquity')){
                $max=[decimal]0
                for($i=0;$i -lt 10;$i++){$max=High $max ([math]::Abs([decimal]$x.Rows[$i].$field-[decimal]$past[$i].$field))}
                if($max -gt [decimal]0.00001){throw "Original $id $field mismatch $max"}
            }
        }
        if($stage -eq 7){
            $lo=Audit $id ($rate-[decimal]0.01) 7 $false $false
            $hi=Audit $id ($rate+[decimal]0.01) 7 $false $false
            $nb=Audit $id $rate 7 $true $false
            $hf=Audit $id $rate 7 $false $true
            $summary.Add([pscustomobject]@{Id=$id; Name=$scenarios[$id].Name; Probability=$prob; Value=(Cents $x.Value);
                Raw=$x.Raw; PV=$x.PV; IncentivePv=$x.IncentivePv; TV=$x.TV; TVPV=$x.TVPV; TNopat=$x.TNopat; TInvestment=$x.TInvestment;
                TInterest=$x.TInterest; TTax=$x.TTax; TNi=$x.TNi; TBorrow=$x.TBorrow; TFlow=$x.TFlow;
                Low=(Cents $lo.Value); High=(Cents $hi.Value); NoBorrow=(Cents $nb.Value); Hold=(Cents $hf.Value)})
            if($id -ne 'E'){
                if($Export){$x.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") -NoTypeInformation}
                foreach($row in $x.Rows){
                    $compact.Add([pscustomobject]@{Id=$id; P=$row.P; Revenue=[decimal]::Round($row.Revenue,1); EBIT=[decimal]::Round($row.Ebit,1)
                        Interest=[decimal]::Round(($row.ParentInt+$row.JvInt),1); BookNI=[decimal]::Round($row.BookCommon,1)
                        CashTax=[decimal]::Round($row.CashTax,1); NetInv=[decimal]::Round($row.CommonNetInv,1);
                        Borrow=[decimal]::Round($row.CommonBorrow,1); Flow=[decimal]::Round($row.Flow,1); PV=[decimal]::Round($row.Pv,1);
                        Capital=[decimal]::Round($row.Invested,1); Debt=[decimal]::Round(($row.ParentDebt+$row.JvDebt),1);
                        Equity=[decimal]::Round(($row.CommonEquity+$row.NciEquity),1)})
                }
                foreach($i in 0,1,4,7,8,9){
                    $row=$x.Rows[$i]
                    $compare.Add([pscustomobject]@{Id=$id; P=$row.P; Revenue=$row.Revenue; BookNi=$row.BookCommon; CashNi=$row.NiCommon;
                        Margin=$row.Margin; CapexRatio=$row.Capex/$row.Revenue; DdaRatio=$row.Dda/$row.Revenue; WcRatio=$row.Wc/$row.Revenue;
                        UpEbit=$row.UpEbit; MidEbit=$row.MidEbit; ParentDebt=$row.ParentDebt; JvDebt=$row.JvDebt})
                }
            }
        }
    }
    'Stage {0}: weighted from reported per-share cents {1:F4}, printed {2:F2}' -f $stage,$weighted,(Cents $weighted)
}
$leaseTotal=$saleLeaseback+$otherFinanceLeases
'Final financing overlay {0:F3}, opening capital {1:F3}, opening debt {2:F3}, L {3:P6}' -f $leaseTotal,($capOpening+$leaseTotal),($debOpening+$jdebOpening+$leaseTotal),(([decimal]4967.908+$leaseTotal)/([decimal]4967.908+$leaseTotal+[decimal]6415.262))
'Original opening cap {0:F3}, common equity {1:F3}, NWC {2:F3}, L {3:P6}, discount {4:P4}' -f $capOpening,$openingCommon,$wcOpening,$weight,$rate
$summary | Format-Table Id,Value,Low,High,NoBorrow,Hold,Raw,PV,TVPV -AutoSize
$evolution | Format-Table Stage,Id,Share,Raw -AutoSize
if($Export){
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $evolution | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
    $compact | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $compare | Export-Csv (Join-Path $PSScriptRoot '03-refute-diagnostics.csv') -NoTypeInformation
}





