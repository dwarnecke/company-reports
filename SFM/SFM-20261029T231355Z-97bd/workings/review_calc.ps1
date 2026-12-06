$ErrorActionPreference = 'Stop'

# Final independent rebuild from the recorded driver arrays. $ millions except per-share.
$known = [decimal]2 + [decimal]3
"Known decimal test: 2 + 3 = $known"

$rate = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]92.232635 + [decimal]0.538000
$taxRate = [decimal]0.25
$interestRatio = [decimal]0.0003
$financeObligations = [decimal]133.086
$originalExcessCash = [decimal]228.664 - [decimal]150
$finalExcessCash = [decimal]228.664 - [decimal]30 - [decimal]150

# Rebuild the touched TTM baseline from the filing figures.
$ttmRevenue = [decimal]8806.159 + [decimal]6959.703 - [decimal]6657.468
$ttmNi = [decimal]523.670 + [decimal]406.340 - [decimal]433.845
$ttmDa = [decimal]157.722 + [decimal]137.671 - [decimal]116.003
$ttmCapex = [decimal]248.267 + [decimal]284.210 - [decimal]176.081
$fyWcCash = [decimal]27.216-[decimal]83.766+[decimal]36.672+[decimal]11.198+[decimal]25.246-[decimal]1.975
$cyWcCash = [decimal]8.495-[decimal]13.339+[decimal]25.836+[decimal]4.819-[decimal]34.660-[decimal]30.516
$pyWcCash = [decimal]24.688-[decimal]56.608+[decimal]5.310+[decimal]23.231+[decimal]23.496-[decimal]8.397+[decimal]11.522
$ttmWci = -$fyWcCash-$cyWcCash+$pyWcCash
$reportedOwnerCash = $ttmNi+$ttmDa-$ttmCapex-$ttmWci
$rouAmortTtm = [decimal]146.599+[decimal]121.171-[decimal]107.866
$leaseLiabilityCashTtm = -[decimal]166.206-[decimal]102.885+[decimal]123.680
$leaseCashAdjustmentTtm = $rouAmortTtm+$leaseLiabilityCashTtm
$correctedOwnerCashTtm = $reportedOwnerCash+$leaseCashAdjustmentTtm
"BASELINE|Revenue=$ttmRevenue|NI=$ttmNi|DA=$ttmDa|Capex=$ttmCapex|WCI=$ttmWci|Pre-correction owner cash=$reportedOwnerCash|Lease adjustment=$leaseCashAdjustmentTtm|Final owner cash=$correctedOwnerCashTtm"

$baseNwc = [decimal]-55.884
$baseOperatingCash = [decimal]150
$cashRatio = $baseOperatingCash/$ttmRevenue
$basePpe = [decimal]1246.011
$baseRou = [decimal]1863.438
$baseLease = [decimal]2102.475
$rouRatio = $baseRou/$ttmRevenue
$leaseRatio = $baseLease/$ttmRevenue
$fixedOperatingAssets = [decimal]613.746
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function Decimals([string]$text) {
    $values=@()
    $text.Split(',') | ForEach-Object { $values += [decimal]$_.Trim() }
    return $values
}

function Case([string]$id,[string]$name,[decimal]$probability,[decimal]$g,[string]$tx,[string]$ticket,[string]$store,[string]$factor,[string]$ebit,[string]$da,[string]$capex,[string]$nwc) {
    return @{
        Id=$id;Name=$name;Probability=$probability;G=$g;
        Tx=(Decimals $tx);Ticket=(Decimals $ticket);Store=(Decimals $store);Factor=(Decimals $factor);
        Ebit=(Decimals $ebit);Da=(Decimals $da);Capex=(Decimals $capex);Nwc=(Decimals $nwc)
    }
}

