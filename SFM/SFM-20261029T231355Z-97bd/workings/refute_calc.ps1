$ErrorActionPreference = 'Stop'

# Independent decimal recomputation for the Refute stage. $ millions except shares/per-share.
$known = [decimal]2 + [decimal]3
"Known decimal test: 2 + 3 = $known"

$r = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]92.232635 + [decimal]0.538000
$baseRevenue = [decimal]8806.159 + [decimal]6959.703 - [decimal]6657.468
$baseNi = [decimal]523.670 + [decimal]406.340 - [decimal]433.845
$baseDa = [decimal]157.722 + [decimal]137.671 - [decimal]116.003
$baseCapex = [decimal]248.267 + [decimal]284.210 - [decimal]176.081

# Cash provided by working capital is the opposite sign of investment.
$fy25WcCash = [decimal]27.216-[decimal]83.766+[decimal]36.672+[decimal]11.198+[decimal]25.246-[decimal]1.975
$cyWcCash = [decimal]8.495-[decimal]13.339+[decimal]25.836+[decimal]4.819-[decimal]34.660-[decimal]30.516
$pyWcCash = [decimal]24.688-[decimal]56.608+[decimal]5.310+[decimal]23.231+[decimal]23.496-[decimal]8.397+[decimal]11.522
$baseWci = -$fy25WcCash - $cyWcCash + $pyWcCash
$baseOwnerCash = $baseNi + $baseDa - $baseCapex - $baseWci

# Operating-lease expense-to-cash adjustment: ROU amortization plus the cash-flow
# statement's (negative) operating-lease-liability movement.
$ttmRouAmort = [decimal]146.599 + [decimal]121.171 - [decimal]107.866
$ttmLeaseLiabilityCash = -[decimal]166.206 - [decimal]102.885 + [decimal]123.680
$ttmLeaseAdjustment = $ttmRouAmort + $ttmLeaseLiabilityCash
$correctedBaseOwnerCash = $baseOwnerCash + $ttmLeaseAdjustment

"TTM|Revenue=$baseRevenue|NI=$baseNi|D&A=$baseDa|Capex=$baseCapex|WCI=$baseWci|Reported-bridge OCF=$baseOwnerCash|Lease adjustment=$ttmLeaseAdjustment|Corrected OCF=$correctedBaseOwnerCash"

$baseNwc = [decimal]-55.884
$basePpe = [decimal]1246.011
$baseRou = [decimal]1863.438
$baseLeaseLiability = [decimal]2102.475
$fixedAssets = [decimal]613.746
$financeObligations = [decimal]133.086
$originalOperatingCash = [decimal]150
$originalExcessCash = [decimal]228.664 - $originalOperatingCash
$correctedValuationCash = [decimal]228.664 - [decimal]30.000
$correctedExcessCash = $correctedValuationCash - $originalOperatingCash
$taxRate = [decimal]0.25
$interestRatio = [decimal]0.0003
$rouRatio = $baseRou / $baseRevenue
$leaseRatio = $baseLeaseLiability / $baseRevenue
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([string]$s) {
    $out = @()
    $s.Split(',') | ForEach-Object { $out += [decimal]$_.Trim() }
    return $out
}

function Config([string]$id,[decimal]$p,[decimal]$g,[string]$tx,[string]$ticket,[string]$stores,[string]$factor,[string]$ebit,[string]$da,[string]$capex,[string]$nwc) {
    return @{
        Id=$id; P=$p; G=$g; Tx=(D $tx); Ticket=(D $ticket); Stores=(D $stores);
        Factor=(D $factor); Ebit=(D $ebit); Da=(D $da); Capex=(D $capex); Nwc=(D $nwc)
    }
}

$cases = @()
$cases += Config 'O1' ([decimal]0.14) ([decimal]0.02) `
 '-0.010,0.005,0.015,0.020,0.020,0.018,0.015,0.012,0.008,0.003' `
 '0.018,0.015,0.015,0.016,0.016,0.016,0.017,0.017,0.017,0.017' `
 '0.080,0.085,0.090,0.090,0.085,0.070,0.055,0.040,0.025,0.015' `
 '0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70,0.70,0.70' `
 '0.054,0.060,0.070,0.080,0.085,0.088,0.085,0.078,0.065,0.048' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0400,0.0380,0.0350,0.0320,0.0290,0.0280,0.0270,0.0260,0.0260,0.0265' `
 '-0.0060,-0.0062,-0.0064,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065'
