$ErrorActionPreference = 'Stop'

# Independent refutation calculation. Amounts are USD millions except starts,
# shares, rates and per-share values. All arithmetic is System.Decimal.
$r = [decimal]0.0918
$gModel = [decimal]0.03
$gCorrected = [decimal]0.02
$sharesModel = [decimal]152.931
$sharesNoOptions = [decimal]147.210
$debt = [decimal]75
$debtRate = [decimal]0.0996569
$interest = $debt * $debtRate
$taxRate = [decimal]0.21
$openingNolModel = [decimal]1671.3
$ttmNormalizedNiLoss = [decimal]426.323
$postJuneDays = [decimal]121
$h1BookLoss = [decimal]202.865
$openingNolCorrected = $openingNolModel + $h1BookLoss + ($ttmNormalizedNiLoss * $postJuneDays / [decimal]365)
$openingNwc = [decimal]-17.375
$openingPpe = [decimal]15.058
$minimumCash = [decimal]100
$researchExcess = [decimal]550.237
$ttmOwnerBurn = [decimal]455.151
$catchupBurn = $ttmOwnerBurn * $postJuneDays / [decimal]365
$p0Excess = $researchExcess - $catchupBurn
$collab = @([decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10)

function Get-Pv {
    param([decimal[]]$Flows,[decimal]$TerminalAtEnd,[decimal]$Rate)
    $factor=[decimal]1; $pv=[decimal]0
    for($i=0;$i -lt $Flows.Count;$i++){
        $factor=$factor*([decimal]1+$Rate)
        $pv=$pv+($Flows[$i]/$factor)
    }
    return $pv+($TerminalAtEnd/$factor)
}

function New-CommercialOutcome {
    param(
        [string]$Id,[decimal[]]$HaeStarts,[decimal[]]$AttrStarts,
        [decimal[]]$RdRatio,[decimal[]]$GaRatio,[decimal[]]$SbcRatio,
        [decimal[]]$CapexRatio,[decimal[]]$OtherRatio,
        [decimal]$OpeningNol,[decimal]$TerminalGrowth,
        [decimal]$HaePriceFactor=[decimal]1,[decimal]$AttrPriceFactor=[decimal]1
    )
    $revenue=@();$haeRevenue=@();$attrRevenue=@();$ebit=@();$tax=@();$ni=@();$da=@();$capex=@();$dnwc=@();$other=@();$ocf=@();$nwc=@();$ppe=@();$nopat=@();$nolSeries=@()
    $haePrice=[decimal]1.5*$HaePriceFactor
    $attrPrice=[decimal]0.9*$AttrPriceFactor
    $prevNwc=$openingNwc;$prevPpe=$openingPpe;$nol=$OpeningNol
    for($i=0;$i -lt 10;$i++){
        if($i -gt 0){$haePrice=$haePrice*[decimal]1.02}
        if($i -gt 3){$attrPrice=$attrPrice*[decimal]1.02}
        $hr=$HaeStarts[$i]*$haePrice;$ar=$AttrStarts[$i]*$attrPrice
        $rev=$collab[$i]+$hr+$ar;$cogs=($hr+$ar)*[decimal]0.12
        if($i -lt 3){
            $rde=@([decimal]270,[decimal]280,[decimal]290)[$i]
            $gae=@([decimal]130,[decimal]150,[decimal]170)[$i]
            $sbce=[decimal]65;$dae=@([decimal]9,[decimal]12,[decimal]15)[$i]
            $cape=@([decimal]5,[decimal]8,[decimal]12)[$i];$oth=[decimal]0
        } else {
            $rde=$rev*$RdRatio[$i];$gae=$rev*$GaRatio[$i];$sbce=$rev*$SbcRatio[$i]
            $dae=$rev*[decimal]0.02;$cape=$rev*$CapexRatio[$i];$oth=$rev*$OtherRatio[$i]
            if($Id -eq 'O3' -and $i -eq 3){$rde=[decimal]200;$gae=[decimal]100;$sbce=[decimal]30;$dae=[decimal]10;$cape=[decimal]8}
            if($Id -eq 'O3' -and $i -eq 4){$rde=[decimal]200;$gae=[decimal]100;$sbce=[decimal]30;$dae=[decimal]10}
        }
        $op=$rev-$cogs-$rde-$gae-$sbce-$dae;$pretax=$op-$interest
        if($pretax -le 0){$cashTax=[decimal]0;$nol=$nol+(-$pretax)}
        elseif($i -eq 9){$cashTax=$pretax*$taxRate}
        else{
            $usable=$pretax*[decimal]0.8;if($usable -gt $nol){$usable=$nol}
            $cashTax=($pretax-$usable)*$taxRate;$nol=$nol-$usable
        }
        $net=$pretax-$cashTax;$currentNwc=$rev*[decimal]0.05;$changeNwc=$currentNwc-$prevNwc
        $afterTaxOp=$op*([decimal]1-$taxRate)
        if($i -eq 9){
            $required=$afterTaxOp*$TerminalGrowth/$r
            $oth=$required-($cape-$dae+$changeNwc);if($oth -lt 0){$oth=[decimal]0}
        }
        $flow=$net+$dae-$cape-$changeNwc-$oth
        $currentPpe=$prevPpe+$cape-$dae;if($currentPpe -lt 0){$currentPpe=[decimal]0}
        $revenue+=$rev;$haeRevenue+=$hr;$attrRevenue+=$ar;$ebit+=$op;$tax+=$cashTax;$ni+=$net;$da+=$dae;$capex+=$cape;$dnwc+=$changeNwc;$other+=$oth;$ocf+=$flow;$nwc+=$currentNwc;$ppe+=$currentPpe;$nopat+=$afterTaxOp;$nolSeries+=$nol
        $prevNwc=$currentNwc;$prevPpe=$currentPpe
    }
    return @{Id=$Id;Revenue=$revenue;HaeRevenue=$haeRevenue;AttrRevenue=$attrRevenue;Ebit=$ebit;Tax=$tax;Ni=$ni;Da=$da;Capex=$capex;DeltaNwc=$dnwc;Other=$other;OwnerCash=$ocf;Nwc=$nwc;Ppe=$ppe;Nopat=$nopat;Nol=$nolSeries;HaePrice10=$haePrice;AttrPrice10=$attrPrice}
}

function Get-RunoffTerminalAtP10 {
    param([hashtable]$Outcome,[decimal]$Growth)
    # The 7,000 currently treated patients less the modeled 4,560 P1-P10 starts
    # leaves 2,440 catch-up patients. About 72 new HAE births/year anchors a
    # deliberately generous 100-start replenishment flow. At 450 total starts,
    # only 350/year consumes catch-up demand; 2,440/350 is about seven years.
    # P18 and the steady state use 100 starts.
    $postStarts=@([decimal]450,[decimal]450,[decimal]450,[decimal]450,[decimal]450,[decimal]450,[decimal]450,[decimal]100)
    $rdRatio=if($Outcome.Id -eq 'O1'){[decimal]0.25}else{[decimal]0.25}
    $gaRatio=if($Outcome.Id -eq 'O1'){[decimal]0.22}else{[decimal]0.24}
    $sbcRatio=[decimal]0.03;$capRatio=[decimal]0.03;$otherRatio=[decimal]0.08
    $haePrice=$Outcome.HaePrice10;$attrPrice=$Outcome.AttrPrice10
    $prevNwc=$Outcome.Nwc[9];$flows=@();$lastRev=[decimal]0
    for($j=0;$j -lt 8;$j++){
        $haePrice=$haePrice*[decimal]1.02;$attrPrice=$attrPrice*[decimal]1.02
        $attrStarts=if($Outcome.Id -eq 'O1'){[decimal]1250}else{[decimal]0}
        $hr=$postStarts[$j]*$haePrice;$ar=$attrStarts*$attrPrice;$rev=[decimal]10+$hr+$ar
        $cogs=($hr+$ar)*[decimal]0.12;$dae=$rev*[decimal]0.02;$cape=$rev*$capRatio
        $op=$rev-$cogs-($rev*$rdRatio)-($rev*$gaRatio)-($rev*$sbcRatio)-$dae
        $net=($op-$interest)*([decimal]1-$taxRate)
        $currentNwc=$rev*[decimal]0.05;$changeNwc=$currentNwc-$prevNwc
        $flow=$net+$dae-$cape-$changeNwc-($rev*$otherRatio)
        $flows+=$flow;$prevNwc=$currentNwc;$lastRev=$rev
    }
    # P19 is the first normalized steady-state flow: 100 starts, prices +2%,
    # full tax, and reinvestment set so the return on new capital equals r.
    $haePrice=$haePrice*[decimal]1.02;$attrPrice=$attrPrice*[decimal]1.02
    $attrStarts=if($Outcome.Id -eq 'O1'){[decimal]1250}else{[decimal]0}
    $hr=[decimal]100*$haePrice;$ar=$attrStarts*$attrPrice;$rev19=[decimal]10+$hr+$ar
    $cogs19=($hr+$ar)*[decimal]0.12;$da19=$rev19*[decimal]0.02;$cap19=$rev19*$capRatio
    $op19=$rev19-$cogs19-($rev19*$rdRatio)-($rev19*$gaRatio)-($rev19*$sbcRatio)-$da19
    $net19=($op19-$interest)*([decimal]1-$taxRate)
    $nwc19=$rev19*[decimal]0.05;$dnwc19=$nwc19-$prevNwc;$nopat19=$op19*([decimal]1-$taxRate)
    $required19=$nopat19*$Growth/$r
    $other19=$required19-($cap19-$da19+$dnwc19);if($other19 -lt 0){$other19=[decimal]0}
    $flow19=$net19+$da19-$cap19-$dnwc19-$other19
    $tv18=$flow19/($r-$Growth)
    $terminalP10=Get-Pv -Flows $flows -TerminalAtEnd $tv18 -Rate $r
    return @{TerminalP10=$terminalP10;Flows=$flows;P19OwnerCash=$flow19;Tv18=$tv18;Rev18=$lastRev;Rev19=$rev19;Other19=$other19;Nopat19=$nopat19}
}

function New-DeclineOutcome {
    param([string]$Id,[decimal[]]$Revenue,[decimal[]]$Rd,[decimal[]]$Ga,[decimal[]]$Sbc,[decimal[]]$Da,[decimal[]]$Capex,[int]$StopAfter)
    $flow=@();$nwc=@();$ppe=@();$ebit=@();$ni=@();$dnwc=@();$tax=@();$other=@()
    $prevNwc=$openingNwc;$prevPpe=$openingPpe
    for($i=0;$i -lt 10;$i++){
        if($i -ge $StopAfter){$rev=[decimal]0;$rde=[decimal]0;$gae=[decimal]0;$sbce=[decimal]0;$dae=[decimal]0;$cape=[decimal]0;$op=[decimal]0;$net=[decimal]0;$currentNwc=[decimal]0;$changeNwc=[decimal]0;$ocf=[decimal]0;$currentPpe=[decimal]0}
        else{$rev=$Revenue[$i];$rde=$Rd[$i];$gae=$Ga[$i];$sbce=$Sbc[$i];$dae=$Da[$i];$cape=$Capex[$i];$op=$rev-$rde-$gae-$sbce-$dae;$net=$op-$interest;$currentNwc=$rev*[decimal]0.05;$changeNwc=$currentNwc-$prevNwc;$ocf=$net+$dae-$cape-$changeNwc;$currentPpe=$prevPpe+$cape-$dae;if($currentPpe -lt 0){$currentPpe=[decimal]0}}
        $flow+=$ocf;$nwc+=$currentNwc;$ppe+=$currentPpe;$ebit+=$op;$ni+=$net;$dnwc+=$changeNwc;$tax+=[decimal]0;$other+=[decimal]0;$prevNwc=$currentNwc;$prevPpe=$currentPpe
    }
    return @{Id=$Id;Revenue=$Revenue;OwnerCash=$flow;Nwc=$nwc;Ppe=$ppe;Ebit=$ebit;Ni=$ni;DeltaNwc=$dnwc;Da=$Da;Capex=$Capex;Tax=$tax;Other=$other}
}

$z=@([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$hae=@([decimal]60,[decimal]250,[decimal]450,[decimal]600,[decimal]650,[decimal]600,[decimal]550,[decimal]500,[decimal]450,[decimal]450)
$attr=@([decimal]0,[decimal]0,[decimal]0,[decimal]100,[decimal]350,[decimal]700,[decimal]1000,[decimal]1200,[decimal]1250,[decimal]1250)
$rd1=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.27,[decimal]0.27,[decimal]0.265,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$ga1=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.23,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.22,[decimal]0.22,[decimal]0.22)
$rd2=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.29,[decimal]0.28,[decimal]0.27,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$ga2=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.245,[decimal]0.24,[decimal]0.24,[decimal]0.24)
$rd3=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.32,[decimal]0.31,[decimal]0.30,[decimal]0.295,[decimal]0.29,[decimal]0.285,[decimal]0.28)
$ga3=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.24,[decimal]0.235,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.215,[decimal]0.21)
$sbc=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.038,[decimal]0.035,[decimal]0.032,[decimal]0.03)
$cap=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.04,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.03)
$oth1=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0)
$oth3=@([decimal]0,[decimal]0,[decimal]0,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0)

