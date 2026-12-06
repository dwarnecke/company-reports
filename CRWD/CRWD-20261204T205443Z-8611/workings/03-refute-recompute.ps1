[CmdletBinding()]
param([ValidateRange(0,3)][int]$Stage=3,[switch]$Export)
$ErrorActionPreference='Stop'
# Import judgments and reported primitives only. No calls to the original valuation or forecast CSVs.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Inside([decimal]$v,[decimal]$lo,[decimal]$hi) {
    if ($v -lt $lo) { return $lo }
    if ($v -gt $hi) { return $hi }
    return $v
}
function Between([decimal]$low,[decimal]$high,[decimal]$f) {
    return (1-$f)*$low+$f*$high
}
function NumericTotal([decimal[]]$items) {
    [decimal]$sum=0
    foreach($item in $items) { $sum+=$item }
    return $sum
}
[decimal]$rate=[decimal]0.0508+[decimal]0.0462
[decimal]$treasuryDiscount=1
for($j=0;$j -lt 2;$j++) { $treasuryDiscount *= [decimal]1.10 }
if([decimal]121/$treasuryDiscount -ne 100) { throw 'Known discounting check failed' }
[decimal]$share=([decimal]1030596521+[decimal]26359000)/1000000000
[decimal]$crCash=5.366651
[decimal]$fundGross=0.068423
[decimal]$filedNetOpCapital=([decimal]5.953016+[decimal]0.746588)-($crCash+$fundGross-$C.StartMinCash-$C.ReservedForeignCash)
[decimal]$currentExcess=($crCash-$C.StartMinCash-$C.ReservedForeignCash)+$fundGross-[decimal]0.040878-[decimal]0.0746+[decimal]0.036
[decimal]$targetExcess=([decimal]1.195326+[decimal]2.695915)-$C.ZStartMinCash-$C.ZReservedCash
[decimal]$lev=[decimal]0.750/$filedNetOpCapital
[datetime]$valuationDate='2026-12-04'
[datetime]$closeDate='2027-10-31'
[decimal]$targetStubDays=($valuationDate.AddYears(1)-$closeDate).Days
[decimal]$daysY1=($valuationDate.AddYears(1)-$valuationDate).Days
[decimal]$sourceTtm=[decimal]4.812005+[decimal]4.439945-[decimal]3.506630
[decimal]$sourceTtmEbit=[decimal]-0.293292-[decimal]0.064588+[decimal]0.286392
[decimal]$guidanceMid=([decimal]1.6381+[decimal]1.6441)/2
[decimal]$fy27Arr=([decimal]6.7122+[decimal]6.7162)/2
[decimal]$firstSub=($guidanceMid-$C.Q4Services)*($daysY1-$targetStubDays-273)/92
# FY28 Q1-3 day count: 89+92+92. Period 1 includes 58 days of Q4 FY27 and 34 days of Q4 FY28.
[decimal]$firstSvc=$C.Q4Services*58/92
[decimal]$fy28Opening=$fy27Arr
[decimal]$p1endArr=0
[decimal]$fy28Model=0
for($k=0;$k -lt 4;$k++) {
    [decimal]$netAdds=$C.FY28NetAdds[$k]
    [decimal]$weight=1
    if($k -eq 3){$weight=34/[decimal]92; $p1endArr=$fy28Opening+$netAdds*$weight}
    [decimal]$contractRevenue=($fy28Opening+$netAdds/2)*$C.RevenueARRFactor/4
    $firstSub += $contractRevenue*$weight
    $firstSvc += [decimal]$C.FY28Services[$k]*$weight
    $fy28Opening += $netAdds
    $fy28Model += $contractRevenue+[decimal]$C.FY28Services[$k]
}
[decimal]$z0=$C.TargetYearEndFY27ARR+[decimal]$C.TargetNextQAdds[0]
[decimal]$z1=$z0+[decimal]$C.TargetNextQAdds[1]*34/92
[decimal]$targetStubRevenue=($z0+$z1)/2*$C.RevenueARRFactor*$targetStubDays/$daysY1
$rawOpeningNWC=NumericTotal @($Open.OpCash,$Open.AR,$Open.Commissions,$Open.OtherOp,(-$Open.Unearned),(-$Open.OtherOL))
$rawOpeningFixed=NumericTotal @($Open.PPE,$Open.Intang,$Open.Goodwill)
if([math]::Abs($rawOpeningNWC+$rawOpeningFixed-$filedNetOpCapital) -gt 0.000000001) { throw 'Opening sources do not balance' }

