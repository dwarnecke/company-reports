$ErrorActionPreference = 'Stop'

# Review-stage independent recomputation. Amounts are USD millions except
# starts, shares, rates, and per-share values. All arithmetic is Decimal.
$r = [decimal]0.0918
$g = [decimal]0.02
$shares = [decimal]152.931
$debt = [decimal]75
$interest = $debt * [decimal]0.0996569
$taxRate = [decimal]0.21
$openingNwc = [decimal]-17.375
$openingPpe = [decimal]15.058
$collab = @([decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10)

# Refute-stage valuation-date corrections, recomputed from their drivers.
$openingNol = [decimal]1671.3 + [decimal]202.865 + ([decimal]426.323 * [decimal]121 / [decimal]365)
$excessAssets = [decimal]550.237 - ([decimal]455.151 * [decimal]121 / [decimal]365)

$haeStarts = @([decimal]60,[decimal]250,[decimal]450,[decimal]600,[decimal]650,[decimal]600,[decimal]550,[decimal]500,[decimal]450,[decimal]450)
$attrStarts = @([decimal]0,[decimal]0,[decimal]0,[decimal]100,[decimal]350,[decimal]700,[decimal]1000,[decimal]1200,[decimal]1250,[decimal]1250)
$zeroStarts = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$rd1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.27,[decimal]0.27,[decimal]0.265,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$ga1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.23,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.22,[decimal]0.22,[decimal]0.22)
$rd2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.29,[decimal]0.28,[decimal]0.27,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$ga2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.245,[decimal]0.24,[decimal]0.24,[decimal]0.24)
$rd3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.32,[decimal]0.31,[decimal]0.30,[decimal]0.295,[decimal]0.29,[decimal]0.285,[decimal]0.28)
$ga3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.24,[decimal]0.235,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.215,[decimal]0.21)
$sbc = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.038,[decimal]0.035,[decimal]0.032,[decimal]0.03)
$cap = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.04,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.03)
$other12 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0)
$other3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0)

function Build-Outcome {
    param(
        [string]$Id, [decimal[]]$Hae, [decimal[]]$Attr,
        [decimal[]]$Rd, [decimal[]]$Ga, [decimal[]]$Other
    )
    $revenue=@();$ni=@();$da=@();$capex=@();$dnwc=@();$otherReinvestment=@();$ownerCash=@();$nwc=@()
    $haePrice=[decimal]1.5;$attrPrice=[decimal]0.9;$priorNwc=$openingNwc;$priorPpe=$openingPpe;$nol=$openingNol
    for($i=0;$i -lt 10;$i++) {
        if($i -gt 0){$haePrice=$haePrice*[decimal]1.02}
        if($i -gt 3){$attrPrice=$attrPrice*[decimal]1.02}
        $hr=$Hae[$i]*$haePrice;$ar=$Attr[$i]*$attrPrice;$rev=$collab[$i]+$hr+$ar
        $cogs=($hr+$ar)*[decimal]0.12
        if($i -lt 3) {
            $rdCost=@([decimal]270,[decimal]280,[decimal]290)[$i]
            $gaCost=@([decimal]130,[decimal]150,[decimal]170)[$i]
            $sbcCost=[decimal]65;$daCost=@([decimal]9,[decimal]12,[decimal]15)[$i]
            $capexCost=@([decimal]5,[decimal]8,[decimal]12)[$i];$otherCost=[decimal]0
        } else {
            $rdCost=$rev*$Rd[$i];$gaCost=$rev*$Ga[$i];$sbcCost=$rev*$sbc[$i]
            $daCost=$rev*[decimal]0.02;$capexCost=$rev*$cap[$i];$otherCost=$rev*$Other[$i]
            if($Id -eq 'O3' -and $i -eq 3){$rdCost=[decimal]200;$gaCost=[decimal]100;$sbcCost=[decimal]30;$daCost=[decimal]10;$capexCost=[decimal]8}
            if($Id -eq 'O3' -and $i -eq 4){$rdCost=[decimal]200;$gaCost=[decimal]100;$sbcCost=[decimal]30;$daCost=[decimal]10}
        }
        $ebit=$rev-$cogs-$rdCost-$gaCost-$sbcCost-$daCost
        $pretax=$ebit-$interest
        if($pretax -le 0){$cashTax=[decimal]0;$nol=$nol-$pretax}
        elseif($i -eq 9){$cashTax=$pretax*$taxRate}
        else {
            $usable=$pretax*[decimal]0.8
            if($usable -gt $nol){$usable=$nol}
            $cashTax=($pretax-$usable)*$taxRate;$nol=$nol-$usable
        }
        $netIncome=$pretax-$cashTax;$currentNwc=$rev*[decimal]0.05;$changeNwc=$currentNwc-$priorNwc
        if($i -eq 9) {
            $requiredReinvestment=$ebit*([decimal]1-$taxRate)*$g/$r
            $otherCost=$requiredReinvestment-($capexCost-$daCost+$changeNwc)
            if($otherCost -lt 0){$otherCost=[decimal]0}
        }
        $flow=$netIncome+$daCost-$capexCost-$changeNwc-$otherCost
        $currentPpe=$priorPpe+$capexCost-$daCost;if($currentPpe -lt 0){$currentPpe=[decimal]0}
        $revenue+=$rev;$ni+=$netIncome;$da+=$daCost;$capex+=$capexCost;$dnwc+=$changeNwc
        $otherReinvestment+=$otherCost;$ownerCash+=$flow;$nwc+=$currentNwc
        $priorNwc=$currentNwc;$priorPpe=$currentPpe
    }
    return @{Id=$Id;Revenue=$revenue;Ni=$ni;Da=$da;Capex=$capex;DeltaNwc=$dnwc;Other=$otherReinvestment;OwnerCash=$ownerCash;Nwc=$nwc;HaePrice10=$haePrice;AttrPrice10=$attrPrice}
}