$cases += Config 'O2' ([decimal]0.39) ([decimal]0.02) `
 '-0.018,-0.005,0.003,0.008,0.010,0.008,0.006,0.004,0.003,0.002' `
 '0.017,0.015,0.016,0.016,0.017,0.017,0.017,0.018,0.018,0.018' `
 '0.075,0.080,0.080,0.075,0.070,0.060,0.050,0.040,0.030,0.015' `
 '0.66,0.67,0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70' `
 '0.052,0.054,0.058,0.061,0.062,0.060,0.056,0.052,0.048,0.045' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0380,0.0360,0.0340,0.0320,0.0300,0.0290,0.0280,0.0270,0.0265,0.0260' `
 '-0.0055,-0.0058,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060'
$cases += Config 'O3' ([decimal]0.31) ([decimal]0.02) `
 '-0.025,-0.020,-0.015,-0.012,-0.010,-0.008,-0.006,-0.005,-0.003,-0.002' `
 '0.018,0.018,0.018,0.018,0.019,0.019,0.020,0.020,0.020,0.020' `
 '0.080,0.080,0.070,0.070,0.065,0.060,0.050,0.040,0.030,0.010' `
 '0.65,0.65,0.66,0.66,0.67,0.68,0.69,0.70,0.70,0.70' `
 '0.047,0.046,0.045,0.045,0.046,0.046,0.045,0.044,0.0425,0.041' `
 '0.0200,0.0205,0.0210,0.0215,0.0215,0.0210,0.0205,0.0200,0.0190,0.0180' `
 '0.0390,0.0380,0.0360,0.0350,0.0330,0.0310,0.0290,0.0275,0.0265,0.0255' `
 '-0.0045,-0.0040,-0.0035,-0.0030,-0.0025,-0.0020,-0.0015,-0.0010,-0.0005,0.0000'
$cases += Config 'O4' ([decimal]0.15) ([decimal]0.01) `
 '-0.035,-0.030,-0.025,-0.020,-0.015,-0.010,-0.008,-0.006,-0.005,-0.005' `
 '0.015,0.015,0.015,0.015,0.015,0.015,0.017,0.018,0.018,0.015' `
 '0.050,0.030,0.010,0.000,-0.010,-0.020,-0.020,-0.010,0.000,0.005' `
 '0.62,0.62,0.63,0.64,0.65,0.70,0.75,0.75,0.70,0.65' `
 '0.035,0.028,0.020,0.015,0.012,0.013,0.015,0.018,0.021,0.023' `
 '0.0200,0.0200,0.0200,0.0195,0.0190,0.0185,0.0180,0.0180,0.0180,0.0180' `
 '0.0300,0.0250,0.0200,0.0150,0.0130,0.0140,0.0160,0.0180,0.0195,0.0205' `
 '-0.0020,-0.0010,0.0000,0.0010,0.0020,0.0030,0.0040,0.0050,0.0050,0.0050'

