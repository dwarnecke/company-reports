param([switch]$Export)
$ErrorActionPreference = 'Stop'
[decimal]$r = [decimal]0.0484 + [decimal]0.0462
[decimal]$g = 0.02
[decimal]$units = 173.1
[decimal]$x = 0.448
[decimal]$p = 0.33
[decimal]$oldNotes = 58.750
[decimal]$newNotes = 180
[decimal]$externalFace = 348.5
[decimal]$repo = 112.5
[decimal]$exarExternal = $externalFace + [decimal]50 - [decimal]3.1
[decimal]$exarAffiliate = [decimal]845.291 - [decimal]30
[decimal]$parentAffiliate = [decimal]295.995 - [decimal]13.692
[decimal]$parentOperatingCash = 25
[decimal]$parentCash = [decimal]312.332-[decimal]198.400-[decimal]0.943+[decimal]13.692-$oldNotes*(1+[decimal]0.0175/2)-$parentOperatingCash
$noteIssued=[datetime]'2026-09-15'
$cutoff=[datetime]'2026-12-16'
[decimal]$openingCoupon=$newNotes*[decimal]0.04*($cutoff-$noteIssued).Days/365
[decimal]$exarWorking = [decimal]398.514-[decimal]59.505
[decimal]$parentWorking = [decimal]57.461+[decimal]0.748-[decimal]60.002-[decimal]6.196
[decimal]$fixedOpening = $x*[decimal]1374.536+([decimal]532.049-[decimal]0.944-[decimal]50.988)+([decimal]0.670+[decimal]1.400)
[decimal]$operatingCash = $x*[decimal]32.937+$parentOperatingCash
[decimal]$localCash = $x*([decimal]154.124-$repo+[decimal]50-[decimal]3.1)
[decimal]$invested = $fixedOpening+$x*$exarWorking+$parentWorking+$operatingCash
[decimal]$lever = ($newNotes+[decimal]258.750+$x*($externalFace-$repo))/$invested
[decimal]$exarLoanOpen = $x*($exarExternal-$repo)
[decimal]$loanClaim = 8.674
[decimal]$shipped = [decimal]9.6*15/92+[decimal]39.6*350/365
[decimal]$price1 = ([decimal]9.6*15/92*[decimal]12.75+[decimal]39.6*350/365*[decimal]12.4)/$shipped
[decimal[]]$affiliateMaturities = .10,.16,.09,.04,.09,.11,.12,.10,.19,0
$plan = [ordered]@{
 A=@{n='Marginal Builds'; w=.45; x=@($shipped,44,49,52,62,70,77,79,80,80); p=@(0,0,0,0,0,0,12,30,44,45); xd=@(120,125,105,75,160,205,210,150,0,0); pd=@(0,25,40,110,220,320,325,200,60,0); price=@($price1,40,18,8,13,15,13,12,14.8,15)}
 B=@{n='Abundant Supply'; w=.25; x=@($shipped,40,42,43,46,48,49,49,49,49); p=@(0)*10; xd=@(60,80,40,30,20,0,0,0,0,0); pd=@(0)*10; price=@($price1,35,14,7,9,10,9.3,9.4,9.8,10)}
 C=@{n='Scarce Capacity'; w=.15; x=@($shipped,48,57,68,78,82,83,83,83,83); p=@(0,0,0,0,22,40,53,78,123,125); xd=@(160,200,160,170,170,160,130,0,0,0); pd=@(80,200,300,490,500,550,540,620,520,0); price=@($price1,50,23,10,18,21,19,18,20.7,21)}
 D=@{n='Water Curtailment'; w=.07; x=@($shipped,25,25,25,25,25,25,25,25,25); p=@(0,0,0,0,0,0,0,12,39,40); xd=@(60,20,0,0,0,0,0,0,0,0); pd=@(0,0,20,50,120,280,350,300,180,0); price=@($price1,40,18,8,13,15,13,12,14.8,15)}
 E=@{n='Partner Deadlock'; w=.05; x=@($shipped,39,39,39,39,39,39,39,39,39); p=@(0)*10; xd=@(30,0,0,0,0,0,0,0,0,0); pd=@(0)*10; price=@($price1,40,18,8,13,15,13,12,14.8,15)}
 F=@{n='Creditor Restructuring'; w=.03}
 G=@{n='Technology Denial'; w=.05; x=@($shipped,39,39,40,40,42,45,48,49,49); p=@(0,0,0,0,0,0,0,12,39,40); xd=@(30,0,0,0,40,80,60,40,20,0); pd=@(0,0,20,50,120,280,350,300,180,0); price=@($price1,40,18,8,13,15,13,12,14.8,15)}
}
function Power-D([decimal]$a,[int]$n) {
 [decimal]$f=1
 for($j=0;$j -lt $n;$j++){$f*=$a}
 $f
}
if ((Power-D 1.10 2) -ne [decimal]1.21) { throw 'Decimal check failed' }