function Discount-Explicit {
    param([decimal[]]$Flows)
    $factor=[decimal]1;$pv=[decimal]0
    for($i=0;$i -lt $Flows.Count;$i++){$factor=$factor*([decimal]1+$r);$pv=$pv+$Flows[$i]/$factor}
    return @{Pv=$pv;Factor=$factor}
}

function Build-CompareContinuation {
    param([hashtable]$Outcome)
    $haePrice=$Outcome.HaePrice10;$attrPrice=$Outcome.AttrPrice10;$priorNwc=$Outcome.Nwc[9];$flows=@();$revenues=@()
    for($j=0;$j -lt 2;$j++) {
        $haePrice=$haePrice*[decimal]1.02;$attrPrice=$attrPrice*[decimal]1.02
        $attrVolume=if($Outcome.Id -eq 'O1'){[decimal]1250}else{[decimal]0}
        $haeRevenue=[decimal]100*$haePrice;$attrRevenue=$attrVolume*$attrPrice
        $rev=[decimal]10+$haeRevenue+$attrRevenue;$cogs=($haeRevenue+$attrRevenue)*[decimal]0.12
        $rdCost=$rev*[decimal]0.25
        if($Outcome.Id -eq 'O1'){$gaRate=[decimal]0.22}else{$gaRate=[decimal]0.24}
        $gaCost=$rev*$gaRate
        $sbcCost=$rev*[decimal]0.03;$daCost=$rev*[decimal]0.02;$capexCost=$rev*[decimal]0.03
        $ebit=$rev-$cogs-$rdCost-$gaCost-$sbcCost-$daCost
        $netIncome=($ebit-$interest)*([decimal]1-$taxRate)
        $currentNwc=$rev*[decimal]0.05;$changeNwc=$currentNwc-$priorNwc
        if($j -eq 0){$otherCost=$rev*[decimal]0.08}
        else {
            $requiredReinvestment=$ebit*([decimal]1-$taxRate)*$g/$r
            $otherCost=$requiredReinvestment-($capexCost-$daCost+$changeNwc)
            if($otherCost -lt 0){$otherCost=[decimal]0}
        }
        $flow=$netIncome+$daCost-$capexCost-$changeNwc-$otherCost
        $flows+=$flow;$revenues+=$rev;$priorNwc=$currentNwc
    }
    $tvAtP11=$flows[1]/($r-$g)
    $valueAtP10=($flows[0]+$tvAtP11)/([decimal]1+$r)
    return @{P11=$flows[0];P12=$flows[1];Revenue11=$revenues[0];Revenue12=$revenues[1];TvAtP11=$tvAtP11;ValueAtP10=$valueAtP10}
}

$o1=Build-Outcome -Id O1 -Hae $haeStarts -Attr $attrStarts -Rd $rd1 -Ga $ga1 -Other $other12
$o2=Build-Outcome -Id O2 -Hae $haeStarts -Attr $zeroStarts -Rd $rd2 -Ga $ga2 -Other $other12
$o3=Build-Outcome -Id O3 -Hae $zeroStarts -Attr $attrStarts -Rd $rd3 -Ga $ga3 -Other $other3
$c1=Build-CompareContinuation -Outcome $o1
$c2=Build-CompareContinuation -Outcome $o2

$d1=Discount-Explicit $o1.OwnerCash;$d2=Discount-Explicit $o2.OwnerCash;$d3=Discount-Explicit $o3.OwnerCash
$terminal3=$o3.OwnerCash[9]*([decimal]1+$g)/($r-$g)
$v1=($d1.Pv+$c1.ValueAtP10/$d1.Factor+$excessAssets)/$shares
$v2=($d2.Pv+$c2.ValueAtP10/$d2.Factor+$excessAssets)/$shares
$v3=($d3.Pv+$terminal3/$d3.Factor+$excessAssets)/$shares