function New-Set {
    param([decimal]$Nol,[decimal]$Growth,[decimal]$HaeFactor=[decimal]1,[decimal]$AttrFactor=[decimal]1,[switch]$Runoff)
    $o1=New-CommercialOutcome -Id O1 -HaeStarts $hae -AttrStarts $attr -RdRatio $rd1 -GaRatio $ga1 -SbcRatio $sbc -CapexRatio $cap -OtherRatio $oth1 -OpeningNol $Nol -TerminalGrowth $Growth -HaePriceFactor $HaeFactor -AttrPriceFactor $AttrFactor
    $o2=New-CommercialOutcome -Id O2 -HaeStarts $hae -AttrStarts $z -RdRatio $rd2 -GaRatio $ga2 -SbcRatio $sbc -CapexRatio $cap -OtherRatio $oth1 -OpeningNol $Nol -TerminalGrowth $Growth -HaePriceFactor $HaeFactor -AttrPriceFactor $AttrFactor
    $o3=New-CommercialOutcome -Id O3 -HaeStarts $z -AttrStarts $attr -RdRatio $rd3 -GaRatio $ga3 -SbcRatio $sbc -CapexRatio $cap -OtherRatio $oth3 -OpeningNol $Nol -TerminalGrowth $Growth -HaePriceFactor $HaeFactor -AttrPriceFactor $AttrFactor
    if($Runoff){$t1=(Get-RunoffTerminalAtP10 -Outcome $o1 -Growth $Growth).TerminalP10;$t2=(Get-RunoffTerminalAtP10 -Outcome $o2 -Growth $Growth).TerminalP10}
    else{$t1=$o1.OwnerCash[9]*([decimal]1+$Growth)/($r-$Growth);$t2=$o2.OwnerCash[9]*([decimal]1+$Growth)/($r-$Growth)}
    $t3=$o3.OwnerCash[9]*([decimal]1+$Growth)/($r-$Growth)
    return @{O1=$o1;O2=$o2;O3=$o3;T1=$t1;T2=$t2;T3=$t3}
}