function Build([hashtable]$c,[decimal]$operatingCash,[decimal]$netInterestRatio,[decimal]$excessCash,[bool]$correct) {
    $cashRatio = $operatingCash / $baseRevenue
    $prevRev=$baseRevenue; $prevNwc=$baseNwc; $prevCash=$operatingCash; $prevPpe=$basePpe
    $prevNetLease=$baseLeaseLiability-$baseRou; $prevCommon=$operatingCash+$baseNwc+$basePpe+$baseRou+$fixedAssets-$baseLeaseLiability-$financeObligations
    $discount=[decimal]1; $pv=[decimal]0; $maxBalanceError=[decimal]0; $maxPpeError=[decimal]0; $maxCapitalRollError=[decimal]0; $rows=@()
    for($i=0;$i -lt 10;$i++) {
        $comp=([decimal]1+$c.Tx[$i])*([decimal]1+$c.Ticket[$i])-[decimal]1
        $growth=$comp+$c.Stores[$i]*$c.Factor[$i]
        $rev=$prevRev*([decimal]1+$growth)
        $ebit=$rev*$c.Ebit[$i]; $interest=$rev*$netInterestRatio; $pretax=$ebit-$interest
        if($pretax -gt 0){$tax=$pretax*$taxRate}else{$tax=[decimal]0}
        $ni=$pretax-$tax; $da=$rev*$c.Da[$i]; $capex=$rev*$c.Capex[$i]
        $nwc=$rev*$c.Nwc[$i]; $wci=$nwc-$prevNwc; $cash=$rev*$cashRatio; $cashReinvest=$cash-$prevCash
        $ppe=$prevPpe+$capex-$da; $rou=$rev*$rouRatio; $lease=$rev*$leaseRatio; $netLease=$lease-$rou
        $leaseAdjustment=$netLease-$prevNetLease
        $owner=$ni+$da-$capex-$wci-$cashReinvest
        if($correct){$owner += $leaseAdjustment}
        $assets=$cash+$nwc+$ppe+$rou+$fixedAssets; $common=$assets-$lease-$financeObligations
        $balanceError=$assets-($common+$lease+$financeObligations)
        $ppeError=$ppe-($prevPpe+$capex-$da)
        $retainedReinvestment=$capex-$da+$wci+$cashReinvest-$leaseAdjustment
        $capitalRollError=($common-$prevCommon)-$retainedReinvestment
        if($balanceError -lt 0){$balanceError=-$balanceError}; if($balanceError -gt $maxBalanceError){$maxBalanceError=$balanceError}
        if($ppeError -lt 0){$ppeError=-$ppeError}; if($ppeError -gt $maxPpeError){$maxPpeError=$ppeError}
        if($capitalRollError -lt 0){$capitalRollError=-$capitalRollError}; if($capitalRollError -gt $maxCapitalRollError){$maxCapitalRollError=$capitalRollError}
        $discount=$discount*([decimal]1+$r); $pv += $owner/$discount
        $rows += @{P=$i+1;Date=$dates[$i];Revenue=$rev;Growth=$growth;Owner=$owner;LeaseAdj=$leaseAdjustment;Discount=$discount;Nwc=$nwc;Cash=$cash;Ppe=$ppe;Rou=$rou;Lease=$lease;Common=$common;Ebit=$ebit}
        $prevRev=$rev;$prevNwc=$nwc;$prevCash=$cash;$prevPpe=$ppe;$prevNetLease=$netLease;$prevCommon=$common
    }
    $last=$rows[9]; $rev11=$last.Revenue*([decimal]1+$c.G); $ebit11=$rev11*$c.Ebit[9]; $interest11=$rev11*$netInterestRatio
    $pretax11=$ebit11-$interest11; if($pretax11 -gt 0){$tax11=$pretax11*$taxRate}else{$tax11=[decimal]0}
    $ni11=$pretax11-$tax11; $da11=$rev11*$c.Da[9]; $capex11=$rev11*$c.Capex[9]
    $nwc11=$rev11*$c.Nwc[9];$wci11=$nwc11-$last.Nwc;$cash11=$rev11*$cashRatio;$cashReinvest11=$cash11-$last.Cash
    $rou11=$rev11*$rouRatio;$lease11=$rev11*$leaseRatio;$leaseAdj11=($lease11-$rou11)-($last.Lease-$last.Rou)
    $owner11=$ni11+$da11-$capex11-$wci11-$cashReinvest11;if($correct){$owner11 += $leaseAdj11}
    $terminal=$owner11/($r-$c.G);$pvTerminal=$terminal/$last.Discount
    if($correct){$equity=$pv+$pvTerminal+$excessCash}else{$equity=$pv+$pvTerminal+$originalExcessCash-$financeObligations}
    if($equity -lt 0){$equity=[decimal]0}
    $nopat11=$ebit11*([decimal]1-$taxRate);$nopat10=$last.Ebit*([decimal]1-$taxRate)
    $terminalReinvestment=$capex11-$da11+$wci11+$cashReinvest11-$leaseAdj11
    $rr=$terminalReinvestment/$nopat11;$ronic=$c.G/$rr
    $ppe11=$last.Ppe+$capex11-$da11;$assets11=$cash11+$nwc11+$ppe11+$rou11+$fixedAssets;$common11=$assets11-$lease11-$financeObligations
    $bsRonic=($nopat11-$nopat10)/($common11-$last.Common)
    return @{Rows=$rows;PV=$pv;PVTerminal=$pvTerminal;PerShare=$equity/$shares;Owner11=$owner11;Lease11=$leaseAdj11;Reinvest11=$terminalReinvestment;RR=$rr;Ronic=$ronic;BsRonic=$bsRonic;BalanceError=$maxBalanceError;PpeError=$maxPpeError;CapitalError=$maxCapitalRollError}
}