# O4 is a P2 clean transfer. The $1,900 total equity consideration already
# includes all assets; therefore excess assets are not added a second time.
$o4Flows=@($o2.OwnerCash[0],($o2.OwnerCash[1]+[decimal]1900),[decimal]0,[decimal]500,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$d4=Discount-Explicit $o4Flows
$v4=$d4.Pv/$shares
$v5=[decimal]0;$v6=[decimal]0
$weighted=[decimal]0.27*$v1+[decimal]0.32*$v2+[decimal]0.08*$v3+[decimal]0.12*$v4+[decimal]0.12*$v5+[decimal]0.09*$v6
$probabilitySum=[decimal]0.27+[decimal]0.32+[decimal]0.08+[decimal]0.12+[decimal]0.12+[decimal]0.09

# Compare-stage reported values and change-log effects.
$reported1=[decimal]20.931414;$reported2=[decimal]5.454529;$reported3=[decimal]5.961630;$reported4=[decimal]9.482289
$reportedWeighted=[decimal]9.011736;$refute1=[decimal]22.112290;$refute2=[decimal]6.984265;$refuteWeighted=[decimal]9.820088
$effect1=$v1-$refute1;$effect2=$v2-$refute2;$effectWeighted=$weighted-$refuteWeighted

"DECIMAL_TEST={0}" -f ([decimal]2+[decimal]3)
"BASELINE opening_NOL={0:N9}; excess_assets={1:N9}" -f $openingNol,$excessAssets
"CONTINUATION O1_P11_revenue={0:N9};O1_P11_OCF={1:N9};O1_P12_revenue={2:N9};O1_P12_OCF={3:N9};O1_TV_P11={4:N9};O1_value_P10={5:N9}" -f $c1.Revenue11,$c1.P11,$c1.Revenue12,$c1.P12,$c1.TvAtP11,$c1.ValueAtP10
"CONTINUATION O2_P11_revenue={0:N9};O2_P11_OCF={1:N9};O2_P12_revenue={2:N9};O2_P12_OCF={3:N9};O2_TV_P11={4:N9};O2_value_P10={5:N9}" -f $c2.Revenue11,$c2.P11,$c2.Revenue12,$c2.P12,$c2.TvAtP11,$c2.ValueAtP10
"PV O1_explicit={0:N9};O1_terminal_PV={1:N9};O2_explicit={2:N9};O2_terminal_PV={3:N9};O3_explicit={4:N9};O3_terminal_P10={5:N9};O3_terminal_PV={6:N9};O4_event_PV={7:N9};P10_factor={8:N9}" -f $d1.Pv,($c1.ValueAtP10/$d1.Factor),$d2.Pv,($c2.ValueAtP10/$d2.Factor),$d3.Pv,$terminal3,($terminal3/$d3.Factor),$d4.Pv,$d1.Factor
"VALUES O1={0:N9};O2={1:N9};O3={2:N9};O4={3:N9};O5={4:N9};O6={5:N9};weighted={6:N9};probability_sum={7:N12}" -f $v1,$v2,$v3,$v4,$v5,$v6,$weighted,$probabilitySum
"DIFF_REPORTED O1={0:N9};O2={1:N9};O3={2:N9};O4={3:N9};weighted={4:N9}" -f ($v1-$reported1),($v2-$reported2),($v3-$reported3),($v4-$reported4),($weighted-$reportedWeighted)
"CHANGE_LOG O1={0:N9};O2={1:N9};weighted={2:N9}" -f $effect1,$effect2,$effectWeighted
"CHANGE_LOG_DIFF O1={0:N9};O2={1:N9};weighted={2:N9}" -f ($effect1-[decimal]-1.180876),($effect2-[decimal]-1.529736),($effectWeighted-[decimal]-0.808352)
"CHANGED_SCHEDULES"
for($i=0;$i -lt 10;$i++){
    "P{0} O1_rev={1:N6};O1_NI={2:N6};O1_OCF={3:N6};O2_rev={4:N6};O2_NI={5:N6};O2_OCF={6:N6};O3_rev={7:N6};O3_NI={8:N6};O3_OCF={9:N6};O4_event_OCF={10:N6}" -f ($i+1),$o1.Revenue[$i],$o1.Ni[$i],$o1.OwnerCash[$i],$o2.Revenue[$i],$o2.Ni[$i],$o2.OwnerCash[$i],$o3.Revenue[$i],$o3.Ni[$i],$o3.OwnerCash[$i],$o4Flows[$i]
}