function Cash-Tax([decimal]$profit,[decimal]$rate,$loss,[int]$year) {
 if($profit -lt 0) {$loss[$year]=-$profit; return [decimal]0}
 for($j=[math]::Max(1,$year-5);$j -lt $year;$j++) {
   [decimal]$offset=[math]::Min($profit,$loss[$j])
   $profit-=$offset
   $loss[$j]-=$offset
 }
 $profit*$rate
}

function Value-Case([string]$id,[int]$step,[decimal]$rate=$r,[bool]$without=$false,[bool]$hold=$false) {
 $case=$plan[$id]
 if ($id -eq 'F') {
   [decimal]$cash=(560-$exarExternal-55)*$parentAffiliate/$exarAffiliate+75+35-180-10
   [decimal]$raw=$cash/(Power-D (1+$rate) 2)/$units
   return [pscustomobject]@{id=$id; name=$case.n; prob=[decimal]$case.w; value=[math]::Max([decimal]0,$raw); raw=$raw; rows=@()}
 }
 [decimal]$return = if($id -eq 'D' -or $step -ge 3){$rate}else{.12}
 [decimal]$growthTax=if($id -in 'B','G'){.35}else{.25}
 [decimal]$devShare=1
 if($step -ge 2) {
   if($id -eq 'C'){$devShare=([decimal]3800-85)/3800}
   if($id -in 'A','D','G'){$devShare=([decimal]1300-47)/1300}
 }
 [decimal]$project=$exarLoanOpen
 [decimal]$parent=$newNotes
 [decimal]$working=$x*$exarWorking+$parentWorking
 [decimal]$fixed=$fixedOpening
 [decimal]$claim=$loanClaim
 [decimal]$paidAffiliate=0
 [decimal]$exDevPrior=0
 [decimal]$ppgDevPrior=0
 [decimal]$totalPV=0
 [decimal]$equity=$fixed+$working+$operatingCash+$localCash+$claim-$project-$parent-($x*$exarAffiliate-$parentAffiliate)
 $legacyLoss=[decimal[]]::new(11)
 $growthLoss=[decimal[]]::new(11)
 $ppgLoss=[decimal[]]::new(11)
 $rows = [System.Collections.Generic.List[object]]::new()
 for($t=1;$t -le 10;$t++){
   $i=$t-1
   [decimal]$infl=Power-D 1.02 $i
   [decimal]$siteInfl=Power-D 1.015 $i
   [decimal]$q=[decimal]$case.x[$i]
   [decimal]$z=[decimal]$case.p[$i]
   [decimal]$legacy=[math]::Min([decimal]40,$q)
   [decimal]$extra=$q-$legacy
   [decimal]$price=$case.price[$i]
   [decimal]$lr=$legacy*$price
   [decimal]$er=$extra*$price
   [decimal]$pr=$z*$price
   [decimal]$sales=$x*($lr+$er)+$p*$pr
   [decimal]$exDev=$case.xd[$i]
   [decimal]$pgDev=[decimal]$case.pd[$i]*$devShare
   [decimal]$legacycash=([decimal]4.25*$legacy+62)*$siteInfl
   [decimal]$extracash=([decimal]4.45*$extra+[math]::Min([decimal]28,[decimal]0.70*$extra))*$siteInfl
   [decimal]$pgcash=[decimal]5.45*$z*$siteInfl
   if($t -gt 1 -and $id -eq 'D'){$legacycash+=8*$siteInfl}
   if($extra -lt 15){$extracash+=[decimal]0.65*$extra*$siteInfl}
   if($z -lt 40){$pgcash+=[decimal]0.65*$z*$siteInfl}
   [decimal]$payroll=18
   [decimal]$sbc=15.5
   if($id -eq 'B'){
     [decimal]$cut=[math]::Max([decimal]0,[math]::Min([decimal]1,([decimal]$t-2)/4))
     $legacycash-=([decimal]0.45*$legacy+7)*$siteInfl*$cut
     $extracash-=[decimal]0.45*$extra*$siteInfl*$cut
     $payroll-=9*$cut
     $sbc-=11*$cut
   }
   [decimal]$oldDa=52+[decimal]9*$legacy/40
   [decimal]$newDa=if($extra -gt 0){$exDevPrior/24}else{0}
   [decimal]$pgDa=0
   if($z -gt 0){
      [decimal]$live=$ppgDevPrior
      if($id -eq 'C'){$live=[math]::Min($live,[decimal]3800*$devShare*[math]::Ceiling($z/[decimal]50)/3)}
      $pgDa=$live/25
   }
   [decimal]$corrDa=[decimal]0.26*$infl
   [decimal]$da=$x*($oldDa+$newDa)+$p*$pgDa+$corrDa
   [decimal]$ebL=$lr*[decimal]0.957-$legacycash-$oldDa-[decimal]0.24*$legacy
   [decimal]$ebX=$er*[decimal]0.973-$extracash-$newDa-[decimal]0.24*$extra
   [decimal]$ebP=$pr*[decimal]0.965-$pgcash-$pgDa-[decimal]0.23*$z
   [decimal]$ebC=-($payroll+$sbc)*$infl-$corrDa
   [decimal]$exMaint=[decimal]0.65*$q*$infl
   [decimal]$pgMaint=[decimal]0.45*$z*$infl
   [decimal]$capex=$x*($exDev+$exMaint)+$p*($pgDev+$pgMaint)+[decimal]0.4*$infl
   [decimal]$other=$x*3*$infl+$p*([decimal]0.025*$z+[decimal]0.008*$pgDev)
   if($id -eq 'D' -and $t -gt 1){$other+=$x*5*$infl}
   [decimal]$exInventory=230*([decimal]0.75+[decimal]0.25*$legacy/40)+[decimal]0.85*$extra
   [decimal]$exWc=$exInventory*$siteInfl+[decimal]0.145*($lr+$er)+[decimal]0.055*$exDev+20*$infl-[decimal]0.19*($legacycash+$extracash)
   [decimal]$pgWc=[decimal]1.2*[math]::Max($z,[decimal]$case.p[[math]::Min(9,$t)])*$siteInfl+[decimal]0.12*$pr+[decimal]0.055*$pgDev-[decimal]0.12*$pgcash
   [decimal]$endWc=$x*$exWc+$p*$pgWc+$parentWorking*$infl
   if($t -eq 8){
       $freeze=@{rev=$sales; da=$da/$sales; capex=$capex/$sales; wc=$endWc/$sales; el=$ebL; ex=$ebX; ep=$ebP; ec=$ebC; lr=$lr; er=$er; pr=$pr}
   }
   if($hold -and $t -gt 8){
       $da=$freeze.da*$sales
       $capex=$freeze.capex*$sales
       $endWc=$freeze.wc*$sales
       $ebC=$freeze.ec*$sales/$freeze.rev
       if($step -ge 5){
          $ebL=$freeze.el*$sales/$freeze.rev
          $ebX=$freeze.ex*$sales/$freeze.rev
          $ebP=$freeze.ep*$sales/$freeze.rev
       }else{
          $ebL=$freeze.el*$lr/$freeze.lr
          $ebX=if($freeze.er){$freeze.ex*$er/$freeze.er}else{0}
          $ebP=if($freeze.pr){$freeze.ep*$pr/$freeze.pr}else{0}
       }
   }
   [decimal]$ebit=$x*($ebL+$ebX)+$p*$ebP+$ebC
   if($hold -and $step -ge 5 -and $t -gt 8){
     [decimal]$targetMargin=($x*($freeze.el+$freeze.ex)+$p*$freeze.ep+$freeze.ec)/$freeze.rev
     if([math]::Abs($ebit/$sales-$targetMargin) -gt [decimal]0.000000001){throw 'Frozen margin check failed'}
   }
   [decimal]$opTax=$x*([math]::Max([decimal]0,$ebL)*[decimal]0.35+[math]::Max([decimal]0,$ebX)*$growthTax)+$p*[math]::Max([decimal]0,$ebP)*[decimal]0.25
   [decimal]$nopat=$ebit-$opTax
   if($t -gt 8 -and -not $hold){
       [decimal]$renewal=[math]::Max([decimal]0,[math]::Max([decimal]0,$nopat)*$g/$return-$capex+$da-$other)
       $capex+=$renewal*($t-8)/2
   }
   [decimal]$wcUse=$endWc-$working
   [decimal]$netInvestment=$capex-$da+$wcUse+$other
   [decimal]$draw=[math]::Max(-$project,$lever*$netInvestment)
   if($without){$draw=[math]::Min([decimal]0,$draw)}
   [decimal]$payParent=0
   if($id -eq 'B' -and $t -eq 6){$payParent=140}
   [decimal]$pInt=$parent*[decimal]0.075
   if($t -le 5){$pInt=$parent*[decimal]0.04}
   if($t -eq 6){
     $pInt=$parent*([decimal]0.04*[decimal]0.75+[decimal]0.075*[decimal]0.25)
     if($step -ge 1){
       $from=[datetime]'2031-12-16'
       $due=[datetime]'2032-09-15'
       $to=[datetime]'2032-12-16'
       [decimal]$oldPart=($due-$from).Days
       [decimal]$newPart=($to-$due).Days
       $pInt=($parent*[decimal]0.04*$oldPart+($parent-$payParent)*[decimal]0.075*$newPart)/($oldPart+$newPart)
     }
   }
   [decimal]$projectInt=$project*[decimal]0.075
   [decimal]$outstanding=1-$paidAffiliate
   [decimal]$grossAffiliateInt=$exarAffiliate*$outstanding*[decimal]0.085
   [decimal]$affiliateInterest=($x*$exarAffiliate-$parentAffiliate)*$outstanding*[decimal]0.085
   [decimal]$affiliateCash=($parentAffiliate-$x*$exarAffiliate)*$affiliateMaturities[$i]
   [decimal]$claimCash=if($id -ne 'D' -and $t -ge 6){$loanClaim/5}else{0}
   [decimal]$projectLendExar=$x*($exDev+$exMaint+[decimal]0.08*($lr+$er))
   [decimal]$projectLendPpg=$p*($pgDev+$pgMaint+[decimal]0.08*$pr)
   [decimal]$pgInterest=$projectInt*$projectLendPpg/($projectLendExar+$projectLendPpg)
   [decimal]$extraInterest=($projectInt-$pgInterest)*$er/($lr+$er)
   [decimal]$oldInterest=$projectInt-$pgInterest-$extraInterest
   [decimal]$cap=[math]::Min($grossAffiliateInt,[decimal]0.30*[math]::Max([decimal]0,$ebL+$oldDa))
   [decimal]$cashTax=$x*((Cash-Tax ($ebL-$oldInterest/$x-$cap) .35 $legacyLoss $t)+(Cash-Tax ($ebX-$extraInterest/$x) $growthTax $growthLoss $t))+$p*(Cash-Tax ($ebP-$pgInterest/$p) .25 $ppgLoss $t)
   [decimal]$withholding=[math]::Max([decimal]0,$nopat)*[decimal]0.025
   [decimal]$interest=$pInt+$projectInt+$affiliateInterest
   [decimal]$ni=$ebit-$cashTax-$withholding-$interest
   [decimal]$netBorrow=$draw-$payParent+$affiliateCash+$claimCash
   [decimal]$cf=$ni+$da-$capex-$wcUse-$other+$netBorrow
   [decimal]$df=Power-D (1+$rate) $t
   $totalPV+=$cf/$df
   $working=$endWc
   $fixed+=$capex+$other-$da
   $claim-=$claimCash
   $project+=$draw
   $parent-=$payParent
   $paidAffiliate+=$affiliateMaturities[$i]
   [decimal]$asset=$fixed+$working+$operatingCash+$localCash+$claim
   [decimal]$liabilities=$project+$parent+($x*$exarAffiliate-$parentAffiliate)*(1-$paidAffiliate)
   $equity+=$ni-$cf
   if([math]::Abs($asset-$liabilities-$equity) -gt [decimal]0.000000001){throw "Balance failed: $id $t"}
   $rows.Add([pscustomobject]@{Period=$t; Exar=$q; Ppg=$z; Price=$price; Revenue=$sales; EBIT=$ebit; Margin=$ebit/$sales; Tax=$cashTax+$withholding; Interest=$interest; ParentInterest=$pInt; NI=$ni; DA=$da; Capex=$capex; WCUse=$wcUse; Other=$other; Funding=$netBorrow; OwnerCash=$cf; Assets=$asset; Liabilities=$liabilities; Equity=$equity; DF=$df})
   $exDevPrior+=$exDev
   $ppgDevPrior+=$pgDev
 }
 [decimal]$termNopat=$nopat*(1+$g)
 [decimal]$termNI=$termNopat-($parent+$project)*[decimal]0.075+$project*[decimal]0.075*$opTax/[math]::Max([decimal]1,$x*($ebL+$ebX)+$p*$ebP)-$withholding*(1+$g)
 [decimal]$termInvest=$termNopat*$g/$return
 if($hold){$termInvest=($freeze.capex-$freeze.da)*$sales*(1+$g)+$g*$working+$other*(1+$g)}
 [decimal]$termDraw=$termInvest*$lever
 if($without){$termDraw=[math]::Min([decimal]0,$termDraw)}
 [decimal]$termCash=$termNI-$termInvest+$termDraw
 [decimal]$termPV=$termCash/($rate-$g)/$df
 [decimal]$closurePV=0
 if($step -ge 4){
   [decimal]$closureYear=34
   $closurePV=$x*[decimal]86.4*(Power-D 1.02 $closureYear)/(Power-D (1+$rate) $closureYear)
 }
 [decimal]$afterExercise=$termPV-$closurePV
 foreach($row in $rows){if($row.Period -gt 6){$afterExercise+=$row.OwnerCash/$row.DF}}
 [decimal]$df6=Power-D (1+$rate) 6
 [decimal]$option=0
 if($id -ne 'B'){$option=[math]::Max([decimal]0,(($afterExercise*$df6+$newNotes)*[decimal]14.4/($units+[decimal]14.4)-$newNotes)/$df6)}
 [decimal]$excess=$parentCash
 if($step -ge 1){$excess-=$openingCoupon}
 [decimal]$value=($totalPV+$termPV-$closurePV+$excess-$option)/$units
 [decimal]$probability=$case.w
 if($step -lt 6 -and $id -eq 'G'){$probability=0}
 if($step -ge 6 -and $id -eq 'A'){$probability-=[decimal]0.05}
 [pscustomobject]@{id=$id; name=$case.n; prob=$probability; value=[math]::Max([decimal]0,$value); raw=$value; rows=$rows; flow=$totalPV; closure=$closurePV; terminal=$termPV; termNI=$termNI; termNopat=$termNopat; termInvest=$termInvest; termBorrow=$termDraw; termCash=$termCash; option=$option; R=$return}
}
function Round-Cent([decimal]$v){[math]::Round($v,2,[MidpointRounding]::AwayFromZero)}
'Opening Rate={0:F6} Shares={1:F1} Cash={2:F8} Inv={3:F8} L={4:F12} Q1={5:F9} Price1={6:F9}' -f $r,$units,$parentCash,$invested,$lever,$shipped,$price1
'Opening new-note accrued coupon {0:F8}; corrected excess cash {1:F8}' -f $openingCoupon,($parentCash-$openingCoupon)
$all=@{}
foreach($step in 0..6){
 [decimal]$weight=0
 [decimal]$roundWeight=0
 [decimal]$prob=0
 foreach($id in $plan.Keys){
   $v=Value-Case $id $step
   $all["$step$id"]=$v
   $weight+=$v.prob*$v.value
   $roundWeight+=$v.prob*(Round-Cent $v.value)
   $prob+=$v.prob
 }
 if([math]::Abs(1-$prob) -gt [decimal]0.000000001){throw 'Probability check failed'}
 $outcomeLine=foreach($id in $plan.Keys){'{0}:{1:F8}' -f $id,$all["$step$id"].value}
 'Step {0}: raw {1:F9} from displayed {2:F9} | {3}' -f $step,$weight,$roundWeight,($outcomeLine -join ' ')
}
$printed=@()
foreach($id in $plan.Keys){
 $v=$all["6$id"]
 $lo=Value-Case $id 6 ($r-[decimal]0.01)
 $hi=Value-Case $id 6 ($r+[decimal]0.01)
 $nd=Value-Case $id 6 $r $true
 $fr=Value-Case $id 6 $r $false $true
 '{0}: Raw={1:F8} lower={2:F8} upper={3:F8} noDraw={4:F8} held={5:F8} FlowPV={6:F4} TerminalPV={7:F4} ClosurePV={8:F4} OptionPV={9:F4} tNOPAT={10:F4} tNI={11:F4} tInvest={12:F4} tBorrow={13:F4} tCF={14:F4} R={15:F4}' -f $id,$v.raw,$lo.value,$hi.value,$nd.value,$fr.value,$v.flow,$v.terminal,$v.closure,$v.option,$v.termNopat,$v.termNI,$v.termInvest,$v.termBorrow,$v.termCash,$v.R
 $printed+=[pscustomobject]@{name=$v.name;probability=$v.prob;fair_value=(Round-Cent $v.value)}
 if($id -eq 'F'){continue}
 if($id -ne 'G'){
  $original=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
  foreach($row in $all["0$id"].rows){
    $old=$original[$row.Period-1]
    foreach($field in 'Revenue','EBIT','Interest','DA','Capex','WCUse','Other','OwnerCash','Assets','Equity'){
       if([math]::Abs($row.$field-[decimal]$old.$field) -gt [decimal]0.00000001){throw "Independent recreation of $id P$($row.Period) failed at $field"}
    }
  }
 }
 '   Research check P5={0:F6} P10={1:F6} | P1={2:F6}/{3:F6} P2={4:F6}/{5:F6}' -f $v.rows[4].Revenue,$v.rows[9].Revenue,$v.rows[0].Revenue,$v.rows[0].NI,$v.rows[1].Revenue,$v.rows[1].NI
 if($Export){$v.rows|Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")}
}
for($i=0;$i -lt 2;$i++){
 [decimal]$rev=0; [decimal]$ni=0
 foreach($id in 'A','B','C','D','E','G'){
   $v=$all["6$id"]; $rev+=$v.prob*$v.rows[$i].Revenue; $ni+=$v.prob*$v.rows[$i].NI
 }
 'Weighted operating P{0}: Rev={1:F8} NI={2:F8} EPS={3:F8}' -f ($i+1),$rev,$ni,($ni/$units)
}
$withPpg=$plan.A
$noPpg=$withPpg.Clone()
$noPpg.p=@(0)*10
$noPpg.pd=@(0)*10
$plan.A=$noPpg
$withoutPpg=Value-Case A 6
$plan.A=$withPpg
'A PPG diagnostic: with phase {0:F6}; without phase {1:F6}; contribution {2:F6}' -f $all['6A'].value,$withoutPpg.value,($all['6A'].value-$withoutPpg.value)
$json=ConvertTo-Json -InputObject $printed -Depth 4
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne 7){throw 'JSON count failed'}
for($i=0;$i -lt $parsed.Count;$i++){
 $check=$parsed[$i]; $expected=$printed[$i]
 if($check.PSObject.Properties.Name.Count -ne 3 -or $check.name -ne $expected.name -or [decimal]$check.probability -ne $expected.probability -or [decimal]$check.fair_value -ne $expected.fair_value){throw 'JSON verification failed'}
}
[decimal]$roundedProbability=0
[decimal]$roundedValue=0
foreach($row in $printed){
 $roundedProbability+=$row.probability
 $roundedValue+=$row.probability*$row.fair_value
 if($row.probability -ge [decimal]0.10 -and $row.probability%[decimal]0.05 -ne 0){throw 'Probability granularity check failed'}
 if($row.probability%[decimal]0.01 -ne 0){throw 'Probability granularity check failed'}
}
if([math]::Abs($roundedProbability-1) -gt [decimal]0.000000001){throw 'Final probability check failed'}
'Final printed outcomes weighted value {0:F6}; to the cent {1:F2}' -f $roundedValue,(Round-Cent $roundedValue)
$json