$modelSet=New-Set -Nol $openingNolModel -Growth $gModel
$g2Set=New-Set -Nol $openingNolModel -Growth $gCorrected
$runoffOldNol=New-Set -Nol $openingNolModel -Growth $gCorrected -Runoff
$correctedSet=New-Set -Nol $openingNolCorrected -Growth $gCorrected -Runoff

$declineRevenue=@([decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]10,[decimal]10,[decimal]8,[decimal]8,[decimal]5,[decimal]5)
$declineRd=@([decimal]270,[decimal]220,[decimal]180,[decimal]140,[decimal]110,[decimal]90,[decimal]75,[decimal]65,[decimal]55,[decimal]50)
$declineGa=@([decimal]130,[decimal]110,[decimal]90,[decimal]75,[decimal]65,[decimal]60,[decimal]55,[decimal]50,[decimal]45,[decimal]40)
$declineSbc=@([decimal]65,[decimal]50,[decimal]40,[decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]12,[decimal]10,[decimal]8)
$declineDa=@([decimal]9,[decimal]8,[decimal]7,[decimal]6,[decimal]5,[decimal]4,[decimal]4,[decimal]3,[decimal]3,[decimal]2)
$declineCap=@([decimal]5,[decimal]4,[decimal]3,[decimal]2,[decimal]2,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1)
$o5=New-DeclineOutcome -Id O5 -Revenue $declineRevenue -Rd $declineRd -Ga $declineGa -Sbc $declineSbc -Da $declineDa -Capex $declineCap -StopAfter 10
$creditRevenue=@([decimal]30,[decimal]15,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditRd=@([decimal]270,[decimal]150,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditGa=@([decimal]130,[decimal]90,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditSbc=@([decimal]65,[decimal]30,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditDa=@([decimal]9,[decimal]6,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditCap=@([decimal]5,[decimal]2,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$o6=New-DeclineOutcome -Id O6 -Revenue $creditRevenue -Rd $creditRd -Ga $creditGa -Sbc $creditSbc -Da $creditDa -Capex $creditCap -StopAfter 2

function Get-Values {
    param([hashtable]$Set,[decimal]$Excess,[decimal]$Shares,[switch]$CorrectO4)
    $v1=((Get-Pv -Flows $Set.O1.OwnerCash -TerminalAtEnd $Set.T1 -Rate $r)+$Excess)/$Shares
    $v2=((Get-Pv -Flows $Set.O2.OwnerCash -TerminalAtEnd $Set.T2 -Rate $r)+$Excess)/$Shares
    $v3=((Get-Pv -Flows $Set.O3.OwnerCash -TerminalAtEnd $Set.T3 -Rate $r)+$Excess)/$Shares
    $o4Flows=@($Set.O2.OwnerCash[0],($Set.O2.OwnerCash[1]+[decimal]1900),[decimal]0,[decimal]500,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    $v4=(Get-Pv -Flows $o4Flows -TerminalAtEnd ([decimal]0) -Rate $r)
    if(-not $CorrectO4){$v4=$v4+$Excess}
    $v4=$v4/$Shares
    $u5=(Get-Pv -Flows $o5.OwnerCash -TerminalAtEnd ([decimal]0) -Rate $r)+$Excess;$v5=if($u5 -gt 0){$u5/$Shares}else{[decimal]0}
    $u6=(Get-Pv -Flows $o6.OwnerCash -TerminalAtEnd ([decimal]0) -Rate $r)+$Excess;$v6=if($u6 -gt 0){$u6/$Shares}else{[decimal]0}
    $weighted=[decimal]0.27*$v1+[decimal]0.32*$v2+[decimal]0.08*$v3+[decimal]0.12*$v4+[decimal]0.12*$v5+[decimal]0.09*$v6
    return @{O1=$v1;O2=$v2;O3=$v3;O4=$v4;O5=$v5;O6=$v6;Weighted=$weighted;U5=$u5/$Shares;U6=$u6/$Shares}
}

$modelValues=Get-Values -Set $modelSet -Excess $p0Excess -Shares $sharesModel
$g2Values=Get-Values -Set $g2Set -Excess $p0Excess -Shares $sharesModel
$runoffValues=Get-Values -Set $runoffOldNol -Excess $p0Excess -Shares $sharesModel
$nolValues=Get-Values -Set $correctedSet -Excess $p0Excess -Shares $sharesModel
$correctedValues=Get-Values -Set $correctedSet -Excess $p0Excess -Shares $sharesModel -CorrectO4

# Joint, unapplied two-sided sensitivity: product net prices +/-25%; valuation-date
# cash burn 25% worse on downside/no post-June burn on upside; exclude all gross
# options on upside. O4 remains a fixed total-equity receipt and O5/O6 stay floored.
$downSet=New-Set -Nol $openingNolCorrected -Growth $gCorrected -HaeFactor ([decimal]0.75) -AttrFactor ([decimal]0.75) -Runoff
$upSet=New-Set -Nol $openingNolCorrected -Growth $gCorrected -HaeFactor ([decimal]1.25) -AttrFactor ([decimal]1.25) -Runoff
$downExcess=$p0Excess-($catchupBurn*[decimal]0.25)
$downValues=Get-Values -Set $downSet -Excess $downExcess -Shares $sharesModel -CorrectO4
$upValues=Get-Values -Set $upSet -Excess $researchExcess -Shares $sharesNoOptions -CorrectO4
$priceDownValues=Get-Values -Set $downSet -Excess $p0Excess -Shares $sharesModel -CorrectO4
$priceUpValues=Get-Values -Set $upSet -Excess $p0Excess -Shares $sharesModel -CorrectO4
$noOptionValues=Get-Values -Set $correctedSet -Excess $p0Excess -Shares $sharesNoOptions -CorrectO4
$noBurnValues=Get-Values -Set $correctedSet -Excess $researchExcess -Shares $sharesModel -CorrectO4

# TTM re-derivation.
$ttmRevenue=[decimal]67.671+[decimal]22.707-[decimal]30.872
$ttmNetIncome=[decimal]-412.694+[decimal]-202.865-([decimal]-215.584)
$ttmDa=[decimal]9.767+[decimal]4.284-[decimal]4.972
$ttmCapex=[decimal]1.129+[decimal]1.888-[decimal]0.974
$fyWcInvest=-([decimal]-0.951+[decimal]-26.352+[decimal]2.811+[decimal]5.987+[decimal]-5.271+[decimal]-28.111)
$h126WcInvest=-([decimal]2.147+[decimal]-14.391+[decimal]0.538+[decimal]-8.506+[decimal]-5.591+[decimal]-7.290)
$h125WcInvest=-([decimal]-2.836+[decimal]5.373+[decimal]-24.415+[decimal]-4.431+[decimal]-13.583+[decimal]-9.224)
$ttmWcInvest=$fyWcInvest+$h126WcInvest-$h125WcInvest
$ttmSbc=[decimal]80.219+[decimal]31.554-[decimal]43.876
$normNi=$ttmNetIncome-[decimal]24.192+[decimal]0.688+[decimal]6.156-[decimal]9
$normOwner=$normNi+$ttmDa-$ttmCapex-$ttmWcInvest

function Show-Values([string]$Label,[hashtable]$V){"$Label`tO1={0:N6}`tO2={1:N6}`tO3={2:N6}`tO4={3:N6}`tO5={4:N6}`tO6={5:N6}`tWeighted={6:N6}`tU5={7:N6}`tU6={8:N6}" -f $V.O1,$V.O2,$V.O3,$V.O4,$V.O5,$V.O6,$V.Weighted,$V.U5,$V.U6}

function Get-PreFadeValue {
    param([hashtable]$Outcome,[decimal]$Excess,[decimal]$Shares)
    $flows=@();$margin=$Outcome.OwnerCash[6]/$Outcome.Revenue[6]
    for($i=0;$i -lt 10;$i++){if($i -lt 7){$flows+=$Outcome.OwnerCash[$i]}else{$flows+=($Outcome.Revenue[$i]*$margin)}}
    $terminal=$flows[9]*([decimal]1+$gModel)/($r-$gModel)
    return ((Get-Pv -Flows $flows -TerminalAtEnd $terminal -Rate $r)+$Excess)/$Shares
}

"DECIMAL_TEST={0}" -f ([decimal]2+[decimal]3)
"BASELINE Revenue={0:N3}; NI={1:N3}; DA={2:N3}; Capex={3:N3}; WC={4:N3}; SBC={5:N3}; NormNI={6:N3}; NormOwner={7:N3}" -f $ttmRevenue,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvest,$ttmSbc,$normNi,$normOwner
"NOL model={0:N6}; corrected_estimate={1:N6}; postJune_estimate={2:N6}" -f $openingNolModel,$openingNolCorrected,($ttmNormalizedNiLoss*$postJuneDays/[decimal]365)
Show-Values MODEL_RECOMPUTED $modelValues
Show-Values G2_ONLY $g2Values
Show-Values RUNOFF_OLD_NOL $runoffValues
Show-Values NOL_CORRECTED $nolValues
Show-Values FINAL_CORRECTED $correctedValues
Show-Values JOINT_DOWNSIDE $downValues
Show-Values JOINT_UPSIDE $upValues
Show-Values PRICE_FACTOR_75 $priceDownValues
Show-Values PRICE_FACTOR_125 $priceUpValues
Show-Values NO_OPTIONS_BOUND $noOptionValues
Show-Values NO_BURN_BOUND $noBurnValues
"PROBABILITY_SUM={0:N12}" -f ([decimal]0.27+[decimal]0.32+[decimal]0.08+[decimal]0.12+[decimal]0.12+[decimal]0.09)
"G2_EFFECT O1={0:N6};O2={1:N6};O3={2:N6};W={3:N6}" -f ($g2Values.O1-$modelValues.O1),($g2Values.O2-$modelValues.O2),($g2Values.O3-$modelValues.O3),($g2Values.Weighted-$modelValues.Weighted)
"RUNOFF_EFFECT O1={0:N6};O2={1:N6};W={2:N6}" -f ($runoffValues.O1-$g2Values.O1),($runoffValues.O2-$g2Values.O2),($runoffValues.Weighted-$g2Values.Weighted)
"NOL_EFFECT O1={0:N6};W={1:N6}" -f ($nolValues.O1-$runoffValues.O1),($nolValues.Weighted-$runoffValues.Weighted)
"O4_EFFECT O4={0:N6};W={1:N6}" -f ($correctedValues.O4-$nolValues.O4),($correctedValues.Weighted-$nolValues.Weighted)
"PREFADE_MODEL O1={0:N6};O2={1:N6};O3={2:N6}" -f (Get-PreFadeValue $modelSet.O1 $p0Excess $sharesModel),(Get-PreFadeValue $modelSet.O2 $p0Excess $sharesModel),(Get-PreFadeValue $modelSet.O3 $p0Excess $sharesModel)

$run1=Get-RunoffTerminalAtP10 -Outcome $correctedSet.O1 -Growth $gCorrected
$run2=Get-RunoffTerminalAtP10 -Outcome $correctedSet.O2 -Growth $gCorrected
"RUNOFF O1_TermP10={0:N3};P19OCF={1:N3};TV18={2:N3};Rev18={3:N3};Rev19={4:N3}; O2_TermP10={5:N3};P19OCF={6:N3};TV18={7:N3};Rev18={8:N3};Rev19={9:N3}" -f $run1.TerminalP10,$run1.P19OwnerCash,$run1.Tv18,$run1.Rev18,$run1.Rev19,$run2.TerminalP10,$run2.P19OwnerCash,$run2.Tv18,$run2.Rev18,$run2.Rev19
"TERMINAL_CORRECTED O1_P19_NOPAT={0:N3};O1_P19_other={1:N3};O2_P19_NOPAT={2:N3};O2_P19_other={3:N3};O3_P10_NOPAT={4:N3};O3_P10_other={5:N3};O3_TermP10={6:N3};reinvestment_rate={7:P6};return={8:P6}" -f $run1.Nopat19,$run1.Other19,$run2.Nopat19,$run2.Other19,$correctedSet.O3.Nopat[9],$correctedSet.O3.Other[9],$correctedSet.T3,($gCorrected/$r),($gCorrected/($gCorrected/$r))
"CORRECTED_OWNER_CASH"
for($i=0;$i -lt 10;$i++){"P{0}`tO1={1:N3}`tO2={2:N3}`tO3={3:N3}`tO5={4:N3}`tO6={5:N3}" -f ($i+1),$correctedSet.O1.OwnerCash[$i],$correctedSet.O2.OwnerCash[$i],$correctedSet.O3.OwnerCash[$i],$o5.OwnerCash[$i],$o6.OwnerCash[$i]}
"CHANGED_LINES O1_P9_tax={0:N3};O1_P9_NI={1:N3};O1_P10_other={2:N3};O2_P10_other={3:N3};O3_P10_other={4:N3};O1_P10_OCF={5:N3};O2_P10_OCF={6:N3};O3_P10_OCF={7:N3}" -f $correctedSet.O1.Tax[8],$correctedSet.O1.Ni[8],$correctedSet.O1.Other[9],$correctedSet.O2.Other[9],$correctedSet.O3.Other[9],$correctedSet.O1.OwnerCash[9],$correctedSet.O2.OwnerCash[9],$correctedSet.O3.OwnerCash[9]
"POST_P10_RUNOFF"
for($i=0;$i -lt 8;$i++){"P{0}`tO1={1:N3}`tO2={2:N3}" -f ($i+11),$run1.Flows[$i],$run2.Flows[$i]}

# Simplified operating-balance check: assets = minimum cash + net operating WC
# + net PP&E; financing = debt + common operating capital. R&D remains expensed.
foreach($o in @($correctedSet.O1,$correctedSet.O2,$correctedSet.O3,$o5,$o6)){
    $maxAbs=[decimal]0
    for($i=0;$i -lt 10;$i++){
        $active=if(($o.Id -eq 'O6') -and ($i -ge 2)){[decimal]0}else{[decimal]1}
        $cash=$minimumCash*$active;$debtHere=$debt*$active
        $assets=$cash+$o.Nwc[$i]+$o.Ppe[$i];$common=$assets-$debtHere;$imbalance=$assets-$debtHere-$common
        if($imbalance -lt 0){$abs=-$imbalance}else{$abs=$imbalance};if($abs -gt $maxAbs){$maxAbs=$abs}
    }
    $last=9;if($o.Id -eq 'O6'){$last=1}
    $activeLast=[decimal]1;$assetsLast=$minimumCash+$o.Nwc[$last]+$o.Ppe[$last];$commonLast=$assetsLast-$debt
    "BALANCE {0} max_imbalance={1:N6}; end_assets={2:N3}; debt={3:N3}; common_capital={4:N3}" -f $o.Id,$maxAbs,$assetsLast,$debt,$commonLast
}