$cases=@()
$cases += Case 'O1' 'Health Flywheel' ([decimal]0.14) ([decimal]0.02) `
 '-0.010,0.005,0.015,0.020,0.020,0.018,0.015,0.012,0.008,0.003' `
 '0.018,0.015,0.015,0.016,0.016,0.016,0.017,0.017,0.017,0.017' `
 '0.080,0.085,0.090,0.090,0.085,0.070,0.055,0.040,0.025,0.015' `
 '0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70,0.70,0.70' `
 '0.054,0.060,0.070,0.080,0.085,0.088,0.085,0.078,0.065,0.048' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0400,0.0380,0.0350,0.0320,0.0290,0.0280,0.0270,0.0260,0.0260,0.0265' `
 '-0.0060,-0.0062,-0.0064,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065'
$cases += Case 'O2' 'Value Repair' ([decimal]0.39) ([decimal]0.02) `
 '-0.018,-0.005,0.003,0.008,0.010,0.008,0.006,0.004,0.003,0.002' `
 '0.017,0.015,0.016,0.016,0.017,0.017,0.017,0.018,0.018,0.018' `
 '0.075,0.080,0.080,0.075,0.070,0.060,0.050,0.040,0.030,0.015' `
 '0.66,0.67,0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70' `
 '0.052,0.054,0.058,0.061,0.062,0.060,0.056,0.052,0.048,0.045' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0380,0.0360,0.0340,0.0320,0.0300,0.0290,0.0280,0.0270,0.0265,0.0260' `
 '-0.0055,-0.0058,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060'
$cases += Case 'O3' 'Expansion Mask' ([decimal]0.31) ([decimal]0.02) `
 '-0.025,-0.020,-0.015,-0.012,-0.010,-0.008,-0.006,-0.005,-0.003,-0.002' `
 '0.018,0.018,0.018,0.018,0.019,0.019,0.020,0.020,0.020,0.020' `
 '0.080,0.080,0.070,0.070,0.065,0.060,0.050,0.040,0.030,0.010' `
 '0.65,0.65,0.66,0.66,0.67,0.68,0.69,0.70,0.70,0.70' `
 '0.047,0.046,0.045,0.045,0.046,0.046,0.045,0.044,0.0425,0.041' `
 '0.0200,0.0205,0.0210,0.0215,0.0215,0.0210,0.0205,0.0200,0.0190,0.0180' `
 '0.0390,0.0380,0.0360,0.0350,0.0330,0.0310,0.0290,0.0275,0.0265,0.0255' `
 '-0.0045,-0.0040,-0.0035,-0.0030,-0.0025,-0.0020,-0.0015,-0.0010,-0.0005,0.0000'
$cases += Case 'O4' 'Solvent Impairment' ([decimal]0.15) ([decimal]0.01) `
 '-0.035,-0.030,-0.025,-0.020,-0.015,-0.010,-0.008,-0.006,-0.005,-0.005' `
 '0.015,0.015,0.015,0.015,0.015,0.015,0.017,0.018,0.018,0.015' `
 '0.050,0.030,0.010,0.000,-0.010,-0.020,-0.020,-0.010,0.000,0.005' `
 '0.62,0.62,0.63,0.64,0.65,0.70,0.75,0.75,0.70,0.65' `
 '0.035,0.028,0.020,0.015,0.012,0.013,0.015,0.018,0.021,0.023' `
 '0.0200,0.0200,0.0200,0.0195,0.0190,0.0185,0.0180,0.0180,0.0180,0.0180' `
 '0.0300,0.0250,0.0200,0.0150,0.0130,0.0140,0.0160,0.0180,0.0195,0.0205' `
 '-0.0020,-0.0010,0.0000,0.0010,0.0020,0.0030,0.0040,0.0050,0.0050,0.0050'

