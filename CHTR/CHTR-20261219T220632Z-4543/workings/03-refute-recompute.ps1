param([switch]$Reprint,[switch]$PassData)
$ErrorActionPreference='Stop'
# Use the prior script's declared inputs only. It is parsed, never invoked or sourced.
$source=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens=$null
$parserErrors=$null
$ast=[System.Management.Automation.Language.Parser]::ParseFile($source,[ref]$tokens,[ref]$parserErrors)
if ($parserErrors.Count) { throw 'Input script did not parse' }
foreach($statement in $ast.EndBlock.Statements) {
    if($statement -is [System.Management.Automation.Language.FunctionDefinitionAst]) { break }
    if($statement -is [System.Management.Automation.Language.AssignmentStatementAst]) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}
$r=[decimal]0.0498+[decimal]0.0462
$g=[decimal]0.02
$existingShares=[decimal]164.814320
$convertibleShares=[decimal]12.567840
$conversionPrice=[decimal]477.41
$callAfter=5
$callHurdle=$conversionPrice*[decimal]1.30
$corpCoupon=[decimal]0.0126
$corpPar=[decimal]0.180
$partCoupon=[decimal]0.4125
$redemptionFraction=[decimal]80/365
$fixedFranchise=[decimal]97.663
$fixedOperatingClaims=[decimal]5.209
$fixedFinanceClaims=[decimal]2.001
$equityPreferred=[decimal]5.852
$L=[decimal]108.949/[decimal]138.928
# November call's combined outlook, June standalone 2028-29 midpoint plus Cox,
# plus transition outlay and less the existing cash-grant assumptions.
$combinedCoreCapex=@([decimal]11.000,[decimal]9.250,[decimal]9.250)
$transitionCapex=@([decimal]0.132,[decimal]0.100,[decimal]0.050)
$capexRebase=@{}