function Value-Independently($case,[decimal]$discountRate,[decimal]$funding,[bool]$hold) {
    if($case.Id -eq 'F') {
        [decimal]$residual=(NumericTotal @(0.60,0.55,0.55,0.80))-(NumericTotal @(1.15,1.60,1.05,0.40))
        [decimal]$factor=1
        1..3 | ForEach-Object {$factor *= 1+$discountRate}
        return [pscustomobject]@{Id='F';Raw=$residual/$factor/$share;PerShare=[decimal]0;Rows=@()}
    }
    [decimal]$nwcPrior=$rawOpeningNWC
    [decimal]$tang=$Open.PPE
    [decimal]$intang=$Open.Intang+$C.DreadCash+$C.DreadAwards
    [decimal]$goodwill=$Open.Goodwill
    [decimal]$face=$C.CRDebt
    [decimal]$callableCr=$C.CRDebt
    [decimal]$targetOriginal=0
    [decimal]$opEquity=$nwcPrior+$tang+$intang+$goodwill-$face
    [decimal]$taxLoss=$Inputs.NOL
    [decimal]$taxCredit=$Inputs.Credits
    [decimal]$arrCr=$C.FalconARRLatest+($fy27Arr-$C.FalconARRLatest)*34/92
    [decimal]$arrZ=$z0
    [decimal]$priorSvc=$firstSvc
    [decimal]$jointArr=0
    [decimal]$totalPv=0
    [decimal]$factor=1
    [decimal]$retainedShare=1
    if($case.Buy){$retainedShare=$Inputs.ClosingOwnership}
    [decimal]$R=$discountRate
    if($case.Moat){$R=$Inputs.MoatReturn}
    [decimal]$refi=$Inputs.RefiRate+[decimal]$case.InitialDistress*[decimal]0.013
    $seq=[System.Collections.Generic.List[object]]::new()

    for($t=1;$t -le $case.Years;$t++) {
        [decimal]$early=Inside (([decimal]$t-1)/($case.Fade-1)) 0 1
        [decimal]$late=Inside (([decimal]$t-$case.Fade)/($case.Years-$case.Fade)) 0 1
        [decimal]$fadeG=Inside (([decimal]$t-10)/10) 0 1
        [decimal]$sub=$firstSub
        [decimal]$svc=$firstSvc
        [decimal]$zRev=0
        [decimal]$cross=0
        if($t -eq 1) {
            $arrCr=$p1endArr
            if($case.Buy){$arrZ=$z1;$zRev=$targetStubRevenue} else {$arrZ=0}
        } else {
            [int]$i=[math]::Min($t-2,8)
            [decimal]$rateC=[decimal]$case.CRN[$i]+$Inputs.LegacyRetention+[decimal]$case.CRA[$i]*$Inputs.LegacyAdds-1
            [decimal]$rateZ=0
            [decimal]$oldJoint=$jointArr
            if($case.Buy) {
               $rateZ=[decimal]$case.ZN[$i]+[decimal]$case.ZA[$i]*$Inputs.TargetAdds-1
               if($t -le 10){$jointArr=[decimal]$case.Joint[$t-1]*$Inputs.IntegrationAttach}
               else {
                    [decimal]$jRate=[decimal]$case.Joint[9]/[decimal]$case.Joint[8]-1
                    $jointArr *= 1+(Between $jRate ($Inputs.G+[decimal]0.004) $fadeG)
               }
               $zRev=$arrZ*(1+(Between $rateZ ($Inputs.G+[decimal]0.004) $fadeG)/2)*[decimal]$case.ZYield
               $arrZ*=1+(Between $rateZ ($Inputs.G+[decimal]0.004) $fadeG)
               $cross=($oldJoint+$jointArr)/2
            }
            $rateC=Between $rateC ($Inputs.G+[decimal]0.004) $fadeG
            $sub=$arrCr*(1+$rateC/2)*[decimal]$case.PriceYield
            $arrCr*=1+$rateC
            $svc=$priorSvc*(1+(Between $rateC $C.ServiceGrowthLong ([decimal]0.30+$fadeG*[decimal]0.60)))
        }
        $priorSvc=$svc
        [decimal]$crRev=$sub+$svc
        [decimal]$sales=$crRev+$zRev+$cross
        [decimal]$runC=$arrCr*[decimal]$case.PriceYield+$svc
        [decimal]$runZ=$arrZ*[decimal]$case.ZYield
        [decimal]$depRev=Between 0.875 ([decimal]$case.WC+$Inputs.WCDeferredDelta) $early
        [decimal]$targetDeferred=[decimal]0.735+($depRev-[decimal]$case.WC)/2
        [decimal]$reserve=$C.ReservedForeignCash
        if($case.Buy){$reserve+=$C.ZReservedCash}
        [decimal]$owC=$runC*([decimal]0.075+[decimal]0.178+[decimal]0.215+[decimal]0.100-$depRev-[decimal]0.185)
        [decimal]$owZ=$runZ*([decimal]0.070+[decimal]0.155+[decimal]0.165+[decimal]0.076-$targetDeferred-[decimal]0.158)
        [decimal]$owJ=$jointArr*([decimal]0.060+[decimal]0.130+[decimal]0.120+[decimal]0.055-[decimal]0.740-[decimal]0.140)
        [decimal]$nwc=$owC+$owZ+$owJ+$reserve
        [decimal]$profile=[decimal]0.65*$early+[decimal]0.35*$late
        [decimal[]]$cost=@()
        for($j=0;$j -lt 9;$j++){
            $cost += [decimal]$Initial[$j]*(1-$early)*(1-$late)+[decimal]$CostsFadeStart[$case.Id][$j]*$early*(1-$late)+[decimal]$CostsEnd[$case.Id][$j]*$late
        }
        [decimal]$distress=0
        if($case.InitialDistress -and $t -in (2..5)){$distress=[decimal](@(0.014,0.032,0.025,0.012)[$t-2])}
        [decimal]$save=0
        if($case.Id -in @('A','B')){
            [decimal]$target=if($case.Id -eq 'A'){0.50}else{0.16}
            $save=$target*(Inside (([decimal]$t-1)/2) 0 1)*$Inputs.ZInteroperabilitySavings
            if($t -gt 4){$save*=$sales/$seq[3].Sales}
        }
        [decimal]$integ=0
        if($t -le $case.Integration.Count){$integ=[decimal]$case.Integration[$t-1]}
        [decimal]$legal=0
        if($t -le 3){$legal=$Inputs.Litigation*[decimal](@(0.50,0.33,0.17)[$t-1])}
        if($case.InitialDistress -and $t -in (2..4)){$legal+=[decimal]0.06}
        [decimal]$delivery=$sub*($cost[0]+$distress-$Inputs.GmDelta*$profile)+$svc*$C.ServiceCost+$zRev*($cost[1]-$Inputs.GmDelta*$profile)+$cross*[decimal]0.16-$save*[decimal]0.68
        [decimal]$sm=$sales*($cost[2]+$Inputs.SalesEfficiency*$profile)+$zRev*[decimal]0.045*(1-$early)-$save*[decimal]0.22
        [decimal]$rd=$sales*($cost[3]+$Inputs.RDDelta*$profile)+$zRev*[decimal]0.020*(1-$early)
        [decimal]$ga=$sales*$cost[4]+$integ+$legal-$save*[decimal]0.10
        [decimal]$sbc=$sales*($cost[5]+($Inputs.MatureSBC-[decimal]0.08)*$profile)+$zRev*[decimal]0.055*(1-$early)
        [decimal]$da=$sales*$cost[6]
        [decimal]$capRate=$cost[7]+$Inputs.CapexDelta*$profile+($zRev/$sales)*[decimal]0.035*(1-$early)
        [decimal]$otherRate=$cost[8]+$Inputs.BoltOnDelta*$profile
        [decimal]$other=$sales*$otherRate
        if($t -eq 1){$other+=$Inputs.FiddlerCash}
        [decimal]$op=$sales-(NumericTotal @($delivery,$sm,$rd,$ga,$sbc,$da))
        [decimal]$opMargin=$op/$sales
        if($hold -and $t -gt $case.Fade) {
            $anchor=$seq[$case.Fade-1]
            $opMargin=$anchor.OpMargin
            $op=$sales*$opMargin
            $da=$sales*$anchor.DA/$anchor.Sales
            $capRate=$anchor.Capex/$anchor.Sales
            $nwc=$anchor.NWC*$sales/$anchor.Sales
        } elseif($t -gt $case.Fade) {
            [decimal]$steadyNet=$opMargin*(1-$Inputs.TaxRate)*$Inputs.G/$R
            [decimal]$capBasis=$cost[6]+$steadyNet-(($nwc-$reserve)/$sales)*$Inputs.G/(1+$Inputs.G)-$otherRate
            if($capBasis -lt $cost[6]){$capBasis=$cost[6]}
            $capRate=Between $capRate $capBasis $late
        }
        [decimal]$cap=$sales*$capRate
        [decimal]$zPpe=0; [decimal]$zInt=0; [decimal]$zGood=0; [decimal]$buyDebt=0; [decimal]$buyWorking=0
        if($t -eq 1 -and $case.Buy){
            $zPpe=$ZOpen.PPE+[decimal]0.18
            $zInt=$ZOpen.Intang
            $zGood=$ZOpen.Goodwill
            $buyWorking=$owZ+$C.ZReservedCash
            $buyDebt=$C.ZDebt
        }
        [decimal]$deltaWC=$nwc-$nwcPrior-$buyWorking
        [decimal]$invest=$cap+$other+$deltaWC-$da
        [decimal]$debtMove=$funding*$invest
        if($debtMove -lt -($face+$buyDebt)){$debtMove=-($face+$buyDebt)}
        [decimal]$crRate=$refi
        if($t -le 2){$crRate=$C.LegacyCoupon}
        if($t -eq 3){$crRate=Between $refi $C.LegacyCoupon ([decimal]73/365)}
        [decimal]$crPortion=Inside $face 0 $C.CRDebt
        [decimal]$zPortion=0
        if($case.Buy -and $t -ge 2){$zPortion=Inside ($face-$crPortion) 0 $C.ZDebt}
        if($Stage -ge 2){
            $crPortion=$callableCr
            $zPortion=$targetOriginal
        }
        [decimal]$interest=$crPortion*$crRate+($face-$crPortion-$zPortion)*$refi
        if($case.Buy -and $t -eq 1){$interest+=$C.ZSwapNotional*$C.ZSwapRate*$targetStubDays/$daysY1}
        if($case.Buy -and $t -eq 2){
            [decimal]$daysBefore=224
            [decimal]$denom=365
            if($Stage -ge 2){$denom=($valuationDate.AddYears(2)-$valuationDate.AddYears(1)).Days}
            [decimal]$swapPrincipal=Inside $C.ZSwapNotional 0 $zPortion
            $interest+=($swapPrincipal*$C.ZSwapRate*$daysBefore+$zPortion*$refi*($denom-$daysBefore))/$denom
        }
        if($case.Buy -and $t -gt 2){$interest+=$zPortion*$refi}
        [decimal]$beyondFloor=$sales*$C.TaxFloorOnSales
        [decimal]$incomeBase=$op-$interest
        [decimal]$taxableUS=(Inside $incomeBase 0 100000)*$C.USShare*$crRev/$sales
        [decimal]$grossTax=[math]::Max($beyondFloor,$incomeBase*$Inputs.TaxRate)
        [decimal]$offset=Inside ($taxableUS*$C.NOLLimit) 0 ([math]::Min($taxLoss,($grossTax-$beyondFloor)/$C.StatFederal))
        $taxLoss-=$offset
        [decimal]$remainingGlobal=$grossTax-$beyondFloor-$offset*$C.StatFederal
        [decimal]$remainingFederal=($taxableUS-$offset)*$C.StatFederal
        [decimal]$cUsed=Inside $remainingGlobal 0 ([math]::Min($taxCredit,$C.CreditAnnualLimit))
        if($Stage -ge 1){$cUsed=[math]::Min($cUsed,$remainingFederal)}
        if($Stage -ge 3){
            # Form 3800 Part II excludes 25% of net federal income tax above $25,000.
            [decimal]$requiredTax=[decimal]0.25*[math]::Max([decimal]0,$remainingFederal-[decimal]0.000025)
            $cUsed=[math]::Min($cUsed,$remainingFederal-$requiredTax)
        }
        $taxCredit-=$cUsed
        [decimal]$taxDue=$grossTax-$offset*$C.StatFederal-$cUsed
        [decimal]$ni=$incomeBase-$taxDue
        [decimal]$owner=$ni-$invest+$debtMove
        [decimal]$sharesCf=$owner*$retainedShare
        if($t -eq 1 -and $case.Buy){
            # Compute target stub cash after its direct costs. Keep pre-close Fiddler solely with legacy holders.
            [decimal]$targetNet=$zRev*(1-($cost[1]+$cost[2]+$cost[3]+$cost[4]+$cost[5]+$cost[6]+[decimal]0.120)-$C.TaxFloorOnSales)-$C.ZSwapNotional*$C.ZSwapRate*$targetStubDays/$daysY1
            [decimal]$targetCash=$targetNet-(1-$funding)*$zRev*($cost[7]+[decimal]0.035-$cost[6]+$cost[8])
            [decimal]$fiddlerEquity=$Inputs.FiddlerCash*(1-$funding)
            [decimal]$preClose=($owner-$targetCash+$integ+$fiddlerEquity)*($daysY1-$targetStubDays)/$daysY1-$fiddlerEquity
            $sharesCf=$preClose+($owner-$preClose)*$retainedShare
        }
        $factor*=1+$discountRate
        $totalPv+=$sharesCf/$factor
        [decimal]$amort=Inside ($sales*[decimal]0.009) 0 ($intang+$zInt+[decimal]0.35*$other)
        $tang+=$zPpe+$cap-$da+$amort
        $intang+=$zInt+[decimal]0.35*$other-$amort
        $goodwill+=$zGood+[decimal]0.65*$other
        [decimal]$nextFace=$face+$buyDebt+$debtMove
        if($Stage -ge 2){
            # Protection of the original target notes ends at their maturity in period 2.
            if($t -eq 1 -and $case.Buy){$targetOriginal=$buyDebt}
            if($t -ge 2){$targetOriginal=0}
            if($debtMove -lt 0) { $callableCr=Inside ($nextFace-$targetOriginal) 0 $callableCr }
        }
        $face=$nextFace
        $opEquity+=$zPpe+$zInt+$zGood+$buyWorking-$buyDebt+$ni-$owner
        [decimal]$opIc=$nwc+$tang+$intang+$goodwill
        if([math]::Abs($opIc-$face-$opEquity) -gt [decimal]0.000000001){throw "Independent balance failure $($case.Id) P$t"}
        $seq.Add([pscustomobject]@{P=$t;Sales=$sales;Sub=$sub;Svc=$svc;Zs=$zRev;Joint=$cross;EBIT=$op;OpMargin=$opMargin;SBC=$sbc;Interest=$interest;Tax=$taxDue;Credit=$cUsed;Fed=$remainingFederal;NI=$ni;DA=$da;Capex=$cap;NWC=$nwc;WC=$deltaWC;Other=$other;DebtMove=$debtMove;Owner=$owner;Holder=$sharesCf;PV=$sharesCf/$factor;Debt=$face;OperatingEquity=$opEquity;IC=$opIc})
        $nwcPrior=$nwc
    }
    $last=$seq[$seq.Count-1]
    [decimal]$nopat=$last.EBIT*(1+$Inputs.G)*(1-$Inputs.TaxRate)
    [decimal]$termNI=$nopat-$face*$refi*(1-$Inputs.TaxRate)
    [decimal]$termInvest=$Inputs.G*$nopat/$R
    [decimal]$terminalOwner=$termNI-$termInvest+$funding*$termInvest
    [decimal]$termPv=$retainedShare*$terminalOwner/($discountRate-$Inputs.G)/$factor
    [decimal]$excess=$currentExcess*$retainedShare
    if($case.Buy){$excess+=($targetExcess+$Inputs.LegacyCashAtClose)*$retainedShare/(1+$discountRate)}
    [decimal]$perShare=($totalPv+$termPv+$excess)/$share
    return [pscustomobject]@{Id=$case.Id;Raw=$perShare;PerShare=[math]::Max([decimal]0,$perShare);Rows=$seq;PVPeriods=$totalPv;TermPv=$termPv;Excess=$excess;TermIncome=$termNI;TermNOPAT=$nopat;TermInvestment=$termInvest;TermOwner=$terminalOwner;R=$R}
}