function Rebuild([hashtable]$case,[bool]$includeLeaseCash,[decimal]$excessCash,[bool]$deductFinanceClaim) {
    $rows=@();$prevRevenue=$ttmRevenue;$prevNwc=$baseNwc;$prevCash=$baseOperatingCash;$prevPpe=$basePpe
    $prevNetLease=$baseLease-$baseRou;$prevCommon=$baseOperatingCash+$baseNwc+$basePpe+$baseRou+$fixedOperatingAssets-$baseLease-$financeObligations
    $discount=[decimal]1;$pvExplicit=[decimal]0;$maxBalanceError=[decimal]0;$maxCapitalRollError=[decimal]0
    for($i=0;$i -lt 10;$i++) {
        $comp=([decimal]1+$case.Tx[$i])*([decimal]1+$case.Ticket[$i])-[decimal]1
        $growth=$comp+$case.Store[$i]*$case.Factor[$i]
        $revenue=$prevRevenue*([decimal]1+$growth)
        $ebit=$revenue*$case.Ebit[$i]
        $interest=$revenue*$interestRatio
        $pretax=$ebit-$interest
        if($pretax -gt 0){$tax=$pretax*$taxRate}else{$tax=[decimal]0}
        $netIncome=$pretax-$tax
        $da=$revenue*$case.Da[$i]
        $capex=$revenue*$case.Capex[$i]
        $nwc=$revenue*$case.Nwc[$i]
        $wcInvestment=$nwc-$prevNwc
        $operatingCash=$revenue*$cashRatio
        $otherReinvestment=$operatingCash-$prevCash
        $ppe=$prevPpe+$capex-$da
        $rou=$revenue*$rouRatio
        $lease=$revenue*$leaseRatio
        $netLease=$lease-$rou
        $leaseCashAdjustment=$netLease-$prevNetLease
        $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment
        if($includeLeaseCash){$ownerCash += $leaseCashAdjustment}
        $assets=$operatingCash+$nwc+$ppe+$rou+$fixedOperatingAssets
        $common=$assets-$lease-$financeObligations
        $balanceError=$assets-($common+$lease+$financeObligations)
        if($balanceError -lt 0){$balanceError=-$balanceError};if($balanceError -gt $maxBalanceError){$maxBalanceError=$balanceError}
        $retained=$capex-$da+$wcInvestment+$otherReinvestment
        if($includeLeaseCash){$retained -= $leaseCashAdjustment}
        $capitalRollError=($common-$prevCommon)-$retained
        if($capitalRollError -lt 0){$capitalRollError=-$capitalRollError};if($capitalRollError -gt $maxCapitalRollError){$maxCapitalRollError=$capitalRollError}
        $discount=$discount*([decimal]1+$rate)
        $pv=$ownerCash/$discount
        $pvExplicit += $pv
        $rows += @{P=$i+1;Date=$dates[$i];Revenue=$revenue;NetIncome=$netIncome;Da=$da;Capex=$capex;Wci=$wcInvestment;Other=$otherReinvestment;LeaseCash=$leaseCashAdjustment;OwnerCash=$ownerCash;Discount=$discount;Pv=$pv;Nwc=$nwc;Cash=$operatingCash;Ppe=$ppe;Rou=$rou;Lease=$lease;Common=$common;Ebit=$ebit}
        $prevRevenue=$revenue;$prevNwc=$nwc;$prevCash=$operatingCash;$prevPpe=$ppe;$prevNetLease=$netLease;$prevCommon=$common
    }
    $last=$rows[9]
    $revenue11=$last.Revenue*([decimal]1+$case.G)
    $ebit11=$revenue11*$case.Ebit[9]
    $interest11=$revenue11*$interestRatio
    $pretax11=$ebit11-$interest11
    if($pretax11 -gt 0){$tax11=$pretax11*$taxRate}else{$tax11=[decimal]0}
    $ni11=$pretax11-$tax11
    $da11=$revenue11*$case.Da[9]
    $capex11=$revenue11*$case.Capex[9]
    $nwc11=$revenue11*$case.Nwc[9]
    $wci11=$nwc11-$last.Nwc
    $cash11=$revenue11*$cashRatio
    $other11=$cash11-$last.Cash
    $rou11=$revenue11*$rouRatio
    $lease11=$revenue11*$leaseRatio
    $leaseCash11=($lease11-$rou11)-($last.Lease-$last.Rou)
    $owner11=$ni11+$da11-$capex11-$wci11-$other11
    if($includeLeaseCash){$owner11 += $leaseCash11}
    $terminalReinvestment=$capex11-$da11+$wci11+$other11
    if($includeLeaseCash){$terminalReinvestment -= $leaseCash11}
    $nopat10=$last.Ebit*([decimal]1-$taxRate)
    $nopat11=$ebit11*([decimal]1-$taxRate)
    $ppe11=$last.Ppe+$capex11-$da11
    $assets11=$cash11+$nwc11+$ppe11+$rou11+$fixedOperatingAssets
    $common11=$assets11-$lease11-$financeObligations
    $terminalReinvestmentRate=$terminalReinvestment/$nopat11
    $returnOnNewCapital=$case.G/$terminalReinvestmentRate
    $balanceSheetReturn=($nopat11-$nopat10)/($common11-$last.Common)
    $terminal=$owner11/($rate-$case.G)
    $pvTerminal=$terminal/$last.Discount
    $equity=$pvExplicit+$pvTerminal+$excessCash
    if($deductFinanceClaim){$equity -= $financeObligations}
    $unfloored=$equity
    if($equity -lt 0){$equity=[decimal]0}
    return @{Rows=$rows;PvExplicit=$pvExplicit;Owner11=$owner11;Terminal=$terminal;PvTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$equity/$shares;TerminalReinvestment=$terminalReinvestment;TerminalReinvestmentRate=$terminalReinvestmentRate;ReturnOnNewCapital=$returnOnNewCapital;BalanceSheetReturn=$balanceSheetReturn;BalanceError=$maxBalanceError;CapitalRollError=$maxCapitalRollError}
}