$original=@{};$corrected=@{};$joint=@{};$weightedOriginal=[decimal]0;$weightedCorrected=[decimal]0;$weightedJoint=[decimal]0
$jointInterestRatio=[decimal]1.419/[decimal]2304.720
foreach($c in $cases){
    $o=Build $c $originalOperatingCash $interestRatio $originalExcessCash $false
    $n=Build $c $originalOperatingCash $interestRatio $correctedExcessCash $true
    $j=Build $c ([decimal]200) $jointInterestRatio ([decimal]0) $true
    $original[$c.Id]=$o;$corrected[$c.Id]=$n;$joint[$c.Id]=$j
    $weightedOriginal += $c.P*$o.PerShare;$weightedCorrected += $c.P*$n.PerShare;$weightedJoint += $c.P*$j.PerShare
    "$($c.Id)|Modeled=$($o.PerShare)|Corrected=$($n.PerShare)|Joint=$($j.PerShare)|P1rev=$($n.Rows[0].Revenue)|P1owner=$($n.Rows[0].Owner)|P10owner=$($n.Rows[9].Owner)|P11owner=$($n.Owner11)|P11leaseAdj=$($n.Lease11)|RR=$($n.RR)|g/RR=$($n.Ronic)|BSRONIC=$($n.BsRonic)|BSerr=$($n.BalanceError)|PPEerr=$($n.PpeError)|CapitalRollErr=$($n.CapitalError)"
}

# O5 independently recomputed. The correction cannot lift common above zero.
$o5Rev=@([decimal]8770,[decimal]7696,[decimal]5695);$o5Ebit=@([decimal]0.02,[decimal]-0.02,[decimal]-0.08);$o5Da=@([decimal]0.02,[decimal]0.021,[decimal]0.022);$o5Capex=@([decimal]0.03,[decimal]0.015,[decimal]0.005);$o5Wci=@([decimal]50,[decimal]80,[decimal]120);$o5Other=@([decimal]0,[decimal]-20,[decimal]-60)
$o5Pv=[decimal]0;$o5Disc=[decimal]1
for($i=0;$i -lt 3;$i++){$ebit=$o5Rev[$i]*$o5Ebit[$i];$interest=$o5Rev[$i]*$interestRatio;$pretax=$ebit-$interest;if($pretax -gt 0){$tax=$pretax*$taxRate}else{$tax=[decimal]0};$ni=$pretax-$tax;$owner=$ni+$o5Rev[$i]*$o5Da[$i]-$o5Rev[$i]*$o5Capex[$i]-$o5Wci[$i]-$o5Other[$i];$o5Disc=$o5Disc*([decimal]1+$r);$o5Pv += $owner/$o5Disc}
$o5OriginalUnfloored=$o5Pv+$originalExcessCash-$financeObligations;$o5CorrectedUnfloored=$o5Pv+$correctedExcessCash
"O5|PV=$o5Pv|ModeledUnfloored=$o5OriginalUnfloored|CorrectedUnfloored=$o5CorrectedUnfloored|PerShare=0"
"Rates|r=$r|Probability=$([decimal]0.14+[decimal]0.39+[decimal]0.31+[decimal]0.15+[decimal]0.01)|JointInterestRatio=$jointInterestRatio"
"Weighted|Modeled=$weightedOriginal|Corrected=$weightedCorrected|Joint=$weightedJoint|AppliedDelta=$($weightedCorrected-$weightedOriginal)|JointDelta=$($weightedJoint-$weightedCorrected)"
"Applied components|Lease=$([decimal]0.14*($corrected.O1.PerShare-$original.O1.PerShare-([decimal]103.086/$shares))+[decimal]0.39*($corrected.O2.PerShare-$original.O2.PerShare-([decimal]103.086/$shares))+[decimal]0.31*($corrected.O3.PerShare-$original.O3.PerShare-([decimal]103.086/$shares))+[decimal]0.15*($corrected.O4.PerShare-$original.O4.PerShare-([decimal]103.086/$shares)))|Finance=$([decimal]0.99*$financeObligations/$shares)|Cash=$(-[decimal]0.99*[decimal]30/$shares)"