$dir=$PSScriptRoot
'Independent inputs: TTM revenue {0:F6}; TTM EBIT {1:F6}; r={2:F4}; L={3:F9}; Class A equiv shares={4:F9}; FY28 CRWD revenue={5:F6}; P1 legacy revenue={6:F6}; ZS stub={7:F6}' -f $sourceTtm,$sourceTtmEbit,$rate,$lev,$share,$fy28Model,($firstSub+$firstSvc),$targetStubRevenue
[decimal]$prob=0
[decimal]$weight=0
$values=foreach($ca in $Cases) {
    $v=Value-Independently $ca $rate $lev $false
    $lo=Value-Independently $ca ($rate-[decimal]0.01) $lev $false
    $hi=Value-Independently $ca ($rate+[decimal]0.01) $lev $false
    $nf=Value-Independently $ca $rate 0 $false
    $hg=Value-Independently $ca $rate $lev $true
    $prob+=$ca.Probability
    $weight+=$ca.Probability*$v.PerShare
    if($Export -and $v.Rows.Count -gt 0){$v.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $dir "03-refute-audit-$Stage-$($ca.Id).csv")}
    [pscustomobject]@{ID=$ca.Id; Name=$ca.Name; P=$ca.Probability; Value=$v.PerShare; Raw=$v.Raw; Minus=$lo.PerShare; Plus=$hi.PerShare; NoBorrow=$nf.PerShare; PreFade=$hg.PerShare; PVPeriods=$v.PVPeriods; PVTerm=$v.TermPv; Excess=$v.Excess; Revenue1=($v.Rows | Select-Object -First 1).Sales; Revenue2=($v.Rows | Select-Object -Skip 1 -First 1).Sales; NI1=($v.Rows | Select-Object -First 1).NI; NI2=($v.Rows | Select-Object -Skip 1 -First 1).NI; Rev5=($v.Rows | Select-Object -Skip 4 -First 1).Sales; Rev10=($v.Rows | Select-Object -Skip 9 -First 1).Sales; TermInvest=$v.TermInvestment; TermNOPAT=$v.TermNOPAT; R=$v.R}
}
if([math]::Abs($prob-1) -gt [decimal]0.000000001){throw 'Probabilities do not total 1'}
if($Export){$values | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $dir "03-refute-stage-$Stage.csv")}
$values | Format-Table ID,@{n='Value';e={'{0:F8}' -f $_.Value}},@{n='Raw';e={'{0:F8}' -f $_.Raw}},@{n='P1 sales';e={'{0:F6}' -f $_.Revenue1}},@{n='P2 sales';e={'{0:F6}' -f $_.Revenue2}},@{n='P1 NI';e={'{0:F6}' -f $_.NI1}},@{n='P2 NI';e={'{0:F6}' -f $_.NI2}}
'Weighted raw-precision value {0:F9}' -f $weight