$reported=@{O1=[decimal]72.24;O2=[decimal]53.09;O3=[decimal]38.21;O4=[decimal]16.39;O5=[decimal]0}
$final=@{};$stageRows=@();$weightedExact=[decimal]0;$weightedRounded=[decimal]0
foreach($case in $cases) {
    $s0=Rebuild $case $false $originalExcessCash $true
    $s1=Rebuild $case $true $originalExcessCash $true
    $s2=Rebuild $case $true $originalExcessCash $false
    $s3=Rebuild $case $true $finalExcessCash $false
    $final[$case.Id]=$s3
    $weightedExact += $case.Probability*$s3.PerShare
    $weightedRounded += $case.Probability*$reported[$case.Id]
    $stageRows += [pscustomobject]@{ID=$case.Id;Before=$s0.PerShare;AfterLease=$s1.PerShare;AfterNoDoubleClaim=$s2.PerShare;Final=$s3.PerShare;Reported=$reported[$case.Id];Difference=($s3.PerShare-$reported[$case.Id]);PVExplicit=$s3.PvExplicit;PVTerminal=$s3.PvTerminal;Owner11=$s3.Owner11;Terminal=$s3.Terminal;BalanceError=$s3.BalanceError;CapitalRollError=$s3.CapitalRollError}
}

# O5 default/restructuring path: pre-event receipts, zero recovery, equity floor.
$o5Revenue=@([decimal]8770,[decimal]7696,[decimal]5695)
$o5EbitMargin=@([decimal]0.02,[decimal]-0.02,[decimal]-0.08)
$o5DaRatio=@([decimal]0.02,[decimal]0.021,[decimal]0.022)
$o5CapexRatio=@([decimal]0.03,[decimal]0.015,[decimal]0.005)
$o5Wci=@([decimal]50,[decimal]80,[decimal]120)
$o5Other=@([decimal]0,[decimal]-20,[decimal]-60)
$o5Pv=[decimal]0;$o5Discount=[decimal]1;$o5Rows=@()
for($i=0;$i -lt 3;$i++) {
    $ebit=$o5Revenue[$i]*$o5EbitMargin[$i]
    $interest=$o5Revenue[$i]*$interestRatio
    $pretax=$ebit-$interest
    if($pretax -gt 0){$tax=$pretax*$taxRate}else{$tax=[decimal]0}
    $ni=$pretax-$tax
    $owner=$ni+$o5Revenue[$i]*$o5DaRatio[$i]-$o5Revenue[$i]*$o5CapexRatio[$i]-$o5Wci[$i]-$o5Other[$i]
    $o5Discount=$o5Discount*([decimal]1+$rate)
    $pv=$owner/$o5Discount
    $o5Pv += $pv
    $o5Rows += @{P=$i+1;Date=$dates[$i];Revenue=$o5Revenue[$i];NetIncome=$ni;Da=$o5Revenue[$i]*$o5DaRatio[$i];Capex=$o5Revenue[$i]*$o5CapexRatio[$i];Wci=$o5Wci[$i];Other=$o5Other[$i];OwnerCash=$owner;Discount=$o5Discount;Pv=$pv}
}
$o5Unfloored=$o5Pv+$finalExcessCash
$o5PerShare=$(if($o5Unfloored -gt 0){$o5Unfloored/$shares}else{[decimal]0})
$weightedExact += [decimal]0.01*$o5PerShare
$weightedRounded += [decimal]0.01*$reported.O5