function Discount([decimal]$Rate,[int]$Years) {
    $answer=[decimal]1
    for($period=0;$period -lt $Years;$period++){ $answer/=1+$Rate }
    return $answer
}
function Piece($values,[int]$n) {
    $lastIndex=0
    while($n -gt $knots[$lastIndex+1]) { $lastIndex++ }
    $from=[decimal]$values[$lastIndex]
    $to=[decimal]$values[$lastIndex+1]
    return ($from*($knots[$lastIndex+1]-$n)+$to*($n-$knots[$lastIndex]))/($knots[$lastIndex+1]-$knots[$lastIndex])
}
function Sum-Line($values) {
    $answer=[decimal]0
    foreach($amount in $values){$answer+=[decimal]$amount}
    return $answer
}
function Audit-Value([string]$id,[int]$fix,[decimal]$rate,[string]$mode) {
    $p=$cases[$id]
    $runoff=[decimal]80/92
    $cash=[decimal]0.573
    $trade=[decimal]4.396+[decimal]1.249-([decimal]14.644-[decimal]1.180-[decimal]1.455-[decimal]0.038)+$runoff*[decimal]0.12
    $plant=[decimal]62.786+$runoff*([decimal]3.15-[decimal]2.69)
    $intangible=[decimal]6.091-$runoff*[decimal]0.29
    $otherAssets=[decimal]5.707-[decimal]1.696+$runoff*[decimal]0.07
    $debt=[decimal]108.949-[decimal]2.719+([decimal]1.525-[decimal]0.950)
    $face=$debt+[decimal]1.522
    $dtl=[decimal]18.819
    $equity=$cash+$trade+$plant+$intangible+$otherAssets+$fixedFranchise-
            ($fixedOperatingClaims+$fixedFinanceClaims+$debt+$dtl+$equityPreferred)
    $priorRevenue=[decimal]49.720+(Sum-Line @($q4.Internet,$q4.Mobile,$q4.Video,$q4.Voice,$q4.SMB,$q4.Enterprise,$q4.Ads,$q4.Device,$q4.Other))
    $priorMobile=[decimal]13.22
    $series=[System.Collections.Generic.List[object]]::new()
    for($year=1;$year -le 10;$year++){
        $y=$year-1
        $dollars=[decimal]0.012
        $iu=Piece $p.I $year
        $mu=Piece $p.M $year
        $vu=Piece $p.V $year
        $su=Piece $p.S $year
        $eu=Piece $p.E $year
        $rev=@(
            $dollars*$iu*(Piece $p.IA $year)
            $dollars*$mu*(Piece $p.MA $year)
            $dollars*$vu*(Piece $p.VA $year)
            (Piece $p.Voice $year)
            $dollars*$su*(Piece $p.SA $year)
            $dollars*$eu*(Piece $p.EA $year)
            (Piece $p.Ads $year)
            (Piece $p.Device $year)
            (Piece $p.Other $year)
        )
        $revenue=Sum-Line $rev
        $commercial=$rev[4]+$rev[5]
        $relationships=$iu+$su+[decimal]1.45
        $inflate=1/(Discount ([decimal]0.0225) $y)
        $pressure=Piece $p.Pressure $year
        $extension=Piece $p.Ext $year
        $rural=Piece $p.Rural $year
        $upgrade=Piece $p.Up $year
        $footprint=[decimal]([math]::Max(0,$year-2))/8*($iu/[decimal]31.9-1)
        $sbc=[decimal]0.66*$inflate
        $cashComponents=@(
            $vu*57*$dollars/(Discount ([decimal]0.013) $y)
            (($iu*[decimal]4.20 + $mu*13*(1+$pressure*[decimal]0.34))*$dollars*$inflate +
                $rev[7]*[decimal]0.91+$commercial*[decimal]0.113+$rev[6]*[decimal]0.2+
                $rev[2]*[decimal]0.032+$rev[3]*[decimal]0.07+
                [decimal]1.696*[decimal]0.0486*$mu/[decimal]13.5)
            (([decimal]4.72+$extension*[decimal]0.10)*$inflate*(1+$footprint*[decimal]0.62)+$relationships*$dollars*[decimal]3.70*$inflate)
            (([decimal]1.15+$relationships*$dollars*[decimal]5.40)*$inflate)
            (([decimal]1.35+$relationships*$dollars*7*(1+$pressure))*$inflate)
            (([decimal]5.25*(1+$footprint*[decimal]0.66)+$commercial*[decimal]0.075)*$inflate)
            $sbc
            (-(Piece $p.Save $year))
        )
        $operating=Sum-Line $cashComponents
        $special=if($year -eq 1){[decimal]0.42}elseif($year -eq 2){[decimal]0.25}else{[decimal]0.13*$inflate}
        $grant=if($year -le 4){[decimal]0.24-[decimal]0.045*$y}else{[decimal]0.035}
        $capex=Sum-Line @(
            ($iu*[decimal]0.064+$vu*[decimal]0.014)*$inflate
            ([decimal]0.78+$iu*[decimal]0.020+$mu*[decimal]0.010)*$inflate
            $upgrade
            (([decimal]1.50+$relationships*[decimal]0.021)*$inflate+[math]::Max(0,$year-7)*[decimal]0.40)
            $rural
            $extension
            $commercial*[decimal]0.107
            (-$grant)
        )
        $driverCapex=$capex
        if(($fix -ge 4 -and $year -eq 1) -or ($fix -ge 5 -and $year -ge 2 -and $year -le 5)){
            $capex-=$capexRebase[$year]
        }
        $newCash=[decimal]0.573*$revenue/[decimal]66.2
        $wc=($revenue-$priorRevenue)*[decimal]0.035+($mu-$priorMobile)*[decimal]0.044+$newCash-$cash
        $other=[decimal]0.29/(Discount ([decimal]-0.10) $y)
        $plainDA=$plant*[decimal]0.158
        $acqDA=[decimal]$amortization[$y]
        if($year -eq 1){
            $next=[decimal]353/365
            $stub=[decimal]12/92
            $revenue=$revenue*$next+$stub*(Sum-Line @($q4.Internet,$q4.Mobile,$q4.Video,$q4.Voice,$q4.SMB,$q4.Enterprise,$q4.Ads,$q4.Device,$q4.Other))
            $operating=$operating*$next+[decimal]10.20*$stub
            $special=$special*$next+[decimal]0.23*$stub
            $capex=$capex*$next+[decimal]3.15*$stub
            $plainDA=$plainDA*$next+[decimal]2.69*$stub
            $acqDA=$acqDA*$next+[decimal]0.29*$stub
            $wc=$wc*$next+[decimal]0.12*$stub
            $other=$other*$next+[decimal]0.07*$stub
        }
        $acqDA=[math]::Min($intangible,$acqDA)
        $da=$plainDA+$acqDA
        $ebit=$revenue-$operating-$special-$da
        if($mode -eq 'Hold' -and $year -gt 3){
            $base=$series[2]
            $scale=$revenue/$base.Revenue
            $ebit=$base.Ebit*$scale
            $da=$base.DA*$scale
            $capex=$base.Capex*$scale
            $wc=$base.WC*$scale
            $acqDA=[math]::Min($intangible,$base.AcqDA*$scale)
            $plainDA=$da-$acqDA
        }
        $debtRate=Piece $p.DebtRate $year
        $interest=$face*$debtRate+$corpCoupon
        $pretax=$ebit-$interest
        $taxable=if($fix -ge 1){$pretax+$corpCoupon}else{$pretax}
        $bookTax=[math]::Max([decimal]0,$taxable*[decimal]0.235)
        $cashTax=[math]::Max([decimal]0,$bookTax-[math]::Max([decimal]0,$taxable)*[decimal]$bonusTaxDiscount[$y]-[decimal]$carryTaxBenefit[$y])
        $bookNI=$pretax-$bookTax-$partCoupon
        $cashNI=$pretax-$cashTax-$partCoupon
        $investment=$capex-$da+$wc+$other
        $unfinanced=$cashNI-$investment
        $creditEbitda=$ebit+$da+$sbc+$special
        $ceiling=[decimal]$p.DebtLimit+[decimal]0.18*[math]::Max(0,3-$year)
        if($id -eq 'C'){$ceiling+=[decimal]0.55*[math]::Max(0,$year-7)/3}
        $room=$creditEbitda*$ceiling+$cash-$face
        if($year -le 3){
            $sweep=@{A=[decimal]0.40;B=[decimal]0.62;C=[decimal]0.92}[$id]
            $borrowing=-[math]::Min([math]::Max([decimal]0,$unfinanced),[math]::Max($unfinanced*$sweep,-$room))
        }elseif($room -lt 0){
            $borrowing=-[math]::Min(-$room,[math]::Max([decimal]0,$unfinanced)*[decimal]$p.CashSweep)
        }else{
            $borrowing=[math]::Min($L*$investment,$room)
        }
        if($mode -eq 'NoBorrow'){$borrowing=[math]::Min([decimal]0,$borrowing)}
        $flow=$unfinanced+$borrowing
        $debt+=$borrowing
        $face+=$borrowing
        $plant+=$capex-$plainDA
        $intangible-=$acqDA
        $trade+=$wc-($newCash-$cash)
        $cash=$newCash
        $otherAssets+=$other
        $dtl+=$bookTax-$cashTax
        $equity+=$bookNI-$flow
        $opLiabilities=([decimal]14.644-[decimal]1.180-[decimal]1.455-[decimal]0.038)*$revenue/[decimal]66.2
        $totalAssets=$cash+$trade+$opLiabilities+$plant+$intangible+$fixedFranchise+$otherAssets
        $totalClaims=$opLiabilities+$fixedOperatingClaims+$fixedFinanceClaims+$debt+$dtl+$equityPreferred+$equity
        if([math]::Abs($totalAssets-$totalClaims) -gt [decimal]0.00000001){throw "Independently rebuilt balance sheet does not balance $id $year"}
        $series.Add([pscustomobject]@{
            P=$year; Revenue=$revenue; Cost=$revenue-$da-$ebit; DA=$da; AcqDA=$acqDA; Ebit=$ebit; Interest=$interest
            Tax=$bookTax; CashTax=$cashTax; NI=$bookNI; CashNI=$cashNI; Capex=$capex; DriverCapex=$driverCapex; Grant=$grant
            WC=$wc; Other=$other; Borrow=$borrowing; Flow=$flow
            Cash=$cash; NetTrade=$trade; Plant=$plant; Finite=$intangible; OtherAssets=$otherAssets;
            Debt=$debt; DTL=$dtl; Equity=$equity; Assets=$totalAssets; Claims=$totalClaims
        })
        $priorRevenue=$revenue
        $priorMobile=$mu
    }
    $end=$series[9]
    $termEbit=$end.Ebit*(1+$g)
    $termNopat=$termEbit*[decimal]0.765
    $R=$rate
    if($id -eq 'A' -and $fix -lt 2){$R=[decimal]0.12}
    $termInvestment=$termNopat*$g/$R
    $terminalLoans=if($mode -eq 'NoBorrow'){[decimal]0}else{$termInvestment*$L}
    $terminalPretax=$termEbit-$face*$debtRate-$corpCoupon
    $terminalTaxable=if($fix -ge 1){$terminalPretax+$corpCoupon}else{$terminalPretax}
    $terminalNI=$terminalPretax-[math]::Max([decimal]0,$terminalTaxable*[decimal]0.225)-$partCoupon
    $nominalTermFlow=$terminalNI-$termInvestment+$terminalLoans
    $corpNominal=if($fix -ge 1){$corpCoupon}else{$corpCoupon*[decimal]0.775}
    $corpOutflow11To13=($corpNominal*(Discount $rate 1))+($corpNominal*(Discount $rate 2))
    $corpFinal=if($fix -ge 1){$corpNominal*$redemptionFraction}else{$corpNominal}
    $corpOutflow11To13+=($corpFinal+$corpPar)*(Discount $rate 3)
    $terminalCommon=$nominalTermFlow/($rate-$g)+($partCoupon+$corpNominal)/($rate-$g)-$partCoupon/$rate-$corpOutflow11To13
    $postEligibilityAll=$terminalCommon*(Discount $rate (10-$callAfter))+$partCoupon/$rate*(Discount $rate (10-$callAfter))
    $preCallPV=[decimal]0
    $explicitPV=[decimal]0
    foreach($row in $series){
        $explicitPV+=$row.Flow*(Discount $rate $row.P)
        if($row.P -gt $callAfter){$postEligibilityAll+=($row.Flow+$partCoupon)*(Discount $rate ($row.P-$callAfter))}
        else{$preCallPV+=$row.Flow*(Discount $rate $row.P)}
    }
    $spotFullyConverted=$postEligibilityAll*1000/($existingShares+$convertibleShares)
    $pvTermAdjusted=$terminalCommon*(Discount $rate 10)
    $pv=$explicitPV+$pvTermAdjusted
    $allocatedExplicit=$explicitPV
    $allocatedTerminal=$pvTermAdjusted
    $exercise=$false
    $allocation=[decimal]0
    if($fix -ge 3 -and $spotFullyConverted -gt $callHurdle){
        # Scenario proxy for the holder's conversion and the issuer's subsequent call right.
        # No observed stock price enters the calculation.
        $exercise=$true
        $convertedCommon=$preCallPV+$postEligibilityAll*$existingShares/($existingShares+$convertibleShares)*(Discount $rate $callAfter)
        $allocation=$convertedCommon-$pv
        $pv=$convertedCommon
        $shareRatio=$existingShares/($existingShares+$convertibleShares)
        $allocatedExplicit=$preCallPV
        foreach($row in $series){
            if($row.P -gt $callAfter){$allocatedExplicit+=($row.Flow+$partCoupon)*$shareRatio*(Discount $rate $row.P)}
        }
        $allocatedTerminal=($pvTermAdjusted+$partCoupon/$rate*(Discount $rate 10))*$shareRatio
    }
    if([math]::Abs($pv-$allocatedExplicit-$allocatedTerminal) -gt [decimal]0.000000001){throw "Present value does not reconcile $id"}
    return [pscustomobject]@{ID=$id;V=[math]::Max([decimal]0,$pv*1000/$existingShares);Raw=$pv*1000/$existingShares;
        Schedule=$series; Explicit=$explicitPV; TermPV=$pvTermAdjusted; TermEbit=$termEbit; TermNopat=$termNopat; TI=$termInvestment;
        AllocatedExplicit=$allocatedExplicit; AllocatedTerminal=$allocatedTerminal; TermFlow=$nominalTermFlow; TermLoan=$terminalLoans
        TermNI=$terminalNI; R=$R; Spot=$spotFullyConverted; Exercised=$exercise; ClaimMove=$allocation}
}
function Get-AuditStage([int]$stage,[decimal]$discount,[string]$style) {
    $answers=[ordered]@{}
    foreach($id in @('A','B','C')){ $answers[$id]=Audit-Value $id $stage $discount $style }
    $printed=[decimal]0
    foreach($id in @('A','B','C')){$printed+=[decimal]::Round($answers[$id].V,2)*[decimal]$cases[$id].P}
    return @{ Cases=$answers; Weighted=[decimal]::Round($printed,2) }
}
if([math]::Abs([decimal]121*(Discount ([decimal]0.10) 2)-100) -gt [decimal]0.000000001){throw 'Decimal discount check failed'}
if(($cases.A.P+$cases.B.P+$cases.C.P+$defaultProbability) -ne 1){throw 'Probability audit failure'}
$oldReference=(Audit-Value B 3 $r Base).Schedule
foreach($y in 1..3){
    $original=$oldReference[$y-1]
    $capexRebase[$y]=$original.DriverCapex-($combinedCoreCapex[$y-1]+$transitionCapex[$y-1]-$original.Grant)
}
$capexRebase[4]=$capexRebase[3]*2/3
$capexRebase[5]=$capexRebase[3]/3
if($PassData){
    Get-AuditStage 5 $r Base
    return
}
$prior=$null
for($fix=0;$fix -le 5;$fix++){
    $stage=Get-AuditStage $fix $r Base
    'Stage {0}: A {1:F2} / B {2:F2} / C {3:F2} / D 0.00 / Weighted {4:F2}' -f $fix,$stage.Cases.A.V,$stage.Cases.B.V,$stage.Cases.C.V,$stage.Weighted
    if($null -ne $prior){ 'Weighted change {0:+0.00;-0.00;0.00}' -f ($stage.Weighted-$prior.Weighted) }
    $prior=$stage
}
$final=$stage
$minus=(Get-AuditStage 5 ($r-[decimal]0.01) Base).Cases
$plus=(Get-AuditStage 5 ($r+[decimal]0.01) Base).Cases
$nobr=(Get-AuditStage 5 $r NoBorrow).Cases
$hold=(Get-AuditStage 5 $r Hold).Cases
foreach($id in @('A','B','C')){
    $m=$final.Cases[$id]
    'Case {0}: P1 {1:F3}, P2 {2:F3}; P5 {3:F3}, P10 {4:F3}; explicit PV {5:F4}, terminal PV {6:F4} pre-conversion; terminal EBIT/NOPAT {7:F4}/{8:F4}; terminal R {9:P2}' -f $id,$m.Schedule[0].Revenue,$m.Schedule[1].Revenue,$m.Schedule[4].Revenue,$m.Schedule[9].Revenue,$m.Explicit,$m.TermPV,$m.TermEbit,$m.TermNopat,$m.R
    'Case {0}: terminal NI {1:F4}, investment {2:F4}, loan {3:F4}, owner flow {4:F4}; P5 fully converted {5:F2}, exercised {6}, equity-claim change {7:F4}' -f $id,$m.TermNI,$m.TI,$m.TermLoan,$m.TermFlow,$m.Spot,$m.Exercised,$m.ClaimMove
    'Case {0}: PV for original common, explicit {1:F4}, terminal {2:F4}; P10 EBIT margin {3:P3}' -f $id,$m.AllocatedExplicit,$m.AllocatedTerminal,($m.Schedule[9].Ebit/$m.Schedule[9].Revenue)
    'Sens {0}: {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $id,$minus[$id].V,$plus[$id].V,$nobr[$id].V,$hold[$id].V
    if($Reprint){
        '| P | Capex | D&A | EBIT | Interest | Tax | Cash tax | NI | Net borrowing | Original common owner cash | Net plant | Debt book | DTL | Common book equity | Assets / claims |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($p in $m.Schedule) {
            $allocated=if($m.Exercised -and $p.P -gt $callAfter){($p.Flow+$partCoupon)*$existingShares/($existingShares+$convertibleShares)}else{$p.Flow}
            $didConvert=$m.Exercised -and $p.P -gt $callAfter
            $commonBook=if($didConvert){$p.Equity+$equityPreferred}else{$p.Equity}
            $commonNI=if($didConvert){$p.NI+$partCoupon}else{$p.NI}
            '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F3} | {12:F3} | {13:F3} | {14:F3} |' -f $p.P,$p.Capex,$p.DA,$p.Ebit,$p.Interest,$p.Tax,$p.CashTax,$commonNI,$p.Borrow,$allocated,$p.Plant,$p.Debt,$p.DTL,$commonBook,$p.Assets
        }
    }
}
$d=@{ Ebitda=[decimal]17.5; Multiple=[decimal]5; Debt=[decimal]104; Costs=[decimal]2; Period=4 }
$shortfall=$d.Ebitda*$d.Multiple-$d.Debt-$d.Costs-[decimal]6.180
'D unfloored {0:F2}; floor 0.00' -f ($shortfall*(Discount $r $d.Period)*1000/$existingShares)
$finalRows=foreach($id in @('A','B','C','D')){
    if($id -eq 'D'){[ordered]@{name='Refinancing Fails';probability=$defaultProbability;fair_value=[decimal]0}}
    else{[ordered]@{name=$cases[$id].Name;probability=$cases[$id].P;fair_value=[decimal]::Round($final.Cases[$id].V,2)}}
}
$jsonItems=foreach($finalRow in $finalRows){
    '  {'+('"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f (ConvertTo-Json -InputObject $finalRow.name -Compress),$finalRow.probability,$finalRow.fair_value)+'}'
}
$encoded="[`n"+($jsonItems -join ",`n")+"`n]"
$decoded=ConvertFrom-Json -InputObject $encoded
if($decoded.Count -ne 4){throw 'JSON row count'}
$pTotal=[decimal]0
$vTotal=[decimal]0
for($i=0;$i -lt $decoded.Count;$i++){
    $row=$decoded[$i]
    if(($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'JSON keys'}
    $expected=$finalRows[$i]
    if($row.name -ne $expected.name -or [decimal]$row.probability -ne $expected.probability -or [decimal]$row.fair_value -ne $expected.fair_value){throw 'JSON cell mismatch'}
    $step=if($expected.probability -lt [decimal]0.10){[decimal]0.01}else{[decimal]0.05}
    if(($expected.probability % $step) -ne [decimal]0){throw 'Probability step failure'}
    $pTotal+=[decimal]$row.probability
    $vTotal+=[decimal]$row.probability*[decimal]$row.fair_value
}
if([math]::Abs($pTotal-1) -gt [decimal]0.000000001 -or [decimal]::Round($vTotal,2) -ne $final.Weighted){throw 'Final reconciliation failed'}
'Verified weighted per share {0:F2}; probability {1:F9}' -f $final.Weighted,$pTotal
$encoded