"OUTCOMES"
$stageRows | Format-List
"O5|PV pre-event=$o5Pv|Unfloored=$o5Unfloored|PerShare=$o5PerShare"
"OWNER CASH SCHEDULES"
foreach($case in $cases){"$($case.Id)|"+(($final[$case.Id].Rows | ForEach-Object {$_.OwnerCash}) -join '|')}
"FULL CHANGED SCHEDULES"
foreach($case in $cases){
    foreach($row in $final[$case.Id].Rows){
        "ROW|$($case.Id)|$($row.P)|$($row.Date)|$($row.Revenue)|$($row.NetIncome)|$($row.Da)|$($row.Capex)|$($row.Wci)|$($row.Other)|$($row.LeaseCash)|$($row.OwnerCash)|$($row.Discount)|$($row.Pv)"
    }
    $f=$final[$case.Id]
    "TERMINAL|$($case.Id)|Owner11=$($f.Owner11)|Reinvestment=$($f.TerminalReinvestment)|RR=$($f.TerminalReinvestmentRate)|g/RR=$($f.ReturnOnNewCapital)|BSRONIC=$($f.BalanceSheetReturn)|TV=$($f.Terminal)|PVExplicit=$($f.PvExplicit)|PVTerminal=$($f.PvTerminal)|PerShare=$($f.PerShare)"
}
foreach($row in $o5Rows){"ROW|O5|$($row.P)|$($row.Date)|$($row.Revenue)|$($row.NetIncome)|$($row.Da)|$($row.Capex)|$($row.Wci)|$($row.Other)|n/a|$($row.OwnerCash)|$($row.Discount)|$($row.Pv)"}

$probabilitySum=[decimal]0.14+[decimal]0.39+[decimal]0.31+[decimal]0.15+[decimal]0.01
"TOTALS|Probability=$probabilitySum|Weighted exact=$weightedExact|Weighted from rounded table=$weightedRounded"

"APPLIED CHANGE EFFECTS"
$weighted0=[decimal]0;$weighted1=[decimal]0;$weighted2=[decimal]0;$weighted3=[decimal]0
foreach($case in $cases) {
    $weighted0 += $case.Probability*(Rebuild $case $false $originalExcessCash $true).PerShare
    $weighted1 += $case.Probability*(Rebuild $case $true $originalExcessCash $true).PerShare
    $weighted2 += $case.Probability*(Rebuild $case $true $originalExcessCash $false).PerShare
    $weighted3 += $case.Probability*(Rebuild $case $true $finalExcessCash $false).PerShare
}
"Lease=$($weighted1-$weighted0)|Remove duplicate claim=$($weighted2-$weighted1)|Cash=$($weighted3-$weighted2)|Total=$($weighted3-$weighted0)"

# Final table integrity.
$ids=@('O1','O2','O3','O4','O5')
$names=@('Health Flywheel','Value Repair','Expansion Mask','Solvent Impairment','Capital Failure')
"INTEGRITY|IDs=$($ids.Count)|Unique IDs=$(($ids|Sort-Object -Unique).Count)|Names=$($names.Count)|Unique names=$(($names|Sort-Object -Unique).Count)|Dates=$($dates.Count)|First=$($dates[0])|Last=$($dates[9])"
